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
  premises? : Option String := none
  empiricalSupport? : Option String := none
  belief? : Option Belief := none
  cruxes? : Option (List String) := none
  updates? : Option Updates := none
  deriving ToJson

inductive Attribution where
  | translation | publishedCounterexample | restricted | abstraction
  | extension | synthesis | counterexample
  deriving ToJson

structure ProofRef where
  name : Lean.Name
  kind : Attribution
  summary : String
  deriving ToJson

structure Paper where
  id : String
  title : String
  authors : List String
  year : Nat
  venue : String
  url : String
  note : String
  topic : String
  question : String
  view : String
  -- Existing claims that connect this paper to article views.
  anchors : List String
  deriving ToJson

structure Source where
  paper? : Option String := none
  title : String
  url : String
  note? : Option String := none
  deriving ToJson

def Paper.cite (p : Paper) : Source :=
  { title := s!"{String.intercalate " and " p.authors} ({p.year}), {p.title}",
    url := p.url, note? := some p.note, paper? := some p.id }

structure Node where
  id : String
  type : Kind
  title : String
  body : String
  epistemics : Epistemics
  article? : Option String := none
  proofs? : Option (List ProofRef) := none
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
  papers : List Paper := []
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
  let paperIds := g.papers.map (·.id)
  checkIds "paper" paperIds
  for p in g.papers do
    unless g.views.any (·.id == p.view) do throw s!"{p.id}: missing view {p.view}"
    for anchor in p.anchors do
      unless ids.contains anchor do throw s!"{p.id}: missing article anchor {anchor}"
  for n in g.nodes do
    for src in n.sources?.getD [] do
      if [src.title, src.url, src.note?.getD ""].all (fun text => text.trim.isEmpty) then
        throw s!"{n.id}: source must include a title, URL, or note"
      if let some id := src.paper? then
        unless paperIds.contains id do throw s!"{n.id}: missing paper {id}"
    if let some slug := n.article? then
      unless g.views.any (fun v => v.id == slug && v.nodes.contains n.id) do
        throw s!"{n.id}: article view {slug} must include its claim"
    requireText n.id n.title
    if let some text := n.epistemics.premises? then requireText n.id text
    if let some text := n.epistemics.empiricalSupport? then requireText n.id text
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
