import Research.Model
import Research.Evidence

open Research

private def node : Node :=
  { id := "a", type := .claim, title := "A", body := "Example" }

private def edge : Edge := ⟨"e", "a", "b", .supports, none⟩
private def view : View := ⟨"v", "Both", "", ["a", "b"], none⟩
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
#guard valid { sample with views := [{ view with focus? := some "a" }] }
#guard !valid { sample with views := [{ view with nodes := ["a"], focus? := some "b" }] }

-- Lean's typed constructors replace the former Ruby/schema enum checks.
#guard_msgs (drop info) in
#check_failure ({ node with type := .fact })
#guard_msgs (drop info) in
#check_failure ({ edge with type := .maybeSupports })
#guard_msgs (drop info) in
#check_failure ({ node with unsupported := true })
#guard_msgs (drop info) in
#check_failure ({ node with epistemics? := some { updates? := some { sideways? := some ["Unknown"] } } })

#guard !valid { sample with nodes := [
  { node with sources? := some [{ title := " ", url := "" }] }, { node with id := "b" }] }
#guard valid { sample with nodes := [
  { node with sources? := some [{ title := "", url := "", note? := some "Source note" }] },
  { node with id := "b" }] }

private def withUpdates (u : Updates) : Graph :=
  { sample with nodes := [{ node with epistemics? := some { updates? := some u } },
                          { node with id := "b" }] }

#guard valid (withUpdates { up? := some ["Observation"] })
#guard !valid (withUpdates {})
#guard !valid (withUpdates { up? := some [] })
#guard !valid (withUpdates { down? := some [" "] })

private def withSupport (premises empirical : String) : Graph :=
  { sample with nodes := [
      { node with epistemics? := some { premises? := some premises, empiricalSupport? := some empirical } },
      { node with id := "b" }] }

#guard valid (withSupport "Ideal devices" "Laboratory evidence")
#guard !valid (withSupport "" "Laboratory evidence")
#guard !valid (withSupport "Ideal devices" " ")

-- Invalid retention and impossible observations differ from a zero share.
#guard conditionalShare 2 1 (-1) 1 == none
#guard conditionalShare 2 1 1 2 == none
#guard conditionalShare 2 1 0 0 == none
#guard conditionalShare 2 1 0 1 == some 0
#guard conditionalShare 2 1 (1/2) 1 == some (1/2)
