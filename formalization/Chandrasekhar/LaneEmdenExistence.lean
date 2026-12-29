/-
  Chandrasekhar/LaneEmdenExistence.lean
  =====================================

  Lane-Emden n=3 Local Existence

  Section 1:
    Regularized Integral Operator

  Purpose:

  Introduce a regularized integral operator
  suitable for the local existence analysis
  of the n=3 Lane-Emden equation.

  This module does not yet prove existence
  or uniqueness of a solution.

  Evidence classification:

    FORMAL_DEF:
      Mathematical definitions.

    FORMAL_PENDING_CI:
      Proof scripts awaiting compilation.

    FORMAL_OPEN:
      Mathematical claims not yet proved.

  No sorry or additional axioms.
-/

import Chandrasekhar.LaneEmdenODE
import Mathlib.Tactic

namespace Chandrasekhar.LaneEmdenExistence

/-!
============================================================
Section 1: Regularized Integral Operator
============================================================

For xi > 0, define:

  (T theta)(xi)
    = 1 - integral_0^xi
        s * (1 - s/xi) * theta(s)^3 ds

At xi = 0:

  (T theta)(0) = 1

This removes the explicit t^(-2) term
from the nested integral representation.

It does not by itself establish
existence of a fixed point.
-/

/--
  Regularized Lane-Emden integral kernel.

  K(xi,s) = s * (1 - s/xi)

  for xi > 0.

  [FORMAL_DEF]
-/
noncomputable def laneEmdenN3Kernel
    (xi s : ℝ) : ℝ :=
  s * (1 - s / xi)

/--
  Integrand of the regularized operator.

  K(xi,s) * theta(s)^3

  [FORMAL_DEF]
-/
noncomputable def laneEmdenN3OperatorIntegrand
    (theta : ℝ → ℝ)
    (xi s : ℝ) : ℝ :=
  laneEmdenN3Kernel xi s * (theta s) ^ 3

/--
  Regularized Lane-Emden integral operator.

  For xi > 0:

    T(theta)(xi)
      = 1 - integral_0^xi
          K(xi,s) * theta(s)^3 ds

  At xi = 0:

    T(theta)(0) = 1

  [FORMAL_DEF]
-/
noncomputable def laneEmdenN3Operator
    (theta : ℝ → ℝ)
    (xi : ℝ) : ℝ :=
  if 0 < xi then
    1 -
      ∫ s in (0 : ℝ)..xi,
        laneEmdenN3OperatorIntegrand theta xi s
  else
    1

/-!
------------------------------------------------------------
Section 1.1: Kernel Properties
------------------------------------------------------------
-/

/--
  The regularized kernel vanishes at s=0.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Kernel_zero
    (xi : ℝ) :
    laneEmdenN3Kernel xi 0 = 0 := by
  simp [laneEmdenN3Kernel]

/--
  The regularized kernel vanishes at s=xi,
  provided xi is nonzero.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Kernel_diagonal
    (xi : ℝ)
    (hxi : xi ≠ 0) :
    laneEmdenN3Kernel xi xi = 0 := by
  simp [laneEmdenN3Kernel, hxi]

/-!
------------------------------------------------------------
Section 1.2: Central Normalization
------------------------------------------------------------
-/

/--
  The operator is normalized at the center.

  T(theta)(0) = 1

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Operator_zero
    (theta : ℝ → ℝ) :
    laneEmdenN3Operator theta 0 = 1 := by
  simp [laneEmdenN3Operator]

/-!
------------------------------------------------------------
Section 1.3: Fixed-Point Goal
------------------------------------------------------------

The next objective is to find a function
theta satisfying:

  T(theta)(xi) = theta(xi)

on a sufficiently small interval [0,r].

This is not yet proved.
-/

/--
  Fixed-point predicate on [0,r].

  [FORMAL_DEF]
-/
def IsLaneEmdenN3FixedPointOn
    (theta : ℝ → ℝ)
    (r : ℝ) : Prop :=
  0 < r ∧
  ∀ xi : ℝ,
    0 ≤ xi →
    xi ≤ r →
    laneEmdenN3Operator theta xi = theta xi

/--
  Local fixed-point existence goal.

  [FORMAL_OPEN]

  This is a proposition, not a theorem.
-/
def LaneEmdenN3FixedPointExistenceGoal : Prop :=
  ∃ (r : ℝ) (theta : ℝ → ℝ),
    IsLaneEmdenN3FixedPointOn theta r

/-!
------------------------------------------------------------
Section 1.4: Evidence Summary
------------------------------------------------------------

FORMAL_DEF:

  laneEmdenN3Kernel
  laneEmdenN3OperatorIntegrand
  laneEmdenN3Operator
  IsLaneEmdenN3FixedPointOn
  LaneEmdenN3FixedPointExistenceGoal

FORMAL_PENDING_CI:

  laneEmdenN3Kernel_zero
  laneEmdenN3Kernel_diagonal
  laneEmdenN3Operator_zero

FORMAL_OPEN:

  Kernel bounds
  Operator continuity
  Mapping a closed ball into itself
  Contraction estimate
  Fixed-point existence and uniqueness
  Fixed-point-to-integral bridge
  Local Lane-Emden solution existence

No sorry or additional axioms.
-/

end Chandrasekhar.LaneEmdenExistence
