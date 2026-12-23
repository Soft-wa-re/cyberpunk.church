import Lean.Data.Json

open Lean
namespace Research

inductive Kind where
  | question | claim | hypothesis | evidence | objection | assumption | conclusion
  deriving ToJson

-- These are editorial labels, including entails. No constructor carries a proof.
inductive Relation where
  | supports | attacks | contradicts | entails | assumes | «depends-on» | explains | «alternative-to»
  deriving ToJson

inductive Status where
  | «open» | tentative | accepted | rejected | unknown
  deriving ToJson

inductive Confidence where
  | low | medium | high
  deriving ToJson

/-- Exact decimal numerator / 10^places, including both endpoints. -/
structure UnitDecimal where
  numerator : Nat
  places : Nat
  bounded : numerator ≤ 10 ^ places := by decide

instance : ToJson UnitDecimal where
  toJson x := .num ⟨x.numerator, x.places⟩

inductive Belief where
  | probability (value : UnitDecimal)
  | qualitative (value : String)
  | unknown

instance : ToJson Belief where
  toJson
    | .probability p => Json.mkObj [("type", "probability"), ("value", toJson p)]
    | .qualitative q => Json.mkObj [("type", "qualitative"), ("value", toJson q)]
    | .unknown => Json.mkObj [("type", "unknown")]

-- Derived JSON omits absent fields and drops the trailing '?'.
structure Updates where
  up? : Option (List String) := none
  down? : Option (List String) := none
  deriving ToJson

structure Epistemics where
  status : Status
  confidence : Confidence
  belief? : Option Belief := none
  cruxes? : Option (List String) := none
  updates? : Option Updates := none
  deriving ToJson

structure Source where
  title : String
  url : String
  note? : Option String := none
  deriving ToJson

structure Node where
  id : String
  type : Kind
  title : String
  body : String
  epistemics : Epistemics
  sources? : Option (List Source) := none
  deriving ToJson

structure Edge where
  id : String
  «from» : String
  to : String
  type : Relation
  note? : Option String := none
  strength? : Option UnitDecimal := none
  deriving ToJson

structure View where
  id : String
  title : String
  description : String
  nodes : List String
  deriving ToJson

structure Graph where
  version : Nat := 1
  id : String
  title : String
  description : String
  views : List View
  nodes : List Node
  edges : List Edge
  deriving ToJson

private def checkIds (label : String) (ids : List String) : Except String Unit := do
  let mut seen := #[]
  for id in ids do
    unless (id.splitOn "-").all (fun s =>
      !s.isEmpty && s.toList.all fun c => c.isLower || c.isDigit) do
      throw s!"invalid {label} id '{id}' (use lowercase kebab-case)"
    if seen.contains id then throw s!"duplicate {label} id '{id}'"
    seen := seen.push id

private def requireText (label value : String) : Except String Unit := do
  if value.trim.isEmpty then throw s!"{label} must not be blank"

def Graph.validate (g : Graph) : Except String Unit := do
  unless g.version == 1 do throw "expected graph version 1"
  checkIds "graph" [g.id]
  requireText "graph title" g.title
  if g.nodes.isEmpty then throw "empty graph"
  let ids := g.nodes.map (·.id)
  checkIds "node" ids
  checkIds "edge" (g.edges.map (·.id))
  checkIds "view" (g.views.map (·.id))
  for n in g.nodes do
    requireText n.id n.title
    if let some (.qualitative q) := n.epistemics.belief? then requireText n.id q
    for c in n.epistemics.cruxes?.getD [] do requireText n.id c
    if let some u := n.epistemics.updates? then
      let directions := [u.up?, u.down?].reduceOption
      if directions.isEmpty then throw s!"{n.id}: missing update direction"
      for items in directions do
        if items.isEmpty then throw s!"{n.id}: empty update direction"
        for item in items do requireText n.id item
  for e in g.edges do
    -- Cytoscape shares one element ID space across nodes and edges.
    if ids.contains e.id then throw s!"edge id also used by node '{e.id}'"
    for id in [e.from, e.to] do
      unless ids.contains id do throw s!"edge {e.id}: missing node '{id}'"
  for v in g.views do
    requireText v.id v.title
    if v.nodes.isEmpty then throw s!"empty view {v.id}"
    checkIds s!"node in view {v.id}" v.nodes
    for id in v.nodes do
      unless ids.contains id do throw s!"view {v.id}: missing node '{id}'"

end Research
