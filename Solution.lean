module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Normed.Module.FiniteDimension
public import Mathlib.Analysis.Normed.Operator.LinearIsometry
public import HereditarilyIndecomposableIsometriesImpl.HereditarilyIndecomposableIsometries.Main

/-!
# Solution Bridge for Isometry Groups of Complex Hereditarily Indecomposable Spaces

Bridges `HereditarilyIndecomposableIsometriesImpl.HereditarilyIndecomposableIsometries.Main` into
the zero-custom-definition challenge theorem
`HereditarilyIndecomposableIsometries.isometryGroup_acts_nearly_trivially`.
-/

@[expose] public section

open Module

namespace HereditarilyIndecomposableIsometries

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
        (∀ x ∈ F, T x ∈ F) ∧ ∃ c : ℂ, ‖c‖ = 1 ∧ ∀ x ∈ H, T x = c • x :=
  HereditarilyIndecomposableIsometriesImpl.HereditarilyIndecomposableIsometries.IsHereditarilyIndecomposable.isometryGroup_acts_nearly_trivially
    ⟨hinf, hhi⟩

end HereditarilyIndecomposableIsometries
