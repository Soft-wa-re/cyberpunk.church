import Research.Demand

namespace Research.ReturnLab

inductive Action where
  | stop | x | z
  deriving DecidableEq

abbrev Policy := Bool → Action

/-- The first bit is copied to an archive. Two readers receive copies
of a single optional second measurement, never two independent draws. -/
structure Log where
  first : Bool
  archive : Bool
  choice : Action
  localCopy : Option Bool
  remoteCopy : Option Bool
  deriving DecidableEq

def commitLog (a : Bool) (c : Action) (b : Option Bool) : Log := ⟨a,a,c,b,b⟩

def parity (bits : List Bool) := bits.foldl xor false

def eager (bits : List Bool) (policy : Policy) (a coin : Bool) : Log :=
  let sign := parity bits
  let c := policy a
  commitLog a c (match c with
    | .stop => none
    | .x => some (xor a sign)
    | .z => some coin)

/-- The two coins are independent fair tape positions. Only X forces
the suspended parity calculation. -/
def online (bits : List Bool) (policy : Policy) (a coin : Bool) : Log :=
  match policy a with
  | .stop => commitLog a .stop none
  | .x => commitLog a .x (some (xor a (parity bits)))
  | .z => commitLog a .z (some coin)

/-- For returning-pair. Pathwise equality for every supplied switch
string implies equality in distribution under any common tape law. -/
theorem sameLog (bits : List Bool) (policy : Policy) (a coin : Bool) :
    let out := online bits policy a coin
    out = eager bits policy a coin ∧ out.archive = a ∧
    out.first = a ∧ out.localCopy = out.remoteCopy := by
  unfold online eager
  cases policy a <;> simp [commitLog]

/-- Joint atom from the two unnormalized conditional amplitudes
(1, ±1)/2 after recording a. X has a further √2 denominator. -/
def born (phase a : Bool) (c : Action) (b : Option Bool) : Rat :=
  let v : Rat := if xor a phase then -1 else 1
  match c, b with
  | .stop, none => (1 + v*v)/4
  | .x, some r => (1 + (if r then -v else v))^2/8
  | .z, some r => (if r then v*v else 1)/4
  | _, _ => 0

def atom (phase a : Bool) (c : Action) (b : Option Bool) : Rat :=
  let mass := fun coin =>
    if (online [phase] (fun _ => c) a coin).localCopy = b then (1/4 : Rat) else 0
  mass false + mass true

/-- For returning-pair. Any precomputed prefix can be resumed from its
one-bit parity and an immutable suffix. -/
theorem resume (pre rest : List Bool) :
    parity (pre ++ rest) = rest.foldl xor (parity pre) := by
  simp [parity, List.foldl_append]

/-- For returning-pair. The action may be selected independently at
each first record. No joint values for both bases are measured. -/
theorem bornAtoms (phase a : Bool) (c : Action) (b : Option Bool) :
    born phase a c b = atom phase a c b := by
  cases phase <;> cases a <;> cases c <;> rcases b with _ | (_ | _) <;> decide +kernel

/-- For returning-pair. For even parity and X only on a lit first
record, the independent coin loses a quarter on the two-lit event. -/
theorem wrongCoin :
    born false true .x (some true) - atom false true .z (some true) = 1/4 := by
  decide +kernel

/-- Number of reads left until the choice. With d serial read slots
afterwards, the smallest feasible prefetch reads n-d bits. -/
def reads (n k : Nat) (c : Action) :=
  k + if c = .x then n-k else 0

/-- For returning-pair. A fixed prefix k is read before the choice.
An X request needs the entire remaining suffix exactly once. -/
theorem deadline (n k d : Nat) (valid : k ≤ n) :
    (reads n k .x ≤ k+d ↔ n-d ≤ k) ∧ reads n k .x = n ∧
    reads n k .z = k ∧ reads n k .stop = k := by
  simp [reads]
  omega

/-- For returning-pair. Across a batch, only non-X trials avoid the
suffix. Extra costs include retention and resumption in read units. -/
theorem saving (n k common overhead hits misses : Nat) (valid : k ≤ n) :
    common + hits*n + misses*k + overhead < common + (hits+misses)*n ↔
      overhead < misses*(n-k) := by
  rw [Nat.add_mul, Nat.mul_sub]
  have := Nat.mul_le_mul_left misses valid
  omega

end Research.ReturnLab
