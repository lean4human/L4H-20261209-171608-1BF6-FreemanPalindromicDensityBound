import Mathlib.Algebra.ContinuedFractions.Basic
import Mathlib.Data.Nat.Nth
import Mathlib.NumberTheory.Real.GoldenRatio

/-- The value of a finite regular continued fraction. -/
def FreemanPalindromicDensity.finiteCF : List ℕ → ℚ
  | [] => 0
  | a :: tail =>
      (⟨(a : ℚ), Stream'.Seq.ofList (tail.map fun b => ⟨1, (b : ℚ)⟩)⟩ :
        GenContFract ℚ).convs' tail.length

/-- A nonempty positive digit list with the source's scaled reversal identity. -/
def FreemanPalindromicDensity.IsFiniteMPalindrome (m : ℕ) (U : List ℕ) : Prop :=
  U ≠ [] ∧ (∀ a ∈ U, 0 < a) ∧
    FreemanPalindromicDensity.finiteCF U = (m : ℚ) * FreemanPalindromicDensity.finiteCF U.reverse

def FreemanPalindromicDensity.PrefixLength (m : ℕ) (A : ℕ → ℕ) (n : ℕ) : Prop :=
  0 < n ∧ FreemanPalindromicDensity.IsFiniteMPalindrome m (List.ofFn fun i : Fin n => A i)

def FreemanPalindromicDensity.IsMPalindromic (m : ℕ) (A : ℕ → ℕ) : Prop :=
  Set.Infinite {n : ℕ | FreemanPalindromicDensity.PrefixLength m A n}

/-- The upper limit of the ratios of consecutive lengths in the full enumeration. -/
noncomputable def FreemanPalindromicDensity.density (m : ℕ) (A : ℕ → ℕ) : ℝ :=
  let L := Nat.nth (FreemanPalindromicDensity.PrefixLength m A)
  Filter.limsup (fun k : ℕ => (L k : ℝ) / (L (k + 1) : ℝ)) Filter.atTop

def FreemanPalindromicDensity.EventuallyPeriodic (A : ℕ → ℕ) : Prop :=
  ∃ s p : ℕ, 0 < p ∧ ∀ t : ℕ, A (s + t + p) = A (s + t)

/-- Freeman's Conjecture 7.1, first sentence. -/
def wishpool_target_prop : Prop :=
  ∀ m : ℕ, 0 < m → ∀ A : ℕ → ℕ, (∀ n : ℕ, 0 < A n) →
    FreemanPalindromicDensity.IsMPalindromic m A →
    ¬ FreemanPalindromicDensity.EventuallyPeriodic A →
    FreemanPalindromicDensity.density m A ≤ 1 / Real.goldenRatio
