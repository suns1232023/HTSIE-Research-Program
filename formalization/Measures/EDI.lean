/-
  Measures/EDI.lean
  =================

  Effective Dimensionality Index (EDI)
  General Formalization and Properties

  This module complements:
    HTSIE/Dimension/EDI.lean

  It does not replace the existing finite-state EDI.

  Research scope:
    1. Log-cardinality EDI
    2. Monotonicity under set inclusion
    3. Strict monotonicity for finite nonempty sets
    4. Abstract spectral dimension flow
    5. General EDI measures
    6. Conditional EDI reduction under constraints

  Evidence status:
    [FORMAL_PENDING_CI] Executable declarations
    [FORMAL_OPEN] Spectral dimension construction
    [CONJECTURE] Physical dimensional flow claims

  No sorry or additional axioms are introduced.
-/

import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Data.Set.Basic
import Mathlib.Data.Finset.Basic
import Mathlib.Data.Finset.Card
import Mathlib.Tactic

import HTSIE.Basic
import HTSIE.Constraint

namespace HTSIE.Measures

open Real Set

/-!
## Section 1: Log-Cardinality EDI

For finite accessible-state sets:

  EDI(A) = log(|A|)

The logarithm is the natural logarithm.

This definition is distinct from the physical
spectral dimension.
-/

/--
  Log-cardinality EDI.

  [FORMAL_DEF]
-/
noncomputable def EDI_logcard
    (A : Finset ℕ) : ℝ :=
  Real.log (A.card : ℝ)

/--
  EDI_logcard is monotone under set inclusion.

  If A₂ is a subset of A₁, then:

    EDI(A₂) ≤ EDI(A₁)

  [FORMAL_PENDING_CI]
-/
theorem EDI_logcard_monotone
    (A₁ A₂ : Finset ℕ)
    (hsub : A₂ ⊆ A₁) :
    EDI_logcard A₂ ≤ EDI_logcard A₁ := by

  unfold EDI_logcard

  have hcard : A₂.card ≤ A₁.card :=
    Finset.card_le_card hsub

  by_cases hzero : A₂.card = 0

  · simp only [hzero, Nat.cast_zero, Real.log_zero]

    by_cases hA₁ : A₁.card = 0

    · simp [hA₁]

    · have hpos : 0 < A₁.card :=
        Nat.pos_of_ne_zero hA₁

      have hreal : (1 : ℝ) ≤ A₁.card := by
        exact_mod_cast hpos

      exact Real.log_nonneg hreal

  · have hpos : 0 < A₂.card :=
      Nat.pos_of_ne_zero hzero

    have hreal : (0 : ℝ) < A₂.card := by
      exact_mod_cast hpos

    have hcard_real :
        (A₂.card : ℝ) ≤ (A₁.card : ℝ) := by
      exact_mod_cast hcard

    exact Real.log_le_log hreal hcard_real

/--
  Strict monotonicity for finite nonempty sets.

  If A₂ is a proper subset of A₁ and A₂ is nonempty,
  then EDI(A₂) < EDI(A₁).

  [FORMAL_PENDING_CI]
-/
theorem EDI_logcard_strict_monotone
    (A₁ A₂ : Finset ℕ)
    (hsub : A₂ ⊊ A₁)
    (hA₂ : A₂.Nonempty) :
    EDI_logcard A₂ < EDI_logcard A₁ := by

  unfold EDI_logcard

  have hpos : (0 : ℝ) < A₂.card := by
    exact_mod_cast hA₂.card_pos

  have hcard : A₂.card < A₁.card :=
    Finset.card_lt_card hsub

  have hcard_real :
      (A₂.card : ℝ) < (A₁.card : ℝ) := by
    exact_mod_cast hcard

  exact Real.log_lt_log hpos hcard_real

/-!
## Section 2: Hausdorff Dimension

Hausdorff dimension is monotone under inclusion:

  A₂ ⊆ A₁ implies dim_H(A₂) ≤ dim_H(A₁).

However, proper inclusion does not generally
imply strict inequality.

The finite-set log-cardinality EDI and
Hausdorff dimension are different measures.
-/

/-
  FORMAL_OPEN:

  A complete formalization of the relationship
  between Hausdorff dimension and HTSIE
  constraints requires separate measure-theoretic
  definitions and proofs.

  No Hausdorff dimension theorem is claimed here.
-/

/-!
## Section 3: Abstract Spectral Dimension Flow

Spectral dimension is physically motivated by
diffusion and return probabilities.

The following definitions encode only the
abstract ordering of a dimension function.

They do not establish a physical 3D-to-2D flow.
-/

/--
  Abstract spectral dimension as a function
  of a real scale parameter.

  [FORMAL_DEF]
-/
def SpectralDimFn := ℝ → ℝ

/--
  Spectral dimension flow between two scales.

  [FORMAL_DEF]
-/
def SpectralDimFlow
    (d_s : SpectralDimFn)
    (t₁ t₂ : ℝ) : Prop :=
  t₁ < t₂ → d_s t₂ ≤ d_s t₁

/--
  An antitone spectral dimension function
  satisfies the abstract flow condition.

  [FORMAL_PENDING_CI]
-/
theorem spectral_flow_of_antitone
    (d_s : SpectralDimFn)
    (h : Antitone d_s)
    (t₁ t₂ : ℝ) :
    SpectralDimFlow d_s t₁ t₂ := by

  intro ht

  exact h (le_of_lt ht)

/-
  PHYSICAL_OPEN:

  Construct a spectral dimension from a
  return probability or heat kernel.

  CONJECTURE:

  A physical model satisfying HTSIE assumptions
  may exhibit dimensional flow from approximately
  three dimensions to two dimensions.

  Neither statement is proved by this module.
-/

/-!
## Section 4: General EDI Measure

This section provides an abstract measure of
effective dimensionality on accessible-state sets.

Monotonicity is an explicit structure field.
It is not automatically true for every proposed
physical dimension measure.
-/

/--
  General effective dimensionality measure.

  [FORMAL_DEF]
-/
structure EDIMeasure (S : Type*) where

  /-- Effective dimension value -/
  val : Set S → ℝ

  /-- Non-negativity -/
  nonneg :
    ∀ A : Set S, 0 ≤ val A

  /-- Monotonicity under inclusion -/
  mono :
    ∀ A₁ A₂ : Set S,
      A₂ ⊆ A₁ →
      val A₂ ≤ val A₁

  /-- Normalization at the empty set -/
  empty_zero :
    val ∅ = 0

/-!
## Section 5: EDI in the HTSIE Chain

ConstraintMonotone implies accessible-state
set reduction.

An EDIMeasure satisfying monotonicity then
implies non-increasing EDI.

This is a conditional theorem.
-/

/--
  Stronger constraints imply non-increasing EDI
  under the explicit monotonicity assumptions.

  [FORMAL_PENDING_CI]
-/
theorem edi_decreases_with_constraint
    {S C : Type*}
    [Preorder C]
    (sys : HTSIESystem S C)
    (edi : EDIMeasure S)
    (hmono : ConstraintMonotone sys)
    (c₁ c₂ : C)
    (hc : c₁ ≤ c₂) :
    edi.val (sys.accessibility c₂) ≤
    edi.val (sys.accessibility c₁) := by

  apply edi.mono

  exact hmono c₁ c₂ hc

/-!
## Section 6: Evidence Limitations

FORMAL_PENDING_CI:
  Executable definitions and theorems in this file
  require successful Lean compilation.

FORMAL_OPEN:
  Physical spectral dimension construction.
  Hausdorff dimension applications.
  Verification of dimension monotonicity
  for specific physical systems.

CONJECTURE:
  Universal dimensional flow.
  Physical 3D-to-2D dimensional reduction.

A successful Lean build establishes that
the encoded declarations are accepted by Lean.
It does not establish the physical applicability
of the HTSIE model.
-/

end HTSIE.Measures
