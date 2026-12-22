module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Normed.Module.FiniteDimension
public import Mathlib.Analysis.Normed.Operator.LinearIsometry

/-!
# Isometry Groups of Complex Hereditarily Indecomposable Banach Spaces Act Nearly Trivially

Zero-custom-definition Palomar challenge specification depending exclusively on Lean 4 core and
Mathlib. The single theorem
`HereditarilyIndecomposableIsometries.isometryGroup_acts_nearly_trivially` proves Conjecture 8.1
of V. Ferenczi and C. Rosendal (*On isometry groups and maximal symmetry*, *Duke Math. J.* **162**
(2013), 1771–1831) and Problem 5.10 of F. Cabello Sánchez, V. Ferenczi, and B. Randrianantoanina
(*On Mazur rotations problem and its multidimensional versions*, *São Paulo J. Math. Sci.* **16**
(2022), 406–458):

For every infinite-dimensional complex Banach space `X` that is hereditarily indecomposable (no
closed subspace is the topological direct sum of two infinite-dimensional closed subspaces,
expressed via the closed-sum characterization `IsClosed (Y ⊔ Z)` for disjoint closed `Y, Z`), there
exist a finite-dimensional subspace `F` and a closed complementary subspace `H` (`IsCompl F H`)
such that every surjective `ℂ`-linear isometry `T : X ≃ₗᵢ[ℂ] X` preserves `F` and acts on `H` as
multiplication by a unimodular scalar `c : ℂ` (`‖c‖ = 1`, which in particular leaves `H`
invariant).

Scope boundary: this theorem covers surjective `ℂ`-linear isometries of complex hereditarily
indecomposable Banach spaces (without assuming separability, reflexivity, or absence of a Schauder
basis). Real hereditarily indecomposable spaces, the existence of hereditarily indecomposable
spaces (Gowers–Maurey 1993), and the non-maximality corollary (Ferenczi–Rosendal Proposition 7.5)
are outside the scope of this formal statement.
-/

@[expose] public section

open Module

namespace HereditarilyIndecomposableIsometries

/-- **Ferenczi–Rosendal Conjecture 8.1**: For every complex hereditarily indecomposable Banach
space `X`, there exist a finite-dimensional subspace `F` and a closed complementary subspace `H`
(`IsCompl F H`) such that every surjective `ℂ`-linear isometry `T : X ≃ₗᵢ[ℂ] X` leaves `F`
invariant and acts on `H` as multiplication by a unimodular scalar `c : ℂ` (`‖c‖ = 1`). -/
theorem isometryGroup_acts_nearly_trivially
    {X : Type*} [NormedAddCommGroup X] [NormedSpace ℂ X] [CompleteSpace X]
    (hinf : ¬ FiniteDimensional ℂ X)
    (hhi : ∀ Y Z : Submodule ℂ X,
      IsClosed (Y : Set X) → IsClosed (Z : Set X) →
      Disjoint Y Z → IsClosed ((Y ⊔ Z : Submodule ℂ X) : Set X) →
      FiniteDimensional ℂ Y ∨ FiniteDimensional ℂ Z) :
    ∃ F H : Submodule ℂ X,
      FiniteDimensional ℂ F ∧
      IsClosed (H : Set X) ∧
      IsCompl F H ∧
      ∀ T : X ≃ₗᵢ[ℂ] X,
        (∀ x ∈ F, T x ∈ F) ∧ ∃ c : ℂ, ‖c‖ = 1 ∧ ∀ x ∈ H, T x = c • x := by
  sorry

end HereditarilyIndecomposableIsometries
