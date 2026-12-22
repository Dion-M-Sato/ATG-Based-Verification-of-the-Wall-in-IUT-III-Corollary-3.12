import Iut.WallEquiv.VcI
import Iut.Concrete.LocalEstimate
import Iut.Implication.Theorem110

/-!
# Finite-place reduction of the LANA hull volume

The proofs specialize existing LANA declarations at the pinned revision.
The three proof statements passed compilation and the transitive axiom audit
with the pinned LANA toolchain. See `checkpoints/S01_LEAN_AUDIT.md`.
-/

namespace Iut.WallEquiv

open Wall LocalTheory

noncomputable section

universe u

/-- The single-factor weighted radius contribution at a rational prime. -/
def primeRadiusContribution (D : InitialThetaData.{u}) (p : Nat.Primes) : ℝ :=
  ∑ v : LocalTheory.Fiber D.Fmod (.finite p),
    LocalTheory.weight D.Fmod (.finite p) v *
      (LocalConstruct.logShellRadius
        (LocalTheory.sectPlace D.placeSect v) p * Real.log p)

/-- Eliminate the sum over tuples of places by applying the existing
normalized weighted-sum identity to the finite hull formula. -/
theorem hullPacket_finite_weighted_radius
    (D : InitialThetaData.{u}) (i : Fin (nC D)) (p : Nat.Primes) :
    hullPacket D i (.finite p) =
      (Fintype.card (InitialThetaData.Lab (nC D) i) : ℝ) *
        primeRadiusContribution D p := by
  classical
  rw [hullPacket_finite]
  simpa only [primeRadiusContribution, LocalTheory.tupleWeight,
    LocalTheory.tuple_finite, LocalConstruct.finPart_finite,
    LocalTheory.sectPlace] using
    (Iut.sum_prod_tuple_mul_sum (ι := InitialThetaData.Lab (nC D) i)
      (LocalTheory.weight D.Fmod (.finite p))
      (LocalTheory.weight_sum_one D.Fmod (.finite p))
      (fun v => LocalConstruct.logShellRadius
        (LocalTheory.sectPlace D.placeSect v) p * Real.log p))

/-- The capsule average at a single finite prime. -/
theorem hullPacket_finite_average
    (D : InitialThetaData.{u}) (p : Nat.Primes) :
    (∑ i : Fin (nC D), hullPacket D i (.finite p)) / (nC D : ℝ) =
      ((D.ℓ : ℝ) + 5) / 4 * primeRadiusContribution D p := by
  classical
  have hcard (i : Fin (nC D)) :
      Fintype.card (InitialThetaData.Lab (nC D) i) = i.val + 2 :=
    LocalTheory.card_labelType (nC D) i
  have hsum :
      (∑ i : Fin (nC D), hullPacket D i (.finite p)) =
        primeRadiusContribution D p *
          ((nC D : ℝ) * ((nC D : ℝ) + 3) / 2) := by
    calc
      _ = ∑ i : Fin (nC D),
          (primeRadiusContribution D p * ((i : ℝ) + 2) +
            0 * ((i : ℝ) + 1) ^ 2 + 0) := by
        refine Finset.sum_congr rfl fun i _ => ?_
        rw [hullPacket_finite_weighted_radius, hcard]
        push_cast
        ring
      _ = _ := by
        simpa using
          (Iut.sum_affine_quadratic (nC D) (primeRadiusContribution D p) 0 0)
  have hn : (nC D : ℝ) ≠ 0 := by
    exact_mod_cast (Wall.nC_pos D).ne'
  have hellOdd : Odd D.ℓ :=
    D.prime.ℓ_prime.odd_of_ne_two (by have := D.prime.five_le; omega)
  have hell : 2 * nC D + 1 = D.ℓ := by
    obtain ⟨k, hk⟩ := hellOdd
    unfold nC
    omega
  have hellReal : 2 * (nC D : ℝ) + 1 = (D.ℓ : ℝ) := by
    exact_mod_cast hell
  have hcoef : ((nC D : ℝ) + 3) / 2 = ((D.ℓ : ℝ) + 5) / 4 := by
    linarith
  rw [hsum]
  calc
    _ = primeRadiusContribution D p * (((nC D : ℝ) + 3) / 2) := by
      field_simp [hn]
    _ = _ := by rw [hcoef]; ring

/-- Sum the reduced finite-place contribution over any finite set of primes.
Choose a set containing every finite packet support to obtain the finite
part of the global hull log-volume. -/
theorem hullPacket_finite_average_on
    (D : InitialThetaData.{u}) (P : Finset Nat.Primes) :
    (∑ i : Fin (nC D), ∑ p ∈ P, hullPacket D i (.finite p)) / (nC D : ℝ) =
      ((D.ℓ : ℝ) + 5) / 4 * ∑ p ∈ P, primeRadiusContribution D p := by
  classical
  rw [Finset.sum_comm, Finset.sum_div]
  simp_rw [hullPacket_finite_average]
  rw [Finset.mul_sum]

end

end Iut.WallEquiv
