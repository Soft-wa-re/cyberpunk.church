import Research.Model
import Research.Evidence

open Research

private def node : Node :=
  { id := "a", type := .claim, title := "A", body := "Example",
    epistemics := { status := .tentative, confidence := .low } }

private def edge : Edge := ⟨"e", "a", "b", .supports, none, none⟩
private def view : View := ⟨"v", "Both", "", ["a", "b"]⟩
private def sample : Graph :=
  { id := "test", title := "Test", description := "", views := [view],
    nodes := [node, { node with id := "b" }], edges := [edge] }

private def valid (g : Graph) : Bool := g.validate.isOk

#guard valid sample
#guard !valid { sample with id := "bad--id" }
#guard !valid { sample with nodes := node :: sample.nodes }
#guard !valid { sample with edges := [edge, edge] }
#guard !valid { sample with edges := [{ edge with id := "a" }] }
#guard !valid { sample with edges := [{ edge with «from» := "missing" }] }
#guard !valid { sample with edges := [{ edge with to := "missing" }] }
#guard !valid { sample with views := [view, view] }
#guard !valid { sample with views := [{ view with nodes := ["missing"] }] }
#guard !valid { sample with views := [{ view with nodes := ["a", "a"] }] }
#guard !valid { sample with views := [{ view with nodes := [] }] }

-- Lean's typed constructors replace the former Ruby/schema enum checks.
#guard_msgs (drop info) in
#check_failure ({ node with type := .fact })
#guard_msgs (drop info) in
#check_failure ({ edge with type := .maybeSupports })
#guard_msgs (drop info) in
#check_failure ({ node with unsupported := true })
#guard_msgs (drop info) in
#check_failure ({ node.epistemics with updates? := some { sideways? := some ["Unknown"] } })

#guard !valid { sample with nodes := [
  { node with sources? := some [{ title := " ", url := "" }] }, { node with id := "b" }] }
#guard valid { sample with nodes := [
  { node with sources? := some [{ title := "", url := "", note? := some "Source note" }] },
  { node with id := "b" }] }

private def withUpdates (u : Updates) : Graph :=
  { sample with nodes := [{ node with epistemics := { node.epistemics with updates? := some u } },
                          { node with id := "b" }] }

#guard valid (withUpdates { up? := some ["Observation"] })
#guard !valid (withUpdates {})
#guard !valid (withUpdates { up? := some [] })
#guard !valid (withUpdates { down? := some [" "] })

private def withSupport (premises empirical : String) : Graph :=
  { sample with nodes := [{ node with epistemics :=
      { node.epistemics with premises? := some premises, empiricalSupport? := some empirical } },
      { node with id := "b" }] }

#guard valid (withSupport "Ideal devices" "Laboratory evidence")
#guard !valid (withSupport "" "Laboratory evidence")
#guard !valid (withSupport "Ideal devices" " ")

private def belief := Lean.toJson (Belief.probability { numerator := 25, places := 2 })
#guard (belief.getObjVal? "value").toOption.map Lean.Json.compress == some "0.25"
#guard (belief.getObjVal? "type").toOption == some (.str "probability")
#guard (Lean.toJson ({ numerator := 0, places := 0 } : UnitDecimal)).compress == "0"
#guard (Lean.toJson ({ numerator := 1, places := 0 } : UnitDecimal)).compress == "1"

#guard_msgs (drop info) in
#check_failure ({ numerator := 11, places := 1 } : UnitDecimal)

-- Invalid retention and impossible observations differ from a zero share.
#guard conditionalShare 2 1 (-1) 1 == none
#guard conditionalShare 2 1 1 2 == none
#guard conditionalShare 2 1 0 0 == none
#guard conditionalShare 2 1 0 1 == some 0
#guard conditionalShare 2 1 (1/2) 1 == some (1/2)
