-- trureturing-ref: 5946c2135a8058501e3e5253290a7f766ae1443c
import Target
import D5.S3.QuadraticForms.EvolutionAlgebras.EvolutionAutomorphismMaximum

open D5.S3.QuadraticForms.EvolutionAlgebras.EvolutionAutomorphismMaximum
open D5.S3.Combinatorics.Partitions.EvolutionAutomorphismWeight

private theorem maximumOrder (n : ℕ) (hn : 1 ≤ n) :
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
          KMVConjecture3.maximumWeight n) := by
  obtain ⟨bound, attainment⟩ := result n hn
  constructor
  · intro A ι _ _ _ _ hd μ b h
    exact bound A ι hd μ b h.1 h.2
  · obtain ⟨μ, hd, _, ⟨b, hb⟩, hp, hfinite, hcard⟩ := attainment
    exact ⟨μ, b, hd, ⟨hb, hp⟩, hfinite, hcard⟩

theorem wishpool_solution : wishpool_target_prop :=
  ⟨maximumOrder, maximum_weight_small, fun _ hn => maximum_weight_eq_factorial hn⟩
