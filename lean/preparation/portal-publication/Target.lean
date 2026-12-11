import Mathlib

private def chooseOutcome (friendly : Bool) (left right : Nat × Nat) : Nat × Nat :=
  if left.1 < right.1 then right
  else if right.1 < left.1 then left
  else if friendly then (left.1, max left.2 right.2)
  else (left.1, min left.2 right.2)

private def lookupOutcome : List (Nat × Nat) → Nat → Nat × Nat
  | [], _ => (0, 0)
  | value :: _, 0 => value
  | _ :: rest, heap + 1 => lookupOutcome rest heap

private def outcomeTable (steps : List Nat) (friendly : Bool) : Nat → List (Nat × Nat)
  | 0 => []
  | heap + 1 =>
    let previous := outcomeTable steps friendly heap
    let legal := steps.filter fun step => decide (0 < step ∧ step ≤ heap)
    let candidates := legal.map fun step =>
      let continuation := lookupOutcome previous (heap - step)
      (step + continuation.2, continuation.1)
    previous ++ [candidates.foldl (chooseOutcome friendly) (0, 0)]

private def symmetricOutcome (steps : List Nat) (friendly : Bool) (heap : Nat) : Nat × Nat :=
  lookupOutcome (outcomeTable steps friendly (heap + 1)) heap

private noncomputable def subtractionPrefix (rules : Set Nat) (cap : Nat) : List Nat := by
  classical
  exact (List.range (cap + 1)).filter fun step => decide (0 < step ∧ step ∈ rules)

private def zeroDiscrepancy (steps : List Nat) (heap : Nat) : Prop :=
  symmetricOutcome steps true heap = symmetricOutcome steps false heap

def wishpool_target_prop : Prop :=
  ∃ cutoff : Nat → Nat, Computable cutoff ∧ (∀ m : Nat, m ≤ cutoff m) ∧
    ∀ rules : Set Nat, rules.Nonempty → (∀ step ∈ rules, 0 < step) →
      ((∀ heap : Nat, zeroDiscrepancy (subtractionPrefix rules heap) heap) ↔
        (∀ cap : Nat,
          let steps := subtractionPrefix rules cap
          ∀ heap ≤ min cap (cutoff (steps.foldl max 0)), zeroDiscrepancy steps heap))
