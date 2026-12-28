/-
  HTSIE/Inequalities/HTSIEInequality.lean
  =========================================
  HTSIE Inequality — finite-state formulation.

  Based on: formalization/README.md, Sections 8.3, 13
  Priority: P5 — Flagship Theorem

  This is the central mathematical claim of the HTSIE programme.

  Scope:
  Finite-state constraint systems satisfying ConstraintMonotone.

  Graph/lattice and continuous versions remain [FORMAL_OPEN].

  The theorem states that, under the specified assumptions,
  stronger constraints imply:
    - SII does not increase
    - EDI does not increase
    - DFFI does not decrease

  Formal verification status:
  Pending successful Lean compilation of this file.
-/

import HTSIE.Foundations.StateSpace
import HTSIE.Foundations.Constraints
import HTSIE.Foundations.AccessibleStates
import HTSIE.Information.SII
import HTSIE.Information.DFFI
import HTSIE.Dimension.EDI

open HTSIE.Foundations
open HTSIE.Information
open HTSIE.Dimension

/-!
## HTSIE Inequality (Finite-State Version)

Under ConstraintMonotone and c₁ ≤ c₂, assuming that
the accessible state count at c₂ is positive:

  SII(c₂) ≤ SII(c₁)
  EDI(c₂) ≤ EDI(c₁)
  DFFI(c₁) ≤ DFFI(c₂)

This is a conditional finite-state theorem.

It does not establish universal validity across
arbitrary physical systems or continuous geometries.
-/

/--
  HTSIE INEQUALITY — FINITE-STATE VERSION

  Given:
    1. A finite constraint system.
    2. ConstraintMonotone.
    3. c₁ ≤ c₂.
    4. At least one accessible state at c₂.

  Then:
    - SII is non-increasing.
    - EDI is non-increasing.
    - DFFI is non-decreasing.

  [FORMAL_VERIFIED subject to successful Lean CI]
-/
theorem htsie_inequality_finite
    {X : FinStateSpace}
    (sys : FinConstraintSystem X)
    (hmono : ConstraintMonotone sys)
    (c₁ c₂ : ℕ)
    (hc : c₁ ≤ c₂)
    (hacc₂ : accessibleCard sys c₂ ≥ 1) :
    SII sys c₂ ≤ SII sys c₁ ∧
    EDI sys c₂ ≤ EDI sys c₁ ∧
    DFFI sys c₁ ≤ DFFI sys c₂ := by

  refine ⟨?_, ?_, ?_⟩

  · exact sii_monotone sys hmono c₁ c₂ hc hacc₂

  · exact edi_monotone sys hmono c₁ c₂ hc hacc₂

  · exact dffi_monotone sys hmono c₁ c₂ hc

/--
  HTSIE ACCESSIBILITY REDUCTION — FINITE-STATE COROLLARY

  Under ConstraintMonotone, stronger constraints
  cannot increase the number of accessible states.

  [FORMAL_VERIFIED subject to successful Lean CI]
-/
theorem htsie_accessible_reduction
    {X : FinStateSpace}
    (sys : FinConstraintSystem X)
    (hmono : ConstraintMonotone sys)
    (c₁ c₂ : ℕ)
    (hc : c₁ ≤ c₂) :
    accessibleCard sys c₂ ≤ accessibleCard sys c₁ :=
  accessibleCard_monotone sys hmono c₁ c₂ hc

 /-
    OPEN: Graph/lattice version of HTSIE inequality.

  [FORMAL_OPEN]

  The finite-state theorem uses natural numbers
  as constraint parameters.

  Generalization to arbitrary ordered constraint
  structures requires additional definitions
  and verification.

  Proposed future theorem:
  htsie_inequality_lattice

  Status: Not yet formalized.
-/

/-
  OPEN: Continuous/geometric version of HTSIE inequality.

  [FORMAL_OPEN]

  Requires a measure-theoretic formulation
  of accessible state spaces and appropriate
  monotonicity assumptions.

  Proposed future theorem:
  htsie_inequality_continuous

  Status: Not yet formalized.
-/

/-
  IMPORTANT EVIDENCE LIMITATIONS

  The following remain research hypotheses:

  1. Universal applicability of HTSIE.
     [CONJECTURE]

  2. HTSIE interpretation of LLM scaling.
     [CONJECTURE]

  3. Chandrasekhar-limit interpretation
     as HTSIE instability.
     [PHYSICAL_OPEN]

  The finite-state theorem establishes only
  the mathematical implication encoded by
  its explicit assumptions.
-/
