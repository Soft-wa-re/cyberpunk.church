import Research.Map
import Lean

open Lean Elab Command

private def allowedAxioms : List Name := [``propext, ``Classical.choice, ``Quot.sound]

run_cmd do
  let env ← getEnv
  for path in ← (System.FilePath.mk "Research").walkDir do
    if path.extension == some "lean" then
      let names := path.components.dropLast ++ [path.fileStem.getD ""]
      let moduleName := names.foldl Name.str Name.anonymous
      unless env.header.moduleNames.contains moduleName do
        throwError "{path} is outside the audited import graph"
  for (name, _) in env.constants.toList do
    if let some index := env.getModuleIdxFor? name then
      if (`Research).isPrefixOf env.header.moduleNames[index.toNat]! then
        for axiomName in ← collectAxioms name do
          unless allowedAxioms.contains axiomName do
            throwError "{name} depends on unapproved axiom {axiomName}"
  let mut entries := []
  for node in Research.graph.nodes do
    for proof in node.proofs?.getD [] do
      let name := proof.name
      match getOriginalConstKind? env name with
      | some .thm => pure ()
      | _ => throwError "{name} is not a theorem"
      let some index := env.getModuleIdxFor? name | throwError "No module for {name}"
      let moduleName := env.header.moduleNames[index.toNat]!
      unless (`Research).isPrefixOf moduleName do
        throwError "{name} is outside the research source tree"
      let some ranges ← findDeclarationRanges? name | throwError "No source range for {name}"
      let path := moduleName.toString.replace "." "/" ++ ".lean"
      let source ← IO.FS.readFile path
      let map := source.toFileMap
      let code := source.extract (map.ofPosition ranges.range.pos) (map.ofPosition ranges.range.endPos)
      entries := (name.toString, Json.mkObj [("file", toJson path), ("code", toJson code)]) :: entries
  IO.println (Json.mkObj entries).compress
