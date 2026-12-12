import Mathlib

def wishpool_target_prop : Prop :=
  let theta : List ℕ → List ℕ := fun p =>
    let permutationStep : ℕ → ℕ := fun a => p.getD (a - 1) 0
    let cycleEntries : ℕ → List ℕ := fun m =>
      let successors := (List.range (p.length - 1)).map (fun i =>
        Nat.rec (motive := fun _ => ℕ) m (fun _ a => permutationStep a) (i + 1))
      m :: successors.takeWhile (fun a => decide (a ≠ m))
    let maxima := (List.range' 1 p.length).filter (fun m =>
      (cycleEntries m).all (fun a => decide (a ≤ m)))
    maxima.flatMap cycleEntries
  let pattern213 : ℕ → ℕ → ℕ → Prop := fun a b c => b < a ∧ a < c
  let pattern132 : ℕ → ℕ → ℕ → Prop := fun a b c => a < c ∧ c < b
  let fixedAvoiderCount : (ℕ → ℕ → ℕ → Prop) → ℕ → ℕ → ℕ := fun containsTriple k n =>
    ({p : List ℕ | p.Perm (List.range' 1 n) ∧
      (¬ ∃ i j l : ℕ, i < j ∧ j < l ∧ l < n ∧
        containsTriple (p.getD i 0) (p.getD j 0) (p.getD l 0)) ∧
      Nat.rec (motive := fun _ => List ℕ) p (fun _ q => theta q) k = p} : Set (List ℕ)).ncard
  let eventuallyConstant : (ℕ → ℕ → ℕ → Prop) → ℕ → Prop := fun containsTriple k =>
    ∃ threshold stabilizedCount : ℕ, ∀ n : ℕ, threshold ≤ n →
      fixedAvoiderCount containsTriple k n = stabilizedCount
  let values213 : List ℕ := [2, 4, 7, 9, 2, 9, 8, 9, 8, 7, 2, 16, 2, 10]
  let values132 : List ℕ := [2, 3, 6, 7, 2, 7, 8, 7, 7, 5, 2, 13, 2, 9]
  (∀ k : ℕ, 1 ≤ k → eventuallyConstant pattern213 k ∧ eventuallyConstant pattern132 k) ∧
  (∀ k n : ℕ, 1 ≤ k → k ≤ 14 → 8 ≤ n →
    fixedAvoiderCount pattern213 k n = values213.getD (k - 1) 0 ∧
    fixedAvoiderCount pattern132 k n = values132.getD (k - 1) 0)
