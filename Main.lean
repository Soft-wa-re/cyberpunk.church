import Research.Map
import Research.Multiplicity

def main : IO Unit := do
  match Research.graph.validate with
  | .error message => throw (IO.userError message)
  | .ok () => IO.println (Lean.toJson Research.graph).pretty
