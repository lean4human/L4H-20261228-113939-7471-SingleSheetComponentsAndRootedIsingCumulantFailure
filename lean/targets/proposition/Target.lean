import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Data.Fintype.Perm
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Powerset

open scoped Classical
open Filter Topology

abbrev LiftWiring (e m : ℕ) := Fin e → Equiv.Perm (Fin m)

def connectedBase {n e : ℕ} (u v : Fin e → Fin n) : Prop :=
  0 < n ∧ ∀ f : Fin n → Bool, (∀ a, f (u a) = f (v a)) → ∀ x y, f x = f y

def hasSingleSheet {n e m : ℕ} (u v : Fin e → Fin n) (w : LiftWiring e m) : Prop :=
  ∃ s : Fin n → Fin m, ∀ a, w a (s (u a)) = s (v a)

noncomputable def isingSpin (b : Bool) : ℝ := if b then 1 else -1

noncomputable def baseMass {n e : ℕ} (u v : Fin e → Fin n) (J : Fin e → ℝ)
    (s : Fin n → Bool) : ℝ :=
  Real.exp (∑ a, J a * isingSpin (s (u a)) * isingSpin (s (v a)))

noncomputable def liftMass {n e m : ℕ} (u v : Fin e → Fin n) (J : Fin e → ℝ)
    (w : LiftWiring e m) (s : Fin n × Fin m → Bool) : ℝ :=
  Real.exp (∑ a, ∑ t : Fin m,
    J a * isingSpin (s (u a, t)) * isingSpin (s (v a, w a t)))

def indexPartition {d : ℕ} (p : Finset (Finset (Fin d))) : Prop :=
  (∀ b ∈ p, b.Nonempty) ∧ ∀ i : Fin d, ∃! b, b ∈ p ∧ i ∈ b

noncomputable def jointCum {S : Type} [Fintype S] {d : ℕ}
    (mass : S → ℝ) (X : Fin d → S → ℝ) : ℝ :=
  ∑ p ∈ Finset.univ.filter (indexPartition (d := d)),
    (-1 : ℝ) ^ (p.card - 1) * (Nat.factorial (p.card - 1) : ℝ) *
      ∏ b ∈ p, (∑ s, mass s * ∏ i ∈ b, X i s) / (∑ s, mass s)

def strictAtAllRoots {n e m : ℕ} (u v : Fin e → Fin n) (w : LiftWiring e m) : Prop :=
  ∀ J : Fin e → ℝ, (∀ a, 0 < J a) →
  ∀ (k : ℕ) (b : Fin (2 * k + 2) → Fin n) (t : Fin m),
    (-1 : ℝ) ^ k * jointCum (baseMass u v J) (fun i s => isingSpin (s (b i))) <
    (-1 : ℝ) ^ k * jointCum (liftMass u v J w) (fun i s =>
      if i.val = 0 then isingSpin (s (b i, t))
      else ∑ j : Fin m, isingSpin (s (b i, j)))

noncomputable def failureRatio {n e : ℕ} (u v : Fin e → Fin n) (m : ℕ) : ℝ :=
  ((Finset.univ.filter (fun w : LiftWiring e m => ¬ strictAtAllRoots u v w)).card : ℝ) /
  ((Finset.univ.filter (fun w : LiftWiring e m => hasSingleSheet u v w)).card : ℝ)

def wishpool_target_prop : Prop :=
  ∀ (n e : ℕ) (u v : Fin e → Fin n),
    connectedBase u v → (∀ a, u a ≠ v a) → n + 1 ≤ e →
    Tendsto (failureRatio u v) atTop (𝓝 1)
