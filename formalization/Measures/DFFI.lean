/-
  Measures/DFFI.lean
  ==================

  Degree of Freedom Freezing Index (DFFI)
  Formal Definition and Properties

  DFFI measures the proportion of microscopic states
  that are inaccessible under structural constraints.

  Key properties:
    1. Bounds: 0 <= DFFI <= 1
    2. DFFI = 0 iff all states are accessible
    3. DFFI = 1 iff no states are accessible
    4. DFFI increase and DOF decrease require
       an explicit compatibility condition.

  Evidence status:
  [FORMAL_PENDING_CI]

  This file belongs to the general HTSIE measure model.
  It is separate from HTSIE/Information/DFFI.lean.
-/

import Mathlib.Data.Real.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Order.Basic
import Mathlib.Data.Set.Basic
import Mathlib.Data.Set.Finite.Basic
import Mathlib.Tactic.NormCast
import Mathlib.Tactic.Linarith
import HTSIE.Basic

open Set

/-!
## Section 1: DFFI Definition

DFFI = N_frozen / N_total
     = 1 - |A(c)| / |S|

For finite state spaces, this ratio is well-defined
when the total number of states is positive.

The accessible count must not exceed the total count
for DFFI to remain within [0, 1].
-/

/--
  DFFI for finite state spaces.

  DFFI(c) = 1 - |A(c)| / |S|

  The hypothesis htotal excludes an empty total
  state space.

  [FORMAL_DEF]
-/
noncomputable def DFFI_finite
    (accessible total : ℕ)
    (_htotal : total > 0) : ℝ :=
  1 - (accessible : ℝ) / (total : ℝ)

/--
  DFFI is bounded between 0 and 1
  when accessible <= total.

  [FORMAL_PENDING_CI]
-/
lemma DFFI_finite_bounds
    (accessible total : ℕ)
    (htotal : total > 0)
    (hacc : accessible ≤ total) :
    0 ≤ DFFI_finite accessible total htotal ∧
    DFFI_finite accessible total htotal ≤ 1 := by

  unfold DFFI_finite

  have hpos : (0 : ℝ) < total := by
    exact_mod_cast htotal

  have hacc_real :
      (accessible : ℝ) ≤ (total : ℝ) := by
    exact_mod_cast hacc

  have hdiv_le :
      (accessible : ℝ) / (total : ℝ) ≤ 1 := by
    apply (div_le_iff₀ hpos).2
    linarith

  have hdiv_nonneg :
      0 ≤ (accessible : ℝ) / (total : ℝ) := by
    exact div_nonneg (Nat.cast_nonneg _) (le_of_lt hpos)

  constructor
  · linarith
  · linarith

/--
  DFFI = 0 iff accessible = total.

  [FORMAL_PENDING_CI]
-/
lemma DFFI_finite_zero_iff
    (accessible total : ℕ)
    (htotal : total > 0) :
    DFFI_finite accessible total htotal = 0 ↔
    accessible = total := by

  unfold DFFI_finite

  have hpos : (0 : ℝ) < total := by
    exact_mod_cast htotal

  constructor

  · intro h

    have hdiv :
        (accessible : ℝ) / (total : ℝ) = 1 := by
      linarith

    have heq :
        (accessible : ℝ) = (total : ℝ) := by
      apply (div_eq_one_iff_eq (ne_of_gt hpos)).mp hdiv

    exact_mod_cast heq

  · intro h
    subst accessible
    simp [ne_of_gt hpos]

/--
  DFFI = 1 iff accessible = 0.

  [FORMAL_PENDING_CI]
-/
lemma DFFI_finite_one_iff
    (accessible total : ℕ)
    (htotal : total > 0) :
    DFFI_finite accessible total htotal = 1 ↔
    accessible = 0 := by

  unfold DFFI_finite

  have hpos : (0 : ℝ) < total := by
    exact_mod_cast htotal

  constructor

  · intro h

    have hdiv :
        (accessible : ℝ) / (total : ℝ) = 0 := by
      linarith

    have hzero :
        (accessible : ℝ) = 0 := by
      exact (div_eq_zero_iff).mp hdiv |>.resolve_right
        (ne_of_gt hpos)

    exact_mod_cast hzero

  · intro h
    subst accessible
    simp

/--
  DFFI is antitone in accessible-state count.

  Fewer accessible states imply a higher DFFI.

  [FORMAL_PENDING_CI]
-/
lemma DFFI_finite_antitone
    (acc₁ acc₂ total : ℕ)
    (htotal : total > 0)
    (h : acc₁ ≤ acc₂) :
    DFFI_finite acc₂ total htotal ≤
    DFFI_finite acc₁ total htotal := by

  unfold DFFI_finite

  have hpos : (0 : ℝ) < total := by
    exact_mod_cast htotal

  have hacc :
      (acc₁ : ℝ) ≤ (acc₂ : ℝ) := by
    exact_mod_cast h

  have hdiv :
      (acc₁ : ℝ) / (total : ℝ) ≤
      (acc₂ : ℝ) / (total : ℝ) := by
    exact div_le_div_of_nonneg_right
      hacc (le_of_lt hpos)

  linarith

/-!
## Section 2: DFFI and Effective DOF

The central question is whether increasing DFFI
implies decreasing effective degrees of freedom.

This implication is not automatic.

An explicit compatibility condition is required.
-/

/--
  Abstract DFFI measure for general state spaces.

  [FORMAL_DEF]
-/
structure DFFIMeasure (S C : Type*) [Preorder C] where

  /-- DFFI value -/
  val : C → ℝ

  /-- Non-negativity -/
  nonneg : ∀ c : C, val c ≥ 0

  /-- Upper bound -/
  le_one : ∀ c : C, val c ≤ 1

  /-- Stronger constraints imply non-decreasing DFFI -/
  mono :
    ∀ c₁ c₂ : C,
      c₁ ≤ c₂ →
      val c₁ ≤ val c₂

/--
  Compatibility between DFFI and effective DOF.

  If DFFI increases between ordered constraints,
  the corresponding DOF measure must not increase.

  This is an explicit assumption.

  [FORMAL_DEF]
-/
def DFFIDOFCompatible
    {S C : Type*} [Preorder C]
    (sys : HTSIESystem S C)
    (dffi : DFFIMeasure S C)
    (dof : DOFMeasure S) : Prop :=

  ∀ c₁ c₂ : C,
    c₁ ≤ c₂ →
    dffi.val c₁ ≤ dffi.val c₂ →
    dof (sys.accessibility c₂) ≤
    dof (sys.accessibility c₁)

/-
  COUNTEREXAMPLE DISCUSSION

  Increasing DFFI does not automatically imply
  strictly decreasing Hausdorff dimension.

  For finite subsets of the real line,
  Hausdorff dimension can remain zero even
  when the number of accessible states decreases.

  This refutes automatic strict decrease,
  not non-strict monotonicity.

  [FORMAL_OPEN]

  No Lean theorem proving this counterexample
  is included in this file.
-/

/--
  With log-cardinality as DOF,
  non-decreasing DFFI implies non-increasing DOF.

  [FORMAL_PENDING_CI]
-/
theorem dffi_implies_dof_decrease_logcard
    (acc₁ acc₂ total : ℕ)
    (htotal : total > 0)
    (_hacc₁ : acc₁ ≤ total)
    (_hacc₂ : acc₂ ≤ total)
    (hdffi :
      DFFI_finite acc₁ total htotal ≤
      DFFI_finite acc₂ total htotal) :
    Real.log (acc₂ : ℝ) ≤ Real.log (acc₁ : ℝ) := by

  unfold DFFI_finite at hdffi

  have hpos : (0 : ℝ) < total := by
    exact_mod_cast htotal

  have hdiv :
      (acc₂ : ℝ) / (total : ℝ) ≤
      (acc₁ : ℝ) / (total : ℝ) := by
    linarith

  have hacc_real :
      (acc₂ : ℝ) ≤ (acc₁ : ℝ) := by
    exact (div_le_div_iff_of_pos_right hpos).mp hdiv

  by_cases hz : acc₂ = 0

  · subst acc₂

    simp only [Nat.cast_zero, Real.log_zero]

    by_cases hacc₁_zero : acc₁ = 0
    · subst acc₁
      simp

    · have hacc₁_pos : 0 < acc₁ := Nat.pos_of_ne_zero hacc₁_zero

      have hreal : (1 : ℝ) ≤ acc₁ := by
        exact_mod_cast hacc₁_pos

      exact Real.log_nonneg hreal

  · have hacc₂_pos : 0 < acc₂ :=
      Nat.pos_of_ne_zero hz

    have hreal_pos : (0 : ℝ) < acc₂ := by
      exact_mod_cast hacc₂_pos

    exact Real.log_le_log hreal_pos hacc_real

/-!
## Section 3: DFFI in the HTSIE Chain

DFFI connects constraint strength to information
accessibility and effective degrees of freedom.
-/

/--
  Conditional DFFI-DOF chain.

  Under ordered constraints and compatibility:

  1. DFFI is non-decreasing.
  2. Effective DOF is non-increasing.

  The result does not establish strict decrease.

  [FORMAL_PENDING_CI]
-/
theorem dffi_dof_chain
    {S C : Type*} [Preorder C]
    (sys : HTSIESystem S C)
    (dffi : DFFIMeasure S C)
    (dof : DOFMeasure S)
    (hcompat : DFFIDOFCompatible sys dffi dof)
    (c₁ c₂ : C)
    (hc : c₁ ≤ c₂) :

    dffi.val c₁ ≤ dffi.val c₂ ∧
    dof (sys.accessibility c₂) ≤
    dof (sys.accessibility c₁) := by

  have hdffi :
      dffi.val c₁ ≤ dffi.val c₂ :=
    dffi.mono c₁ c₂ hc

  constructor

  · exact hdffi

  · exact hcompat c₁ c₂ hc hdffi
