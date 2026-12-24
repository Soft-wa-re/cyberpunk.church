import Init.Data.Rat.Lemmas

namespace Research

/-- A signal and a constant-speed front leave together in flat, static
space. Distance is measured in light travel time and speed in units of c.
The receiver needs a strictly positive margin before the front arrives. -/
theorem frontDeadline (distance speed delay : Rat) (positive : 0 < speed) :
    distance + delay < distance / speed ↔ speed * (distance + delay) < distance := by
  rw [Rat.lt_div_iff positive, Rat.mul_comm (distance + delay) speed]

/-- An immediate query and reply between stationary sites require two
more light crossings. The warning signal itself takes the first. -/
theorem replyBeforeFront (distance speed : Rat) (far : 0 < distance)
    (positive : 0 < speed) :
    3 * distance < distance / speed ↔ speed < 1 / 3 := by
  have elapsed : 3 * distance = distance + 2 * distance := by grind
  rw [elapsed, frontDeadline _ _ _ positive, ← elapsed]
  rw [← Rat.mul_assoc]
  calc
    (speed * 3) * distance < distance ↔ speed * 3 < 1 := by
      simpa only [Rat.one_mul] using
        (Rat.mul_lt_mul_right far (a := speed * 3) (b := 1))
    _ ↔ speed < 1 / 3 := (Rat.lt_div_iff (by decide : (0 : Rat) < 3)).symm

/-- A simultaneous head-on launch yields a meeting at D/(a+b).
Both origins learn of the other launch at D. -/
theorem launchSeenBeforeMeeting (distance a b : Rat) (far : 0 < distance)
    (closing : 0 < a+b) :
    distance < distance / (a+b) ↔ a+b < 1 := by
  rw [Rat.lt_div_iff closing, ← Rat.mul_one (a := distance)]
  simpa only [Rat.mul_one] using
    (Rat.mul_lt_mul_left far (a := a+b) (b := 1))

/-- The left front first sees the right launch when its own travel and
the light ray's travel cover the separation. Its warning arrives before
the meeting exactly when the right front is slower than light. -/
theorem frontierLaunchWarning (distance a b : Rat) (far : 0 < distance)
    (closing : 0 < a+b) (lightClosing : 0 < 1+a) :
    distance / (1+a) < distance / (a+b) ↔ b < 1 := by
  rw [Rat.lt_div_iff closing, Rat.div_def, Rat.mul_assoc,
    Rat.mul_comm (1+a)⁻¹, ← Rat.mul_assoc, ← Rat.div_def, Rat.div_lt_iff lightClosing]
  have cancel := Rat.mul_lt_mul_left far (a := a+b) (b := 1+a)
  grind

/-- The left origin sees the right launch at D. A message it then sends
toward the meeting point must still travel the distance a * D/(a+b).
The inequality compares arrival to the meeting time, with zero local
processing delay. -/
theorem homePlanBeforeMeeting (distance a b : Rat) (far : 0 < distance)
    (closing : 0 < a+b) :
    distance + a * (distance/(a+b)) < distance/(a+b) ↔ 2*a+b < 1 := by
  have meeting : (distance/(a+b))*(a+b) = distance :=
    Rat.div_mul_cancel (Rat.ne_of_gt closing)
  rw [Rat.lt_div_iff closing, Rat.add_mul, Rat.mul_assoc, meeting]
  have cancel := Rat.mul_lt_mul_left far (a := 2*a+b) (b := 1)
  grind

end Research
