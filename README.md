# Isometry Groups of Complex Hereditarily Indecomposable Banach Spaces Act Nearly Trivially

Standalone MIT-licensed Lean 4.35.0 formalization over Mathlib proving **Conjecture 8.1** of V. Ferenczi and C. Rosendal (*On isometry groups and maximal symmetry*, *Duke Math. J.* **162** (2013), 1771–1831, `doi:10.1215/00127094-2322898`, `arXiv:1106.5020`) and **Problem 5.10** of F. Cabello Sánchez, V. Ferenczi, and B. Randrianantoanina (*On Mazur rotations problem and its multidimensional versions*, *São Paulo J. Math. Sci.* **16** (2022), 406–458, `doi:10.1007/s40863-021-00234-3`, `arXiv:2012.08344`).

## Formal Statement

The single compared declaration in [`Challenge.lean`](Challenge.lean) contains **zero custom definitions** and depends exclusively on Lean 4 core and Mathlib:

```lean
theorem HereditarilyIndecomposableIsometries.isometryGroup_acts_nearly_trivially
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
        (∀ x ∈ F, T x ∈ F) ∧ ∃ c : ℂ, ‖c‖ = 1 ∧ ∀ x ∈ H, T x = c • x
```

In a complex Banach space `X`, two disjoint closed subspaces `Y, Z` have closed algebraic sum `Y ⊔ Z` if and only if `Y ⊔ Z` is their topological direct sum. The conclusion yields an isometry-invariant topological direct sum decomposition $X = F \oplus H$ with $\dim_{\mathbb{C}} F < \infty$ and $H$ closed such that every surjective $\mathbb{C}$-linear isometry $T : X \simeq_{\ell i} X$ preserves $F$ and acts on $H$ as multiplication by a unimodular scalar $c \in \mathbb{C}$, $\|c\| = 1$ (which automatically implies $T(H) \subseteq H$). Separability, reflexivity, and absence of a Schauder basis are not assumed; since hereditary indecomposability is an isomorphic invariant, the result holds for every equivalent norm on $X$.

## Literature Context and Scope Boundary

- **Previous partial results**: Ferenczi and Rosendal (*Duke Math. J.* **162**, 2013) proved the theorem for complex HI spaces that are separable, reflexive, and have no Schauder basis (Theorem 1.8 / Corollary 6.8), proved that each *single* isometry acts nearly trivially (Theorem 6.6, strengthening Räbiger–Ricker 1996, `doi:10.1007/bf01323983`), and proved a dichotomy for finite-rank perturbations when a basis is allowed (Theorem 6.9), while noting in §8.1 that the global behavior of $\operatorname{Isom}(X)$ remained open in general (including for non-reflexive HI spaces such as the Argyros–Haydon space, *Acta Math.* **206**, 2011, `doi:10.1007/s11511-011-0058-y`).
- **Out of scope**: This formal statement covers surjective $\mathbb{C}$-linear isometries of complex HI Banach spaces. Real HI spaces, the existence of HI spaces (Gowers–Maurey, *J. Amer. Math. Soc.* **6**, 1993, `doi:10.1090/s0894-0347-1993-1201238-0`), and the non-maximality corollary (Ferenczi–Rosendal Proposition 7.5) are outside the scope of this formal statement.

## Verification

- **Toolchain**: Lean `v4.35.0`, Mathlib `v4.35.0` ([`lean-toolchain`](lean-toolchain), [`lake-manifest.json`](lake-manifest.json)).
- **Comparator target**: [`comparator.json`](comparator.json) compares `HereditarilyIndecomposableIsometries.isometryGroup_acts_nearly_trivially` between [`Challenge.lean`](Challenge.lean) and [`Solution.lean`](Solution.lean) with permitted axioms `propext`, `Quot.sound`, and `Classical.choice`, zero custom definitions in `Challenge.lean`, zero `sorry` outside `Challenge.lean`, zero `native_decide`, and zero `_private` constants in `Challenge.lean`.
- **Build**: `lake build Challenge Solution` and `lake comparator --config comparator.json`.

## Repository Layout

| Path | Role |
| --- | --- |
| [`Challenge.lean`](Challenge.lean) | Zero-custom-definition Mathlib-only specification (`sorry` placeholder for Comparator) |
| [`Solution.lean`](Solution.lean) | Sorry-free proof of `HereditarilyIndecomposableIsometries.isometryGroup_acts_nearly_trivially` |
| [`HereditarilyIndecomposableIsometriesImpl/HereditarilyIndecomposableIsometries/`](HereditarilyIndecomposableIsometriesImpl/HereditarilyIndecomposableIsometries/) | 17 internal modules adapted from `tomato414941/truth-mines` commit `a7b7466efdf99f139d21776f9594fc64805870d0` |
| [`HereditarilyIndecomposableIsometriesImpl/MazurRotationFiniteRankIsometry/`](HereditarilyIndecomposableIsometriesImpl/MazurRotationFiniteRankIsometry/) | 2 shared helper modules (`AdjointPairs.lean`, `InvariantForm.lean`) from the same commit |
| [`comparator.json`](comparator.json) | Palomar Comparator configuration |
| [`formalization.yaml`](formalization.yaml) | Palomar Registry v0.4 metadata, provenance, and AI-automation disclosure |
| [`.github/workflows/palomar-preflight.yml`](.github/workflows/palomar-preflight.yml) | Pinned Palomar mechanical preflight workflow |

## Provenance and Attribution

- **Upstream formalization**: Adapted from `TruthMines/HereditarilyIndecomposableIsometries` in `tomato414941/truth-mines` at commit `a7b7466efdf99f139d21776f9594fc64805870d0` (2026-12-22), sponsored and maintained by Toru Tanaka (`ORCID: 0009-0000-1892-9641`).
- **AI automation & review status**: AI agent workflows under human sponsorship contributed across formalization, proof engineering, and standalone packaging (detailed in [`formalization.yaml`](formalization.yaml)); no independent human mathematical peer review has been performed (`review.status: unreviewed`).
- **License**: MIT ([`LICENSE`](LICENSE)).
