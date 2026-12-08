import Mathlib.Basic.Complex.Basic
import Mathlib.Combinatorics.Enumerative.Bell
import Mathlib.Data.Finset.Lattice.Fold
import Mathlib.Data.Nat.Factorial.BigOperators
import Mathlib.LinearAlgebra.FiniteDimensional.Basic

open scoped BigOperators

/-- Every multiplication-preserving complex linear equivalence. -/
def KMVConjecture3.Aut {A : Type} [AddCommGroup A] [Module ℂ A]
    (μ : A →ₗ[ℂ] A →ₗ[ℂ] A) : Type :=
  {f : A ≃ₗ[ℂ] A // ∀ x y, f (μ x y) = μ (f x) (f y)}

/-- The natural-basis law and the condition that all pair products span the space. -/
def KMVConjecture3.IsPerfectAt {A ι : Type} [AddCommGroup A] [Module ℂ A]
    (μ : A →ₗ[ℂ] A →ₗ[ℂ] A) (b : Module.Basis ι ℂ A) : Prop :=
  (∀ i j, i ≠ j → μ (b i) (b j) = 0) ∧
    Submodule.span ℂ {z | ∃ x y, μ x y = z} = ⊤

/-- The weight of a positive integer partition, including the factorial for parts of size one. -/
def KMVConjecture3.partitionWeight {n : ℕ} (p : Nat.Partition n) : ℕ :=
  ∏ l ∈ p.parts.toFinset, (l * (2 ^ l - 1)) ^ p.parts.count l * (p.parts.count l).factorial

/-- The largest weight among the partitions of n. -/
noncomputable def KMVConjecture3.maximumWeight (n : ℕ) : ℕ :=
  (Finset.univ : Finset (Nat.Partition n)).sup KMVConjecture3.partitionWeight

/-- Kaygorodov–Martín González–Viruel, arXiv:2610.22248v1, §2.3, Conjecture 3. -/
def wishpool_target_prop : Prop :=
  (∀ n : ℕ, 1 ≤ n →
    (∀ (A ι : Type) [AddCommGroup A] [Module ℂ A] [FiniteDimensional ℂ A] [Fintype ι],
      Module.finrank ℂ A = n →
      ∀ (μ : A →ₗ[ℂ] A →ₗ[ℂ] A) (b : Module.Basis ι ℂ A),
        KMVConjecture3.IsPerfectAt μ b →
        Finite (KMVConjecture3.Aut μ) ∧ Nat.card (KMVConjecture3.Aut μ) ≤
          KMVConjecture3.maximumWeight n) ∧
    (∃ (μ : (Fin n → ℂ) →ₗ[ℂ] (Fin n → ℂ) →ₗ[ℂ] (Fin n → ℂ))
       (b : Module.Basis (Fin n) ℂ (Fin n → ℂ)),
      Module.finrank ℂ (Fin n → ℂ) = n ∧ KMVConjecture3.IsPerfectAt μ b ∧
        Finite (KMVConjecture3.Aut μ) ∧ Nat.card (KMVConjecture3.Aut μ) =
          KMVConjecture3.maximumWeight n)) ∧
  (KMVConjecture3.maximumWeight 1 = 1 ∧ KMVConjecture3.maximumWeight 2 = 6 ∧
    KMVConjecture3.maximumWeight 3 = 21 ∧ KMVConjecture3.maximumWeight 4 = 72 ∧
    KMVConjecture3.maximumWeight 5 = 155 ∧ KMVConjecture3.maximumWeight 6 = 1296) ∧
  (∀ n : ℕ, 7 ≤ n → KMVConjecture3.maximumWeight n = n.factorial)
