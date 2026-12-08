import Mathlib

/-!
The substitution and palindrome factorization definitions are adapted from
TrureTuring (Apache-2.0), revision 28ebd83de70cc263bb273b1f5140cffafc25301c.
-/

/-- The Fibonacci substitution, with `true` for a and `false` for b. -/
def FibonacciFactorPalindromicLength.subst : Bool → List Bool
  | true => [true, false]
  | false => [true]

/-- Iterating the substitution from a produces nested prefixes of the Fibonacci word. -/
def FibonacciFactorPalindromicLength.prefix : ℕ → List Bool
  | 0 => [true]
  | k + 1 => (FibonacciFactorPalindromicLength.prefix k).flatMap
      FibonacciFactorPalindromicLength.subst

/-- A length-n factor occurs contiguously in some sufficiently long substitution iterate. -/
def FibonacciFactorPalindromicLength.isFactor (n : ℕ) (w : List Bool) : Prop :=
  w.length = n ∧ ∃ k : ℕ, List.IsInfix w (FibonacciFactorPalindromicLength.prefix k)

/-- Exactly k nonempty palindromes concatenate to w. -/
def FibonacciFactorPalindromicLength.hasDecomposition (w : List Bool) (k : ℕ) : Prop :=
  ∃ ps : List (List Bool), ps.flatten = w ∧ ps.length = k ∧
    ∀ p ∈ ps, p ≠ [] ∧ List.Palindrome p

private theorem fibonacciFactor_singletons (w : List Bool) :
    FibonacciFactorPalindromicLength.hasDecomposition w w.length := by
  refine ⟨w.map (fun a => [a]), ?_, by simp, ?_⟩
  · induction w with
    | nil => rfl
    | cons a w ih => simpa using congrArg (List.cons a) ih
  · intro p hp
    obtain ⟨a, _, rfl⟩ := List.mem_map.mp hp
    exact ⟨by simp, List.Palindrome.singleton a⟩

/-- The least number of pieces in a palindromic decomposition. -/
noncomputable def FibonacciFactorPalindromicLength.pl (w : List Bool) : ℕ := by
  classical
  exact Nat.find ⟨w.length, fibonacciFactor_singletons w⟩

open FibonacciFactorPalindromicLength in
/-- The largest palindromic length of a factor of length exactly n.
The set of costs is nonempty and bounded by n. -/
noncomputable def FibonacciFactorPalindromicLength.maxPL (n : ℕ) : ℕ :=
  sSup {k : ℕ | ∃ w : List Bool, isFactor n w ∧ pl w = k}

open FibonacciFactorPalindromicLength in
/-- Ambrož–Kadlec–Masáková–Pelantová's conjectured logarithmic limsup.
Indexing by n + 2 starts at the first length with positive logarithm. -/
def wishpool_target_prop : Prop :=
  Filter.limsup
    (fun n : ℕ => (((maxPL (n + 2) : ℝ) / Real.log (n + 2 : ℝ)) : EReal))
    Filter.atTop =
    ((2 / (3 * Real.log Real.goldenRatio) : ℝ) : EReal)
