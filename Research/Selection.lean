import Research.Islands
import Research.Evidence

namespace Research

/-- Rows are parent types A and B, columns are child types A and B.
Entries are nonnegative expected child masses per unit parent mass in
applications. Off-diagonal terms allow changes of type. This is a one-step
production rule; an observer census over depths needs a separate rule. -/
def offspring (aa ab ba bb : Rat) (m : Rat × Rat) : Rat × Rat :=
  (m.1*aa + m.2*ba, m.1*ab + m.2*bb)

/-- Exact share-growth criterion for the second type. The theorem only
needs positive totals. Interpret components as masses when nonnegative. -/
theorem selectionCriterion (a b aa ab ba bb : Rat)
    (old : 0 < b+a) (new : 0 < (b*bb+a*ab)+(a*aa+b*ba)) :
    let next := offspring aa ab ba bb (a,b)
    share b (b+a) < share next.2 (next.2+next.1) ↔
      a*a*ab + a*b*bb > b*b*ba + a*b*aa := by
  simp only [offspring]
  rw [shareComparison _ _ _ _ old (by grind)]
  grind

/-- Without changes of type the older differential replication criterion
is recovered, regardless of the initial ratio of positive masses. -/
theorem diagonalSelection (a b aa bb : Rat)
    (ha : 0 < a) (hb : 0 < b) (hx : 0 < aa) (hy : 0 < bb) :
    let next := offspring aa 0 0 bb (a,b)
    share b (b+a) < share next.2 (next.2+next.1) ↔ aa < bb := by
  simpa only [offspring, Rat.mul_zero, Rat.zero_add, Rat.add_zero] using
    differentialReplication b a bb aa hb ha hy hx

/-- Both rows have the same total fertility. A change of type can still
turn a one-percent minority into a majority in one generation. -/
theorem equalFertilitySwitch :
    (1:Rat)/4 + 3/4 = 0+1 ∧
    offspring (1/4) (3/4) 0 1 (99,1) = (99/4,301/4) := by decide +kernel

/-- Finite worked example. No infinite-depth limit or prior over laws. -/
theorem threeGenerations :
    let step := offspring (8/10) (1/10) (2/10) 3
    let start : Rat × Rat := (100,1)
    (evolve step start 2).2 < (evolve step start 2).1 ∧
    (evolve step start 3).1 < (evolve step start 3).2 := by decide +kernel

/-- In the worked kernel a minority can grow for several steps before
taking the lead. Cross multiplication avoids any floating point arithmetic. -/
theorem crossoverThreshold (a b : Rat) :
    let next := offspring (8/10) (1/10) (2/10) 3 (a,b)
    next.1 < next.2 ↔ a < 4*b := by
  simp only [offspring]
  have h (k x : Rat) : 10*(x*(k/10)) = x*k := by
    rw [Rat.mul_comm, Rat.mul_assoc, Rat.div_mul_cancel (by decide)]
  rw [← Rat.mul_lt_mul_left (by decide : (0:Rat) < 10), Rat.mul_add, Rat.mul_add,
    h, h, h]
  grind

end Research
