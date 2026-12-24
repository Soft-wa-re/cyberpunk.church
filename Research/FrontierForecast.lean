import Research.Expansion
import Research.Forecasting

namespace Research

/-- In the stationary origins' frame, subtract the time at which the
left front receives the right launch signal from the fronts' meeting time. -/
theorem frontierWarningDuration (distance a b : Rat)
    (closing : 0 < a+b) (lightClosing : 0 < 1+a) :
    distance/(a+b) - distance/(1+a) =
      distance*(1-b)/((a+b)*(1+a)) := by
  have combined := Rat.mul_pos closing lightClosing
  have first : distance / (a+b) * (a+b) = distance :=
    Rat.div_mul_cancel (Rat.ne_of_gt closing)
  have second : distance / (1+a) * (1+a) = distance :=
    Rat.div_mul_cancel (Rat.ne_of_gt lightClosing)
  have common : (distance/(a+b) - distance/(1+a)) * ((a+b)*(1+a)) =
      distance*(1-b) := by
    have distributes : (distance/(a+b) - distance/(1+a)) * ((a+b)*(1+a)) =
        (distance/(a+b)) * ((a+b)*(1+a)) - (distance/(1+a)) * ((a+b)*(1+a)) := by grind
    rw [distributes, ← Rat.mul_assoc, first, Rat.mul_comm (a+b) (1+a),
      ← Rat.mul_assoc, second]
    grind
  calc
    distance/(a+b) - distance/(1+a) =
        ((distance/(a+b) - distance/(1+a)) * ((a+b)*(1+a))) / ((a+b)*(1+a)) :=
      (Rat.mul_div_cancel (Rat.ne_of_gt combined)).symm
    _ = distance*(1-b)/((a+b)*(1+a)) := by rw [common]

/-- The onboard work must finish strictly before the front meets its
neighbor, and the gain from resolving two forecast outputs must exceed
the payoff cost. Rate is work per unit of coordinate time. -/
theorem frontierForecastWorthwhile (distance a b rate work : Rat) (first second cost : Int)
    (closing : 0 < a+b) (lightClosing : 0 < 1+a) (ratePositive : 0 < rate)
    (nonnegativeCost : 0 ≤ cost) :
    (distance/(1+a) + work/rate < distance/(a+b) ∧
      cost < binaryRefinementGain first second) ↔
    (work < rate * (distance*(1-b)/((a+b)*(1+a))) ∧
      ((cost < first ∧ cost < -second) ∨ (cost < second ∧ cost < -first))) := by
  have timing : distance/(1+a) + work/rate < distance/(a+b) ↔
      work < rate * (distance*(1-b)/((a+b)*(1+a))) := by
    rw [← frontierWarningDuration distance a b closing lightClosing, Rat.mul_comm rate,
      ← Rat.div_lt_iff ratePositive]
    grind
  have economic :
      cost < binaryRefinementGain first second ↔
        (cost < first ∧ cost < -second) ∨ (cost < second ∧ cost < -first) := by
    rw [binaryRefinementGain_eq]
    omega
  rw [timing, economic]

end Research
