import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Data.Fintype.Pi

open scoped Classical

abbrev FerroSite (d N : ℕ) := Fin d → Fin (2 * N + 1)

abbrev FerroState (d N l : ℕ) := FerroSite d N → Fin (l + 1)

def ferroBondLaw {d : ℕ} (A : Finset (Fin d → ℤ)) (J : (Fin d → ℤ) → ℝ) : Prop :=
  J 0 = 0 ∧ (∀ v, 0 ≤ J v ∧ J (-v) = J v ∧ (v ∈ A ↔ 0 < J v)) ∧
    ∀ w : Fin d → ℤ, ∃ c : (Fin d → ℤ) → ℤ, ∀ i, (∑ v ∈ A, c v * v i) = w i

noncomputable def ferroStiff {d : ℕ} (l : ℕ) (A : Finset (Fin d → ℤ))
    (J : (Fin d → ℤ) → ℝ) : Matrix (Fin d) (Fin d) ℝ :=
  Matrix.of fun i j => (l : ℝ) / 4 * ∑ v ∈ A, J v * (v i : ℝ) * (v j : ℝ)

noncomputable def ferroZ {l : ℕ} (a : Fin (l + 1)) : ℝ :=
  (a.val : ℝ) - (l : ℝ) / 2

noncomputable def ferroRaise {l : ℕ} (a b : Fin (l + 1)) : ℝ :=
  if a.val = b.val + 1 then
    Real.sqrt (((l : ℝ) - b.val) * ((b.val : ℝ) + 1))
  else 0

noncomputable def ferroPair {d N l : ℕ} (x y : FerroSite d N)
    (a b : FerroState d N l) : ℝ :=
  (if a = b then ferroZ (b x) * ferroZ (b y) else 0) +
  (if ∀ z, z ≠ x → z ≠ y → a z = b z then
    (ferroRaise (a x) (b x) * ferroRaise (b y) (a y) +
     ferroRaise (b x) (a x) * ferroRaise (a y) (b y)) / 2
   else 0)

noncomputable def ferroGenerator {d : ℕ} (N l : ℕ) (J : (Fin d → ℤ) → ℝ)
    (h : ℝ) : Matrix (FerroState d N l) (FerroState d N l) ℝ :=
  Matrix.of fun a b =>
    (if a = b then h * ∑ x, ferroZ (b x) else 0) +
    (∑ x : FerroSite d N, ∑ y : FerroSite d N,
      J (fun i => ((y i).val : ℤ) - ((x i).val : ℤ)) * ferroPair x y a b) / 2

noncomputable def ferroPressure {d : ℕ} (l : ℕ) (J : (Fin d → ℤ) → ℝ)
    (β h : ℝ) (N : ℕ) : ℝ :=
  Real.log (∑' n : ℕ, β ^ n / (Nat.factorial n : ℝ) *
    ∑ a : FerroState d N l, (ferroGenerator N l J h ^ n) a a) /
      (β * ((2 : ℝ) * N + 1) ^ d)

noncomputable def ferroLeading {d : ℕ} (l : ℕ) (A : Finset (Fin d → ℤ))
    (J : (Fin d → ℤ) → ℝ) (β h : ℝ) : ℝ :=
  β ^ (1 - (d : ℝ) / 2) /
    ((4 * Real.pi) ^ ((d : ℝ) / 2) * Real.sqrt (ferroStiff l A J).det) *
    ∑' n : ℕ, Real.exp (-β * h) ^ (n + 1) / ((n : ℝ) + 1) ^ (((d : ℝ) - 2) / 2)

def wishpool_target_prop : Prop :=
  ∀ (d l : ℕ), 3 ≤ d → 0 < l →
    ∀ (A : Finset (Fin d → ℤ)) (J : (Fin d → ℤ) → ℝ), ferroBondLaw A J →
    ∀ ε : ℝ, 0 < ε → ∃ B : ℝ, 0 < B ∧
    ∀ β : ℝ, B ≤ β → ∃ p m : ℝ → ℝ,
      (∀ h : ℝ, 0 < h →
        Filter.Tendsto (ferroPressure l J β h) Filter.atTop (nhds (p h)) ∧
        HasDerivAt p (m h) h) ∧
      ∀ h : ℝ, 0 < h → ∃ χ : ℝ, HasDerivAt m χ h ∧
        |χ - ferroLeading l A J β h| ≤ ε * ferroLeading l A J β h
