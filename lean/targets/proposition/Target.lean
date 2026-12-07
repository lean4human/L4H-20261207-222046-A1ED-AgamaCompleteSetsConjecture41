import Mathlib

/-- The number of complete subsets of the inclusive integer interval [1,N].
A subset is complete when its sum divides its product in ℤ. -/
def agamaCompleteSetCount (N : ℕ) : ℕ :=
  ((Finset.Icc (1 : ℤ) (N : ℤ)).powerset.filter
    (fun A => A.sum (fun a => a) ∣ A.prod (fun a => a))).card

/-- Agama's Conjecture 4.1 in Complete Sets. -/
def wishpool_target_prop : Prop :=
  Asymptotics.IsBigO Filter.atTop
    (fun N : ℕ => (agamaCompleteSetCount N : ℝ))
    (fun N : ℕ => (N : ℝ) * Real.log N * Real.log (Real.log N))
