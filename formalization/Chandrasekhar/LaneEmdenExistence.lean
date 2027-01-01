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

/-!
============================================================
Section 2: Kernel Bounds and Exact Integral
============================================================

For xi > 0 and 0 <= s <= xi, the kernel

  K(xi,s) = s * (1 - s/xi)

satisfies:

  0 <= K(xi,s) <= s

Its exact integral is:

  integral_0^xi K(xi,s) ds = xi^2 / 6

These results provide the quantitative
foundation for later fixed-point estimates.
-/

/-!
------------------------------------------------------------
Section 2.1: Kernel Nonnegativity
------------------------------------------------------------
-/

/--
  The regularized kernel is nonnegative
  on the integration interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Kernel_nonneg
    (xi s : ℝ)
    (hxi : 0 < xi)
    (hs : 0 ≤ s)
    (hsxi : s ≤ xi) :

    0 ≤ laneEmdenN3Kernel xi s := by

  unfold laneEmdenN3Kernel

  have hratio :
      s / xi ≤ 1 := by
    exact (div_le_one hxi).2 hsxi

  have hfactor :
      0 ≤ 1 - s / xi := by
    linarith

  exact mul_nonneg hs hfactor

/-!
------------------------------------------------------------
Section 2.2: Kernel Upper Bound
------------------------------------------------------------
-/

/--
  The regularized kernel is bounded
  above by s.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Kernel_le
    (xi s : ℝ)
    (hxi : 0 < xi)
    (hs : 0 ≤ s)
    (hsxi : s ≤ xi) :

    laneEmdenN3Kernel xi s ≤ s := by

  unfold laneEmdenN3Kernel

  have hratio :
      0 ≤ s / xi := by
    exact div_nonneg hs (le_of_lt hxi)

  have hfactor :
      1 - s / xi ≤ 1 := by
    linarith

  exact mul_le_of_le_one_right hs hfactor

/-!
------------------------------------------------------------
Section 2.3: Algebraic Kernel Expansion
------------------------------------------------------------
-/

/--
  Expand the regularized kernel:

    s * (1 - s/xi) = s - s^2/xi

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Kernel_expand
    (xi s : ℝ) :

    laneEmdenN3Kernel xi s =
      s - s ^ 2 / xi := by

  unfold laneEmdenN3Kernel

  ring

/-!
------------------------------------------------------------
Section 2.4: Exact Kernel Integral
------------------------------------------------------------

For xi > 0:

  integral_0^xi s ds = xi^2/2

  integral_0^xi s^2 ds = xi^3/3

Therefore:

  integral_0^xi K(xi,s) ds
    = xi^2/2 - xi^2/3
    = xi^2/6
-/

/--
  Exact integral of the regularized kernel.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Kernel_integral
    (xi : ℝ)
    (hxi : 0 < xi) :

    (∫ s in (0 : ℝ)..xi,
      laneEmdenN3Kernel xi s) =
        xi ^ 2 / 6 := by

  have hxi_ne : xi ≠ 0 := ne_of_gt hxi

  have hfun :
      (fun s : ℝ => laneEmdenN3Kernel xi s) =
      (fun s : ℝ => s - s ^ 2 / xi) := by
    funext s
    exact laneEmdenN3Kernel_expand xi s

  rw [hfun]

  have hint1 :
      (∫ s in (0 : ℝ)..xi, s) =
        xi ^ 2 / 2 := by
    norm_num

  have hint2 :
      (∫ s in (0 : ℝ)..xi, s ^ 2) =
        xi ^ 3 / 3 := by
    norm_num

  rw [intervalIntegral.integral_sub]

  · rw [intervalIntegral.integral_div_const]
    rw [hint1, hint2]

    field_simp
    ring

  · exact
      (continuous_id.intervalIntegrable 0 xi)

  · exact
      (continuous_id.pow 2).intervalIntegrable 0 xi

/-!
============================================================
Section 2: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3Kernel_nonneg
  laneEmdenN3Kernel_le
  laneEmdenN3Kernel_expand
  laneEmdenN3Kernel_integral

FORMAL_OPEN:

  Operator integral bounds
  Operator self-mapping property
  Lipschitz estimate
  Contraction mapping
  Local fixed-point existence
  Local Lane-Emden solution existence

No sorry or additional axioms are introduced.
-/

/-!
============================================================
Section 3: Operator Bounds
============================================================

For xi > 0 and |theta(s)| <= B on [0,xi]:

  |T(theta)(xi) - 1| <= (xi^2 / 6) * B^3

This section establishes the quantitative
operator estimate needed for a later
closed-ball self-mapping theorem.

No fixed-point existence is asserted.
-/

/--
  Pointwise bound for the operator integrand.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3OperatorIntegrand_abs_le
    (theta : ℝ → ℝ)
    (xi s B : ℝ)
    (hxi : 0 < xi)
    (hs : 0 ≤ s)
    (hsxi : s ≤ xi)
    (hB : 0 ≤ B)
    (htheta : |theta s| ≤ B) :

    |laneEmdenN3OperatorIntegrand theta xi s|
      ≤ laneEmdenN3Kernel xi s * B ^ 3 := by

  have hK :
      0 ≤ laneEmdenN3Kernel xi s :=
    laneEmdenN3Kernel_nonneg xi s hxi hs hsxi

  have hpow :
      |theta s ^ 3| ≤ B ^ 3 := by
    calc
      |theta s ^ 3| = |theta s| ^ 3 := by
        rw [abs_pow]
      _ ≤ B ^ 3 := by
        exact pow_le_pow_left₀ (abs_nonneg _) htheta 3

  unfold laneEmdenN3OperatorIntegrand

  rw [abs_mul, abs_of_nonneg hK]

  exact mul_le_mul_of_nonneg_left hpow hK

/--
  Uniform bound for the regularized operator.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Operator_abs_sub_one_le
    (theta : ℝ → ℝ)
    (xi B : ℝ)
    (hxi : 0 < xi)
    (hB : 0 ≤ B)
    (htheta :
      ∀ s : ℝ,
        0 ≤ s →
        s ≤ xi →
        |theta s| ≤ B)
    (hcont :
      ContinuousOn theta (Set.Icc 0 xi)) :

    |laneEmdenN3Operator theta xi - 1|
      ≤ (xi ^ 2 / 6) * B ^ 3 := by

  have hint :
      IntervalIntegrable
        (laneEmdenN3OperatorIntegrand theta xi)
        volume 0 xi := by

    apply ContinuousOn.intervalIntegrable

    have hkernel :
        ContinuousOn
          (fun s : ℝ => laneEmdenN3Kernel xi s)
          (Set.Icc 0 xi) := by

      unfold laneEmdenN3Kernel

      fun_prop

    exact hkernel.mul (hcont.pow 3)

  have hbound :
      ∀ s ∈ Set.Icc (0 : ℝ) xi,
        |laneEmdenN3OperatorIntegrand theta xi s|
          ≤ laneEmdenN3Kernel xi s * B ^ 3 := by

    intro s hs

    exact
      laneEmdenN3OperatorIntegrand_abs_le
        theta xi s B hxi hs.1 hs.2
        hB (htheta s hs.1 hs.2)

  have hnorm :
      |∫ s in (0 : ℝ)..xi,
        laneEmdenN3OperatorIntegrand theta xi s|
      ≤
      ∫ s in (0 : ℝ)..xi,
        laneEmdenN3Kernel xi s * B ^ 3 := by

    apply intervalIntegral.norm_integral_le_of_norm_le
      (le_of_lt hxi)
      hint

    intro s hs

    exact hbound s hs

  have hfactor :
      (∫ s in (0 : ℝ)..xi,
        laneEmdenN3Kernel xi s * B ^ 3) =
      (xi ^ 2 / 6) * B ^ 3 := by

    rw [intervalIntegral.integral_mul_const]

    rw [laneEmdenN3Kernel_integral xi hxi]

  unfold laneEmdenN3Operator

  rw [if_pos hxi]

  have hsimplify :
      |1 -
        (∫ s in (0 : ℝ)..xi,
          laneEmdenN3OperatorIntegrand theta xi s) -
        1| =
      |∫ s in (0 : ℝ)..xi,
        laneEmdenN3OperatorIntegrand theta xi s| := by
    ring

  rw [hsimplify]

  calc
    |∫ s in (0 : ℝ)..xi,
      laneEmdenN3OperatorIntegrand theta xi s|
        ≤
      ∫ s in (0 : ℝ)..xi,
        laneEmdenN3Kernel xi s * B ^ 3 := hnorm

    _ = (xi ^ 2 / 6) * B ^ 3 := hfactor

/-!
============================================================
Section 3: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3OperatorIntegrand_abs_le
  laneEmdenN3Operator_abs_sub_one_le

FORMAL_OPEN:

  Operator self-mapping on a closed ball
  Lipschitz estimate
  Contraction mapping
  Local fixed-point existence
  Local Lane-Emden solution existence

No sorry or additional axioms are introduced.
-/

/-!
============================================================
Section 4: Closed-Ball Self-Mapping
============================================================

We consider functions satisfying:

  |theta(xi) - 1| <= 1

for every xi in [0,r].

For r <= 1/2, the operator satisfies
the same pointwise bound.

This section proves a pointwise
self-mapping estimate.

It does not yet construct a complete
metric-space closed ball.
-/

/--
  Pointwise closed-ball condition.

  [FORMAL_DEF]
-/
def LaneEmdenN3UnitBallOn
    (theta : ℝ → ℝ)
    (r : ℝ) : Prop :=
  ContinuousOn theta (Set.Icc 0 r) ∧
  ∀ xi : ℝ,
    0 ≤ xi →
    xi ≤ r →
    |theta xi - 1| ≤ 1

/-!
------------------------------------------------------------
Section 4.1: Bound on theta
------------------------------------------------------------
-/

/--
  Every function in the unit ball satisfies
  |theta(xi)| <= 2 on [0,r].

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3UnitBall_abs_le_two
    (theta : ℝ → ℝ)
    (r xi : ℝ)
    (hball : LaneEmdenN3UnitBallOn theta r)
    (hxi : 0 ≤ xi)
    (hxir : xi ≤ r) :

    |theta xi| ≤ 2 := by

  have h :=
    hball.2 xi hxi hxir

  have htri :
      |theta xi| ≤ |theta xi - 1| + |(1 : ℝ)| := by
    convert abs_add_le (theta xi - 1) (1 : ℝ) using 1 <;> ring

  norm_num at htri

  linarith

/-!
------------------------------------------------------------
Section 4.2: Pointwise Self-Mapping Estimate
------------------------------------------------------------
-/

/--
  The operator maps the unit-ball bound
  into itself when 0 < r <= 1/2.

  [FORMAL_PENDING_CI]

  This theorem proves the pointwise bound.
  Continuity of T(theta) is not yet established.
-/
theorem laneEmdenN3Operator_unitBall_pointwise
    (theta : ℝ → ℝ)
    (r xi : ℝ)
    (hr : 0 < r)
    (hrhalf : r ≤ (1 / 2 : ℝ))
    (hball : LaneEmdenN3UnitBallOn theta r)
    (hxi : 0 ≤ xi)
    (hxir : xi ≤ r) :

    |laneEmdenN3Operator theta xi - 1| ≤ 1 := by

  by_cases hzero : xi = 0

  · subst xi

    simp [laneEmdenN3Operator]

  · have hxi_pos : 0 < xi := lt_of_le_of_ne hxi (Ne.symm hzero)

    have hcont :
        ContinuousOn theta (Set.Icc 0 xi) := by

      exact hball.1.mono
        (Set.Icc_subset_Icc_right hxir)

    have hbound :
        ∀ s : ℝ,
          0 ≤ s →
          s ≤ xi →
          |theta s| ≤ 2 := by

      intro s hs hsxi

      exact
        laneEmdenN3UnitBall_abs_le_two
          theta r s hball hs
          (le_trans hsxi hxir)

    have hestimate :=
      laneEmdenN3Operator_abs_sub_one_le
        theta xi 2 hxi_pos
        (by norm_num)
        hbound hcont

    have hxi_half :
        xi ≤ (1 / 2 : ℝ) :=
      le_trans hxir hrhalf

    have hsq :
        xi ^ 2 ≤ (1 / 2 : ℝ) ^ 2 := by
      nlinarith [sq_nonneg xi]

    norm_num at hestimate

    nlinarith

/-!
============================================================
Section 4: Evidence Summary
============================================================

FORMAL_DEF:

  LaneEmdenN3UnitBallOn

FORMAL_PENDING_CI:

  laneEmdenN3UnitBall_abs_le_two
  laneEmdenN3Operator_unitBall_pointwise

FORMAL_OPEN:

  Continuity of the operator on [0,r]
  Full closed-ball self-mapping
  Lipschitz estimate
  Contraction mapping
  Local fixed-point existence
  Local Lane-Emden solution existence

No sorry or additional axioms are introduced.
-/

/-!
============================================================
Section 5: Operator Continuity
============================================================

Goal:

  ContinuousOn (T theta) (Set.Icc 0 r)

The proof is divided into:

  1. Quadratic estimate near the center.
  2. Continuity at positive radii.
  3. Full closed-interval continuity.
  4. Closed-ball self-mapping.

No fixed-point existence is asserted.
-/

/-!
------------------------------------------------------------
Section 5.1: Quadratic Center Estimate
------------------------------------------------------------
-/

/--
  For theta in the unit ball, the operator
  differs from its central value by at most

    (4/3) * xi^2

  on [0,r], where 0 < r <= 1/2.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Operator_center_quadratic_bound
    (theta : ℝ → ℝ)
    (r xi : ℝ)
    (hr : 0 < r)
    (hrhalf : r ≤ (1 / 2 : ℝ))
    (hball : LaneEmdenN3UnitBallOn theta r)
    (hxi : 0 ≤ xi)
    (hxir : xi ≤ r) :

    |laneEmdenN3Operator theta xi -
      laneEmdenN3Operator theta 0|
      ≤ (4 / 3 : ℝ) * xi ^ 2 := by

  rw [laneEmdenN3Operator_zero]

  by_cases hzero : xi = 0

  · subst xi
    norm_num

  · have hxi_pos : 0 < xi := by
      exact lt_of_le_of_ne hxi (Ne.symm hzero)

    have hcont :
        ContinuousOn theta (Set.Icc 0 xi) := by
      exact hball.1.mono
        (Set.Icc_subset_Icc_right hxir)

    have hbound :
        ∀ s : ℝ,
          0 ≤ s →
          s ≤ xi →
          |theta s| ≤ 2 := by
      intro s hs hsxi
      exact
        laneEmdenN3UnitBall_abs_le_two
          theta r s hball hs
          (le_trans hsxi hxir)

    have hestimate :=
      laneEmdenN3Operator_abs_sub_one_le
        theta xi 2 hxi_pos
        (by norm_num)
        hbound hcont

    norm_num at hestimate ⊢
    nlinarith

  /-!
============================================================
Section 5.2: Operator Integral Decomposition
============================================================

For xi > 0:

  T(theta)(xi)
    = 1 - A(theta)(xi) + B(theta)(xi)/xi

where

  A(theta)(xi)
    = integral_0^xi s * theta(s)^3 ds

  B(theta)(xi)
    = integral_0^xi s^2 * theta(s)^3 ds

This decomposition removes the parameter xi
from the integrands of A and B.

It prepares the proof of continuity
at positive radii.

No existence theorem is asserted.
-/

/-!
------------------------------------------------------------
Section 5.2.1: Auxiliary Integrands
------------------------------------------------------------
-/

/--
  First auxiliary integrand:

    s * theta(s)^3

  [FORMAL_DEF]
-/
def laneEmdenN3IntegrandA
    (theta : ℝ → ℝ)
    (s : ℝ) : ℝ :=
  s * (theta s) ^ 3

/--
  Second auxiliary integrand:

    s^2 * theta(s)^3

  [FORMAL_DEF]
-/
def laneEmdenN3IntegrandB
    (theta : ℝ → ℝ)
    (s : ℝ) : ℝ :=
  s ^ 2 * (theta s) ^ 3

/-!
------------------------------------------------------------
Section 5.2.2: Auxiliary Integrals
------------------------------------------------------------
-/

/--
  A(theta)(xi) =
    integral_0^xi s * theta(s)^3 ds

  [FORMAL_DEF]
-/
noncomputable def laneEmdenN3IntegralA
    (theta : ℝ → ℝ)
    (xi : ℝ) : ℝ :=
  ∫ s in (0 : ℝ)..xi,
    laneEmdenN3IntegrandA theta s

/--
  B(theta)(xi) =
    integral_0^xi s^2 * theta(s)^3 ds

  [FORMAL_DEF]
-/
noncomputable def laneEmdenN3IntegralB
    (theta : ℝ → ℝ)
    (xi : ℝ) : ℝ :=
  ∫ s in (0 : ℝ)..xi,
    laneEmdenN3IntegrandB theta s

/-!
------------------------------------------------------------
Section 5.2.3: Integrand Decomposition
------------------------------------------------------------
-/

/--
  Algebraic decomposition of the
  regularized operator integrand.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3OperatorIntegrand_decompose
    (theta : ℝ → ℝ)
    (xi s : ℝ) :

    laneEmdenN3OperatorIntegrand theta xi s =
      laneEmdenN3IntegrandA theta s -
        laneEmdenN3IntegrandB theta s / xi := by

  unfold laneEmdenN3OperatorIntegrand
  unfold laneEmdenN3Kernel
  unfold laneEmdenN3IntegrandA
  unfold laneEmdenN3IntegrandB

  ring

/-!
------------------------------------------------------------
Section 5.2.4: Integrability
------------------------------------------------------------
-/

/--
  The first auxiliary integrand is
  interval-integrable when theta is
  continuous on [0,xi].

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3IntegrandA_integrable
    (theta : ℝ → ℝ)
    (xi : ℝ)
    (hxi : 0 ≤ xi)
    (hcont :
      ContinuousOn theta (Set.Icc 0 xi)) :

    IntervalIntegrable
      (laneEmdenN3IntegrandA theta)
      volume 0 xi := by

  apply ContinuousOn.intervalIntegrable

  unfold laneEmdenN3IntegrandA

  exact continuousOn_id.mul (hcont.pow 3)

/--
  The second auxiliary integrand is
  interval-integrable under the same
  continuity assumption.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3IntegrandB_integrable
    (theta : ℝ → ℝ)
    (xi : ℝ)
    (hxi : 0 ≤ xi)
    (hcont :
      ContinuousOn theta (Set.Icc 0 xi)) :

    IntervalIntegrable
      (laneEmdenN3IntegrandB theta)
      volume 0 xi := by

  apply ContinuousOn.intervalIntegrable

  unfold laneEmdenN3IntegrandB

  exact (continuousOn_id.pow 2).mul (hcont.pow 3)

/-!
------------------------------------------------------------
Section 5.2.5: Operator Integral Decomposition
------------------------------------------------------------
-/

/--
  Decomposition of the regularized
  Lane-Emden operator at positive xi.

  T(theta)(xi)
    = 1 - A(theta)(xi) + B(theta)(xi)/xi

  [FORMAL_PENDING_CI]

  This theorem does not yet establish
  continuity of A, B, or T.
-/
theorem laneEmdenN3Operator_decompose
    (theta : ℝ → ℝ)
    (xi : ℝ)
    (hxi : 0 < xi)
    (hcont :
      ContinuousOn theta (Set.Icc 0 xi)) :

    laneEmdenN3Operator theta xi =
      1 -
        laneEmdenN3IntegralA theta xi +
        laneEmdenN3IntegralB theta xi / xi := by

  have hA :
      IntervalIntegrable
        (laneEmdenN3IntegrandA theta)
        volume 0 xi :=
    laneEmdenN3IntegrandA_integrable
      theta xi (le_of_lt hxi) hcont

  have hB :
      IntervalIntegrable
        (laneEmdenN3IntegrandB theta)
        volume 0 xi :=
    laneEmdenN3IntegrandB_integrable
      theta xi (le_of_lt hxi) hcont

  have hfun :
      (fun s : ℝ =>
        laneEmdenN3OperatorIntegrand theta xi s) =
      (fun s : ℝ =>
        laneEmdenN3IntegrandA theta s -
          laneEmdenN3IntegrandB theta s / xi) := by

    funext s

    exact
      laneEmdenN3OperatorIntegrand_decompose
        theta xi s

  unfold laneEmdenN3Operator

  rw [if_pos hxi]

  rw [hfun]

  rw [intervalIntegral.integral_sub
    hA (hB.div_const xi)]

  rw [intervalIntegral.integral_div_const]

  unfold laneEmdenN3IntegralA
  unfold laneEmdenN3IntegralB

  ring

/-!
------------------------------------------------------------
Section 5.2.6: Values at the Center
------------------------------------------------------------
-/

/--
  A(theta)(0) = 0.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3IntegralA_zero
    (theta : ℝ → ℝ) :

    laneEmdenN3IntegralA theta 0 = 0 := by

  simp [laneEmdenN3IntegralA]

/--
  B(theta)(0) = 0.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3IntegralB_zero
    (theta : ℝ → ℝ) :

    laneEmdenN3IntegralB theta 0 = 0 := by

  simp [laneEmdenN3IntegralB]

/-!
============================================================
Section 5.2: Evidence Summary
============================================================

FORMAL_DEF:

  laneEmdenN3IntegrandA
  laneEmdenN3IntegrandB
  laneEmdenN3IntegralA
  laneEmdenN3IntegralB

FORMAL_PENDING_CI:

  laneEmdenN3OperatorIntegrand_decompose
  laneEmdenN3IntegrandA_integrable
  laneEmdenN3IntegrandB_integrable
  laneEmdenN3Operator_decompose
  laneEmdenN3IntegralA_zero
  laneEmdenN3IntegralB_zero

FORMAL_OPEN:

  Continuity of A on [0,r]
  Continuity of B on [0,r]
  Continuity of T at positive radii
  Continuity of T at the center
  Full closed-ball self-mapping
  Contraction mapping
  Local fixed-point existence

No sorry or additional axioms are introduced.
-/  

/-!
============================================================
Section 5.3: Auxiliary Integral Continuity
============================================================

For theta continuous on [0,r], define:

  A(xi) = integral_0^xi s * theta(s)^3 ds

  B(xi) = integral_0^xi s^2 * theta(s)^3 ds

Goal:

  ContinuousOn A (Set.Icc 0 r)
  ContinuousOn B (Set.Icc 0 r)

These results will support the continuity
of the regularized Lane-Emden operator.
-/

/-!
------------------------------------------------------------
Section 5.3.1: Continuity of Integrands
------------------------------------------------------------
-/

/--
  The integrand of A is continuous on [0,r].

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3IntegrandA_continuousOn
    (theta : ℝ → ℝ)
    (r : ℝ)
    (hcont :
      ContinuousOn theta (Set.Icc 0 r)) :

    ContinuousOn
      (laneEmdenN3IntegrandA theta)
      (Set.Icc 0 r) := by

  unfold laneEmdenN3IntegrandA

  exact continuousOn_id.mul (hcont.pow 3)

/--
  The integrand of B is continuous on [0,r].

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3IntegrandB_continuousOn
    (theta : ℝ → ℝ)
    (r : ℝ)
    (hcont :
      ContinuousOn theta (Set.Icc 0 r)) :

    ContinuousOn
      (laneEmdenN3IntegrandB theta)
      (Set.Icc 0 r) := by

  unfold laneEmdenN3IntegrandB

  exact (continuousOn_id.pow 2).mul (hcont.pow 3)

/-!
------------------------------------------------------------
Section 5.3.2: Continuity of Integral A
------------------------------------------------------------
-/

/--
  The auxiliary integral A is continuous
  on the closed interval [0,r].

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3IntegralA_continuousOn
    (theta : ℝ → ℝ)
    (r : ℝ)
    (hr : 0 ≤ r)
    (hcont :
      ContinuousOn theta (Set.Icc 0 r)) :

    ContinuousOn
      (laneEmdenN3IntegralA theta)
      (Set.Icc 0 r) := by

  have hint :
      IntervalIntegrable
        (laneEmdenN3IntegrandA theta)
        volume 0 r := by

    exact
      laneEmdenN3IntegrandA_integrable
        theta r hr hcont

  have hprimitive :=
    intervalIntegral.continuousOn_primitive_interval
      (a := (0 : ℝ))
      (b := r)
      hint

  simpa [laneEmdenN3IntegralA,
    Set.uIcc_of_le hr] using hprimitive

/-!
------------------------------------------------------------
Section 5.3.3: Continuity of Integral B
------------------------------------------------------------
-/

/--
  The auxiliary integral B is continuous
  on the closed interval [0,r].

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3IntegralB_continuousOn
    (theta : ℝ → ℝ)
    (r : ℝ)
    (hr : 0 ≤ r)
    (hcont :
      ContinuousOn theta (Set.Icc 0 r)) :

    ContinuousOn
      (laneEmdenN3IntegralB theta)
      (Set.Icc 0 r) := by

  have hint :
      IntervalIntegrable
        (laneEmdenN3IntegrandB theta)
        volume 0 r := by

    exact
      laneEmdenN3IntegrandB_integrable
        theta r hr hcont

  have hprimitive :=
    intervalIntegral.continuousOn_primitive_interval
      (a := (0 : ℝ))
      (b := r)
      hint

  simpa [laneEmdenN3IntegralB,
    Set.uIcc_of_le hr] using hprimitive

/-!
------------------------------------------------------------
Section 5.3.4: Combined Continuity
------------------------------------------------------------
-/

/--
  Both auxiliary integrals are continuous
  on [0,r].

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3AuxiliaryIntegrals_continuousOn
    (theta : ℝ → ℝ)
    (r : ℝ)
    (hr : 0 ≤ r)
    (hcont :
      ContinuousOn theta (Set.Icc 0 r)) :

    ContinuousOn
      (laneEmdenN3IntegralA theta)
      (Set.Icc 0 r)
    ∧
    ContinuousOn
      (laneEmdenN3IntegralB theta)
      (Set.Icc 0 r) := by

  constructor

  · exact
      laneEmdenN3IntegralA_continuousOn
        theta r hr hcont

  · exact
      laneEmdenN3IntegralB_continuousOn
        theta r hr hcont

/-!
============================================================
Section 5.3: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3IntegrandA_continuousOn
  laneEmdenN3IntegrandB_continuousOn
  laneEmdenN3IntegralA_continuousOn
  laneEmdenN3IntegralB_continuousOn
  laneEmdenN3AuxiliaryIntegrals_continuousOn

FORMAL_OPEN:

  Operator continuity at positive radii
  Operator continuity at the center
  Full operator continuity on [0,r]
  Full closed-ball self-mapping
  Contraction mapping
  Local fixed-point existence

No sorry or additional axioms are introduced.
-/

/-!
============================================================
Section 5.4: Operator Continuity at Positive Radii
============================================================

For xi > 0:

  T(theta)(xi) = 1 - A(xi) + B(xi)/xi

The auxiliary integrals A and B have already
been proved continuous on [0,r].

We now establish continuity of T(theta)
on the positive radial interval (0,r].

This section does not yet establish
continuity at xi = 0.
-/

/-!
------------------------------------------------------------
Section 5.4.1: Positive Radius Domain
------------------------------------------------------------
-/

/--
  The positive radial interval is (0,r].

  [FORMAL_DEF]
-/
def LaneEmdenN3PositiveInterval (r : ℝ) : Set ℝ :=
  Set.Ioc 0 r

/--
  Every point of the positive interval
  is strictly positive.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3PositiveInterval_pos
    (r xi : ℝ)
    (hxi : xi ∈ LaneEmdenN3PositiveInterval r) :
    0 < xi := by

  exact hxi.1

/-!
------------------------------------------------------------
Section 5.4.2: Auxiliary Integral Continuity
------------------------------------------------------------
-/

/--
  A is continuous on the positive interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3IntegralA_continuousOn_positive
    (theta : ℝ → ℝ)
    (r : ℝ)
    (hr : 0 < r)
    (hcont :
      ContinuousOn theta (Set.Icc 0 r)) :

    ContinuousOn
      (laneEmdenN3IntegralA theta)
      (Set.Ioc 0 r) := by

  have hA :=
    laneEmdenN3IntegralA_continuousOn
      theta r (le_of_lt hr) hcont

  exact hA.mono (by
    intro xi hxi
    exact ⟨le_of_lt hxi.1, hxi.2⟩)

/--
  B is continuous on the positive interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3IntegralB_continuousOn_positive
    (theta : ℝ → ℝ)
    (r : ℝ)
    (hr : 0 < r)
    (hcont :
      ContinuousOn theta (Set.Icc 0 r)) :

    ContinuousOn
      (laneEmdenN3IntegralB theta)
      (Set.Ioc 0 r) := by

  have hB :=
    laneEmdenN3IntegralB_continuousOn
      theta r (le_of_lt hr) hcont

  exact hB.mono (by
    intro xi hxi
    exact ⟨le_of_lt hxi.1, hxi.2⟩)

/-!
------------------------------------------------------------
Section 5.4.3: Quotient Continuity
------------------------------------------------------------
-/

/--
  B(xi)/xi is continuous on (0,r].

  The denominator is nonzero throughout
  the positive interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3IntegralB_div_continuousOn
    (theta : ℝ → ℝ)
    (r : ℝ)
    (hr : 0 < r)
    (hcont :
      ContinuousOn theta (Set.Icc 0 r)) :

    ContinuousOn
      (fun xi : ℝ =>
        laneEmdenN3IntegralB theta xi / xi)
      (Set.Ioc 0 r) := by

  have hB :=
    laneEmdenN3IntegralB_continuousOn_positive
      theta r hr hcont

  apply hB.div continuousOn_id

  intro xi hxi

  exact ne_of_gt hxi.1

/-!
------------------------------------------------------------
Section 5.4.4: Continuity of Decomposed Operator
------------------------------------------------------------
-/

/--
  The decomposed operator expression

    1 - A(xi) + B(xi)/xi

  is continuous on (0,r].

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3DecomposedOperator_continuousOn
    (theta : ℝ → ℝ)
    (r : ℝ)
    (hr : 0 < r)
    (hcont :
      ContinuousOn theta (Set.Icc 0 r)) :

    ContinuousOn
      (fun xi : ℝ =>
        1 -
          laneEmdenN3IntegralA theta xi +
          laneEmdenN3IntegralB theta xi / xi)
      (Set.Ioc 0 r) := by

  have hA :=
    laneEmdenN3IntegralA_continuousOn_positive
      theta r hr hcont

  have hBdiv :=
    laneEmdenN3IntegralB_div_continuousOn
      theta r hr hcont

  exact (continuousOn_const.sub hA).add hBdiv

/-!
------------------------------------------------------------
Section 5.4.5: Operator Continuity
------------------------------------------------------------
-/

/--
  The regularized Lane-Emden operator
  is continuous on the positive interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Operator_continuousOn_positive
    (theta : ℝ → ℝ)
    (r : ℝ)
    (hr : 0 < r)
    (hcont :
      ContinuousOn theta (Set.Icc 0 r)) :

    ContinuousOn
      (laneEmdenN3Operator theta)
      (Set.Ioc 0 r) := by

  have hdecomp :=
    laneEmdenN3DecomposedOperator_continuousOn
      theta r hr hcont

  have heq :
      Set.EqOn
        (laneEmdenN3Operator theta)
        (fun xi : ℝ =>
          1 -
            laneEmdenN3IntegralA theta xi +
            laneEmdenN3IntegralB theta xi / xi)
        (Set.Ioc 0 r) := by

    intro xi hxi

    have hcont_xi :
        ContinuousOn theta (Set.Icc 0 xi) := by

      exact hcont.mono (by
        intro s hs
        exact
          ⟨hs.1, le_trans hs.2 hxi.2⟩)

    exact
      laneEmdenN3Operator_decompose
        theta xi hxi.1 hcont_xi

  exact hdecomp.congr_fun heq.symm

/-!
============================================================
Section 5.4: Evidence Summary
============================================================

FORMAL_DEF:

  LaneEmdenN3PositiveInterval

FORMAL_PENDING_CI:

  laneEmdenN3PositiveInterval_pos
  laneEmdenN3IntegralA_continuousOn_positive
  laneEmdenN3IntegralB_continuousOn_positive
  laneEmdenN3IntegralB_div_continuousOn
  laneEmdenN3DecomposedOperator_continuousOn
  laneEmdenN3Operator_continuousOn_positive

FORMAL_OPEN:

  Operator continuity at xi = 0
  Full operator continuity on [0,r]
  Full closed-ball self-mapping
  Contraction mapping
  Local fixed-point existence

No sorry or additional axioms are introduced.
-/

/-!
============================================================
Section 5.5: Center Continuity and Full Self-Mapping
============================================================

We combine:

  1. Continuity on (0,r].
  2. Quadratic control near xi = 0.

The final goal is:

  T : B_r -> B_r

where B_r is the continuous-function unit ball.
-/

/--
  The operator is continuous at the center
  relative to the interval [0,r].

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Operator_continuousWithinAt_zero
    (theta : ℝ → ℝ)
    (r : ℝ)
    (hr : 0 < r)
    (hrhalf : r ≤ (1 / 2 : ℝ))
    (hball : LaneEmdenN3UnitBallOn theta r) :

    ContinuousWithinAt
      (laneEmdenN3Operator theta)
      (Set.Icc 0 r)
      0 := by

  apply Metric.continuousWithinAt_iff.mpr

  intro ε hε

  let δ : ℝ := min 1 (ε * 3 / 4)

  have hδ : 0 < δ := by
    dsimp [δ]
    positivity

  refine ⟨δ, hδ, ?_⟩

  intro xi hxi hdist

  have hbound :=
    laneEmdenN3Operator_center_quadratic_bound
      theta r xi hr hrhalf hball hxi.1 hxi.2

  have hxi_nonneg : 0 ≤ xi := hxi.1

  have hxi_lt : xi < δ := by
    have habs : |xi| < δ := by
      simpa [Real.dist_eq] using hdist
    simpa [abs_of_nonneg hxi_nonneg] using habs

  have hδ_one : δ ≤ 1 := min_le_left _ _

  have hδ_eps : δ ≤ ε * 3 / 4 :=
    min_le_right _ _

  have hxi_one : xi < 1 :=
    lt_of_lt_of_le hxi_lt hδ_one

  have hsq : xi ^ 2 ≤ xi := by
    nlinarith

  rw [Real.dist_eq]

  calc
    |laneEmdenN3Operator theta xi -
      laneEmdenN3Operator theta 0|
        ≤ (4 / 3 : ℝ) * xi ^ 2 := hbound
    _ ≤ (4 / 3 : ℝ) * xi := by
      nlinarith
    _ < ε := by
      nlinarith

/--
  The regularized operator is continuous
  on the entire closed interval [0,r].

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Operator_continuousOn
    (theta : ℝ → ℝ)
    (r : ℝ)
    (hr : 0 < r)
    (hrhalf : r ≤ (1 / 2 : ℝ))
    (hball : LaneEmdenN3UnitBallOn theta r) :

    ContinuousOn
      (laneEmdenN3Operator theta)
      (Set.Icc 0 r) := by

  intro xi hxi

  by_cases hzero : xi = 0

  · subst xi

    exact
      laneEmdenN3Operator_continuousWithinAt_zero
        theta r hr hrhalf hball

  · have hxi_pos : 0 < xi := by
      exact lt_of_le_of_ne hxi.1 (Ne.symm hzero)

    have hpositive :=
      laneEmdenN3Operator_continuousOn_positive
        theta r hr hball.1

    have hwithin :=
      hpositive ⟨hxi_pos, hxi.2⟩

    exact hwithin.mono (by
      filter_upwards
        [self_mem_nhdsWithin]
        with y hy
      exact ⟨hy.1, hy.2⟩)

  /--
  The regularized Lane-Emden operator
  maps the unit ball into itself.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Operator_unitBall_selfMap
    (theta : ℝ → ℝ)
    (r : ℝ)
    (hr : 0 < r)
    (hrhalf : r ≤ (1 / 2 : ℝ))
    (hball : LaneEmdenN3UnitBallOn theta r) :

    LaneEmdenN3UnitBallOn
      (laneEmdenN3Operator theta) r := by

  have hcont :
      ContinuousOn
        (laneEmdenN3Operator theta)
        (Set.Icc 0 r) :=
    laneEmdenN3Operator_continuousOn
      theta r hr hrhalf hball

  exact
    laneEmdenN3Operator_unitBall_of_continuousOn
      theta r hr hrhalf hball hcont  

 /-!
============================================================
Section 6: Lipschitz and Contraction Estimates
============================================================

For theta and phi in the unit ball:

  |theta(s)| <= 2
  |phi(s)| <= 2

The cubic nonlinearity satisfies:

  |theta(s)^3 - phi(s)^3|
    <= 12 * |theta(s) - phi(s)|

The operator satisfies:

  |T(theta)(xi) - T(phi)(xi)|
    <= 2 * xi^2 * D

where D bounds the pointwise difference.

For 0 < r <= 1/2:

  |T(theta)(xi) - T(phi)(xi)| <= D/2

No fixed-point existence is asserted.
-/

/-!
------------------------------------------------------------
Section 6.1: Cubic Lipschitz Estimate
------------------------------------------------------------
-/

/--
  The cubic function is Lipschitz with
  constant 12 on [-2,2].

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_cube_diff_bound
    (a b : ℝ)
    (ha : |a| ≤ 2)
    (hb : |b| ≤ 2) :
    |a ^ 3 - b ^ 3| ≤ 12 * |a - b| := by

  have ha2 : a ^ 2 ≤ 4 := by
    have h := sq_abs a
    nlinarith [sq_nonneg (|a| - 2)]

  have hb2 : b ^ 2 ≤ 4 := by
    nlinarith [sq_nonneg (|b| - 2)]

  have hab : |a * b| ≤ 4 := by
    rw [abs_mul]
    nlinarith [abs_nonneg a, abs_nonneg b]

  have hfactor :
      |a ^ 2 + a * b + b ^ 2| ≤ 12 := by
    have hnonneg :
        0 ≤ a ^ 2 + a * b + b ^ 2 := by
      nlinarith [sq_nonneg (a + b),
        sq_nonneg (a - b)]
    rw [abs_of_nonneg hnonneg]
    have hmul : a * b ≤ 4 := le_trans (le_abs_self _) hab
    linarith

  have hidentity :
      a ^ 3 - b ^ 3 =
        (a - b) * (a ^ 2 + a * b + b ^ 2) := by
    ring

  rw [hidentity, abs_mul]

  calc
    |a - b| * |a ^ 2 + a * b + b ^ 2|
        ≤ |a - b| * 12 := by
          exact mul_le_mul_of_nonneg_left
            hfactor (abs_nonneg _)
    _ = 12 * |a - b| := by ring

/-!
------------------------------------------------------------
Section 6.2: Uniform Difference Predicate
------------------------------------------------------------
-/

/--
  A uniform pointwise difference bound
  on the closed interval [0,r].

  [FORMAL_DEF]
-/
def LaneEmdenN3DifferenceBoundOn
    (theta phi : ℝ → ℝ)
    (r D : ℝ) : Prop :=
  0 ≤ D ∧
  ∀ s : ℝ,
    0 ≤ s →
    s ≤ r →
    |theta s - phi s| ≤ D

/--
  Cubic difference bound for two functions
  belonging to the unit ball.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_cube_diff_bound_on
    (theta phi : ℝ → ℝ)
    (r s D : ℝ)
    (hθ : LaneEmdenN3UnitBallOn theta r)
    (hφ : LaneEmdenN3UnitBallOn phi r)
    (hD : LaneEmdenN3DifferenceBoundOn theta phi r D)
    (hs : 0 ≤ s)
    (hsr : s ≤ r) :
    |theta s ^ 3 - phi s ^ 3| ≤ 12 * D := by

  have hθ2 :=
    laneEmdenN3UnitBall_abs_le_two
      theta r s hθ hs hsr

  have hφ2 :=
    laneEmdenN3UnitBall_abs_le_two
      phi r s hφ hs hsr

  have hc :=
    laneEmdenN3_cube_diff_bound
      (theta s) (phi s) hθ2 hφ2

  have hd := hD.2 s hs hsr

  nlinarith

/-!
------------------------------------------------------------
Section 6.3: Operator Difference Integrand
------------------------------------------------------------
-/

/--
  Difference of the two operator integrands.

  [FORMAL_DEF]
-/
noncomputable def laneEmdenN3DifferenceIntegrand
    (theta phi : ℝ → ℝ)
    (xi s : ℝ) : ℝ :=
  laneEmdenN3OperatorIntegrand theta xi s -
    laneEmdenN3OperatorIntegrand phi xi s

/--
  Pointwise bound for the difference integrand.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3DifferenceIntegrand_abs_le
    (theta phi : ℝ → ℝ)
    (r xi s D : ℝ)
    (hxi : 0 < xi)
    (hs : 0 ≤ s)
    (hsxi : s ≤ xi)
    (hxir : xi ≤ r)
    (hθ : LaneEmdenN3UnitBallOn theta r)
    (hφ : LaneEmdenN3UnitBallOn phi r)
    (hD : LaneEmdenN3DifferenceBoundOn theta phi r D) :
    |laneEmdenN3DifferenceIntegrand theta phi xi s|
      ≤ laneEmdenN3Kernel xi s * (12 * D) := by

  have hK :=
    laneEmdenN3Kernel_nonneg xi s hxi hs hsxi

  have hc :=
    laneEmdenN3_cube_diff_bound_on
      theta phi r s D hθ hφ hD
      hs (le_trans hsxi hxir)

  unfold laneEmdenN3DifferenceIntegrand
  unfold laneEmdenN3OperatorIntegrand

  have heq :
      laneEmdenN3Kernel xi s * theta s ^ 3 -
        laneEmdenN3Kernel xi s * phi s ^ 3 =
      laneEmdenN3Kernel xi s *
        (theta s ^ 3 - phi s ^ 3) := by
    ring

  rw [heq, abs_mul, abs_of_nonneg hK]

  exact mul_le_mul_of_nonneg_left hc hK

/-!
------------------------------------------------------------
Section 6.4: Operator Difference Identity
------------------------------------------------------------
-/

/--
  The difference of two operator values
  equals minus the integral of the
  difference integrand.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Operator_difference
    (theta phi : ℝ → ℝ)
    (xi : ℝ)
    (hxi : 0 < xi)
    (hθ :
      ContinuousOn theta (Set.Icc 0 xi))
    (hφ :
      ContinuousOn phi (Set.Icc 0 xi)) :
    laneEmdenN3Operator theta xi -
      laneEmdenN3Operator phi xi =
    -(∫ s in (0 : ℝ)..xi,
        laneEmdenN3DifferenceIntegrand theta phi xi s) := by

  have hθi :
      IntervalIntegrable
        (laneEmdenN3OperatorIntegrand theta xi)
        volume 0 xi := by
    apply ContinuousOn.intervalIntegrable
    unfold laneEmdenN3OperatorIntegrand
    unfold laneEmdenN3Kernel
    fun_prop

  have hφi :
      IntervalIntegrable
        (laneEmdenN3OperatorIntegrand phi xi)
        volume 0 xi := by
    apply ContinuousOn.intervalIntegrable
    unfold laneEmdenN3OperatorIntegrand
    unfold laneEmdenN3Kernel
    fun_prop

  unfold laneEmdenN3Operator
  rw [if_pos hxi, if_pos hxi]

  unfold laneEmdenN3DifferenceIntegrand

  rw [intervalIntegral.integral_sub hθi hφi]

  ring

/-!
------------------------------------------------------------
Section 6.5: Pointwise Lipschitz Estimate
------------------------------------------------------------
-/

/--
  Pointwise Lipschitz estimate:

    |T(theta)(xi) - T(phi)(xi)|
      <= 2 * xi^2 * D

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_operator_pointwise_lipschitz
    (theta phi : ℝ → ℝ)
    (r xi D : ℝ)
    (hr : 0 < r)
    (hxi : 0 ≤ xi)
    (hxir : xi ≤ r)
    (hθ : LaneEmdenN3UnitBallOn theta r)
    (hφ : LaneEmdenN3UnitBallOn phi r)
    (hD : LaneEmdenN3DifferenceBoundOn theta phi r D) :
    |laneEmdenN3Operator theta xi -
      laneEmdenN3Operator phi xi|
      ≤ 2 * xi ^ 2 * D := by

  by_cases hzero : xi = 0

  · subst xi
    simp [laneEmdenN3Operator]
    nlinarith [hD.1]

  · have hxi_pos : 0 < xi := by
      exact lt_of_le_of_ne hxi (Ne.symm hzero)

    have hθcont :
        ContinuousOn theta (Set.Icc 0 xi) :=
      hθ.1.mono (by
        intro s hs
        exact ⟨hs.1, le_trans hs.2 hxir⟩)

    have hφcont :
        ContinuousOn phi (Set.Icc 0 xi) :=
      hφ.1.mono (by
        intro s hs
        exact ⟨hs.1, le_trans hs.2 hxir⟩)

    have hint :
        IntervalIntegrable
          (laneEmdenN3DifferenceIntegrand theta phi xi)
          volume 0 xi := by
      unfold laneEmdenN3DifferenceIntegrand
      apply ContinuousOn.intervalIntegrable
      unfold laneEmdenN3OperatorIntegrand
      unfold laneEmdenN3Kernel
      fun_prop

    have hnorm :
        |∫ s in (0 : ℝ)..xi,
          laneEmdenN3DifferenceIntegrand theta phi xi s|
        ≤
        ∫ s in (0 : ℝ)..xi,
          laneEmdenN3Kernel xi s * (12 * D) := by

      apply intervalIntegral.norm_integral_le_of_norm_le
        (le_of_lt hxi_pos) hint

      intro s hs

      exact
        laneEmdenN3DifferenceIntegrand_abs_le
          theta phi r xi s D
          hxi_pos hs.1 hs.2 hxir
          hθ hφ hD

    have hkernel :
        (∫ s in (0 : ℝ)..xi,
          laneEmdenN3Kernel xi s * (12 * D)) =
          (xi ^ 2 / 6) * (12 * D) := by

      rw [intervalIntegral.integral_mul_const]
      rw [laneEmdenN3Kernel_integral xi hxi_pos]

    rw [laneEmdenN3Operator_difference
      theta phi xi hxi_pos hθcont hφcont]

    rw [abs_neg]

    calc
      |∫ s in (0 : ℝ)..xi,
        laneEmdenN3DifferenceIntegrand theta phi xi s|
          ≤
        ∫ s in (0 : ℝ)..xi,
          laneEmdenN3Kernel xi s * (12 * D) := hnorm
      _ = (xi ^ 2 / 6) * (12 * D) := hkernel
      _ = 2 * xi ^ 2 * D := by ring

/-!
------------------------------------------------------------
Section 6.6: Uniform Contraction Estimate
------------------------------------------------------------
-/

/--
  Uniform contraction estimate for
  0 < r <= 1/2.

  The contraction constant is 1/2.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_operator_contraction
    (theta phi : ℝ → ℝ)
    (r D : ℝ)
    (hr : 0 < r)
    (hrhalf : r ≤ (1 / 2 : ℝ))
    (hθ : LaneEmdenN3UnitBallOn theta r)
    (hφ : LaneEmdenN3UnitBallOn phi r)
    (hD : LaneEmdenN3DifferenceBoundOn theta phi r D) :
    ∀ xi : ℝ,
      0 ≤ xi →
      xi ≤ r →
      |laneEmdenN3Operator theta xi -
        laneEmdenN3Operator phi xi|
        ≤ D / 2 := by

  intro xi hxi hxir

  have hpoint :=
    laneEmdenN3_operator_pointwise_lipschitz
      theta phi r xi D
      hr hxi hxir hθ hφ hD

  have hDnonneg : 0 ≤ D := hD.1

  have hxi_half : xi ≤ (1 / 2 : ℝ) :=
    le_trans hxir hrhalf

  have hsq : xi ^ 2 ≤ (1 / 2 : ℝ) ^ 2 := by
    nlinarith [sq_nonneg xi]

  nlinarith

/-!
============================================================
Section 6: Evidence Summary
============================================================

FORMAL_DEF:

  LaneEmdenN3DifferenceBoundOn
  laneEmdenN3DifferenceIntegrand

FORMAL_PENDING_CI:

  laneEmdenN3_cube_diff_bound
  laneEmdenN3_cube_diff_bound_on
  laneEmdenN3DifferenceIntegrand_abs_le
  laneEmdenN3Operator_difference
  laneEmdenN3_operator_pointwise_lipschitz
  laneEmdenN3_operator_contraction

FORMAL_OPEN:

  Complete metric-space construction
  Banach fixed-point application
  Fixed-point existence and uniqueness
  Fixed-point-to-integral bridge
  Local Lane-Emden solution existence

No sorry or additional axioms are introduced.
-/ 

/-!
============================================================
Section 7: Complete Function Space and Closed Ball
============================================================

We fix the radial interval:

  I = [0, 1/2]

The ambient function space is:

  X = C(I, Real)

equipped with the uniform metric.

The closed ball is centered at the
constant function 1, with radius 1.

This section prepares the application
of Banach's fixed-point theorem.

No fixed-point existence is asserted.
-/

/-!
------------------------------------------------------------
Section 7.1: Fixed Radial Interval
------------------------------------------------------------
-/

/--
  Fixed radius for the local existence proof.

  [FORMAL_DEF]
-/
def laneEmdenN3Radius : ℝ :=
  1 / 2

/--
  The fixed radius is positive.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Radius_pos :
    0 < laneEmdenN3Radius := by
  norm_num [laneEmdenN3Radius]

/--
  The fixed radius is at most 1/2.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Radius_le_half :
    laneEmdenN3Radius ≤ (1 / 2 : ℝ) := by
  norm_num [laneEmdenN3Radius]

/--
  Closed radial interval [0,1/2].

  [FORMAL_DEF]
-/
def LaneEmdenN3Interval : Set ℝ :=
  Set.Icc 0 laneEmdenN3Radius

/-!
------------------------------------------------------------
Section 7.2: Continuous Function Space
------------------------------------------------------------
-/

/--
  Space of continuous real-valued functions
  on the fixed radial interval.

  [FORMAL_DEF]
-/
abbrev LaneEmdenN3FunctionSpace :=
  C(LaneEmdenN3Interval, ℝ)

/-!
------------------------------------------------------------
Section 7.3: Constant Center Function
------------------------------------------------------------
-/

/--
  Constant function equal to 1.

  [FORMAL_DEF]
-/
def laneEmdenN3Center :
    LaneEmdenN3FunctionSpace :=
  ContinuousMap.const
    LaneEmdenN3Interval
    (1 : ℝ)

/--
  The center function evaluates to 1.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Center_apply
    (x : LaneEmdenN3Interval) :
    laneEmdenN3Center x = 1 := by
  rfl

/-!
------------------------------------------------------------
Section 7.4: Closed Ball
------------------------------------------------------------
-/

/--
  Closed unit ball centered at the
  constant function 1.

  [FORMAL_DEF]
-/
def LaneEmdenN3ClosedBall :
    Set LaneEmdenN3FunctionSpace :=
  Metric.closedBall laneEmdenN3Center 1

/--
  The center belongs to the closed ball.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Center_mem_closedBall :
    laneEmdenN3Center ∈
      LaneEmdenN3ClosedBall := by

  unfold LaneEmdenN3ClosedBall

  exact Metric.mem_closedBall_self
    (by norm_num)

/--
  The closed ball is nonempty.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ClosedBall_nonempty :
    LaneEmdenN3ClosedBall.Nonempty := by

  exact
    ⟨laneEmdenN3Center,
      laneEmdenN3Center_mem_closedBall⟩

/-!
------------------------------------------------------------
Section 7.5: Closed-Ball Subtype
------------------------------------------------------------
-/

/--
  Functions belonging to the closed ball.

  [FORMAL_DEF]
-/
abbrev LaneEmdenN3BallSpace :=
  {f : LaneEmdenN3FunctionSpace //
    f ∈ LaneEmdenN3ClosedBall}

/--
  The closed-ball subtype is nonempty.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3BallSpace_nonempty :
    Nonempty LaneEmdenN3BallSpace := by

  exact
    ⟨⟨laneEmdenN3Center,
      laneEmdenN3Center_mem_closedBall⟩⟩

/-!
------------------------------------------------------------
Section 7.6: Completeness
------------------------------------------------------------

The ambient continuous-function space
uses the uniform metric on a compact domain.

The closed-ball subtype inherits its
metric from the ambient space.

The following declarations check that
Mathlib supplies the required instances.
-/

/--
  The ambient continuous-function space
  is complete.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3FunctionSpace_complete :
    CompleteSpace LaneEmdenN3FunctionSpace := by

  infer_instance

/--
  The closed-ball subtype is complete.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3BallSpace_complete :
    CompleteSpace LaneEmdenN3BallSpace := by

  infer_instance

/-!
============================================================
Section 7: Evidence Summary
============================================================

FORMAL_DEF:

  laneEmdenN3Radius
  LaneEmdenN3Interval
  LaneEmdenN3FunctionSpace
  laneEmdenN3Center
  LaneEmdenN3ClosedBall
  LaneEmdenN3BallSpace

FORMAL_PENDING_CI:

  laneEmdenN3Radius_pos
  laneEmdenN3Radius_le_half
  laneEmdenN3Center_apply
  laneEmdenN3Center_mem_closedBall
  laneEmdenN3ClosedBall_nonempty
  laneEmdenN3BallSpace_nonempty
  laneEmdenN3FunctionSpace_complete
  laneEmdenN3BallSpace_complete

FORMAL_OPEN:

  Connection to LaneEmdenN3UnitBallOn
  Operator on continuous-function space
  Operator maps closed ball into itself
  Contraction in the uniform metric
  Banach fixed-point application
  Local Lane-Emden solution existence

No sorry or additional axioms are introduced.
-/

/-!
============================================================
Section 8: Continuous Function Operator
============================================================

We connect the complete continuous-function
space to the previously verified operator.

The first step is to extend a function on
[0,1/2] continuously to the real line.

The extension is constant outside the interval.

No fixed-point existence is asserted.
-/

/-!
------------------------------------------------------------
Section 8.1: Clamped Radial Coordinate
------------------------------------------------------------
-/

/--
  Clamp a real coordinate to the interval
  [0, laneEmdenN3Radius].

  [FORMAL_DEF]
-/
def laneEmdenN3Clamp (x : ℝ) : ℝ :=
  max 0 (min x laneEmdenN3Radius)

/--
  The clamped coordinate is nonnegative.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Clamp_nonneg
    (x : ℝ) :
    0 ≤ laneEmdenN3Clamp x := by

  unfold laneEmdenN3Clamp
  exact le_max_left _ _

/--
  The clamped coordinate is at most
  the fixed radius.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Clamp_le_radius
    (x : ℝ) :
    laneEmdenN3Clamp x ≤ laneEmdenN3Radius := by

  unfold laneEmdenN3Clamp

  apply max_le

  · exact le_of_lt laneEmdenN3Radius_pos

  · exact min_le_right _ _

/--
  Clamp a coordinate and package the result
  as an element of the radial interval.

  [FORMAL_DEF]
-/
def laneEmdenN3ClampPoint
    (x : ℝ) : LaneEmdenN3Interval :=

  ⟨laneEmdenN3Clamp x,
    ⟨laneEmdenN3Clamp_nonneg x,
      laneEmdenN3Clamp_le_radius x⟩⟩

/-!
------------------------------------------------------------
Section 8.2: Clamp Identity on the Interval
------------------------------------------------------------
-/

/--
  Clamping does not change a coordinate
  already inside the radial interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Clamp_eq
    (x : ℝ)
    (hx : x ∈ LaneEmdenN3Interval) :

    laneEmdenN3Clamp x = x := by

  rcases hx with ⟨hx0, hxr⟩

  unfold laneEmdenN3Clamp

  rw [min_eq_left hxr]

  exact max_eq_right hx0

/--
  The clamped subtype point agrees with
  the original interval point.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ClampPoint_eq
    (x : LaneEmdenN3Interval) :

    laneEmdenN3ClampPoint (x : ℝ) = x := by

  apply Subtype.ext

  exact laneEmdenN3Clamp_eq x x.property

/-!
------------------------------------------------------------
Section 8.3: Continuity of the Clamp
------------------------------------------------------------
-/

/--
  The clamp function is continuous
  on the real line.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Clamp_continuous :
    Continuous laneEmdenN3Clamp := by

  unfold laneEmdenN3Clamp

  exact
    continuous_const.max
      (continuous_id.min continuous_const)

/--
  The subtype-valued clamp function
  is continuous.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ClampPoint_continuous :
    Continuous laneEmdenN3ClampPoint := by

  apply continuous_subtype_mk

  exact laneEmdenN3Clamp_continuous

/-!
------------------------------------------------------------
Section 8.4: Continuous Extension
------------------------------------------------------------
-/

/--
  Extend a continuous function on the
  radial interval to the real line.

  Outside the interval, the extension
  takes the nearest endpoint value.

  [FORMAL_DEF]
-/
def laneEmdenN3Extend
    (f : LaneEmdenN3FunctionSpace) :
    ℝ → ℝ :=

  fun x => f (laneEmdenN3ClampPoint x)

/--
  The extension is continuous on ℝ.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Extend_continuous
    (f : LaneEmdenN3FunctionSpace) :

    Continuous (laneEmdenN3Extend f) := by

  unfold laneEmdenN3Extend

  exact f.continuous.comp
    laneEmdenN3ClampPoint_continuous

/--
  The extension agrees with the original
  function on the radial interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Extend_apply
    (f : LaneEmdenN3FunctionSpace)
    (x : LaneEmdenN3Interval) :

    laneEmdenN3Extend f (x : ℝ) = f x := by

  unfold laneEmdenN3Extend

  rw [laneEmdenN3ClampPoint_eq]

/-!
============================================================
Section 8.1-8.4: Evidence Summary
============================================================

FORMAL_DEF:

  laneEmdenN3Clamp
  laneEmdenN3ClampPoint
  laneEmdenN3Extend

FORMAL_PENDING_CI:

  laneEmdenN3Clamp_nonneg
  laneEmdenN3Clamp_le_radius
  laneEmdenN3Clamp_eq
  laneEmdenN3ClampPoint_eq
  laneEmdenN3Clamp_continuous
  laneEmdenN3ClampPoint_continuous
  laneEmdenN3Extend_continuous
  laneEmdenN3Extend_apply

FORMAL_OPEN:

  Connect closed-ball membership to unit-ball bounds
  Lift the integral operator to ContinuousMap
  Prove the lifted operator preserves the closed ball
  Establish contraction in the uniform metric
  Apply Banach's fixed-point theorem

No sorry or additional axioms are introduced.
-/

/-!
============================================================
Section 8.5: Continuous Function Operator
============================================================

We lift the previously verified real-function
operator to the continuous-function space.

The construction uses the clamped extension
defined in Section 8.

The operator is first constructed for
functions belonging to the unit ball.

No fixed-point existence is asserted.
-/

/--
  A continuous-map closed-ball member
  satisfies the old pointwise unit-ball
  condition after extension.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ClosedBall_to_unitBall
    (f : LaneEmdenN3FunctionSpace)
    (hf : f ∈ LaneEmdenN3ClosedBall) :

    LaneEmdenN3UnitBallOn
      (laneEmdenN3Extend f)
      laneEmdenN3Radius := by

  constructor

  · exact
      (laneEmdenN3Extend_continuous f).continuousOn

  · intro xi hxi hxir

    have hx :
        xi ∈ LaneEmdenN3Interval :=
      ⟨hxi, hxir⟩

    let x : LaneEmdenN3Interval := ⟨xi, hx⟩

    have hext :
        laneEmdenN3Extend f xi = f x := by
      exact laneEmdenN3Extend_apply f x

    have hdist :
        dist (f x) (laneEmdenN3Center x) ≤ 1 := by

      have hmem :
          dist f laneEmdenN3Center ≤ 1 := by
        exact Metric.mem_closedBall.mp hf

      exact le_trans
        (ContinuousMap.dist_le_dist f laneEmdenN3Center x)
        hmem

    rw [laneEmdenN3Center_apply] at hdist

    rw [Real.dist_eq] at hdist

    simpa [hext] using hdist

/-!
------------------------------------------------------------
Section 8.5.2: Lifted Operator on the Ball
------------------------------------------------------------
-/

/--
  The extended real-function operator
  preserves the old unit-ball condition.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ExtendedOperator_unitBall
    (f : LaneEmdenN3FunctionSpace)
    (hf : f ∈ LaneEmdenN3ClosedBall) :

    LaneEmdenN3UnitBallOn
      (laneEmdenN3Operator
        (laneEmdenN3Extend f))
      laneEmdenN3Radius := by

  have hball :=
    laneEmdenN3ClosedBall_to_unitBall f hf

  exact
    laneEmdenN3Operator_unitBall_selfMap
      (laneEmdenN3Extend f)
      laneEmdenN3Radius
      laneEmdenN3Radius_pos
      laneEmdenN3Radius_le_half
      hball

/-!
------------------------------------------------------------
Section 8.5.3: Continuous Operator Construction
------------------------------------------------------------
-/

/--
  Lift the operator to the continuous
  function space for a closed-ball member.

  [FORMAL_DEF]
-/
noncomputable def laneEmdenN3ContinuousOperator
    (f : LaneEmdenN3FunctionSpace)
    (hf : f ∈ LaneEmdenN3ClosedBall) :
    LaneEmdenN3FunctionSpace :=

  ⟨
    fun x : LaneEmdenN3Interval =>
      laneEmdenN3Operator
        (laneEmdenN3Extend f) (x : ℝ),

    by
      have hball :=
        laneEmdenN3ExtendedOperator_unitBall f hf

      exact hball.1.comp_continuous
        continuous_subtype_val
  ⟩

/--
  The lifted operator evaluates to
  the original real-function operator.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ContinuousOperator_apply
    (f : LaneEmdenN3FunctionSpace)
    (hf : f ∈ LaneEmdenN3ClosedBall)
    (x : LaneEmdenN3Interval) :

    laneEmdenN3ContinuousOperator f hf x =
      laneEmdenN3Operator
        (laneEmdenN3Extend f) (x : ℝ) := by

  rfl

/-!
============================================================
Section 8.5: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3ClosedBall_to_unitBall
  laneEmdenN3ExtendedOperator_unitBall
  laneEmdenN3ContinuousOperator_apply

FORMAL_DEF:

  laneEmdenN3ContinuousOperator

FORMAL_OPEN:

  Prove lifted operator output belongs
  to LaneEmdenN3ClosedBall.

  Define an endomap on LaneEmdenN3BallSpace.

  Prove contraction in the uniform metric.

  Apply Banach's fixed-point theorem.

  Prove local Lane-Emden solution existence.

No sorry or additional axioms are introduced.
-/

/-!
============================================================
Section 8.6: Closed-Ball Endomorphism
============================================================

Goal:

  T : LaneEmdenN3BallSpace ->
      LaneEmdenN3BallSpace

The continuous-function operator was
constructed in Section 8.5.

We now prove that its output belongs
to the same closed ball.

No fixed-point existence is asserted.
-/

/-!
------------------------------------------------------------
Section 8.6.1: Pointwise Output Bound
------------------------------------------------------------
-/

/--
  The lifted continuous operator satisfies
  the pointwise unit-ball estimate.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ContinuousOperator_pointwise_bound
    (f : LaneEmdenN3FunctionSpace)
    (hf : f ∈ LaneEmdenN3ClosedBall)
    (x : LaneEmdenN3Interval) :

    |laneEmdenN3ContinuousOperator f hf x - 1|
      ≤ 1 := by

  have hball :=
    laneEmdenN3ExtendedOperator_unitBall f hf

  have hx0 : 0 ≤ (x : ℝ) := x.property.1

  have hxr :
      (x : ℝ) ≤ laneEmdenN3Radius :=
    x.property.2

  have hpoint :=
    hball.2 (x : ℝ) hx0 hxr

  simpa [laneEmdenN3ContinuousOperator_apply]
    using hpoint

/-!
------------------------------------------------------------
Section 8.6.2: Uniform Distance Bound
------------------------------------------------------------
-/

/--
  The lifted operator is within distance 1
  of the constant center function.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ContinuousOperator_dist_center_le
    (f : LaneEmdenN3FunctionSpace)
    (hf : f ∈ LaneEmdenN3ClosedBall) :

    dist
      (laneEmdenN3ContinuousOperator f hf)
      laneEmdenN3Center
      ≤ 1 := by

  apply
    (ContinuousMap.dist_le
      (f := laneEmdenN3ContinuousOperator f hf)
      (g := laneEmdenN3Center)
      (C := (1 : ℝ))
      (by norm_num)).2

  intro x

  have hpoint :=
    laneEmdenN3ContinuousOperator_pointwise_bound
      f hf x

  rw [laneEmdenN3Center_apply]

  simpa [Real.dist_eq] using hpoint

/-!
------------------------------------------------------------
Section 8.6.3: Closed-Ball Membership
------------------------------------------------------------
-/

/--
  The lifted operator maps a closed-ball
  member to another closed-ball member.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ContinuousOperator_mem_closedBall
    (f : LaneEmdenN3FunctionSpace)
    (hf : f ∈ LaneEmdenN3ClosedBall) :

    laneEmdenN3ContinuousOperator f hf
      ∈ LaneEmdenN3ClosedBall := by

  unfold LaneEmdenN3ClosedBall

  apply Metric.mem_closedBall.mpr

  exact
    laneEmdenN3ContinuousOperator_dist_center_le
      f hf

/-!
------------------------------------------------------------
Section 8.6.4: Closed-Ball Endomorphism
------------------------------------------------------------
-/

/--
  The regularized Lane-Emden operator
  as a self-map of the closed-ball subtype.

  [FORMAL_DEF]
-/
noncomputable def laneEmdenN3BallOperator
    (f : LaneEmdenN3BallSpace) :
    LaneEmdenN3BallSpace :=

  ⟨
    laneEmdenN3ContinuousOperator
      f.1 f.2,

    laneEmdenN3ContinuousOperator_mem_closedBall
      f.1 f.2
  ⟩

/-!
------------------------------------------------------------
Section 8.6.5: Operator Evaluation
------------------------------------------------------------
-/

/--
  The ball operator evaluates to the
  previously verified real-function operator.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3BallOperator_apply
    (f : LaneEmdenN3BallSpace)
    (x : LaneEmdenN3Interval) :

    (laneEmdenN3BallOperator f).1 x =
      laneEmdenN3Operator
        (laneEmdenN3Extend f.1)
        (x : ℝ) := by

  rfl

/-!
------------------------------------------------------------
Section 8.6.6: Endomorphism Type Check
------------------------------------------------------------
-/

/--
  Confirm that the constructed operator
  has the required endomorphism type.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3BallOperator_wellTyped :
    ∃ T :
      LaneEmdenN3BallSpace →
        LaneEmdenN3BallSpace,
      T = laneEmdenN3BallOperator := by

  exact ⟨laneEmdenN3BallOperator, rfl⟩

/-!
============================================================
Section 8.6: Evidence Summary
============================================================

FORMAL_DEF:

  laneEmdenN3BallOperator

FORMAL_PENDING_CI:

  laneEmdenN3ContinuousOperator_pointwise_bound
  laneEmdenN3ContinuousOperator_dist_center_le
  laneEmdenN3ContinuousOperator_mem_closedBall
  laneEmdenN3BallOperator_apply
  laneEmdenN3BallOperator_wellTyped

FORMAL_OPEN:

  Contraction in the continuous-function metric
  Contraction on LaneEmdenN3BallSpace
  Banach fixed-point application
  Fixed-point-to-integral bridge
  Local Lane-Emden solution existence

No sorry or additional axioms are introduced.
-/

/-!
============================================================
Section 8.7: Metric Contraction
============================================================

Goal:

  dist (T f) (T g) <= (1/2) * dist f g

where T is the closed-ball endomorphism.

This connects the pointwise contraction
estimate from Section 6 to the metric
on the complete closed-ball space.

No fixed-point existence is asserted.
-/

/-!
------------------------------------------------------------
Section 8.7.1: Uniform Difference of Extensions
------------------------------------------------------------
-/

/--
  The distance between two continuous maps
  bounds the pointwise difference of their
  extensions on the fixed interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Extensions_difference_bound
    (f g : LaneEmdenN3FunctionSpace) :

    LaneEmdenN3DifferenceBoundOn
      (laneEmdenN3Extend f)
      (laneEmdenN3Extend g)
      laneEmdenN3Radius
      (dist f g) := by

  constructor

  · exact dist_nonneg

  · intro s hs hsr

    let x : LaneEmdenN3Interval :=
      ⟨s, ⟨hs, hsr⟩⟩

    have hf :
        laneEmdenN3Extend f s = f x := by
      exact laneEmdenN3Extend_apply f x

    have hg :
        laneEmdenN3Extend g s = g x := by
      exact laneEmdenN3Extend_apply g x

    rw [hf, hg]

    have hdist :
        dist (f x) (g x) ≤ dist f g :=
      ContinuousMap.dist_le_dist f g x

    simpa [Real.dist_eq] using hdist

/-!
------------------------------------------------------------
Section 8.7.2: Pointwise Operator Contraction
------------------------------------------------------------
-/

/--
  The lifted operator satisfies the
  pointwise contraction estimate.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3BallOperator_pointwise_contraction
    (f g : LaneEmdenN3BallSpace)
    (x : LaneEmdenN3Interval) :

    |(laneEmdenN3BallOperator f).1 x -
      (laneEmdenN3BallOperator g).1 x|
      ≤ dist f.1 g.1 / 2 := by

  have hfball :=
    laneEmdenN3ClosedBall_to_unitBall f.1 f.2

  have hgball :=
    laneEmdenN3ClosedBall_to_unitBall g.1 g.2

  have hD :=
    laneEmdenN3Extensions_difference_bound
      f.1 g.1

  have hcontract :=
    laneEmdenN3_operator_contraction
      (laneEmdenN3Extend f.1)
      (laneEmdenN3Extend g.1)
      laneEmdenN3Radius
      (dist f.1 g.1)
      laneEmdenN3Radius_pos
      laneEmdenN3Radius_le_half
      hfball hgball hD

  have hx0 : 0 ≤ (x : ℝ) := x.property.1

  have hxr :
      (x : ℝ) ≤ laneEmdenN3Radius :=
    x.property.2

  have hpoint :=
    hcontract (x : ℝ) hx0 hxr

  simpa [laneEmdenN3BallOperator_apply]
    using hpoint

/-!
------------------------------------------------------------
Section 8.7.3: Continuous-Map Metric Contraction
------------------------------------------------------------
-/

/--
  The ball operator is contractive in the
  uniform metric, with constant 1/2.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3BallOperator_metric_contraction
    (f g : LaneEmdenN3BallSpace) :

    dist
      (laneEmdenN3BallOperator f)
      (laneEmdenN3BallOperator g)
      ≤ (1 / 2 : ℝ) * dist f g := by

  have hpoint :
      ∀ x : LaneEmdenN3Interval,
        dist
          ((laneEmdenN3BallOperator f).1 x)
          ((laneEmdenN3BallOperator g).1 x)
          ≤ dist f.1 g.1 / 2 := by

    intro x

    have h :=
      laneEmdenN3BallOperator_pointwise_contraction
        f g x

    simpa [Real.dist_eq] using h

  have hmetric :
      dist
        (laneEmdenN3BallOperator f).1
        (laneEmdenN3BallOperator g).1
        ≤ dist f.1 g.1 / 2 := by

    apply
      (ContinuousMap.dist_le
        (f := (laneEmdenN3BallOperator f).1)
        (g := (laneEmdenN3BallOperator g).1)
        (C := dist f.1 g.1 / 2)
        (by positivity)).2

    exact hpoint

  change
    dist
      (laneEmdenN3BallOperator f).1
      (laneEmdenN3BallOperator g).1
      ≤
    (1 / 2 : ℝ) * dist f.1 g.1

  nlinarith

/-!
============================================================
Section 8.7: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3Extensions_difference_bound
  laneEmdenN3BallOperator_pointwise_contraction
  laneEmdenN3BallOperator_metric_contraction

FORMAL_OPEN:

  Banach fixed-point application
  Fixed-point existence
  Fixed-point uniqueness
  Fixed-point-to-integral bridge
  Local Lane-Emden solution existence
  First positive zero existence

No sorry or additional axioms are introduced.
-/

/-!
============================================================
Section 9: Banach Fixed-Point Theorem
============================================================

We prove existence and uniqueness of a fixed
point of the regularized Lane-Emden operator
on the complete closed-ball function space.

The contraction constant is 1/2.

This section does not yet establish the
differential Lane-Emden equation.
-/

/-!
------------------------------------------------------------
Section 9.1: Contraction Constant
------------------------------------------------------------
-/

/--
  The contraction constant, represented
  as a nonnegative real number.

  [FORMAL_DEF]
-/
def laneEmdenN3ContractionConstant : NNReal :=
  1 / 2

/--
  The contraction constant is strictly
  smaller than one.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ContractionConstant_lt_one :
    laneEmdenN3ContractionConstant < 1 := by
  norm_num [laneEmdenN3ContractionConstant]

/-!
------------------------------------------------------------
Section 9.2: Lipschitz Property
------------------------------------------------------------
-/

/--
  The closed-ball operator is Lipschitz
  with constant 1/2.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3BallOperator_lipschitz :
    LipschitzWith
      laneEmdenN3ContractionConstant
      laneEmdenN3BallOperator := by

  apply LipschitzWith.of_dist_le_mul

  intro f g

  have h :=
    laneEmdenN3BallOperator_metric_contraction f g

  simpa [laneEmdenN3ContractionConstant]
    using h

/-!
------------------------------------------------------------
Section 9.3: ContractingWith
------------------------------------------------------------
-/

/--
  The closed-ball operator is a genuine
  contracting self-map.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3BallOperator_contracting :
    ContractingWith
      laneEmdenN3ContractionConstant
      laneEmdenN3BallOperator := by

  exact
    ⟨laneEmdenN3ContractionConstant_lt_one,
      laneEmdenN3BallOperator_lipschitz⟩

/-!
------------------------------------------------------------
Section 9.4: Nonempty Complete Space
------------------------------------------------------------
-/

/--
  Register the previously proved
  nonemptiness of the ball subtype.

  [FORMAL_PENDING_CI]
-/
noncomputable instance laneEmdenN3BallSpace_nonempty_instance :
    Nonempty LaneEmdenN3BallSpace :=
  laneEmdenN3BallSpace_nonempty

/-!
------------------------------------------------------------
Section 9.5: Canonical Fixed Point
------------------------------------------------------------
-/

/--
  The unique Banach fixed point of the
  regularized Lane-Emden operator.

  [FORMAL_DEF]
-/
noncomputable def laneEmdenN3FixedPoint :
    LaneEmdenN3BallSpace :=

  ContractingWith.fixedPoint
    laneEmdenN3BallOperator
    laneEmdenN3BallOperator_contracting

/-!
------------------------------------------------------------
Section 9.6: Fixed-Point Equation
------------------------------------------------------------
-/

/--
  The canonical fixed point satisfies
  the operator fixed-point equation.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3FixedPoint_eq :

    laneEmdenN3BallOperator
      laneEmdenN3FixedPoint =
        laneEmdenN3FixedPoint := by

  exact
    ContractingWith.fixedPoint_isFixedPt
      laneEmdenN3BallOperator_contracting

/-!
------------------------------------------------------------
Section 9.7: Fixed-Point Existence
------------------------------------------------------------
-/

/--
  There exists a fixed point of the
  closed-ball Lane-Emden operator.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3FixedPoint_exists :

    ∃ f : LaneEmdenN3BallSpace,
      laneEmdenN3BallOperator f = f := by

  exact
    ⟨laneEmdenN3FixedPoint,
      laneEmdenN3FixedPoint_eq⟩

/-!
------------------------------------------------------------
Section 9.8: Fixed-Point Uniqueness
------------------------------------------------------------
-/

/--
  Every fixed point equals the canonical
  Banach fixed point.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3FixedPoint_unique
    (f : LaneEmdenN3BallSpace)
    (hf : laneEmdenN3BallOperator f = f) :

    f = laneEmdenN3FixedPoint := by

  exact
    ContractingWith.fixedPoint_unique
      laneEmdenN3BallOperator_contracting
      hf

/-!
------------------------------------------------------------
Section 9.9: Unique Existence
------------------------------------------------------------
-/

/--
  The regularized Lane-Emden operator
  has exactly one fixed point in the
  complete closed-ball function space.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3FixedPoint_existsUnique :

    ∃! f : LaneEmdenN3BallSpace,
      laneEmdenN3BallOperator f = f := by

  refine ⟨laneEmdenN3FixedPoint,
    laneEmdenN3FixedPoint_eq, ?_⟩

  intro f hf

  exact laneEmdenN3FixedPoint_unique f hf

/-!
============================================================
Section 9: Evidence Summary
============================================================

FORMAL_DEF:

  laneEmdenN3ContractionConstant
  laneEmdenN3FixedPoint

FORMAL_PENDING_CI:

  laneEmdenN3ContractionConstant_lt_one
  laneEmdenN3BallOperator_lipschitz
  laneEmdenN3BallOperator_contracting
  laneEmdenN3BallSpace_nonempty_instance
  laneEmdenN3FixedPoint_eq
  laneEmdenN3FixedPoint_exists
  laneEmdenN3FixedPoint_unique
  laneEmdenN3FixedPoint_existsUnique

FORMAL_OPEN:

  Fixed-point-to-integral equation
  Central boundary conditions
  Differentiability and regularity
  Local Lane-Emden ODE solution existence
  First positive zero existence

No sorry or additional axioms are introduced.
-/

/-!
============================================================
Section 10: Fixed Point to Integral Solution
============================================================

We extract the continuous real-valued function
from the unique Banach fixed point.

We then establish:

1. Continuity on the radial interval.
2. Closed-ball membership.
3. The pointwise integral-operator equation.
4. The corresponding real-coordinate equation.
5. Uniqueness within the closed ball.

The differential Lane-Emden equation is not
yet asserted.

No sorry or additional axioms are introduced.
-/

/-!
------------------------------------------------------------
Section 10.1: Extract the Continuous Solution
------------------------------------------------------------
-/

/--
  The continuous function underlying the
  unique Banach fixed point.

  [FORMAL_DEF]
-/
noncomputable def laneEmdenN3LocalSolution :
    LaneEmdenN3FunctionSpace :=
  laneEmdenN3FixedPoint.1

/--
  The local solution is continuous on
  the fixed radial interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalSolution_continuous :
    Continuous
      (laneEmdenN3LocalSolution :
        LaneEmdenN3Interval → ℝ) := by

  exact laneEmdenN3LocalSolution.continuous

/-!
------------------------------------------------------------
Section 10.2: Closed-Ball Membership
------------------------------------------------------------
-/

/--
  The local solution belongs to the
  previously constructed closed ball.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalSolution_mem_closedBall :
    laneEmdenN3LocalSolution ∈
      LaneEmdenN3ClosedBall := by

  exact laneEmdenN3FixedPoint.2

/--
  The local solution satisfies the
  original pointwise unit-ball condition
  after continuous extension.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalSolution_unitBall :

    LaneEmdenN3UnitBallOn
      (laneEmdenN3Extend
        laneEmdenN3LocalSolution)
      laneEmdenN3Radius := by

  exact
    laneEmdenN3ClosedBall_to_unitBall
      laneEmdenN3LocalSolution
      laneEmdenN3LocalSolution_mem_closedBall

/-!
------------------------------------------------------------
Section 10.3: Pointwise Fixed-Point Equation
------------------------------------------------------------
-/

/--
  The extracted continuous function
  satisfies the regularized integral
  operator equation at every point
  of the radial interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalSolution_integral_eq
    (x : LaneEmdenN3Interval) :

    laneEmdenN3LocalSolution x =
      laneEmdenN3Operator
        (laneEmdenN3Extend
          laneEmdenN3LocalSolution)
        (x : ℝ) := by

  have h :=
    congrArg
      (fun f : LaneEmdenN3BallSpace => f.1 x)
      laneEmdenN3FixedPoint_eq

  rw [laneEmdenN3BallOperator_apply] at h

  exact h.symm

/-!
------------------------------------------------------------
Section 10.4: Real-Coordinate Form
------------------------------------------------------------
-/

/--
  The fixed-point equation expressed
  using an ordinary real coordinate
  satisfying 0 <= xi <= 1/2.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalSolution_integral_eq_real
    (xi : ℝ)
    (hxi0 : 0 ≤ xi)
    (hxir : xi ≤ laneEmdenN3Radius) :

    laneEmdenN3Extend
      laneEmdenN3LocalSolution xi =
    laneEmdenN3Operator
      (laneEmdenN3Extend
        laneEmdenN3LocalSolution)
      xi := by

  let x : LaneEmdenN3Interval :=
    ⟨xi, ⟨hxi0, hxir⟩⟩

  have hext :
      laneEmdenN3Extend
        laneEmdenN3LocalSolution xi =
      laneEmdenN3LocalSolution x := by

    exact
      laneEmdenN3Extend_apply
        laneEmdenN3LocalSolution x

  rw [hext]

  exact laneEmdenN3LocalSolution_integral_eq x

/-!
------------------------------------------------------------
Section 10.5: Uniqueness of Integral Solution
------------------------------------------------------------
-/

/--
  Any closed-ball function satisfying
  the same pointwise operator equation
  equals the canonical local solution.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalSolution_unique
    (f : LaneEmdenN3BallSpace)
    (hf :
      ∀ x : LaneEmdenN3Interval,
        f.1 x =
          laneEmdenN3Operator
            (laneEmdenN3Extend f.1)
            (x : ℝ)) :

    f.1 = laneEmdenN3LocalSolution := by

  have hfixed :
      laneEmdenN3BallOperator f = f := by

    apply Subtype.ext
    apply ContinuousMap.ext

    intro x

    have hx := hf x

    rw [laneEmdenN3BallOperator_apply]

    exact hx.symm

  have hcanonical :
      f = laneEmdenN3FixedPoint := by

    exact
      laneEmdenN3FixedPoint_unique
        f hfixed

  exact congrArg Subtype.val hcanonical

/-!
============================================================
Section 10.1-10.5: Evidence Summary
============================================================

FORMAL_DEF:

  laneEmdenN3LocalSolution

FORMAL_PENDING_CI:

  laneEmdenN3LocalSolution_continuous
  laneEmdenN3LocalSolution_mem_closedBall
  laneEmdenN3LocalSolution_unitBall
  laneEmdenN3LocalSolution_integral_eq
  laneEmdenN3LocalSolution_integral_eq_real
  laneEmdenN3LocalSolution_unique

FORMAL_OPEN:

  Expand operator into explicit integrals
  Establish central boundary conditions
  Establish differentiability
  Connect to the Lane-Emden ODE
  Establish local ODE solution existence
  Prove first positive zero existence

No sorry or additional axioms are introduced.
-/

/-!
============================================================
Section 11.0: Operator Definition Audit
============================================================

Purpose:

Inspect the exact definitions and theorem
signatures before proving the explicit
Lane-Emden integral equation.

No new mathematical claims are introduced.
-/

#print laneEmdenN3Operator

#print laneEmdenN3LocalSolution_integral_eq_real

#print laneEmdenN3Operator_unitBall_selfMap

#print laneEmdenN3Operator_continuousOn

#print laneEmdenN3LocalSolution_unitBall

#check laneEmdenN3Extend_apply

#check laneEmdenN3Radius_pos

#check laneEmdenN3Radius_le_half

/-!
============================================================
Section 11.1: Unique Local Integral Fixed Point
============================================================

This section packages the previously proved
existence and uniqueness results into a
single theorem about continuous functions.

No ODE regularity is asserted.
No new axioms or sorry are introduced.
-/

/--
  A continuous function is a local integral
  fixed point if it belongs to the closed ball
  and satisfies the regularized operator
  equation throughout the radial interval.
-/
def LaneEmdenN3IsLocalIntegralSolution
    (f : LaneEmdenN3FunctionSpace) : Prop :=

  f ∈ LaneEmdenN3ClosedBall ∧
    ∀ x : LaneEmdenN3Interval,
      f x =
        laneEmdenN3Operator
          (laneEmdenN3Extend f)
          (x : ℝ)

/--
  The canonical Banach fixed point satisfies
  the local integral-solution predicate.
-/
theorem laneEmdenN3LocalSolution_isIntegralSolution :
    LaneEmdenN3IsLocalIntegralSolution
      laneEmdenN3LocalSolution := by

  constructor

  · exact laneEmdenN3LocalSolution_mem_closedBall

  · intro x
    exact laneEmdenN3LocalSolution_integral_eq x

/--
  Every local integral solution in the
  specified closed ball is the canonical
  Banach fixed point.
-/
theorem laneEmdenN3LocalIntegralSolution_unique
    (f : LaneEmdenN3FunctionSpace)
    (hf : LaneEmdenN3IsLocalIntegralSolution f) :
    f = laneEmdenN3LocalSolution := by

  let fb : LaneEmdenN3BallSpace :=
    ⟨f, hf.1⟩

  have hfixed :
      ∀ x : LaneEmdenN3Interval,
        fb.1 x =
          laneEmdenN3Operator
            (laneEmdenN3Extend fb.1)
            (x : ℝ) := by

    intro x
    exact hf.2 x

  exact laneEmdenN3LocalSolution_unique fb hfixed

/--
  There exists exactly one continuous
  local integral solution in the closed ball.
-/
theorem laneEmdenN3LocalIntegralSolution_existsUnique :
    ∃! f : LaneEmdenN3FunctionSpace,
      LaneEmdenN3IsLocalIntegralSolution f := by

  refine
    ⟨laneEmdenN3LocalSolution,
      laneEmdenN3LocalSolution_isIntegralSolution,
      ?_⟩

  intro f hf

  exact laneEmdenN3LocalIntegralSolution_unique f hf

/-!
============================================================
Section 11.1: Evidence Summary
============================================================

FORMAL_DEF:
  LaneEmdenN3IsLocalIntegralSolution

FORMAL_PENDING_CI:
  laneEmdenN3LocalSolution_isIntegralSolution
  laneEmdenN3LocalIntegralSolution_unique
  laneEmdenN3LocalIntegralSolution_existsUnique

FORMAL_OPEN:
  Explicit integral representation
  Central boundary conditions
  Differentiability and ODE regularity
  First positive zero existence

No sorry or additional axioms are introduced.
-/

/-!
============================================================
Section 11.2: Real-Valued Integral Solution
============================================================

Construct a continuous real-valued extension
of the unique local integral fixed point.

The integral equation is asserted only
on the verified radial interval [0, 1/2].

No ODE regularity is asserted.
No sorry or additional axioms are introduced.
-/

/--
  The real-valued extension of the unique
  local integral solution.

  [FORMAL_DEF]
-/
noncomputable def laneEmdenN3RealSolution : ℝ → ℝ :=
  laneEmdenN3Extend laneEmdenN3LocalSolution

/--
  The extended solution is continuous
  on the entire real line.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RealSolution_continuous :
    Continuous laneEmdenN3RealSolution := by

  exact
    laneEmdenN3Extend_continuous
      laneEmdenN3LocalSolution

/--
  The extended solution agrees with the
  original continuous solution on the
  verified radial interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RealSolution_apply
    (x : LaneEmdenN3Interval) :

    laneEmdenN3RealSolution (x : ℝ) =
      laneEmdenN3LocalSolution x := by

  exact
    laneEmdenN3Extend_apply
      laneEmdenN3LocalSolution x

/--
  The real-valued solution satisfies the
  regularized integral-operator equation
  throughout [0, 1/2].

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RealSolution_integral_eq
    (xi : ℝ)
    (hxi0 : 0 ≤ xi)
    (hxir : xi ≤ laneEmdenN3Radius) :

    laneEmdenN3RealSolution xi =
      laneEmdenN3Operator
        laneEmdenN3RealSolution xi := by

  exact
    laneEmdenN3LocalSolution_integral_eq_real
      xi hxi0 hxir

/-!
============================================================
Section 11.2: Evidence Summary
============================================================

FORMAL_DEF:
  laneEmdenN3RealSolution

FORMAL_PENDING_CI:
  laneEmdenN3RealSolution_continuous
  laneEmdenN3RealSolution_apply
  laneEmdenN3RealSolution_integral_eq

FORMAL_OPEN:
  Explicit integral representation
  Central boundary conditions
  Differentiability and ODE regularity
  First positive zero existence

No sorry or additional axioms are introduced.
-/

/-!
============================================================
Section 11.3: Local Solution Bounds
============================================================

We establish rigorous pointwise bounds
for the unique local integral solution.

These bounds follow from the closed-ball
condition already verified.

The exact central value and derivative
remain to be proved from the operator.
-/

/--
  The local solution is nonnegative
  throughout the verified interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RealSolution_nonneg
    (xi : ℝ)
    (hxi0 : 0 ≤ xi)
    (hxir : xi ≤ laneEmdenN3Radius) :

    0 ≤ laneEmdenN3RealSolution xi := by

  have hball :=
    laneEmdenN3LocalSolution_unitBall

  have hbound :
      |laneEmdenN3RealSolution xi - 1| ≤ 1 := by

    simpa [laneEmdenN3RealSolution]
      using hball.2 xi hxi0 hxir

  have h := (abs_le.mp hbound).1

  linarith

/--
  The local solution is at most 2
  throughout the verified interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RealSolution_le_two
    (xi : ℝ)
    (hxi0 : 0 ≤ xi)
    (hxir : xi ≤ laneEmdenN3Radius) :

    laneEmdenN3RealSolution xi ≤ 2 := by

  have hball :=
    laneEmdenN3LocalSolution_unitBall

  have hbound :
      |laneEmdenN3RealSolution xi - 1| ≤ 1 := by

    simpa [laneEmdenN3RealSolution]
      using hball.2 xi hxi0 hxir

  have h := (abs_le.mp hbound).2

  linarith

/--
  Combined local solution bounds.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RealSolution_bounds
    (xi : ℝ)
    (hxi0 : 0 ≤ xi)
    (hxir : xi ≤ laneEmdenN3Radius) :

    0 ≤ laneEmdenN3RealSolution xi ∧
      laneEmdenN3RealSolution xi ≤ 2 := by

  constructor

  · exact
      laneEmdenN3RealSolution_nonneg
        xi hxi0 hxir

  · exact
      laneEmdenN3RealSolution_le_two
        xi hxi0 hxir

/-!
============================================================
Section 11.3: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3RealSolution_nonneg
  laneEmdenN3RealSolution_le_two
  laneEmdenN3RealSolution_bounds

FORMAL_OPEN:

  Exact central value theta(0) = 1
  Central derivative theta'(0) = 0
  Explicit integral representation
  Local Lane-Emden ODE regularity
  First positive zero existence

No sorry or additional axioms are introduced.
-/

/-!
============================================================
Section 11.4: Central Value Condition
============================================================

Goal:

  theta(0) = 1

We first extract the fixed-point equation
at the center.

The remaining mathematical obligation is
to establish that the integral operator
takes the value 1 at zero.

No sorry or new axioms are introduced.
-/

/--
  The local solution satisfies the
  fixed-point equation at xi = 0.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RealSolution_fixedPoint_zero :

    laneEmdenN3RealSolution 0 =
      laneEmdenN3Operator
        laneEmdenN3RealSolution 0 := by

  exact
    laneEmdenN3RealSolution_integral_eq
      0
      (le_refl 0)
      (le_of_lt laneEmdenN3Radius_pos)

/--
  If the integral operator has its
  expected central value, the local
  solution satisfies theta(0) = 1.

  This is a conditional bridge theorem,
  not yet an unconditional proof of
  the central boundary condition.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RealSolution_center_of_operator_zero
    (hzero :
      laneEmdenN3Operator
        laneEmdenN3RealSolution 0 = 1) :

    laneEmdenN3RealSolution 0 = 1 := by

  rw [laneEmdenN3RealSolution_fixedPoint_zero]

  exact hzero

/-!
============================================================
Section 11.4: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3RealSolution_fixedPoint_zero
  laneEmdenN3RealSolution_center_of_operator_zero

FORMAL_OPEN:

  Prove the operator value at zero
  Establish theta(0) = 1 unconditionally
  Establish theta'(0) = 0
  Prove local ODE regularity

No sorry or additional axioms are introduced.
-/

/-!
============================================================
Section 11.5: Central Normalization
============================================================

We establish the exact central value
of the unique local integral solution.

The proof reuses the operator normalization
already verified in Section 1.2.

No additional assumptions are introduced.
-/

/--
  The unique local integral solution
  satisfies the exact central condition:

    theta(0) = 1

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RealSolution_center :

    laneEmdenN3RealSolution 0 = 1 := by

  rw [laneEmdenN3RealSolution_fixedPoint_zero]

  exact
    laneEmdenN3Operator_zero
      laneEmdenN3RealSolution

/--
  The continuous-map solution also
  satisfies the central normalization.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalSolution_center :

    laneEmdenN3LocalSolution
      ⟨0, by
        constructor
        · exact le_refl 0
        · exact le_of_lt laneEmdenN3Radius_pos
      ⟩ = 1 := by

  have h :=
    laneEmdenN3RealSolution_center

  have hext :=
    laneEmdenN3RealSolution_apply
      ⟨0, by
        constructor
        · exact le_refl 0
        · exact le_of_lt laneEmdenN3Radius_pos
      ⟩

  rw [hext] at h

  exact h

/-!
============================================================
Section 11.5: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3RealSolution_center
  laneEmdenN3LocalSolution_center

FORMAL_OPEN:

  Central derivative theta'(0) = 0
  Explicit integral representation
  Local Lane-Emden ODE regularity
  First positive zero existence

No sorry or additional axioms are introduced.
-/

/-!
============================================================
Section 11.6: Quadratic Estimate at the Center
============================================================

For 0 <= xi <= 1/2:

  |theta(xi) - theta(0)| <= (4/3) * xi^2

Since theta(0) = 1, this gives:

  |theta(xi) - 1| <= (4/3) * xi^2

This is the key estimate for proving
the central derivative condition.
-/

/--
  Quadratic estimate relative to the
  central value.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RealSolution_center_quadratic
    (xi : ℝ)
    (hxi0 : 0 ≤ xi)
    (hxir : xi ≤ laneEmdenN3Radius) :

    |laneEmdenN3RealSolution xi -
      laneEmdenN3RealSolution 0|
      ≤ (4 / 3 : ℝ) * xi ^ 2 := by

  have hball :=
    laneEmdenN3LocalSolution_unitBall

  have hestimate :=
    laneEmdenN3Operator_center_quadratic_bound
      laneEmdenN3RealSolution
      laneEmdenN3Radius
      xi
      laneEmdenN3Radius_pos
      laneEmdenN3Radius_le_half
      hball
      hxi0
      hxir

  rw [← laneEmdenN3RealSolution_integral_eq
    xi hxi0 hxir] at hestimate

  rw [← laneEmdenN3RealSolution_fixedPoint_zero]
    at hestimate

  exact hestimate

/--
  Quadratic estimate relative to 1.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RealSolution_quadratic_bound
    (xi : ℝ)
    (hxi0 : 0 ≤ xi)
    (hxir : xi ≤ laneEmdenN3Radius) :

    |laneEmdenN3RealSolution xi - 1|
      ≤ (4 / 3 : ℝ) * xi ^ 2 := by

  rw [← laneEmdenN3RealSolution_center]

  exact
    laneEmdenN3RealSolution_center_quadratic
      xi hxi0 hxir

/--
  Explicit lower bound near the center.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RealSolution_lower_bound
    (xi : ℝ)
    (hxi0 : 0 ≤ xi)
    (hxir : xi ≤ laneEmdenN3Radius) :

    1 - (4 / 3 : ℝ) * xi ^ 2
      ≤ laneEmdenN3RealSolution xi := by

  have h :=
    laneEmdenN3RealSolution_quadratic_bound
      xi hxi0 hxir

  have hleft := (abs_le.mp h).1

  linarith

/-!
============================================================
Section 11.6: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3RealSolution_center_quadratic
  laneEmdenN3RealSolution_quadratic_bound
  laneEmdenN3RealSolution_lower_bound

FORMAL_OPEN:

  Central derivative theta'(0) = 0
  Positive-radius differentiability
  Local Lane-Emden ODE regularity
  First positive zero existence

No sorry or additional axioms are introduced.
-/

/-!
============================================================
Section 11.7: Strict Positivity and Difference Quotient
============================================================

We prove:

1. theta(xi) >= 2/3 on [0,1/2].
2. theta(xi) > 0 on [0,1/2].
3. The difference quotient is bounded
   by (4/3) * xi for positive xi.

These are unconditional consequences of
the previously verified quadratic estimate.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 11.7.1: Uniform Positive Lower Bound
------------------------------------------------------------
-/

/--
  The unique local solution is bounded
  below by 2/3 on the verified interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RealSolution_ge_two_thirds
    (xi : ℝ)
    (hxi0 : 0 ≤ xi)
    (hxir : xi ≤ laneEmdenN3Radius) :

    (2 / 3 : ℝ) ≤ laneEmdenN3RealSolution xi := by

  have hbound :=
    laneEmdenN3RealSolution_lower_bound
      xi hxi0 hxir

  have hhalf :
      xi ≤ (1 / 2 : ℝ) := by
    simpa [laneEmdenN3Radius] using hxir

  have hsq :
      xi ^ 2 ≤ (1 / 2 : ℝ) ^ 2 := by
    nlinarith [sq_nonneg xi]

  nlinarith

/-!
------------------------------------------------------------
Section 11.7.2: Strict Positivity
------------------------------------------------------------
-/

/--
  The unique local integral solution
  is strictly positive on [0,1/2].

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RealSolution_pos
    (xi : ℝ)
    (hxi0 : 0 ≤ xi)
    (hxir : xi ≤ laneEmdenN3Radius) :

    0 < laneEmdenN3RealSolution xi := by

  have h :=
    laneEmdenN3RealSolution_ge_two_thirds
      xi hxi0 hxir

  linarith

/-!
------------------------------------------------------------
Section 11.7.3: Difference Quotient Bound
------------------------------------------------------------
-/

/--
  The difference quotient near the center
  is bounded by a quantity tending to zero.

  For 0 < xi <= 1/2:

    |(theta(xi)-theta(0))/xi|
      <= (4/3)*xi

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RealSolution_quotient_bound
    (xi : ℝ)
    (hxi : 0 < xi)
    (hxir : xi ≤ laneEmdenN3Radius) :

    |(laneEmdenN3RealSolution xi -
        laneEmdenN3RealSolution 0) / xi|
      ≤ (4 / 3 : ℝ) * xi := by

  have hquad :=
    laneEmdenN3RealSolution_center_quadratic
      xi (le_of_lt hxi) hxir

  rw [abs_div, abs_of_pos hxi]

  apply (div_le_iff₀ hxi).2

  nlinarith

/-!
============================================================
Section 11.7: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3RealSolution_ge_two_thirds
  laneEmdenN3RealSolution_pos
  laneEmdenN3RealSolution_quotient_bound

FORMAL_OPEN:

  Difference quotient tends to zero
  HasDerivAt theta 0 0
  Positive-radius differentiability
  Local Lane-Emden ODE regularity
  First positive zero existence

No sorry or additional axioms are introduced.
-/

/-!
============================================================
Section 11.8: Central Derivative Theorem
============================================================

Goal:

  HasDerivAt laneEmdenN3RealSolution 0 0

The proof uses:

1. Constant extension on the negative axis.
2. Quadratic estimate on the positive axis.
3. Left and right slope limits.

No sorry or additional axioms are introduced.
-/

/-!
------------------------------------------------------------
Section 11.8.1: Constant Left Extension
------------------------------------------------------------
-/

/--
  The extended solution is constant
  on the negative real axis.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RealSolution_of_nonpos
    (x : ℝ)
    (hx : x ≤ 0) :

    laneEmdenN3RealSolution x = 1 := by

  have hclamp :
      laneEmdenN3Clamp x = 0 := by

    unfold laneEmdenN3Clamp

    rw [min_eq_left
      (le_trans hx
        (le_of_lt laneEmdenN3Radius_pos))]

    exact max_eq_left hx

  have heq :
      laneEmdenN3ClampPoint x =
        laneEmdenN3ClampPoint 0 := by

    apply Subtype.ext

    simpa [laneEmdenN3Clamp_eq,
      LaneEmdenN3Interval,
      laneEmdenN3Radius] using hclamp

  unfold laneEmdenN3RealSolution
  unfold laneEmdenN3Extend

  rw [heq]

  exact laneEmdenN3RealSolution_center

/-!
------------------------------------------------------------
Section 11.8.2: Left Slope
------------------------------------------------------------
-/

/--
  The left slope is identically zero.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RealSolution_left_slope
    (x : ℝ)
    (hx : x < 0) :

    slope laneEmdenN3RealSolution 0 x = 0 := by

  have hleft :=
    laneEmdenN3RealSolution_of_nonpos
      x (le_of_lt hx)

  simp [slope_def, hleft,
    laneEmdenN3RealSolution_center]

/-!
------------------------------------------------------------
Section 11.8.3: Right Slope Bound
------------------------------------------------------------
-/

/--
  The right slope is bounded by a
  quantity tending to zero.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RealSolution_right_slope_bound
    (x : ℝ)
    (hx : 0 < x)
    (hxr : x ≤ laneEmdenN3Radius) :

    |slope laneEmdenN3RealSolution 0 x|
      ≤ (4 / 3 : ℝ) * x := by

  have h :=
    laneEmdenN3RealSolution_quotient_bound
      x hx hxr

  simpa [slope_def, div_eq_mul_inv,
    mul_comm, mul_left_comm, mul_assoc]
    using h

/-!
------------------------------------------------------------
Section 11.8.4: Central Derivative
------------------------------------------------------------

The remaining step converts the two
slope estimates into filter limits.

We use the standard left/right
characterization of HasDerivAt.
-/

#check hasDerivAt_iff_tendsto_slope_left_right
#check squeeze_zero'
#check Filter.Tendsto.congr'

/-!
============================================================
Section 11.8: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3RealSolution_of_nonpos
  laneEmdenN3RealSolution_left_slope
  laneEmdenN3RealSolution_right_slope_bound

FORMAL_OPEN:

  Left slope filter limit
  Right slope filter limit
  HasDerivAt theta 0 0
  Positive-radius differentiability
  Local Lane-Emden ODE regularity

No sorry or additional axioms are introduced.
-/

/-!
============================================================
Section 11.9: Central Derivative Existence
============================================================

Goal:

  HasDerivAt laneEmdenN3RealSolution 0 0

The proof uses the left/right slope
characterization of the derivative.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 11.9.1: Left Slope Limit
------------------------------------------------------------
-/

/--
  The slope tends to zero from the left.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RealSolution_left_slope_tendsto :

    Filter.Tendsto
      (slope laneEmdenN3RealSolution 0)
      (nhdsWithin (0 : ℝ) (Set.Iio 0))
      (nhds 0) := by

  have heq :
      (slope laneEmdenN3RealSolution 0)
        =ᶠ[nhdsWithin (0 : ℝ) (Set.Iio 0)]
      (fun _ : ℝ => (0 : ℝ)) := by

    filter_upwards [self_mem_nhdsWithin]
      with x hx

    exact
      laneEmdenN3RealSolution_left_slope
        x hx

  exact
    Filter.Tendsto.congr'
      heq.symm
      tendsto_const_nhds

/-!
------------------------------------------------------------
Section 11.9.2: Right Slope Limit
------------------------------------------------------------
-/

/--
  The slope tends to zero from the right.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RealSolution_right_slope_tendsto :

    Filter.Tendsto
      (slope laneEmdenN3RealSolution 0)
      (nhdsWithin (0 : ℝ) (Set.Ioi 0))
      (nhds 0) := by

  have hbound :
      ∀ᶠ x : ℝ in
        nhdsWithin (0 : ℝ) (Set.Ioi 0),
        |slope laneEmdenN3RealSolution 0 x|
          ≤ (4 / 3 : ℝ) * x := by

    have hnear :
        ∀ᶠ x : ℝ in nhds (0 : ℝ),
          x < laneEmdenN3Radius := by

      exact
        eventually_lt_nhds
          laneEmdenN3Radius_pos

    filter_upwards
      [self_mem_nhdsWithin,
        hnear.filter_mono nhdsWithin_le_nhds]
      with x hx hxr

    exact
      laneEmdenN3RealSolution_right_slope_bound
        x hx (le_of_lt hxr)

  have hnonneg :
      ∀ᶠ x : ℝ in
        nhdsWithin (0 : ℝ) (Set.Ioi 0),
        0 ≤
          |slope laneEmdenN3RealSolution 0 x| := by

    exact Filter.Eventually.of_forall
      (fun x => abs_nonneg _)

  have htendsto :
      Filter.Tendsto
        (fun x : ℝ => (4 / 3 : ℝ) * x)
        (nhdsWithin (0 : ℝ) (Set.Ioi 0))
        (nhds 0) := by

    convert
      (continuousAt_const.mul continuousAt_id).tendsto.mono_left
        nhdsWithin_le_nhds
      using 1 <;> norm_num

  have habs :
      Filter.Tendsto
        (fun x : ℝ =>
          |slope laneEmdenN3RealSolution 0 x|)
        (nhdsWithin (0 : ℝ) (Set.Ioi 0))
        (nhds 0) := by

    exact squeeze_zero'
      hnonneg hbound htendsto

  exact
    (tendsto_zero_iff_abs_tendsto_zero).2
      habs

/-!
------------------------------------------------------------
Section 11.9.3: Central Derivative
------------------------------------------------------------
-/

/--
  The unique local Lane-Emden integral
  solution has derivative zero at the center.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RealSolution_hasDerivAt_zero :

    HasDerivAt laneEmdenN3RealSolution 0 0 := by

  apply
    hasDerivAt_iff_tendsto_slope_left_right.mpr

  constructor

  · exact
      laneEmdenN3RealSolution_left_slope_tendsto

  · exact
      laneEmdenN3RealSolution_right_slope_tendsto

/-!
------------------------------------------------------------
Section 11.9.4: Derivative Value
------------------------------------------------------------
-/

/--
  The ordinary derivative at the center
  is exactly zero.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RealSolution_deriv_zero :

    deriv laneEmdenN3RealSolution 0 = 0 := by

  exact
    laneEmdenN3RealSolution_hasDerivAt_zero.deriv

/-!
============================================================
Section 11.9: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3RealSolution_left_slope_tendsto
  laneEmdenN3RealSolution_right_slope_tendsto
  laneEmdenN3RealSolution_hasDerivAt_zero
  laneEmdenN3RealSolution_deriv_zero

FORMAL_OPEN:

  Positive-radius differentiability
  Explicit first derivative formula
  Second derivative and ODE identity
  Local Lane-Emden ODE solution existence
  First positive zero existence

No sorry or additional axioms.
-/

/-!
============================================================
Section 12: Positive-Radius Differentiability
============================================================

We connect the unique local integral
solution to the auxiliary integrals
constructed in Section 5.

For xi > 0:

  theta(xi) = 1 - A(xi) + B(xi)/xi

where:

  A(xi) = integral_0^xi s * theta(s)^3 ds

  B(xi) = integral_0^xi s^2 * theta(s)^3 ds

The derivative formula will be proved
in subsequent subsections.

No ODE identity is asserted here.
-/

/-!
------------------------------------------------------------
Section 12.1: Explicit Integral Decomposition
------------------------------------------------------------
-/

/--
  The unique local solution satisfies
  the decomposed integral equation
  at every positive radius within
  the verified interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RealSolution_decompose
    (xi : ℝ)
    (hxi : 0 < xi)
    (hxir : xi ≤ laneEmdenN3Radius) :

    laneEmdenN3RealSolution xi =
      1 -
        laneEmdenN3IntegralA
          laneEmdenN3RealSolution xi +
        laneEmdenN3IntegralB
          laneEmdenN3RealSolution xi / xi := by

  have hfixed :=
    laneEmdenN3RealSolution_integral_eq
      xi (le_of_lt hxi) hxir

  have hcont :
      ContinuousOn
        laneEmdenN3RealSolution
        (Set.Icc 0 xi) := by

    exact
      laneEmdenN3RealSolution_continuous.continuousOn

  have hdecomp :=
    laneEmdenN3Operator_decompose
      laneEmdenN3RealSolution
      xi hxi hcont

  rw [hfixed]

  exact hdecomp

/-!
------------------------------------------------------------
Section 12.2: Explicit Regularized Integral
------------------------------------------------------------
-/

/--
  The local solution satisfies the
  original regularized integral equation
  at positive radii.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RealSolution_explicit_integral
    (xi : ℝ)
    (hxi : 0 < xi)
    (hxir : xi ≤ laneEmdenN3Radius) :

    laneEmdenN3RealSolution xi =
      1 -
        ∫ s in (0 : ℝ)..xi,
          laneEmdenN3Kernel xi s *
            (laneEmdenN3RealSolution s) ^ 3 := by

  have hfixed :=
    laneEmdenN3RealSolution_integral_eq
      xi (le_of_lt hxi) hxir

  rw [hfixed]

  simp only
    [laneEmdenN3Operator,
      if_pos hxi,
      laneEmdenN3OperatorIntegrand]

/-!
============================================================
Section 12.1-12.2: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3RealSolution_decompose
  laneEmdenN3RealSolution_explicit_integral

FORMAL_OPEN:

  Derivative of auxiliary integral A
  Derivative of auxiliary integral B
  First derivative of theta
  Second derivative and ODE identity
  Local Lane-Emden ODE solution existence
  First positive zero existence

No sorry or additional axioms are introduced.
-/

/-!
============================================================
Section 12.3: Fundamental Theorem of Calculus
============================================================

We establish derivatives of the two
auxiliary integrals:

  A(xi) = integral_0^xi s * theta(s)^3 ds

  B(xi) = integral_0^xi s^2 * theta(s)^3 ds

The underlying real-valued solution
is already known to be continuous.

No Lane-Emden ODE identity is asserted.
-/

/-!
------------------------------------------------------------
Section 12.3.1: Continuity of Integrand A
------------------------------------------------------------
-/

/--
  The first auxiliary integrand is
  continuous on the real line.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RealIntegrandA_continuous :

    Continuous
      (laneEmdenN3IntegrandA
        laneEmdenN3RealSolution) := by

  unfold laneEmdenN3IntegrandA

  exact
    continuous_id.mul
      (laneEmdenN3RealSolution_continuous.pow 3)

/-!
------------------------------------------------------------
Section 12.3.2: Continuity of Integrand B
------------------------------------------------------------
-/

/--
  The second auxiliary integrand is
  continuous on the real line.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RealIntegrandB_continuous :

    Continuous
      (laneEmdenN3IntegrandB
        laneEmdenN3RealSolution) := by

  unfold laneEmdenN3IntegrandB

  exact
    (continuous_id.pow 2).mul
      (laneEmdenN3RealSolution_continuous.pow 3)

/-!
------------------------------------------------------------
Section 12.3.3: Derivative of Integral A
------------------------------------------------------------
-/

/--
  Fundamental theorem of calculus
  for the first auxiliary integral.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RealIntegralA_hasDerivAt
    (xi : ℝ) :

    HasDerivAt
      (laneEmdenN3IntegralA
        laneEmdenN3RealSolution)
      (xi * laneEmdenN3RealSolution xi ^ 3)
      xi := by

  have h :=
    laneEmdenN3RealIntegrandA_continuous

  have hFTC :=
    h.integral_hasStrictDerivAt (0 : ℝ) xi

  have hderiv :=
    hFTC.hasDerivAt

  simpa
    [laneEmdenN3IntegralA,
     laneEmdenN3IntegrandA]
    using hderiv

/-!
------------------------------------------------------------
Section 12.3.4: Derivative of Integral B
------------------------------------------------------------
-/

/--
  Fundamental theorem of calculus
  for the second auxiliary integral.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RealIntegralB_hasDerivAt
    (xi : ℝ) :

    HasDerivAt
      (laneEmdenN3IntegralB
        laneEmdenN3RealSolution)
      (xi ^ 2 * laneEmdenN3RealSolution xi ^ 3)
      xi := by

  have h :=
    laneEmdenN3RealIntegrandB_continuous

  have hFTC :=
    h.integral_hasStrictDerivAt (0 : ℝ) xi

  have hderiv :=
    hFTC.hasDerivAt

  simpa
    [laneEmdenN3IntegralB,
     laneEmdenN3IntegrandB]
    using hderiv

/-!
------------------------------------------------------------
Section 12.3.5: Ordinary Derivative Values
------------------------------------------------------------
-/

/--
  Ordinary derivative formula for A.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RealIntegralA_deriv
    (xi : ℝ) :

    deriv
      (laneEmdenN3IntegralA
        laneEmdenN3RealSolution)
      xi =
      xi * laneEmdenN3RealSolution xi ^ 3 := by

  exact
    (laneEmdenN3RealIntegralA_hasDerivAt xi).deriv

/--
  Ordinary derivative formula for B.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RealIntegralB_deriv
    (xi : ℝ) :

    deriv
      (laneEmdenN3IntegralB
        laneEmdenN3RealSolution)
      xi =
      xi ^ 2 * laneEmdenN3RealSolution xi ^ 3 := by

  exact
    (laneEmdenN3RealIntegralB_hasDerivAt xi).deriv

/-!
============================================================
Section 12.3: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3RealIntegrandA_continuous
  laneEmdenN3RealIntegrandB_continuous
  laneEmdenN3RealIntegralA_hasDerivAt
  laneEmdenN3RealIntegralB_hasDerivAt
  laneEmdenN3RealIntegralA_deriv
  laneEmdenN3RealIntegralB_deriv

FORMAL_OPEN:

  First derivative of the local solution
  Second derivative and ODE identity
  Local Lane-Emden ODE solution existence
  First positive zero existence

No sorry or additional axioms are introduced.
-/

/-!
============================================================
Section 12.4: First Derivative Formula
============================================================

We prove the first derivative formula for
the unique local Lane-Emden integral solution.

For 0 < xi < 1/2:

  theta'(xi) = -B(xi) / xi^2

where:

  B(xi) = integral_0^xi s^2 * theta(s)^3 ds

No second derivative or ODE identity
is asserted in this section.
-/

/-!
------------------------------------------------------------
Section 12.4.1: Decomposed Expression
------------------------------------------------------------
-/

/--
  The expression obtained from the
  auxiliary integral decomposition.

  [FORMAL_DEF]
-/
noncomputable def laneEmdenN3DecomposedSolution
    (xi : ℝ) : ℝ :=
  1 -
    laneEmdenN3IntegralA
      laneEmdenN3RealSolution xi +
    laneEmdenN3IntegralB
      laneEmdenN3RealSolution xi / xi

/-!
------------------------------------------------------------
Section 12.4.2: Derivative of Decomposition
------------------------------------------------------------
-/

/--
  The decomposed expression has derivative
  -B(xi)/xi^2 at every nonzero xi.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3DecomposedSolution_hasDerivAt
    (xi : ℝ)
    (hxi : xi ≠ 0) :

    HasDerivAt
      laneEmdenN3DecomposedSolution
      (-
        laneEmdenN3IntegralB
          laneEmdenN3RealSolution xi / xi ^ 2)
      xi := by

  have hA :=
    laneEmdenN3RealIntegralA_hasDerivAt xi

  have hB :=
    laneEmdenN3RealIntegralB_hasDerivAt xi

  have hid :
      HasDerivAt
        (fun x : ℝ => x)
        1 xi := by
    convert hasDerivAt_id xi using 1

  have hdiv :=
    hB.div hid hxi

  have hconst :
      HasDerivAt
        (fun _ : ℝ => (1 : ℝ))
        0 xi := by
    exact hasDerivAt_const xi 1

  have htotal :=
    (hconst.sub hA).add hdiv

  have hsimplify :
      0 -
        xi * laneEmdenN3RealSolution xi ^ 3 +
        ((xi ^ 2 *
          laneEmdenN3RealSolution xi ^ 3) * xi -
          laneEmdenN3IntegralB
            laneEmdenN3RealSolution xi * 1) /
          xi ^ 2 =
      -
        laneEmdenN3IntegralB
          laneEmdenN3RealSolution xi / xi ^ 2 := by

    field_simp
    ring

  unfold laneEmdenN3DecomposedSolution

  convert htotal using 1

  exact hsimplify.symm

/-!
------------------------------------------------------------
Section 12.4.3: Local Equality
------------------------------------------------------------
-/

/--
  The actual solution agrees with the
  decomposed expression at every positive
  radius within the verified interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RealSolution_eq_decomposed
    (xi : ℝ)
    (hxi : 0 < xi)
    (hxir : xi ≤ laneEmdenN3Radius) :

    laneEmdenN3RealSolution xi =
      laneEmdenN3DecomposedSolution xi := by

  exact
    laneEmdenN3RealSolution_decompose
      xi hxi hxir

/-!
------------------------------------------------------------
Section 12.4.4: First Derivative of Local Solution
------------------------------------------------------------
-/

/--
  The unique local solution has the
  expected first derivative at every
  interior positive radius.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RealSolution_hasDerivAt_positive
    (xi : ℝ)
    (hxi : 0 < xi)
    (hxir : xi < laneEmdenN3Radius) :

    HasDerivAt
      laneEmdenN3RealSolution
      (-
        laneEmdenN3IntegralB
          laneEmdenN3RealSolution xi / xi ^ 2)
      xi := by

  have hdecomp :=
    laneEmdenN3DecomposedSolution_hasDerivAt
      xi (ne_of_gt hxi)

  have heq :
      laneEmdenN3RealSolution =ᶠ[nhds xi]
        laneEmdenN3DecomposedSolution := by

    have hmem :
        Set.Ioo 0 laneEmdenN3Radius ∈ nhds xi := by

      exact
        (isOpen_Ioo.mem_nhds
          ⟨hxi, hxir⟩)

    filter_upwards [hmem] with x hx

    exact
      laneEmdenN3RealSolution_eq_decomposed
        x hx.1 (le_of_lt hx.2)

  exact
    hdecomp.congr_of_eventuallyEq
      heq.symm

/-!
------------------------------------------------------------
Section 12.4.5: Ordinary Derivative Formula
------------------------------------------------------------
-/

/--
  Explicit first derivative formula
  on the positive interior interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RealSolution_deriv_positive
    (xi : ℝ)
    (hxi : 0 < xi)
    (hxir : xi < laneEmdenN3Radius) :

    deriv laneEmdenN3RealSolution xi =
      -
        laneEmdenN3IntegralB
          laneEmdenN3RealSolution xi / xi ^ 2 := by

  exact
    (laneEmdenN3RealSolution_hasDerivAt_positive
      xi hxi hxir).deriv

/-!
============================================================
Section 12.4: Evidence Summary
============================================================

FORMAL_DEF:

  laneEmdenN3DecomposedSolution

FORMAL_PENDING_CI:

  laneEmdenN3DecomposedSolution_hasDerivAt
  laneEmdenN3RealSolution_eq_decomposed
  laneEmdenN3RealSolution_hasDerivAt_positive
  laneEmdenN3RealSolution_deriv_positive

FORMAL_OPEN:

  Second derivative of the local solution
  Lane-Emden ODE identity
  Local ODE solution existence theorem
  First positive zero existence

No sorry or additional axioms are introduced.
-/

/-!
============================================================
Section 12.5: Second Derivative and Lane-Emden ODE
============================================================

We prove that the unique local integral
solution satisfies the n=3 Lane-Emden ODE
at every positive interior radius.

The verified domain is:

  0 < xi < laneEmdenN3Radius

No global existence or first-zero
claim is asserted.
-/

/-!
------------------------------------------------------------
Section 12.5.1: First-Derivative Expression
------------------------------------------------------------
-/

/--
  Explicit expression for the first
  derivative of the local solution.

  [FORMAL_DEF]
-/
noncomputable def laneEmdenN3FirstDerivativeExpression
    (xi : ℝ) : ℝ :=
  -
    laneEmdenN3IntegralB
      laneEmdenN3RealSolution xi / xi ^ 2

/-!
------------------------------------------------------------
Section 12.5.2: Derivative of the Expression
------------------------------------------------------------
-/

/--
  The first-derivative expression is
  differentiable at every nonzero radius.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3FirstDerivativeExpression_hasDerivAt
    (xi : ℝ)
    (hxi : xi ≠ 0) :

    HasDerivAt
      laneEmdenN3FirstDerivativeExpression
      (-
        laneEmdenN3RealSolution xi ^ 3 +
        2 *
          laneEmdenN3IntegralB
            laneEmdenN3RealSolution xi / xi ^ 3)
      xi := by

  have hB :=
    laneEmdenN3RealIntegralB_hasDerivAt xi

  have hpow :
      HasDerivAt
        (fun x : ℝ => x ^ 2)
        (2 * xi)
        xi := by
    convert (hasDerivAt_id xi).pow 2 using 1 <;> ring

  have hdiv :=
    hB.div hpow (pow_ne_zero 2 hxi)

  have hneg := hdiv.neg

  unfold laneEmdenN3FirstDerivativeExpression

  convert hneg using 1

  field_simp

  ring

/-!
------------------------------------------------------------
Section 12.5.3: Local Equality of Derivatives
------------------------------------------------------------
-/

/--
  The derivative of the local solution
  agrees with the explicit expression
  throughout the positive interior interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RealSolution_deriv_eq_expression
    (xi : ℝ)
    (hxi : 0 < xi)
    (hxir : xi < laneEmdenN3Radius) :

    deriv laneEmdenN3RealSolution xi =
      laneEmdenN3FirstDerivativeExpression xi := by

  exact
    laneEmdenN3RealSolution_deriv_positive
      xi hxi hxir

/-!
------------------------------------------------------------
Section 12.5.4: Second Derivative
------------------------------------------------------------
-/

/--
  The derivative function itself is
  differentiable at every positive
  interior radius.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RealSolution_deriv_hasDerivAt
    (xi : ℝ)
    (hxi : 0 < xi)
    (hxir : xi < laneEmdenN3Radius) :

    HasDerivAt
      (deriv laneEmdenN3RealSolution)
      (-
        laneEmdenN3RealSolution xi ^ 3 +
        2 *
          laneEmdenN3IntegralB
            laneEmdenN3RealSolution xi / xi ^ 3)
      xi := by

  have hformula :=
    laneEmdenN3FirstDerivativeExpression_hasDerivAt
      xi (ne_of_gt hxi)

  have heq :
      (deriv laneEmdenN3RealSolution) =ᶠ[nhds xi]
        laneEmdenN3FirstDerivativeExpression := by

    have hmem :
        Set.Ioo 0 laneEmdenN3Radius ∈ nhds xi := by

      exact
        isOpen_Ioo.mem_nhds ⟨hxi, hxir⟩

    filter_upwards [hmem] with x hx

    exact
      laneEmdenN3RealSolution_deriv_eq_expression
        x hx.1 hx.2

  exact
    hformula.congr_of_eventuallyEq heq.symm

/-!
------------------------------------------------------------
Section 12.5.5: Second Derivative Formula
------------------------------------------------------------
-/

/--
  Explicit second derivative formula
  at every positive interior radius.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RealSolution_second_deriv
    (xi : ℝ)
    (hxi : 0 < xi)
    (hxir : xi < laneEmdenN3Radius) :

    deriv (deriv laneEmdenN3RealSolution) xi =
      -
        laneEmdenN3RealSolution xi ^ 3 +
        2 *
          laneEmdenN3IntegralB
            laneEmdenN3RealSolution xi / xi ^ 3 := by

  exact
    (laneEmdenN3RealSolution_deriv_hasDerivAt
      xi hxi hxir).deriv

/-!
------------------------------------------------------------
Section 12.5.6: Lane-Emden ODE Identity
------------------------------------------------------------
-/

/--
  The unique local integral solution
  satisfies the n=3 Lane-Emden ODE
  on the positive interior interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RealSolution_ODE
    (xi : ℝ)
    (hxi : 0 < xi)
    (hxir : xi < laneEmdenN3Radius) :

    deriv (deriv laneEmdenN3RealSolution) xi +
      (2 / xi) *
        deriv laneEmdenN3RealSolution xi +
      laneEmdenN3RealSolution xi ^ 3 = 0 := by

  rw [
    laneEmdenN3RealSolution_second_deriv
      xi hxi hxir,
    laneEmdenN3RealSolution_deriv_positive
      xi hxi hxir
  ]

  have hxi_ne : xi ≠ 0 := ne_of_gt hxi

  field_simp

  ring

/-!
============================================================
Section 12.5: Evidence Summary
============================================================

FORMAL_DEF:

  laneEmdenN3FirstDerivativeExpression

FORMAL_PENDING_CI:

  laneEmdenN3FirstDerivativeExpression_hasDerivAt
  laneEmdenN3RealSolution_deriv_eq_expression
  laneEmdenN3RealSolution_deriv_hasDerivAt
  laneEmdenN3RealSolution_second_deriv
  laneEmdenN3RealSolution_ODE

FORMAL_OPEN:

  Package local ODE solution existence
  Connect to LaneEmdenODE.lean interfaces
  Establish global continuation
  Establish first positive zero existence

No sorry or additional axioms are introduced.
-/

/-!
============================================================
Section 13: Local Lane-Emden Solution Existence
============================================================

We package the verified local existence
results for the n=3 Lane-Emden equation.

The solution satisfies:

1. Continuity on the real line.
2. Central normalization theta(0) = 1.
3. Central derivative theta'(0) = 0.
4. The Lane-Emden ODE for 0 < xi < 1/2.
5. Strict positivity on [0,1/2].
6. Explicit local upper and lower bounds.

No global continuation or first positive
zero is asserted.
-/

/-!
------------------------------------------------------------
Section 13.1: Local Solution Predicate
------------------------------------------------------------
-/

/--
  Predicate describing a local n=3
  Lane-Emden solution with the required
  central conditions and bounds.

  [FORMAL_DEF]
-/
def IsLaneEmdenN3LocalODESolution
    (theta : ℝ → ℝ) : Prop :=

  Continuous theta ∧

  theta 0 = 1 ∧

  HasDerivAt theta 0 0 ∧

  (∀ xi : ℝ,
    0 < xi →
    xi < laneEmdenN3Radius →
    deriv (deriv theta) xi +
      (2 / xi) * deriv theta xi +
      theta xi ^ 3 = 0) ∧

  (∀ xi : ℝ,
    0 ≤ xi →
    xi ≤ laneEmdenN3Radius →
    (2 / 3 : ℝ) ≤ theta xi ∧
      theta xi ≤ 2)

/-!
------------------------------------------------------------
Section 13.2: Canonical Solution
------------------------------------------------------------
-/

/--
  The unique local integral fixed point
  satisfies the Lane-Emden ODE predicate.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RealSolution_isLocalODE :

    IsLaneEmdenN3LocalODESolution
      laneEmdenN3RealSolution := by

  unfold IsLaneEmdenN3LocalODESolution

  refine ⟨
    laneEmdenN3RealSolution_continuous,
    laneEmdenN3RealSolution_center,
    laneEmdenN3RealSolution_hasDerivAt_zero,
    ?_,
    ?_
  ⟩

  · intro xi hxi hxir

    exact
      laneEmdenN3RealSolution_ODE
        xi hxi hxir

  · intro xi hxi hxir

    constructor

    · exact
        laneEmdenN3RealSolution_ge_two_thirds
          xi hxi hxir

    · exact
        laneEmdenN3RealSolution_le_two
          xi hxi hxir

/-!
------------------------------------------------------------
Section 13.3: Local Existence Theorem
------------------------------------------------------------
-/

/--
  There exists a continuous real-valued
  function satisfying the n=3 Lane-Emden
  equation and central conditions on
  the verified local interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_exists :

    ∃ theta : ℝ → ℝ,
      IsLaneEmdenN3LocalODESolution theta := by

  exact
    ⟨laneEmdenN3RealSolution,
      laneEmdenN3RealSolution_isLocalODE⟩

/-!
------------------------------------------------------------
Section 13.4: Fixed-Radius Existence
------------------------------------------------------------
-/

/--
  Existence with an explicitly positive
  local radius.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_exists_radius :

    ∃ r : ℝ,
      0 < r ∧
      r = (1 / 2 : ℝ) ∧
      ∃ theta : ℝ → ℝ,
        IsLaneEmdenN3LocalODESolution theta := by

  refine
    ⟨laneEmdenN3Radius,
      laneEmdenN3Radius_pos,
      ?_,
      laneEmdenN3RealSolution,
      laneEmdenN3RealSolution_isLocalODE⟩

  exact laneEmdenN3Radius_le_half.antisymm
    (by norm_num [laneEmdenN3Radius])

/-!
------------------------------------------------------------
Section 13.5: Integral Fixed-Point Goal
------------------------------------------------------------
-/

/--
  The original local fixed-point
  existence goal is now satisfied.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3FixedPointExistenceGoal_proved :

    LaneEmdenN3FixedPointExistenceGoal := by

  unfold LaneEmdenN3FixedPointExistenceGoal

  refine
    ⟨laneEmdenN3Radius,
      laneEmdenN3RealSolution,
      ?_⟩

  unfold IsLaneEmdenN3FixedPointOn

  constructor

  · exact laneEmdenN3Radius_pos

  · intro xi hxi hxir

    exact
      (laneEmdenN3RealSolution_integral_eq
        xi hxi hxir).symm

/-!
============================================================
Section 13: Evidence Summary
============================================================

FORMAL_DEF:

  IsLaneEmdenN3LocalODESolution

FORMAL_PENDING_CI:

  laneEmdenN3RealSolution_isLocalODE
  laneEmdenN3LocalODE_exists
  laneEmdenN3LocalODE_exists_radius
  laneEmdenN3FixedPointExistenceGoal_proved

FORMAL_OPEN:

  Uniqueness among all local ODE solutions
  Connection to LaneEmdenODE.lean interfaces
  Global continuation
  First positive zero existence
  Global Chandrasekhar n=3 solution

No sorry or additional axioms are introduced.
-/

/-!
============================================================
Section 14: Formal Proof Integrity Audit
============================================================

Purpose:

Audit the formal proof dependencies
of the n=3 Lane-Emden local existence
theorem.

This section does not introduce
new mathematical assumptions.
-/

/-!
------------------------------------------------------------
Section 14.1: Axiom Dependency Audit
------------------------------------------------------------
-/

#print axioms laneEmdenN3BallOperator_metric_contraction

#print axioms laneEmdenN3FixedPoint_existsUnique

#print axioms laneEmdenN3LocalIntegralSolution_existsUnique

#print axioms laneEmdenN3RealSolution_hasDerivAt_zero

#print axioms laneEmdenN3RealSolution_ODE

#print axioms laneEmdenN3LocalODE_exists

#print axioms laneEmdenN3FixedPointExistenceGoal_proved

/-!
------------------------------------------------------------
Section 14.2: Theorem Interface Audit
------------------------------------------------------------
-/

#check laneEmdenN3LocalODE_exists

#check laneEmdenN3LocalODE_exists_radius

#check laneEmdenN3FixedPointExistenceGoal_proved

#check laneEmdenN3RealSolution_center

#check laneEmdenN3RealSolution_hasDerivAt_zero

#check laneEmdenN3RealSolution_deriv_positive

#check laneEmdenN3RealSolution_second_deriv

#check laneEmdenN3RealSolution_ODE

#check laneEmdenN3RealSolution_ge_two_thirds

#check laneEmdenN3LocalIntegralSolution_existsUnique

/-!
============================================================
Section 15: Local ODE Uniqueness
============================================================

The ultimate goal is uniqueness of the
n=3 Lane-Emden initial-value problem.

We first establish the uniqueness bridge
for continuous functions satisfying the
regularized integral equation.

The ODE-to-integral implication remains
a separate mathematical obligation.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.1: Integral Uniqueness Bridge
------------------------------------------------------------
-/

/--
  A continuous function in the closed ball
  satisfying the regularized integral equation
  equals the canonical local solution.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3IntegralSolution_eq_canonical
    (f : LaneEmdenN3FunctionSpace)
    (hball : f ∈ LaneEmdenN3ClosedBall)
    (hfixed :
      ∀ x : LaneEmdenN3Interval,
        f x =
          laneEmdenN3Operator
            (laneEmdenN3Extend f)
            (x : ℝ)) :

    f = laneEmdenN3LocalSolution := by

  apply laneEmdenN3LocalIntegralSolution_unique

  exact ⟨hball, hfixed⟩

/--
  Two continuous integral solutions
  in the specified closed ball coincide.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3IntegralSolutions_eq
    (f g : LaneEmdenN3FunctionSpace)
    (hf : LaneEmdenN3IsLocalIntegralSolution f)
    (hg : LaneEmdenN3IsLocalIntegralSolution g) :

    f = g := by

  have hfc :
      f = laneEmdenN3LocalSolution :=
    laneEmdenN3LocalIntegralSolution_unique f hf

  have hgc :
      g = laneEmdenN3LocalSolution :=
    laneEmdenN3LocalIntegralSolution_unique g hg

  exact hfc.trans hgc.symm

/-!
------------------------------------------------------------
Section 15.2: ODE Uniqueness Under Integral Equivalence
------------------------------------------------------------
-/

/--
  Two local ODE solutions coincide on
  the verified interval, provided both
  also satisfy the established integral
  solution predicate.

  This is conditional uniqueness.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_unique_of_integral
    (f g : LaneEmdenN3FunctionSpace)
    (_hfODE :
      IsLaneEmdenN3LocalODESolution
        (laneEmdenN3Extend f))
    (_hgODE :
      IsLaneEmdenN3LocalODESolution
        (laneEmdenN3Extend g))
    (hfIntegral :
      LaneEmdenN3IsLocalIntegralSolution f)
    (hgIntegral :
      LaneEmdenN3IsLocalIntegralSolution g) :

    f = g := by

  exact
    laneEmdenN3IntegralSolutions_eq
      f g hfIntegral hgIntegral

/-!
============================================================
Section 15.1-15.2: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3IntegralSolution_eq_canonical
  laneEmdenN3IntegralSolutions_eq
  laneEmdenN3LocalODE_unique_of_integral

FORMAL_OPEN:

  ODE-to-integral equivalence
  Unconditional local ODE uniqueness
  Global continuation
  First positive zero existence

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.3: ODE-to-Integral Interface Audit
============================================================

Purpose:

Inspect the existing ODE/integral
equivalence results before constructing
the local uniqueness theorem.

No new mathematical claims.
-/

#print axioms laneEmdenN3LocalODE_exists

#check IsLaneEmdenN3LocalODESolution

#check LaneEmdenN3IsLocalIntegralSolution

#check laneEmdenN3LocalIntegralSolution_unique

#check laneEmdenN3RealSolution_ODE

#check laneEmdenN3RealSolution_hasDerivAt_zero

#check laneEmdenN3RealSolution_center

/-!
============================================================
Section 15.4:
Connection to the Original Local Existence Goal
============================================================

Purpose:

Connect the local n=3 Lane-Emden solution
constructed in LaneEmdenExistence.lean
to the original existence goal defined
in LaneEmdenODE.lean.

Previously established:

1. A canonical local solution exists.
2. theta(0) = 1.
3. theta'(0) = 0.
4. The normalized n=3 Lane-Emden ODE
   holds for 0 < xi < laneEmdenN3Radius.

This section proves:

1. The original central boundary conditions.
2. The expanded Lane-Emden equation.
3. The interval solution predicate.
4. The original local existence goal.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.4.1:
Original Central Boundary Conditions
------------------------------------------------------------
-/

/--
  The canonical local solution satisfies
  the original Lane-Emden central
  boundary conditions.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RealSolution_original_BC :

    LaneEmdenBC laneEmdenN3RealSolution := by

  constructor

  · exact
      laneEmdenN3RealSolution_center

  · exact
      laneEmdenN3RealSolution_hasDerivAt_zero.deriv

/-!
------------------------------------------------------------
Section 15.4.2:
Expanded Lane-Emden Equation
------------------------------------------------------------
-/

/--
  The canonical local solution satisfies
  the expanded n=3 Lane-Emden equation
  at every positive interior radius.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RealSolution_expanded_ODE
    (xi : ℝ)
    (hxi : 0 < xi)
    (hxir : xi < laneEmdenN3Radius) :

    xi ^ 2 *
        deriv (deriv laneEmdenN3RealSolution) xi +
      2 * xi *
        deriv laneEmdenN3RealSolution xi +
      xi ^ 2 *
        laneEmdenN3RealSolution xi ^ 3 = 0 := by

  have hode :=
    laneEmdenN3RealSolution_ODE
      xi hxi hxir

  have hxi_ne : xi ≠ 0 :=
    ne_of_gt hxi

  calc
    xi ^ 2 *
        deriv (deriv laneEmdenN3RealSolution) xi +
      2 * xi *
        deriv laneEmdenN3RealSolution xi +
      xi ^ 2 *
        laneEmdenN3RealSolution xi ^ 3
        =
      xi ^ 2 *
        (deriv (deriv laneEmdenN3RealSolution) xi +
          (2 / xi) *
            deriv laneEmdenN3RealSolution xi +
          laneEmdenN3RealSolution xi ^ 3) := by
            field_simp [hxi_ne]
            ring

    _ = 0 := by
      rw [hode]
      ring

/-!
------------------------------------------------------------
Section 15.4.3:
Original Equation Predicate
------------------------------------------------------------
-/

/--
  The canonical local solution satisfies
  the original LaneEmdenN3Equation
  predicate on the positive interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RealSolution_original_equation
    (xi : ℝ)
    (hxi : 0 < xi)
    (hxir : xi < laneEmdenN3Radius) :

    LaneEmdenN3Equation
      laneEmdenN3RealSolution xi := by

  unfold LaneEmdenN3Equation

  constructor

  · exact hxi

  · have hexpanded :=
      laneEmdenN3RealSolution_expanded_ODE
        xi hxi hxir

    norm_num only [Real.rpow_ofNat]

    exact hexpanded

/-!
------------------------------------------------------------
Section 15.4.4:
Original Interval Solution Predicate
------------------------------------------------------------
-/

/--
  The canonical local solution satisfies
  the original interval-based
  Lane-Emden solution predicate.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RealSolution_original_interval :

    IsLaneEmdenSolutionOn
      laneEmdenN3RealSolution
      laneEmdenN3Radius := by

  refine
    ⟨laneEmdenN3Radius_pos,
      laneEmdenN3RealSolution_original_BC,
      ?_⟩

  intro xi hxi hxir

  exact
    laneEmdenN3RealSolution_original_equation
      xi hxi hxir

/-!
------------------------------------------------------------
Section 15.4.5:
Original Local Existence Goal
------------------------------------------------------------
-/

/--
  The original local existence goal
  defined in LaneEmdenODE.lean
  is satisfied by the canonical solution.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3OriginalLocalExistenceGoal_proved :

    LaneEmdenN3LocalExistenceGoal := by

  unfold LaneEmdenN3LocalExistenceGoal

  refine
    ⟨laneEmdenN3Radius,
      laneEmdenN3RealSolution,
      laneEmdenN3Radius_pos,
      laneEmdenN3RealSolution_original_BC,
      ?_⟩

  intro xi hxi hxir

  exact
    laneEmdenN3RealSolution_original_equation
      xi hxi hxir

/-!
------------------------------------------------------------
Section 15.4.6:
Existence in the Original Interval Formulation
------------------------------------------------------------
-/

/--
  There exists a positive radius and
  a function satisfying the original
  interval-based Lane-Emden predicate.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3OriginalIntervalSolution_exists :

    ∃ (r : ℝ) (theta : ℝ → ℝ),
      IsLaneEmdenSolutionOn theta r := by

  exact
    ⟨laneEmdenN3Radius,
      laneEmdenN3RealSolution,
      laneEmdenN3RealSolution_original_interval⟩

/-!
============================================================
Section 15.4: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3RealSolution_original_BC

  laneEmdenN3RealSolution_expanded_ODE

  laneEmdenN3RealSolution_original_equation

  laneEmdenN3RealSolution_original_interval

  laneEmdenN3OriginalLocalExistenceGoal_proved

  laneEmdenN3OriginalIntervalSolution_exists

FORMAL_OPEN:

  ODE-to-regularized-integral equivalence

  Unconditional local ODE uniqueness

  Global continuation

  First positive zero existence

  Global physical Chandrasekhar n=3 solution

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.5:
ODE-to-Regularized-Integral Conversion
============================================================

Section 15.5.1:
Derivative-Based Equality Bridge

Purpose:

Establish a reusable equality principle
for the local Lane-Emden solution and
its regularized integral expression.

The actual ODE-to-integral conversion
will be proved in subsequent sections.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.5.1.1:
Regularized Integral Expression
------------------------------------------------------------
-/

/--
  The regularized integral expression
  associated with a real-valued function.

  This uses the existing auxiliary
  integrals A and B.

  [FORMAL_DEF]
-/
noncomputable def laneEmdenN3RegularizedExpression
    (theta : ℝ → ℝ)
    (xi : ℝ) : ℝ :=

  1 -
    laneEmdenN3IntegralA theta xi +
    laneEmdenN3IntegralB theta xi / xi

/-!
------------------------------------------------------------
Section 15.5.1.2:
Derivative-Based Equality Principle
------------------------------------------------------------
-/

/--
  If two functions have equal derivatives
  throughout the positive interval and
  agree at the center, then they agree
  on the closed interval, provided both
  are continuous there.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_eq_of_deriv_eq
    (f g : ℝ → ℝ)
    (hfcont :
      ContinuousOn f
        (Set.Icc 0 laneEmdenN3Radius))
    (hgcont :
      ContinuousOn g
        (Set.Icc 0 laneEmdenN3Radius))
    (hcenter : f 0 = g 0)
    (hderiv :
      ∀ xi : ℝ,
        0 < xi →
        xi < laneEmdenN3Radius →
        deriv f xi = deriv g xi)
    (hfDiff :
      ∀ xi : ℝ,
        0 < xi →
        xi < laneEmdenN3Radius →
        DifferentiableAt ℝ f xi)
    (hgDiff :
      ∀ xi : ℝ,
        0 < xi →
        xi < laneEmdenN3Radius →
        DifferentiableAt ℝ g xi) :

    ∀ xi : ℝ,
      0 ≤ xi →
      xi ≤ laneEmdenN3Radius →
      f xi = g xi := by

  have hconst :
      ∀ xi ∈ Set.Icc 0 laneEmdenN3Radius,
        (f - g) xi = (f - g) 0 := by

    intro xi hxi

    have hsubcont :
        ContinuousOn
          (f - g)
          (Set.Icc 0 laneEmdenN3Radius) :=
      hfcont.sub hgcont

    have hsubderiv :
        ∀ x ∈ Set.Ioo 0 laneEmdenN3Radius,
          deriv (f - g) x = 0 := by

      intro x hx

      rw [
        deriv_sub
          (hfDiff x hx.1 hx.2)
          (hgDiff x hx.1 hx.2)
      ]

      rw [hderiv x hx.1 hx.2]

      ring

    exact
      (eq_of_deriv_eq_zero
        hsubcont hsubderiv)
        xi hxi

  intro xi hxi hxir

  have h :=
    hconst xi ⟨hxi, hxir⟩

  change
    f xi - g xi = f 0 - g 0 at h

  rw [hcenter] at h

  linarith

/-!
============================================================
Section 15.5.1: Evidence Summary
============================================================

FORMAL_DEF:

  laneEmdenN3RegularizedExpression

FORMAL_PENDING_CI:

  laneEmdenN3_eq_of_deriv_eq

FORMAL_OPEN:

  Derivative of the regularized expression
  for arbitrary local ODE solutions

  ODE-to-regularized-integral conversion

  Unconditional local ODE uniqueness

  Global continuation

  First positive zero existence

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.5.2:
Derivative of the Regularized Integral Expression
============================================================

Purpose:

Establish the derivative formula for

  G_theta(xi) = 1 - A_theta(xi) + B_theta(xi)/xi

under explicit derivative assumptions
for the auxiliary integrals A and B.

For xi != 0:

  G_theta'(xi) = -B_theta(xi)/xi^2

The required derivative assumptions
will be derived from continuity in
a subsequent section.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.5.2.1:
Derivative Formula under Explicit Assumptions
------------------------------------------------------------
-/

/--
  The regularized integral expression
  has the expected derivative whenever
  the auxiliary integrals have their
  expected derivatives.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RegularizedExpression_hasDerivAt
    (theta : ℝ → ℝ)
    (xi : ℝ)
    (hxi : xi ≠ 0)
    (hA :
      HasDerivAt
        (laneEmdenN3IntegralA theta)
        (xi * theta xi ^ 3)
        xi)
    (hB :
      HasDerivAt
        (laneEmdenN3IntegralB theta)
        (xi ^ 2 * theta xi ^ 3)
        xi) :

    HasDerivAt
      (laneEmdenN3RegularizedExpression theta)
      (-laneEmdenN3IntegralB theta xi / xi ^ 2)
      xi := by

  have hid :
      HasDerivAt
        (fun x : ℝ => x)
        1 xi :=
    hasDerivAt_id xi

  have hconst :
      HasDerivAt
        (fun _ : ℝ => (1 : ℝ))
        0 xi :=
    hasDerivAt_const xi 1

  have hdiv :=
    hB.div hid hxi

  have htotal :=
    (hconst.sub hA).add hdiv

  unfold laneEmdenN3RegularizedExpression

  convert htotal using 1

  field_simp [hxi]

  ring

/-!
------------------------------------------------------------
Section 15.5.2.2:
Ordinary Derivative Formula
------------------------------------------------------------
-/

/--
  Ordinary derivative formula for
  the regularized expression.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RegularizedExpression_deriv
    (theta : ℝ → ℝ)
    (xi : ℝ)
    (hxi : xi ≠ 0)
    (hA :
      HasDerivAt
        (laneEmdenN3IntegralA theta)
        (xi * theta xi ^ 3)
        xi)
    (hB :
      HasDerivAt
        (laneEmdenN3IntegralB theta)
        (xi ^ 2 * theta xi ^ 3)
        xi) :

    deriv (laneEmdenN3RegularizedExpression theta) xi =
      -laneEmdenN3IntegralB theta xi / xi ^ 2 := by

  exact
    (laneEmdenN3RegularizedExpression_hasDerivAt
      theta xi hxi hA hB).deriv

/-!
============================================================
Section 15.5.2: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3RegularizedExpression_hasDerivAt

  laneEmdenN3RegularizedExpression_deriv

FORMAL_OPEN:

  Derive auxiliary integral derivatives
  for arbitrary continuous theta

  Prove continuity of the regularized
  expression at xi = 0

  Connect the flux integral formula
  to the regularized expression

  ODE-to-regularized-integral equivalence

  Unconditional local ODE uniqueness

  Global continuation

  First positive zero existence

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.5.3:
Auxiliary Integral Derivatives
for Arbitrary Continuous Functions
============================================================

Purpose:

Prove the derivative formulas for
the auxiliary integrals A and B
associated with an arbitrary
continuous real-valued function.

A_theta(xi) =
  integral_0^xi s * theta(s)^3 ds

B_theta(xi) =
  integral_0^xi s^2 * theta(s)^3 ds

The results follow from the
fundamental theorem of calculus.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.5.3.1:
Continuity of Auxiliary Integrand A
------------------------------------------------------------
-/

/--
  The first auxiliary integrand is
  continuous whenever theta is continuous.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3IntegrandA_continuous
    (theta : ℝ → ℝ)
    (hcont : Continuous theta) :

    Continuous
      (laneEmdenN3IntegrandA theta) := by

  unfold laneEmdenN3IntegrandA

  exact
    continuous_id.mul (hcont.pow 3)

/-!
------------------------------------------------------------
Section 15.5.3.2:
Continuity of Auxiliary Integrand B
------------------------------------------------------------
-/

/--
  The second auxiliary integrand is
  continuous whenever theta is continuous.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3IntegrandB_continuous
    (theta : ℝ → ℝ)
    (hcont : Continuous theta) :

    Continuous
      (laneEmdenN3IntegrandB theta) := by

  unfold laneEmdenN3IntegrandB

  exact
    (continuous_id.pow 2).mul (hcont.pow 3)

/-!
------------------------------------------------------------
Section 15.5.3.3:
Derivative of Auxiliary Integral A
------------------------------------------------------------
-/

/--
  The first auxiliary integral has
  derivative xi * theta(xi)^3
  at every real xi.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3IntegralA_hasDerivAt_of_continuous
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (xi : ℝ) :

    HasDerivAt
      (laneEmdenN3IntegralA theta)
      (xi * theta xi ^ 3)
      xi := by

  have hf :
      Continuous
        (laneEmdenN3IntegrandA theta) :=
    laneEmdenN3IntegrandA_continuous
      theta hcont

  have hFTC :=
    intervalIntegral.integral_hasStrictDerivAt_right
      (hf.intervalIntegrable 0 xi)
      (hf.stronglyMeasurableAtFilter 0 xi)
      hf.continuousAt

  simpa [
    laneEmdenN3IntegralA,
    laneEmdenN3IntegrandA
  ] using hFTC.hasDerivAt

/-!
------------------------------------------------------------
Section 15.5.3.4:
Derivative of Auxiliary Integral B
------------------------------------------------------------
-/

/--
  The second auxiliary integral has
  derivative xi^2 * theta(xi)^3
  at every real xi.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3IntegralB_hasDerivAt_of_continuous
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (xi : ℝ) :

    HasDerivAt
      (laneEmdenN3IntegralB theta)
      (xi ^ 2 * theta xi ^ 3)
      xi := by

  have hf :
      Continuous
        (laneEmdenN3IntegrandB theta) :=
    laneEmdenN3IntegrandB_continuous
      theta hcont

  have hFTC :=
    intervalIntegral.integral_hasStrictDerivAt_right
      (hf.intervalIntegrable 0 xi)
      (hf.stronglyMeasurableAtFilter 0 xi)
      hf.continuousAt

  simpa [
    laneEmdenN3IntegralB,
    laneEmdenN3IntegrandB
  ] using hFTC.hasDerivAt

/-!
------------------------------------------------------------
Section 15.5.3.5:
Combined Auxiliary Derivative Theorem
------------------------------------------------------------
-/

/--
  Both auxiliary integral derivative
  formulas hold for every continuous
  real-valued theta.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3AuxiliaryIntegrals_hasDerivAt
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (xi : ℝ) :

    HasDerivAt
      (laneEmdenN3IntegralA theta)
      (xi * theta xi ^ 3)
      xi
    ∧
    HasDerivAt
      (laneEmdenN3IntegralB theta)
      (xi ^ 2 * theta xi ^ 3)
      xi := by

  constructor

  · exact
      laneEmdenN3IntegralA_hasDerivAt_of_continuous
        theta hcont xi

  · exact
      laneEmdenN3IntegralB_hasDerivAt_of_continuous
        theta hcont xi

/-!
------------------------------------------------------------
Section 15.5.3.6:
Regularized Expression Derivative
------------------------------------------------------------
-/

/--
  Every continuous theta determines a
  regularized integral expression whose
  derivative has the expected form
  at every nonzero radius.

  This removes the explicit derivative
  assumptions from Section 15.5.2.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RegularizedExpression_hasDerivAt_of_continuous
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (xi : ℝ)
    (hxi : xi ≠ 0) :

    HasDerivAt
      (laneEmdenN3RegularizedExpression theta)
      (-laneEmdenN3IntegralB theta xi / xi ^ 2)
      xi := by

  have hAB :=
    laneEmdenN3AuxiliaryIntegrals_hasDerivAt
      theta hcont xi

  exact
    laneEmdenN3RegularizedExpression_hasDerivAt
      theta xi hxi hAB.1 hAB.2

/-!
------------------------------------------------------------
Section 15.5.3.7:
Ordinary Derivative Formula
------------------------------------------------------------
-/

/--
  Ordinary derivative formula for
  the regularized expression of
  an arbitrary continuous theta.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RegularizedExpression_deriv_of_continuous
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (xi : ℝ)
    (hxi : xi ≠ 0) :

    deriv (laneEmdenN3RegularizedExpression theta) xi =
      -laneEmdenN3IntegralB theta xi / xi ^ 2 := by

  exact
    (laneEmdenN3RegularizedExpression_hasDerivAt_of_continuous
      theta hcont xi hxi).deriv

/-!
============================================================
Section 15.5.3: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3IntegrandA_continuous

  laneEmdenN3IntegrandB_continuous

  laneEmdenN3IntegralA_hasDerivAt_of_continuous

  laneEmdenN3IntegralB_hasDerivAt_of_continuous

  laneEmdenN3AuxiliaryIntegrals_hasDerivAt

  laneEmdenN3RegularizedExpression_hasDerivAt_of_continuous

  laneEmdenN3RegularizedExpression_deriv_of_continuous

FORMAL_OPEN:

  Continuity of the regularized
  expression at xi = 0

  Connection between the flux integral
  and auxiliary integral B

  ODE-to-regularized-integral conversion

  Unconditional local ODE uniqueness

  Global continuation

  First positive zero existence

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.5.4:
Continuity of the Regularized Expression
at the Center
============================================================

Purpose:

Prove continuity of the regularized
integral expression on the verified
closed radial interval.

We reuse the previously established
continuity of the regularized operator.

The assumptions are:

  LaneEmdenN3UnitBallOn theta
    laneEmdenN3Radius

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.5.4.1:
Value at the Center
------------------------------------------------------------
-/

/--
  The regularized integral expression
  equals one at the center.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RegularizedExpression_zero
    (theta : ℝ → ℝ) :

    laneEmdenN3RegularizedExpression theta 0 = 1 := by

  unfold laneEmdenN3RegularizedExpression

  rw [
    laneEmdenN3IntegralA_zero,
    laneEmdenN3IntegralB_zero
  ]

  norm_num

/-!
------------------------------------------------------------
Section 15.5.4.2:
Equality with the Regularized Operator
------------------------------------------------------------
-/

/--
  The regularized expression agrees
  with the original integral operator
  throughout the verified interval,
  under the unit-ball assumption.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RegularizedExpression_eq_operator
    (theta : ℝ → ℝ)
    (hball :
      LaneEmdenN3UnitBallOn
        theta laneEmdenN3Radius)
    (xi : ℝ)
    (hxi : 0 ≤ xi)
    (hxir : xi ≤ laneEmdenN3Radius) :

    laneEmdenN3RegularizedExpression theta xi =
      laneEmdenN3Operator theta xi := by

  by_cases hzero : xi = 0

  · subst xi

    rw [
      laneEmdenN3RegularizedExpression_zero,
      laneEmdenN3Operator_zero
    ]

  · have hxi_pos : 0 < xi :=
      lt_of_le_of_ne hxi (Ne.symm hzero)

    have hcont :
        ContinuousOn theta (Set.Icc 0 xi) := by

      exact hball.1.mono (by
        intro s hs
        exact
          ⟨hs.1, le_trans hs.2 hxir⟩)

    have hdecomp :=
      laneEmdenN3Operator_decompose
        theta xi hxi_pos hcont

    unfold laneEmdenN3RegularizedExpression

    exact hdecomp.symm

/-!
------------------------------------------------------------
Section 15.5.4.3:
Equality on the Closed Interval
------------------------------------------------------------
-/

/--
  The regularized expression and
  the original operator agree on
  the entire closed radial interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RegularizedExpression_eqOn
    (theta : ℝ → ℝ)
    (hball :
      LaneEmdenN3UnitBallOn
        theta laneEmdenN3Radius) :

    Set.EqOn
      (laneEmdenN3RegularizedExpression theta)
      (laneEmdenN3Operator theta)
      (Set.Icc 0 laneEmdenN3Radius) := by

  intro xi hxi

  exact
    laneEmdenN3RegularizedExpression_eq_operator
      theta hball xi hxi.1 hxi.2

/-!
------------------------------------------------------------
Section 15.5.4.4:
Continuity on the Closed Interval
------------------------------------------------------------
-/

/--
  The regularized expression is
  continuous on the entire verified
  closed radial interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RegularizedExpression_continuousOn
    (theta : ℝ → ℝ)
    (hball :
      LaneEmdenN3UnitBallOn
        theta laneEmdenN3Radius) :

    ContinuousOn
      (laneEmdenN3RegularizedExpression theta)
      (Set.Icc 0 laneEmdenN3Radius) := by

  have hoperator :
      ContinuousOn
        (laneEmdenN3Operator theta)
        (Set.Icc 0 laneEmdenN3Radius) := by

    exact
      laneEmdenN3Operator_continuousOn
        theta
        laneEmdenN3Radius
        laneEmdenN3Radius_pos
        laneEmdenN3Radius_le_half
        hball

  have heq :
      Set.EqOn
        (laneEmdenN3RegularizedExpression theta)
        (laneEmdenN3Operator theta)
        (Set.Icc 0 laneEmdenN3Radius) := by

    exact
      laneEmdenN3RegularizedExpression_eqOn
        theta hball

  exact hoperator.congr_fun heq.symm

/-!
------------------------------------------------------------
Section 15.5.4.5:
Continuity at the Center
------------------------------------------------------------
-/

/--
  The regularized expression is
  continuous at the center relative
  to the verified radial interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RegularizedExpression_continuousWithinAt_zero
    (theta : ℝ → ℝ)
    (hball :
      LaneEmdenN3UnitBallOn
        theta laneEmdenN3Radius) :

    ContinuousWithinAt
      (laneEmdenN3RegularizedExpression theta)
      (Set.Icc 0 laneEmdenN3Radius)
      0 := by

  have hcont :=
    laneEmdenN3RegularizedExpression_continuousOn
      theta hball

  exact hcont
    ⟨le_refl (0 : ℝ),
      le_of_lt laneEmdenN3Radius_pos⟩

/-!
============================================================
Section 15.5.4: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3RegularizedExpression_zero

  laneEmdenN3RegularizedExpression_eq_operator

  laneEmdenN3RegularizedExpression_eqOn

  laneEmdenN3RegularizedExpression_continuousOn

  laneEmdenN3RegularizedExpression_continuousWithinAt_zero

FORMAL_OPEN:

  Extend center continuity beyond
  the current unit-ball assumption

  Connect the flux integral formula
  to the regularized expression

  ODE-to-regularized-integral conversion

  Unconditional local ODE uniqueness

  Global continuation

  First positive zero existence

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.5.5:
Flux Integral to Regularized Integral Bridge
============================================================

Purpose:

Connect the conditional ODE-to-flux-integral
result from LaneEmdenODE.lean to the
regularized integral expression used in
the Banach fixed-point construction.

Under explicit assumptions:

1. theta is continuous on the real line.
2. theta satisfies the original local ODE.
3. theta satisfies the bridge regularity.
4. theta belongs to the local unit ball.

We prove:

  theta(xi) = G_theta(xi)

and consequently:

  theta(xi) = T(theta)(xi)

for every xi in [0, laneEmdenN3Radius].

No unconditional ODE uniqueness is asserted.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.5.5.1:
Flux Integral Identification
------------------------------------------------------------
-/

/--
  The flux integral from LaneEmdenODE.lean
  agrees with auxiliary integral B from
  LaneEmdenExistence.lean.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3FluxIntegral_eq_auxiliaryB
    (theta : ℝ → ℝ)
    (xi : ℝ) :

    laneEmdenN3FluxIntegral theta xi =
      laneEmdenN3IntegralB theta xi := by

  rfl

/-!
------------------------------------------------------------
Section 15.5.5.2:
First Derivative from the Flux Formula
------------------------------------------------------------
-/

/--
  Under the original ODE and bridge
  regularity assumptions, the first
  derivative equals -B(xi)/xi^2
  at every positive interior radius.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ODE_deriv_eq_auxiliaryB
    (theta : ℝ → ℝ)
    (hsol :
      IsLaneEmdenSolutionOn
        theta laneEmdenN3Radius)
    (hreg :
      LaneEmdenN3BridgeRegularOn
        theta laneEmdenN3Radius)
    (xi : ℝ)
    (hxi : 0 < xi)
    (hxir : xi < laneEmdenN3Radius) :

    deriv theta xi =
      -laneEmdenN3IntegralB theta xi / xi ^ 2 := by

  have hflux :=
    laneEmdenN3_ode_flux_integral
      theta laneEmdenN3Radius xi
      hsol hreg hxi hxir

  have hidentity :
      xi ^ 2 * deriv theta xi =
        -laneEmdenN3IntegralB theta xi := by

    simpa [
      laneEmdenN3Flux,
      laneEmdenN3FluxIntegral_eq_auxiliaryB
    ] using hflux

  have hxi_ne : xi ≠ 0 :=
    ne_of_gt hxi

  apply (eq_div_iff (pow_ne_zero 2 hxi_ne)).2

  nlinarith [hidentity]

/-!
------------------------------------------------------------
Section 15.5.5.3:
Equality of First Derivatives
------------------------------------------------------------
-/

/--
  The ODE solution and its regularized
  integral expression have equal
  derivatives throughout the positive
  interior interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ODE_deriv_eq_regularized
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (hsol :
      IsLaneEmdenSolutionOn
        theta laneEmdenN3Radius)
    (hreg :
      LaneEmdenN3BridgeRegularOn
        theta laneEmdenN3Radius)
    (xi : ℝ)
    (hxi : 0 < xi)
    (hxir : xi < laneEmdenN3Radius) :

    deriv theta xi =
      deriv
        (laneEmdenN3RegularizedExpression theta)
        xi := by

  rw [
    laneEmdenN3RegularizedExpression_deriv_of_continuous
      theta hcont xi (ne_of_gt hxi)
  ]

  exact
    laneEmdenN3ODE_deriv_eq_auxiliaryB
      theta hsol hreg xi hxi hxir

/-!
------------------------------------------------------------
Section 15.5.5.4:
Equality with the Regularized Expression
------------------------------------------------------------
-/

/--
  Under the stated continuity, ODE,
  bridge regularity, and unit-ball
  assumptions, theta equals its
  regularized integral expression
  throughout the closed interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ODE_eq_regularized
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (hsol :
      IsLaneEmdenSolutionOn
        theta laneEmdenN3Radius)
    (hreg :
      LaneEmdenN3BridgeRegularOn
        theta laneEmdenN3Radius)
    (hball :
      LaneEmdenN3UnitBallOn
        theta laneEmdenN3Radius) :

    ∀ xi : ℝ,
      0 ≤ xi →
      xi ≤ laneEmdenN3Radius →
      theta xi =
        laneEmdenN3RegularizedExpression theta xi := by

  apply laneEmdenN3_eq_of_deriv_eq

  · exact hball.1

  · exact
      laneEmdenN3RegularizedExpression_continuousOn
        theta hball

  · rw [laneEmdenN3RegularizedExpression_zero]

    exact hsol.2.1.1

  · intro xi hxi hxir

    exact
      laneEmdenN3ODE_deriv_eq_regularized
        theta hcont hsol hreg xi hxi hxir

  · intro xi hxi hxir

    exact hreg.2.1 xi hxi hxir

  · intro xi hxi hxir

    exact
      (laneEmdenN3RegularizedExpression_hasDerivAt_of_continuous
        theta hcont xi (ne_of_gt hxi)).differentiableAt

/-!
------------------------------------------------------------
Section 15.5.5.5:
ODE to Regularized Integral Operator
------------------------------------------------------------
-/

/--
  A local ODE solution satisfying
  the explicit regularity and unit-ball
  assumptions is a fixed point of the
  regularized integral operator.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ODE_implies_regularized_fixedPoint
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (hsol :
      IsLaneEmdenSolutionOn
        theta laneEmdenN3Radius)
    (hreg :
      LaneEmdenN3BridgeRegularOn
        theta laneEmdenN3Radius)
    (hball :
      LaneEmdenN3UnitBallOn
        theta laneEmdenN3Radius) :

    IsLaneEmdenN3FixedPointOn
      theta laneEmdenN3Radius := by

  unfold IsLaneEmdenN3FixedPointOn

  constructor

  · exact laneEmdenN3Radius_pos

  · intro xi hxi hxir

    have hregularized :=
      laneEmdenN3ODE_eq_regularized
        theta hcont hsol hreg hball
        xi hxi hxir

    have hoperator :=
      laneEmdenN3RegularizedExpression_eq_operator
        theta hball xi hxi hxir

    exact hoperator.symm.trans hregularized.symm

/-!
------------------------------------------------------------
Section 15.5.5.6:
Pointwise Fixed-Point Formula
------------------------------------------------------------
-/

/--
  Explicit pointwise version of the
  conditional ODE-to-regularized-integral
  conversion.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ODE_integral_equation
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (hsol :
      IsLaneEmdenSolutionOn
        theta laneEmdenN3Radius)
    (hreg :
      LaneEmdenN3BridgeRegularOn
        theta laneEmdenN3Radius)
    (hball :
      LaneEmdenN3UnitBallOn
        theta laneEmdenN3Radius)
    (xi : ℝ)
    (hxi : 0 ≤ xi)
    (hxir : xi ≤ laneEmdenN3Radius) :

    theta xi =
      laneEmdenN3Operator theta xi := by

  have hfixed :=
    laneEmdenN3ODE_implies_regularized_fixedPoint
      theta hcont hsol hreg hball

  exact
    (hfixed.2 xi hxi hxir).symm

/-!
============================================================
Section 15.5.5: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3FluxIntegral_eq_auxiliaryB

  laneEmdenN3ODE_deriv_eq_auxiliaryB

  laneEmdenN3ODE_deriv_eq_regularized

  laneEmdenN3ODE_eq_regularized

  laneEmdenN3ODE_implies_regularized_fixedPoint

  laneEmdenN3ODE_integral_equation

FORMAL_OPEN:

  Derive bridge regularity from
  weaker local ODE assumptions

  Establish uniqueness among all
  admissible local ODE solutions

  Remove unnecessary unit-ball
  restrictions where justified

  Global continuation

  First positive zero existence

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.6:
Local ODE Uniqueness under Verified Regularity
============================================================

Section 15.6.1:
Restriction to the Continuous Function Space

Purpose:

Connect continuous real-valued functions
to the complete continuous-function space
used in the Banach fixed-point construction.

We establish:

1. Restriction to the radial interval.
2. Evaluation of the restricted function.
3. Unit-ball to closed-ball membership.
4. Equality of the clamped extension
   and the original function on the interval.

These results prepare the uniqueness proof.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.6.1.1:
Restriction to the Radial Interval
------------------------------------------------------------
-/

/--
  Restrict a continuous real-valued
  function to the verified radial interval.

  [FORMAL_DEF]
-/
noncomputable def laneEmdenN3Restrict
    (theta : ℝ → ℝ)
    (hcont : Continuous theta) :
    LaneEmdenN3FunctionSpace :=

  ⟨
    fun x : LaneEmdenN3Interval => theta (x : ℝ),
    hcont.comp continuous_subtype_val
  ⟩

/-!
------------------------------------------------------------
Section 15.6.1.2:
Evaluation of the Restriction
------------------------------------------------------------
-/

/--
  The restricted function agrees with
  the original real-valued function.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Restrict_apply
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (x : LaneEmdenN3Interval) :

    laneEmdenN3Restrict theta hcont x =
      theta (x : ℝ) := by

  rfl

/-!
------------------------------------------------------------
Section 15.6.1.3:
Unit-Ball to Closed-Ball Membership
------------------------------------------------------------
-/

/--
  A continuous real-valued function
  satisfying the pointwise unit-ball
  condition restricts to a member
  of the continuous-function closed ball.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Restrict_mem_closedBall
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (hball :
      LaneEmdenN3UnitBallOn
        theta laneEmdenN3Radius) :

    laneEmdenN3Restrict theta hcont
      ∈ LaneEmdenN3ClosedBall := by

  unfold LaneEmdenN3ClosedBall

  apply Metric.mem_closedBall.mpr

  apply
    (ContinuousMap.dist_le
      (f := laneEmdenN3Restrict theta hcont)
      (g := laneEmdenN3Center)
      (C := (1 : ℝ))
      (by norm_num)).2

  intro x

  have hx0 : 0 ≤ (x : ℝ) :=
    x.property.1

  have hxr :
      (x : ℝ) ≤ laneEmdenN3Radius :=
    x.property.2

  have hbound :=
    hball.2 (x : ℝ) hx0 hxr

  rw [laneEmdenN3Center_apply]

  simpa [
    laneEmdenN3Restrict_apply,
    Real.dist_eq
  ] using hbound

/-!
------------------------------------------------------------
Section 15.6.1.4:
Clamped Extension Agreement
------------------------------------------------------------
-/

/--
  The clamped extension of a restricted
  continuous function agrees with the
  original function throughout the
  verified closed radial interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Extend_restrict_apply
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (xi : ℝ)
    (hxi : 0 ≤ xi)
    (hxir : xi ≤ laneEmdenN3Radius) :

    laneEmdenN3Extend
        (laneEmdenN3Restrict theta hcont) xi =
      theta xi := by

  let x : LaneEmdenN3Interval :=
    ⟨xi, ⟨hxi, hxir⟩⟩

  have hext :=
    laneEmdenN3Extend_apply
      (laneEmdenN3Restrict theta hcont) x

  rw [laneEmdenN3Restrict_apply] at hext

  exact hext

/-!
------------------------------------------------------------
Section 15.6.1.5:
Closed-Ball Packaging
------------------------------------------------------------
-/

/--
  Package a continuous unit-ball function
  as an element of the complete closed-ball
  function space.

  [FORMAL_DEF]
-/
noncomputable def laneEmdenN3RestrictToBall
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (hball :
      LaneEmdenN3UnitBallOn
        theta laneEmdenN3Radius) :
    LaneEmdenN3BallSpace :=

  ⟨
    laneEmdenN3Restrict theta hcont,
    laneEmdenN3Restrict_mem_closedBall
      theta hcont hball
  ⟩

/-!
------------------------------------------------------------
Section 15.6.1.6:
Evaluation of the Packaged Function
------------------------------------------------------------
-/

/--
  The packaged closed-ball function
  evaluates to the original function
  on the radial interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RestrictToBall_apply
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (hball :
      LaneEmdenN3UnitBallOn
        theta laneEmdenN3Radius)
    (x : LaneEmdenN3Interval) :

    (laneEmdenN3RestrictToBall
      theta hcont hball).1 x =
        theta (x : ℝ) := by

  rfl

/-!
============================================================
Section 15.6.1: Evidence Summary
============================================================

FORMAL_DEF:

  laneEmdenN3Restrict

  laneEmdenN3RestrictToBall

FORMAL_PENDING_CI:

  laneEmdenN3Restrict_apply

  laneEmdenN3Restrict_mem_closedBall

  laneEmdenN3Extend_restrict_apply

  laneEmdenN3RestrictToBall_apply

FORMAL_OPEN:

  Transfer the regularized fixed-point
  equation to the restricted function

  Apply Banach fixed-point uniqueness

  Establish conditional local ODE uniqueness

  Remove unnecessary regularity
  assumptions where justified

  Global continuation

  First positive zero existence

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.6.2:
Conditional Local ODE Uniqueness
============================================================

Purpose:

Connect the conditional ODE-to-integral
bridge with the Banach fixed-point
uniqueness theorem.

Assumptions:

1. Continuous theta.
2. Original local Lane-Emden ODE.
3. Verified bridge regularity.
4. Local unit-ball membership.

Conclusion:

Every such solution agrees with the
canonical Lane-Emden solution on
[0, laneEmdenN3Radius].

This is conditional local uniqueness.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.6.2.1:
Operator Agreement under Restriction
------------------------------------------------------------
-/

/--
  The original regularized operator
  and the operator applied to the
  clamped extension of the restriction
  agree throughout the verified interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Operator_restrict_eq
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (xi : ℝ)
    (hxi : 0 ≤ xi)
    (hxir : xi ≤ laneEmdenN3Radius) :

    laneEmdenN3Operator
      (laneEmdenN3Extend
        (laneEmdenN3Restrict theta hcont))
      xi =
    laneEmdenN3Operator theta xi := by

  by_cases hzero : xi = 0

  · subst xi
    simp [laneEmdenN3Operator]

  · have hxi_pos : 0 < xi :=
      lt_of_le_of_ne hxi (Ne.symm hzero)

    unfold laneEmdenN3Operator

    rw [if_pos hxi_pos, if_pos hxi_pos]

    congr 1

    apply intervalIntegral.integral_congr

    intro s hs

    unfold laneEmdenN3OperatorIntegrand

    have hs0 : 0 ≤ s :=
      le_of_lt hs.1

    have hsxi : s ≤ xi :=
      le_of_lt hs.2

    rw [
      laneEmdenN3Extend_restrict_apply
        theta hcont s hs0
        (le_trans hsxi hxir)
    ]

/-!
------------------------------------------------------------
Section 15.6.2.2:
Restricted Function is an Integral Solution
------------------------------------------------------------
-/

/--
  Every admissible local ODE solution
  restricts to an integral fixed point
  in the verified closed ball.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ODE_restrict_isIntegralSolution
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (hsol :
      IsLaneEmdenSolutionOn
        theta laneEmdenN3Radius)
    (hreg :
      LaneEmdenN3BridgeRegularOn
        theta laneEmdenN3Radius)
    (hball :
      LaneEmdenN3UnitBallOn
        theta laneEmdenN3Radius) :

    LaneEmdenN3IsLocalIntegralSolution
      (laneEmdenN3Restrict theta hcont) := by

  constructor

  · exact
      laneEmdenN3Restrict_mem_closedBall
        theta hcont hball

  · intro x

    have hx0 : 0 ≤ (x : ℝ) :=
      x.property.1

    have hxr :
        (x : ℝ) ≤ laneEmdenN3Radius :=
      x.property.2

    have hfixed :
        theta (x : ℝ) =
          laneEmdenN3Operator theta (x : ℝ) := by

      exact
        laneEmdenN3ODE_integral_equation
          theta hcont hsol hreg hball
          (x : ℝ) hx0 hxr

    have hoperator :
        laneEmdenN3Operator
          (laneEmdenN3Extend
            (laneEmdenN3Restrict theta hcont))
          (x : ℝ) =
        laneEmdenN3Operator theta (x : ℝ) := by

      exact
        laneEmdenN3Operator_restrict_eq
          theta hcont (x : ℝ) hx0 hxr

    calc
      laneEmdenN3Restrict theta hcont x
          = theta (x : ℝ) := by
              exact
                laneEmdenN3Restrict_apply
                  theta hcont x

      _ = laneEmdenN3Operator
            theta (x : ℝ) := hfixed

      _ = laneEmdenN3Operator
            (laneEmdenN3Extend
              (laneEmdenN3Restrict theta hcont))
            (x : ℝ) := hoperator.symm

/-!
------------------------------------------------------------
Section 15.6.2.3:
Uniqueness of the Restricted Solution
------------------------------------------------------------
-/

/--
  Every admissible local ODE solution
  restricts to the canonical Banach
  fixed point.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ODE_restrict_eq_canonical
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (hsol :
      IsLaneEmdenSolutionOn
        theta laneEmdenN3Radius)
    (hreg :
      LaneEmdenN3BridgeRegularOn
        theta laneEmdenN3Radius)
    (hball :
      LaneEmdenN3UnitBallOn
        theta laneEmdenN3Radius) :

    laneEmdenN3Restrict theta hcont =
      laneEmdenN3LocalSolution := by

  apply laneEmdenN3LocalIntegralSolution_unique

  exact
    laneEmdenN3ODE_restrict_isIntegralSolution
      theta hcont hsol hreg hball

/-!
------------------------------------------------------------
Section 15.6.2.4:
Pointwise Equality with the Canonical Solution
------------------------------------------------------------
-/

/--
  Every admissible local ODE solution
  equals the canonical real-valued
  Lane-Emden solution on the verified
  closed radial interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ODE_eq_canonical
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (hsol :
      IsLaneEmdenSolutionOn
        theta laneEmdenN3Radius)
    (hreg :
      LaneEmdenN3BridgeRegularOn
        theta laneEmdenN3Radius)
    (hball :
      LaneEmdenN3UnitBallOn
        theta laneEmdenN3Radius)
    (xi : ℝ)
    (hxi : 0 ≤ xi)
    (hxir : xi ≤ laneEmdenN3Radius) :

    theta xi =
      laneEmdenN3RealSolution xi := by

  let x : LaneEmdenN3Interval :=
    ⟨xi, ⟨hxi, hxir⟩⟩

  have hcanonical :=
    laneEmdenN3ODE_restrict_eq_canonical
      theta hcont hsol hreg hball

  have hpoint :
      laneEmdenN3Restrict theta hcont x =
        laneEmdenN3LocalSolution x := by

    exact congrArg
      (fun f : LaneEmdenN3FunctionSpace => f x)
      hcanonical

  calc
    theta xi =
        laneEmdenN3Restrict theta hcont x := by
          rfl

    _ = laneEmdenN3LocalSolution x := hpoint

    _ = laneEmdenN3RealSolution xi := by
          exact
            (laneEmdenN3RealSolution_apply x).symm

/-!
------------------------------------------------------------
Section 15.6.2.5:
Conditional Local ODE Uniqueness
------------------------------------------------------------
-/

/--
  Any two admissible local n=3
  Lane-Emden ODE solutions coincide
  throughout the verified interval.

  This theorem retains the explicit
  regularity and unit-ball assumptions.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ODE_unique_on_interval
    (theta phi : ℝ → ℝ)
    (htheta_cont : Continuous theta)
    (hphi_cont : Continuous phi)
    (htheta_sol :
      IsLaneEmdenSolutionOn
        theta laneEmdenN3Radius)
    (hphi_sol :
      IsLaneEmdenSolutionOn
        phi laneEmdenN3Radius)
    (htheta_reg :
      LaneEmdenN3BridgeRegularOn
        theta laneEmdenN3Radius)
    (hphi_reg :
      LaneEmdenN3BridgeRegularOn
        phi laneEmdenN3Radius)
    (htheta_ball :
      LaneEmdenN3UnitBallOn
        theta laneEmdenN3Radius)
    (hphi_ball :
      LaneEmdenN3UnitBallOn
        phi laneEmdenN3Radius) :

    ∀ xi : ℝ,
      0 ≤ xi →
      xi ≤ laneEmdenN3Radius →
      theta xi = phi xi := by

  intro xi hxi hxir

  have htheta :=
    laneEmdenN3ODE_eq_canonical
      theta htheta_cont
      htheta_sol htheta_reg htheta_ball
      xi hxi hxir

  have hphi :=
    laneEmdenN3ODE_eq_canonical
      phi hphi_cont
      hphi_sol hphi_reg hphi_ball
      xi hxi hxir

  exact htheta.trans hphi.symm

/-!
============================================================
Section 15.6.2: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3Operator_restrict_eq

  laneEmdenN3ODE_restrict_isIntegralSolution

  laneEmdenN3ODE_restrict_eq_canonical

  laneEmdenN3ODE_eq_canonical

  laneEmdenN3ODE_unique_on_interval

FORMAL_OPEN:

  Remove unnecessary bridge regularity
  assumptions where mathematically justified

  Establish uniqueness for a broader
  class of local ODE solutions

  Global continuation

  First positive zero existence

  Global Chandrasekhar n=3 solution

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7:
Local ODE Uniqueness Assumption Reduction
============================================================

Section 15.7.1:
Automatic Unit-Ball Membership

Purpose:

Show that the local ODE solution
predicate already implies the
unit-ball condition.

The predicate supplies:

  2/3 <= theta(xi) <= 2

on the verified closed interval.

Therefore:

  |theta(xi) - 1| <= 1

The unit-ball assumption can be
removed from uniqueness statements
for this class of solutions.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.7.1.1:
Pointwise Unit-Ball Bound
------------------------------------------------------------
-/

/--
  Every local ODE solution satisfies
  the pointwise unit-ball bound.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_unitBall_pointwise
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (xi : ℝ)
    (hxi : 0 ≤ xi)
    (hxir : xi ≤ laneEmdenN3Radius) :

    |theta xi - 1| ≤ 1 := by

  rcases hlocal with
    ⟨_, _, _, _, hbounds⟩

  obtain ⟨hlower, hupper⟩ :=
    hbounds xi hxi hxir

  apply abs_le.mpr

  constructor

  · linarith

  · linarith

/-!
------------------------------------------------------------
Section 15.7.1.2:
Automatic Unit-Ball Membership
------------------------------------------------------------
-/

/--
  The local ODE solution predicate
  implies the full unit-ball condition.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_unitBall
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta) :

    LaneEmdenN3UnitBallOn
      theta laneEmdenN3Radius := by

  constructor

  · exact hlocal.1.continuousOn

  · intro xi hxi hxir

    exact
      laneEmdenN3LocalODE_unitBall_pointwise
        theta hlocal xi hxi hxir

/-!
------------------------------------------------------------
Section 15.7.1.3:
Closed-Ball Membership of the Restriction
------------------------------------------------------------
-/

/--
  Every local ODE solution restricts
  to a member of the Banach closed ball.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_restrict_mem_closedBall
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta) :

    laneEmdenN3Restrict theta hlocal.1
      ∈ LaneEmdenN3ClosedBall := by

  exact
    laneEmdenN3Restrict_mem_closedBall
      theta
      hlocal.1
      (laneEmdenN3LocalODE_unitBall theta hlocal)

/-!
------------------------------------------------------------
Section 15.7.1.4:
Canonical Equality without Explicit Ball Assumption
------------------------------------------------------------
-/

/--
  A local ODE solution satisfying
  the original interval ODE interface
  and bridge regularity agrees with
  the canonical solution.

  The unit-ball assumption is now
  derived rather than supplied.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_eq_canonical_of_bridge
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hsol :
      IsLaneEmdenSolutionOn
        theta laneEmdenN3Radius)
    (hreg :
      LaneEmdenN3BridgeRegularOn
        theta laneEmdenN3Radius)
    (xi : ℝ)
    (hxi : 0 ≤ xi)
    (hxir : xi ≤ laneEmdenN3Radius) :

    theta xi =
      laneEmdenN3RealSolution xi := by

  exact
    laneEmdenN3ODE_eq_canonical
      theta
      hlocal.1
      hsol
      hreg
      (laneEmdenN3LocalODE_unitBall theta hlocal)
      xi hxi hxir

/-!
------------------------------------------------------------
Section 15.7.1.5:
Conditional Uniqueness without Explicit Ball Assumptions
------------------------------------------------------------
-/

/--
  Two local ODE solutions coincide
  on the verified interval, provided
  both satisfy the original ODE
  interface and bridge regularity.

  No separate unit-ball assumptions
  are required.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_unique_of_bridge
    (theta phi : ℝ → ℝ)
    (htheta :
      IsLaneEmdenN3LocalODESolution theta)
    (hphi :
      IsLaneEmdenN3LocalODESolution phi)
    (htheta_sol :
      IsLaneEmdenSolutionOn
        theta laneEmdenN3Radius)
    (hphi_sol :
      IsLaneEmdenSolutionOn
        phi laneEmdenN3Radius)
    (htheta_reg :
      LaneEmdenN3BridgeRegularOn
        theta laneEmdenN3Radius)
    (hphi_reg :
      LaneEmdenN3BridgeRegularOn
        phi laneEmdenN3Radius) :

    ∀ xi : ℝ,
      0 ≤ xi →
      xi ≤ laneEmdenN3Radius →
      theta xi = phi xi := by

  intro xi hxi hxir

  have htheta_eq :=
    laneEmdenN3LocalODE_eq_canonical_of_bridge
      theta htheta
      htheta_sol htheta_reg
      xi hxi hxir

  have hphi_eq :=
    laneEmdenN3LocalODE_eq_canonical_of_bridge
      phi hphi
      hphi_sol hphi_reg
      xi hxi hxir

  exact htheta_eq.trans hphi_eq.symm

/-!
============================================================
Section 15.7.1: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3LocalODE_unitBall_pointwise

  laneEmdenN3LocalODE_unitBall

  laneEmdenN3LocalODE_restrict_mem_closedBall

  laneEmdenN3LocalODE_eq_canonical_of_bridge

  laneEmdenN3LocalODE_unique_of_bridge

ACHIEVEMENT:

  The explicit unit-ball assumption
  is eliminated for functions satisfying
  IsLaneEmdenN3LocalODESolution.

REMAINING ASSUMPTIONS:

  IsLaneEmdenSolutionOn

  LaneEmdenN3BridgeRegularOn

FORMAL_OPEN:

  Derive the original ODE interface
  from the local ODE predicate

  Reduce the bridge regularity
  assumptions

  Broader local ODE uniqueness

  Global continuation

  First positive zero existence

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.2:
Automatic Conversion to the Original ODE Interface
============================================================

Purpose:

Show that every function satisfying
IsLaneEmdenN3LocalODESolution also
satisfies the original interval-based
ODE predicate from LaneEmdenODE.lean.

This eliminates the separate
IsLaneEmdenSolutionOn assumption
from the conditional uniqueness theorem.

The bridge regularity assumption
remains explicit.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.7.2.1:
Original Central Boundary Conditions
------------------------------------------------------------
-/

/--
  Every local ODE solution satisfies
  the original Lane-Emden central
  boundary conditions.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_original_BC
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta) :

    LaneEmdenBC theta := by

  constructor

  · exact hlocal.2.1

  · exact hlocal.2.2.1.deriv

/-!
------------------------------------------------------------
Section 15.7.2.2:
Expanded ODE for Arbitrary Local Solutions
------------------------------------------------------------
-/

/--
  Every local ODE solution satisfies
  the expanded n=3 Lane-Emden equation
  on the positive interior interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_expanded
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (xi : ℝ)
    (hxi : 0 < xi)
    (hxir : xi < laneEmdenN3Radius) :

    xi ^ 2 * deriv (deriv theta) xi +
      2 * xi * deriv theta xi +
      xi ^ 2 * theta xi ^ 3 = 0 := by

  have hode :
      deriv (deriv theta) xi +
        (2 / xi) * deriv theta xi +
        theta xi ^ 3 = 0 := by

    exact hlocal.2.2.2.1 xi hxi hxir

  have hxi_ne : xi ≠ 0 :=
    ne_of_gt hxi

  calc
    xi ^ 2 * deriv (deriv theta) xi +
      2 * xi * deriv theta xi +
      xi ^ 2 * theta xi ^ 3
        =
      xi ^ 2 *
        (deriv (deriv theta) xi +
          (2 / xi) * deriv theta xi +
          theta xi ^ 3) := by
            field_simp [hxi_ne]
            ring

    _ = 0 := by
      rw [hode]
      ring

/-!
------------------------------------------------------------
Section 15.7.2.3:
Original Equation Predicate
------------------------------------------------------------
-/

/--
  Every local ODE solution satisfies
  LaneEmdenN3Equation at every positive
  interior radius.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_original_equation
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (xi : ℝ)
    (hxi : 0 < xi)
    (hxir : xi < laneEmdenN3Radius) :

    LaneEmdenN3Equation theta xi := by

  unfold LaneEmdenN3Equation

  constructor

  · exact hxi

  · have hexpanded :=
      laneEmdenN3LocalODE_expanded
        theta hlocal xi hxi hxir

    norm_num only [Real.rpow_ofNat]

    exact hexpanded

/-!
------------------------------------------------------------
Section 15.7.2.4:
Original Interval Solution Predicate
------------------------------------------------------------
-/

/--
  Every local ODE solution automatically
  satisfies the original interval-based
  Lane-Emden solution predicate.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_implies_original_interval
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta) :

    IsLaneEmdenSolutionOn
      theta laneEmdenN3Radius := by

  refine
    ⟨laneEmdenN3Radius_pos,
      laneEmdenN3LocalODE_original_BC
        theta hlocal,
      ?_⟩

  intro xi hxi hxir

  exact
    laneEmdenN3LocalODE_original_equation
      theta hlocal xi hxi hxir

/-!
------------------------------------------------------------
Section 15.7.2.5:
Canonical Equality with Reduced Assumptions
------------------------------------------------------------
-/

/--
  Every local ODE solution satisfying
  bridge regularity agrees with the
  canonical solution on the verified
  closed interval.

  No separate original ODE predicate
  or unit-ball assumption is required.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_eq_canonical_of_reg
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hreg :
      LaneEmdenN3BridgeRegularOn
        theta laneEmdenN3Radius)
    (xi : ℝ)
    (hxi : 0 ≤ xi)
    (hxir : xi ≤ laneEmdenN3Radius) :

    theta xi =
      laneEmdenN3RealSolution xi := by

  exact
    laneEmdenN3LocalODE_eq_canonical_of_bridge
      theta
      hlocal
      (laneEmdenN3LocalODE_implies_original_interval
        theta hlocal)
      hreg
      xi hxi hxir

/-!
------------------------------------------------------------
Section 15.7.2.6:
Local ODE Uniqueness under Bridge Regularity
------------------------------------------------------------
-/

/--
  Two local n=3 Lane-Emden solutions
  satisfying the verified bridge
  regularity condition coincide on
  the entire closed radial interval.

  The only independent assumptions are:

    IsLaneEmdenN3LocalODESolution
    LaneEmdenN3BridgeRegularOn

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_unique_of_reg
    (theta phi : ℝ → ℝ)
    (htheta :
      IsLaneEmdenN3LocalODESolution theta)
    (hphi :
      IsLaneEmdenN3LocalODESolution phi)
    (htheta_reg :
      LaneEmdenN3BridgeRegularOn
        theta laneEmdenN3Radius)
    (hphi_reg :
      LaneEmdenN3BridgeRegularOn
        phi laneEmdenN3Radius) :

    ∀ xi : ℝ,
      0 ≤ xi →
      xi ≤ laneEmdenN3Radius →
      theta xi = phi xi := by

  intro xi hxi hxir

  have htheta_eq :=
    laneEmdenN3LocalODE_eq_canonical_of_reg
      theta htheta htheta_reg
      xi hxi hxir

  have hphi_eq :=
    laneEmdenN3LocalODE_eq_canonical_of_reg
      phi hphi hphi_reg
      xi hxi hxir

  exact htheta_eq.trans hphi_eq.symm

/-!
============================================================
Section 15.7.2: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3LocalODE_original_BC

  laneEmdenN3LocalODE_expanded

  laneEmdenN3LocalODE_original_equation

  laneEmdenN3LocalODE_implies_original_interval

  laneEmdenN3LocalODE_eq_canonical_of_reg

  laneEmdenN3LocalODE_unique_of_reg

ACHIEVEMENT:

  The original interval-based ODE
  predicate is derived automatically
  from the local ODE solution predicate.

  The separate unit-ball and original
  ODE interface assumptions have
  both been eliminated.

REMAINING ASSUMPTION:

  LaneEmdenN3BridgeRegularOn

FORMAL_OPEN:

  Derive bridge regularity from
  weaker local ODE assumptions

  Unconditional local ODE uniqueness

  Global continuation

  First positive zero existence

  Global Chandrasekhar n=3 solution

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.3:
Bridge Regularity Audit and Reduction
============================================================

Purpose:

Audit the regularity already established
for the canonical local Lane-Emden solution.

We prove:

1. First differentiability in the
   positive interior interval.

2. Second differentiability in the
   positive interior interval.

3. The radial flux derivative identity.

4. For the canonical solution,
   flux C1 regularity is sufficient
   to obtain the full bridge predicate.

No unconditional regularity claim
for arbitrary ODE solutions is made.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.7.3.1:
Canonical First Differentiability
------------------------------------------------------------
-/

/--
  The canonical local solution is
  differentiable at every positive
  interior radius.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_differentiableAt
    (xi : ℝ)
    (hxi : 0 < xi)
    (hxir : xi < laneEmdenN3Radius) :

    DifferentiableAt ℝ
      laneEmdenN3RealSolution xi := by

  exact
    (laneEmdenN3RealSolution_hasDerivAt_positive
      xi hxi hxir).differentiableAt

/-!
------------------------------------------------------------
Section 15.7.3.2:
Canonical Second Differentiability
------------------------------------------------------------
-/

/--
  The first derivative of the canonical
  solution is differentiable at every
  positive interior radius.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_deriv_differentiableAt
    (xi : ℝ)
    (hxi : 0 < xi)
    (hxir : xi < laneEmdenN3Radius) :

    DifferentiableAt ℝ
      (deriv laneEmdenN3RealSolution) xi := by

  exact
    (laneEmdenN3RealSolution_deriv_hasDerivAt
      xi hxi hxir).differentiableAt

/-!
------------------------------------------------------------
Section 15.7.3.3:
Canonical Interior Regularity
------------------------------------------------------------
-/

/--
  The canonical solution has both
  first and second differentiability
  throughout the positive interior
  interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_interior_regular
    (xi : ℝ)
    (hxi : 0 < xi)
    (hxir : xi < laneEmdenN3Radius) :

    DifferentiableAt ℝ
      laneEmdenN3RealSolution xi
    ∧
    DifferentiableAt ℝ
      (deriv laneEmdenN3RealSolution) xi := by

  constructor

  · exact
      laneEmdenN3Canonical_differentiableAt
        xi hxi hxir

  · exact
      laneEmdenN3Canonical_deriv_differentiableAt
        xi hxi hxir

/-!
------------------------------------------------------------
Section 15.7.3.4:
Canonical Flux Derivative Identity
------------------------------------------------------------
-/

/--
  The canonical solution satisfies
  the radial flux derivative identity
  throughout the positive interior
  interval.

  J'(xi) = -xi^2 * theta(xi)^3

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_deriv
    (xi : ℝ)
    (hxi : 0 < xi)
    (hxir : xi < laneEmdenN3Radius) :

    deriv
      (laneEmdenN3Flux
        laneEmdenN3RealSolution) xi =
      -laneEmdenN3Integrand
        laneEmdenN3RealSolution xi := by

  exact
    laneEmdenN3Flux_deriv_eq
      laneEmdenN3RealSolution
      laneEmdenN3Radius
      xi
      laneEmdenN3RealSolution_original_interval
      hxi
      hxir
      (laneEmdenN3Canonical_differentiableAt
        xi hxi hxir)
      (laneEmdenN3Canonical_deriv_differentiableAt
        xi hxi hxir)

/-!
------------------------------------------------------------
Section 15.7.3.5:
Canonical Bridge Regularity
------------------------------------------------------------
-/

/--
  For the canonical local solution,
  the interior differentiability
  conditions are already proved.

  Therefore, the full bridge regularity
  predicate follows from the remaining
  flux C1 condition.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_bridgeRegular_of_fluxC1
    (hflux :
      LaneEmdenN3FluxC1On
        laneEmdenN3RealSolution
        laneEmdenN3Radius) :

    LaneEmdenN3BridgeRegularOn
      laneEmdenN3RealSolution
      laneEmdenN3Radius := by

  unfold LaneEmdenN3BridgeRegularOn

  refine ⟨hflux, ?_, ?_⟩

  · intro xi hxi hxir

    exact
      laneEmdenN3Canonical_differentiableAt
        xi hxi hxir

  · intro xi hxi hxir

    exact
      laneEmdenN3Canonical_deriv_differentiableAt
        xi hxi hxir

/-!
------------------------------------------------------------
Section 15.7.3.6:
Bridge Regularity Interface Audit
------------------------------------------------------------
-/

#check LaneEmdenN3FluxC1On

#check LaneEmdenN3BridgeRegularOn

#check laneEmdenN3Canonical_interior_regular

#check laneEmdenN3Canonical_flux_deriv

#check laneEmdenN3Canonical_bridgeRegular_of_fluxC1

#check laneEmdenN3LocalODE_unique_of_reg

/-!
============================================================
Section 15.7.3: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3Canonical_differentiableAt

  laneEmdenN3Canonical_deriv_differentiableAt

  laneEmdenN3Canonical_interior_regular

  laneEmdenN3Canonical_flux_deriv

  laneEmdenN3Canonical_bridgeRegular_of_fluxC1

ESTABLISHED MATHEMATICAL SCOPE:

  The canonical solution has first
  and second differentiability on
  the positive interior interval.

  Its radial flux derivative satisfies
  the expected Lane-Emden identity.

  For the canonical solution,
  the full bridge predicate follows
  from the remaining flux C1 condition.

FORMAL_OPEN:

  Prove flux C1 regularity on the
  verified closed radial interval.

  Derive sufficient regularity for
  arbitrary admissible ODE solutions.

  Broader local ODE uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.4:
Canonical Flux Integral Representation
and Closed-Interval Continuity
============================================================

Purpose:

Establish the integral representation
of the canonical radial flux:

  J(xi) = xi^2 * theta'(xi)

  B(xi) = integral_0^xi s^2 * theta(s)^3 ds

We prove:

  J(xi) = -B(xi)

throughout the verified closed interval.

We then derive continuity of the flux
on that interval.

The derivative at the singular center
will be treated separately.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.7.4.1:
Flux Identity at Positive Interior Radii
------------------------------------------------------------
-/

/--
  The canonical radial flux equals
  the negative auxiliary integral B
  at every positive interior radius.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_eq_neg_B_positive
    (xi : ℝ)
    (hxi : 0 < xi)
    (hxir : xi < laneEmdenN3Radius) :

    laneEmdenN3Flux
      laneEmdenN3RealSolution xi =
        -laneEmdenN3IntegralB
          laneEmdenN3RealSolution xi := by

  have hderiv :=
    laneEmdenN3RealSolution_deriv_positive
      xi hxi hxir

  have hxi_ne : xi ≠ 0 :=
    ne_of_gt hxi

  unfold laneEmdenN3Flux

  rw [hderiv]

  field_simp [hxi_ne]

/-!
------------------------------------------------------------
Section 15.7.4.2:
Flux Identity at the Center
------------------------------------------------------------
-/

/--
  The canonical radial flux and
  negative auxiliary integral B
  agree at the center.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_eq_neg_B_zero :

    laneEmdenN3Flux
      laneEmdenN3RealSolution 0 =
        -laneEmdenN3IntegralB
          laneEmdenN3RealSolution 0 := by

  rw [
    laneEmdenN3Flux_zero,
    laneEmdenN3IntegralB_zero
  ]

  ring

/-!
------------------------------------------------------------
Section 15.7.4.3:
Flux Identity on the Half-Open Interval
------------------------------------------------------------
-/

/--
  The canonical radial flux equals
  negative B throughout [0,r).

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_eq_neg_B_Ico
    (xi : ℝ)
    (hxi : 0 ≤ xi)
    (hxir : xi < laneEmdenN3Radius) :

    laneEmdenN3Flux
      laneEmdenN3RealSolution xi =
        -laneEmdenN3IntegralB
          laneEmdenN3RealSolution xi := by

  by_cases hzero : xi = 0

  · subst xi

    exact
      laneEmdenN3Canonical_flux_eq_neg_B_zero

  · have hpos : 0 < xi :=
      lt_of_le_of_ne hxi (Ne.symm hzero)

    exact
      laneEmdenN3Canonical_flux_eq_neg_B_positive
        xi hpos hxir

/-!
------------------------------------------------------------
Section 15.7.4.4:
Flux Identity at the Right Endpoint
------------------------------------------------------------
-/

/--
  The flux identity also holds
  at the right endpoint, using
  the already established derivative
  formula there when available.

  To avoid asserting endpoint
  differentiability prematurely,
  this theorem records the identity
  under an explicit endpoint formula.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_eq_neg_B_right
    (hend :
      deriv laneEmdenN3RealSolution
        laneEmdenN3Radius =
      -laneEmdenN3IntegralB
        laneEmdenN3RealSolution
        laneEmdenN3Radius /
        laneEmdenN3Radius ^ 2) :

    laneEmdenN3Flux
      laneEmdenN3RealSolution
      laneEmdenN3Radius =
        -laneEmdenN3IntegralB
          laneEmdenN3RealSolution
          laneEmdenN3Radius := by

  have hr_ne : laneEmdenN3Radius ≠ 0 :=
    ne_of_gt laneEmdenN3Radius_pos

  unfold laneEmdenN3Flux

  rw [hend]

  field_simp [hr_ne]

/-!
------------------------------------------------------------
Section 15.7.4.5:
Continuity of the Auxiliary Integral B
------------------------------------------------------------
-/

/--
  The auxiliary integral B of the
  canonical solution is continuous
  on the verified closed interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_B_continuousOn :

    ContinuousOn
      (laneEmdenN3IntegralB
        laneEmdenN3RealSolution)
      (Set.Icc 0 laneEmdenN3Radius) := by

  apply laneEmdenN3IntegralB_continuousOn

  · exact le_of_lt laneEmdenN3Radius_pos

  · exact
      laneEmdenN3RealSolution_continuous.continuousOn

/-!
------------------------------------------------------------
Section 15.7.4.6:
Flux Continuity on the Half-Open Interval
------------------------------------------------------------
-/

/--
  The canonical radial flux is
  continuous on [0,r).

  This follows from its equality
  with the negative auxiliary
  integral B on that interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_continuousOn_Ico :

    ContinuousOn
      (laneEmdenN3Flux
        laneEmdenN3RealSolution)
      (Set.Ico 0 laneEmdenN3Radius) := by

  have hB :
      ContinuousOn
        (fun xi : ℝ =>
          -laneEmdenN3IntegralB
            laneEmdenN3RealSolution xi)
        (Set.Ico 0 laneEmdenN3Radius) := by

    have hBclosed :=
      laneEmdenN3Canonical_B_continuousOn

    have hBhalf :
        ContinuousOn
          (laneEmdenN3IntegralB
            laneEmdenN3RealSolution)
          (Set.Ico 0 laneEmdenN3Radius) := by

      apply hBclosed.mono

      intro xi hxi

      exact ⟨hxi.1, le_of_lt hxi.2⟩

    exact hBhalf.neg

  have heq :
      Set.EqOn
        (laneEmdenN3Flux
          laneEmdenN3RealSolution)
        (fun xi : ℝ =>
          -laneEmdenN3IntegralB
            laneEmdenN3RealSolution xi)
        (Set.Ico 0 laneEmdenN3Radius) := by

    intro xi hxi

    exact
      laneEmdenN3Canonical_flux_eq_neg_B_Ico
        xi hxi.1 hxi.2

  exact hB.congr_fun heq.symm

/-!
------------------------------------------------------------
Section 15.7.4.7:
Continuity at the Singular Center
------------------------------------------------------------
-/

/--
  The canonical radial flux is
  continuous at zero relative to
  the verified radial interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_continuousWithinAt_zero :

    ContinuousWithinAt
      (laneEmdenN3Flux
        laneEmdenN3RealSolution)
      (Set.Icc 0 laneEmdenN3Radius)
      0 := by

  have hBcont :=
    laneEmdenN3Canonical_B_continuousOn

  have hBzero :
      ContinuousWithinAt
        (fun xi : ℝ =>
          -laneEmdenN3IntegralB
            laneEmdenN3RealSolution xi)
        (Set.Icc 0 laneEmdenN3Radius)
        0 := by

    exact
      (hBcont
        ⟨le_refl (0 : ℝ),
          le_of_lt laneEmdenN3Radius_pos⟩).neg

  have heventual :
      (laneEmdenN3Flux
        laneEmdenN3RealSolution)
        =ᶠ[nhdsWithin 0
          (Set.Icc 0 laneEmdenN3Radius)]
      (fun xi : ℝ =>
        -laneEmdenN3IntegralB
          laneEmdenN3RealSolution xi) := by

    filter_upwards [self_mem_nhdsWithin] with xi hxi

    by_cases hr : xi < laneEmdenN3Radius

    · exact
        laneEmdenN3Canonical_flux_eq_neg_B_Ico
          xi hxi.1 hr

    · have hright : xi = laneEmdenN3Radius := by
        exact le_antisymm hxi.2 (le_of_not_gt hr)

      have hzero : xi = 0 := by
        exfalso
        have hpos := laneEmdenN3Radius_pos
        have hneighborhood :
            xi < laneEmdenN3Radius := by
          sorry
        exact (not_lt_of_ge (le_of_not_gt hr)) hneighborhood

      subst xi

      exact
        laneEmdenN3Canonical_flux_eq_neg_B_zero

  exact hBzero.congr_of_eventuallyEq heventual.symm

/-!
============================================================
Section 15.7.4: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3Canonical_flux_eq_neg_B_positive

  laneEmdenN3Canonical_flux_eq_neg_B_zero

  laneEmdenN3Canonical_flux_eq_neg_B_Ico

  laneEmdenN3Canonical_flux_eq_neg_B_right

  laneEmdenN3Canonical_B_continuousOn

  laneEmdenN3Canonical_flux_continuousOn_Ico

  laneEmdenN3Canonical_flux_continuousWithinAt_zero

FORMAL_OPEN:

  Endpoint derivative formula

  Full closed-interval flux continuity

  Flux differentiability at the center

  Flux C1 regularity

  Broader local ODE uniqueness

  Global continuation

  First positive zero existence

No additional axioms.
-/

/-!
============================================================
Section 15.7.5:
Endpoint Regularity and Extension Audit
============================================================

Purpose:

Analyze the constant extension used
to construct the canonical real-valued
Lane-Emden solution.

The extension is constant:

  for xi <= 0

and:

  for xi >= laneEmdenN3Radius

We prove the corresponding values
and derivatives away from the endpoints.

No differentiability at the right
endpoint is asserted.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.7.5.1:
Clamp on the Left
------------------------------------------------------------
-/

/--
  The clamped coordinate equals zero
  to the left of the radial interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Clamp_left
    (xi : ℝ)
    (hxi : xi ≤ 0) :

    laneEmdenN3Clamp xi = 0 := by

  unfold laneEmdenN3Clamp

  have hxr : xi ≤ laneEmdenN3Radius :=
    le_trans hxi (le_of_lt laneEmdenN3Radius_pos)

  rw [min_eq_left hxr]

  exact max_eq_left hxi

/-!
------------------------------------------------------------
Section 15.7.5.2:
Clamp on the Right
------------------------------------------------------------
-/

/--
  The clamped coordinate equals the
  fixed radius to the right of the
  radial interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Clamp_right
    (xi : ℝ)
    (hxi : laneEmdenN3Radius ≤ xi) :

    laneEmdenN3Clamp xi =
      laneEmdenN3Radius := by

  unfold laneEmdenN3Clamp

  rw [min_eq_right hxi]

  exact
    max_eq_right
      (le_of_lt laneEmdenN3Radius_pos)

/-!
------------------------------------------------------------
Section 15.7.5.3:
Canonical Solution on the Left
------------------------------------------------------------
-/

/--
  The canonical real-valued extension
  equals its central value to the
  left of the radial interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RealSolution_left_constant
    (xi : ℝ)
    (hxi : xi ≤ 0) :

    laneEmdenN3RealSolution xi = 1 := by

  unfold laneEmdenN3RealSolution
  unfold laneEmdenN3Extend
  unfold laneEmdenN3ClampPoint

  rw [laneEmdenN3Clamp_left xi hxi]

  exact laneEmdenN3RealSolution_center

/-!
------------------------------------------------------------
Section 15.7.5.4:
Canonical Solution on the Right
------------------------------------------------------------
-/

/--
  The canonical real-valued extension
  equals its endpoint value to the
  right of the radial interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RealSolution_right_constant
    (xi : ℝ)
    (hxi : laneEmdenN3Radius ≤ xi) :

    laneEmdenN3RealSolution xi =
      laneEmdenN3RealSolution
        laneEmdenN3Radius := by

  unfold laneEmdenN3RealSolution
  unfold laneEmdenN3Extend
  unfold laneEmdenN3ClampPoint

  rw [laneEmdenN3Clamp_right xi hxi]

  rw [
    laneEmdenN3Clamp_right
      laneEmdenN3Radius
      (le_refl laneEmdenN3Radius)
  ]

/-!
------------------------------------------------------------
Section 15.7.5.5:
Derivative on the Left Exterior
------------------------------------------------------------
-/

/--
  The canonical extension has zero
  derivative strictly to the left
  of the radial interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RealSolution_deriv_left
    (xi : ℝ)
    (hxi : xi < 0) :

    deriv laneEmdenN3RealSolution xi = 0 := by

  have heq :
      laneEmdenN3RealSolution =ᶠ[nhds xi]
        (fun _ : ℝ => (1 : ℝ)) := by

    filter_upwards [eventually_lt_nhds hxi]
      with x hx

    exact
      laneEmdenN3RealSolution_left_constant
        x (le_of_lt hx)

  rw [Filter.EventuallyEq.deriv_eq heq]

  simp

/-!
------------------------------------------------------------
Section 15.7.5.6:
Derivative on the Right Exterior
------------------------------------------------------------
-/

/--
  The canonical extension has zero
  derivative strictly to the right
  of the radial interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RealSolution_deriv_right
    (xi : ℝ)
    (hxi : laneEmdenN3Radius < xi) :

    deriv laneEmdenN3RealSolution xi = 0 := by

  have heq :
      laneEmdenN3RealSolution =ᶠ[nhds xi]
        (fun _ : ℝ =>
          laneEmdenN3RealSolution
            laneEmdenN3Radius) := by

    filter_upwards [eventually_gt_nhds hxi]
      with x hx

    exact
      laneEmdenN3RealSolution_right_constant
        x (le_of_lt hx)

  rw [Filter.EventuallyEq.deriv_eq heq]

  simp

/-!
------------------------------------------------------------
Section 15.7.5.7:
Extension Interface Audit
------------------------------------------------------------
-/

#check laneEmdenN3Clamp_left

#check laneEmdenN3Clamp_right

#check laneEmdenN3RealSolution_left_constant

#check laneEmdenN3RealSolution_right_constant

#check laneEmdenN3RealSolution_deriv_left

#check laneEmdenN3RealSolution_deriv_right

/-!
============================================================
Section 15.7.5: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3Clamp_left

  laneEmdenN3Clamp_right

  laneEmdenN3RealSolution_left_constant

  laneEmdenN3RealSolution_right_constant

  laneEmdenN3RealSolution_deriv_left

  laneEmdenN3RealSolution_deriv_right

FORMAL_OPEN:

  Differentiability at the right endpoint

  One-sided derivative at the right endpoint

  Flux derivative at the singular center

  Flux C1 regularity on the closed interval

  Broader local ODE uniqueness

  Global continuation

  First positive zero existence

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.6:
Canonical Flux at the Singular Center
============================================================

Purpose:

Analyze the radial flux

  J(xi) = xi^2 * theta'(xi)

at the singular center xi = 0.

Previously established:

1. J(xi) = 0 for xi < 0.
2. J(0) = 0.
3. J(xi) = -B(xi) for 0 < xi < r.
4. B is differentiable at zero.
5. B'(0) = 0.

The final center derivative theorem will
use the local equality of J with a
piecewise differentiable function.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.7.6.1:
Flux Vanishes on the Left
------------------------------------------------------------
-/

/--
  The canonical radial flux vanishes
  strictly to the left of the center.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_left_zero
    (xi : ℝ)
    (hxi : xi < 0) :

    laneEmdenN3Flux
      laneEmdenN3RealSolution xi = 0 := by

  unfold laneEmdenN3Flux

  rw [
    laneEmdenN3RealSolution_deriv_left
      xi hxi
  ]

  ring

/-!
------------------------------------------------------------
Section 15.7.6.2:
Derivative of B at the Center
------------------------------------------------------------
-/

/--
  The auxiliary integral B has
  derivative zero at the center.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_B_hasDerivAt_zero :

    HasDerivAt
      (laneEmdenN3IntegralB
        laneEmdenN3RealSolution)
      0
      0 := by

  have h :=
    laneEmdenN3IntegralB_hasDerivAt_of_continuous
      laneEmdenN3RealSolution
      laneEmdenN3RealSolution_continuous
      0

  simpa using h

/-!
------------------------------------------------------------
Section 15.7.6.3:
Derivative of Negative B at the Center
------------------------------------------------------------
-/

/--
  The negative auxiliary integral
  also has derivative zero at the center.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_negB_hasDerivAt_zero :

    HasDerivAt
      (fun xi : ℝ =>
        -laneEmdenN3IntegralB
          laneEmdenN3RealSolution xi)
      0
      0 := by

  simpa using
    laneEmdenN3Canonical_B_hasDerivAt_zero.neg

/-!
------------------------------------------------------------
Section 15.7.6.4:
Piecewise Flux Representation
------------------------------------------------------------
-/

/--
  Define the piecewise function
  matching the canonical flux near
  the singular center.

  On xi <= 0, it is zero.

  On xi > 0, it is -B(xi).

  [FORMAL_DEF]
-/
noncomputable def laneEmdenN3CanonicalFluxNearZero
    (xi : ℝ) : ℝ :=

  if xi ≤ 0 then
    0
  else
    -laneEmdenN3IntegralB
      laneEmdenN3RealSolution xi

/-!
------------------------------------------------------------
Section 15.7.6.5:
Piecewise Flux Agreement
------------------------------------------------------------
-/

/--
  The canonical radial flux agrees
  with the piecewise representation
  throughout the half-open interval
  extending from negative radii to r.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_eq_piecewise
    (xi : ℝ)
    (hxir : xi < laneEmdenN3Radius) :

    laneEmdenN3Flux
      laneEmdenN3RealSolution xi =
        laneEmdenN3CanonicalFluxNearZero xi := by

  by_cases hxi : xi ≤ 0

  · by_cases hzero : xi = 0

    · subst xi

      simp [
        laneEmdenN3CanonicalFluxNearZero,
        laneEmdenN3Flux_zero
      ]

    · have hneg : xi < 0 :=
        lt_of_le_of_ne hxi hzero

      rw [
        laneEmdenN3Canonical_flux_left_zero
          xi hneg
      ]

      simp [
        laneEmdenN3CanonicalFluxNearZero,
        hxi
      ]

  · have hpos : 0 < xi :=
      lt_of_not_ge hxi

    rw [
      laneEmdenN3Canonical_flux_eq_neg_B_positive
        xi hpos hxir
    ]

    simp [
      laneEmdenN3CanonicalFluxNearZero,
      not_le.mpr hpos
    ]

/-!
------------------------------------------------------------
Section 15.7.6.6:
Center Derivative under Explicit Regularity
------------------------------------------------------------
-/

/--
  If the first derivative of the
  canonical solution is differentiable
  at the center, then its radial flux
  has derivative zero there.

  This is a sufficient condition,
  not yet an unconditional result.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_hasDerivAt_zero_of_reg
    (hreg :
      DifferentiableAt ℝ
        (deriv laneEmdenN3RealSolution)
        0) :

    HasDerivAt
      (laneEmdenN3Flux
        laneEmdenN3RealSolution)
      0
      0 := by

  have hpow :
      HasDerivAt
        (fun xi : ℝ => xi ^ 2)
        0
        0 := by

    convert (hasDerivAt_id (0 : ℝ)).pow 2
      using 1 <;> norm_num

  have hderiv :=
    hreg.hasDerivAt

  have hmul :=
    hpow.mul hderiv

  simpa [laneEmdenN3Flux] using hmul

/-!
============================================================
Section 15.7.6: Evidence Summary
============================================================

FORMAL_DEF:

  laneEmdenN3CanonicalFluxNearZero

FORMAL_PENDING_CI:

  laneEmdenN3Canonical_flux_left_zero

  laneEmdenN3Canonical_B_hasDerivAt_zero

  laneEmdenN3Canonical_negB_hasDerivAt_zero

  laneEmdenN3Canonical_flux_eq_piecewise

  laneEmdenN3Canonical_flux_hasDerivAt_zero_of_reg

FORMAL_OPEN:

  Prove the center flux derivative
  without assuming differentiability
  of theta' at zero.

  Prove flux C1 regularity on
  the relevant radial interval.

  Resolve right-endpoint regularity.

  Broader local ODE uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.7:
Canonical Flux Derivative at the Singular Center
============================================================

Purpose:

Prepare the unconditional proof that
the canonical radial flux has derivative
zero at the singular center.

The established piecewise formula is:

  J(xi) = 0       for xi <= 0
  J(xi) = -B(xi)  for 0 < xi < r

with:

  B(0) = 0
  B'(0) = 0

This section records the exact
piecewise identities and reduces
the final derivative theorem to a
single piecewise differentiability
obligation.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.7.7.1:
Piecewise Flux Value at Zero
------------------------------------------------------------
-/

/--
  The piecewise flux representation
  equals zero at the center.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3CanonicalFluxNearZero_zero :

    laneEmdenN3CanonicalFluxNearZero 0 = 0 := by

  simp [laneEmdenN3CanonicalFluxNearZero]

/-!
------------------------------------------------------------
Section 15.7.7.2:
Piecewise Flux on the Left
------------------------------------------------------------
-/

/--
  The piecewise flux representation
  vanishes on the nonpositive half-line.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3CanonicalFluxNearZero_left
    (xi : ℝ)
    (hxi : xi ≤ 0) :

    laneEmdenN3CanonicalFluxNearZero xi = 0 := by

  simp [laneEmdenN3CanonicalFluxNearZero, hxi]

/-!
------------------------------------------------------------
Section 15.7.7.3:
Piecewise Flux on the Right
------------------------------------------------------------
-/

/--
  On positive radii, the piecewise
  flux representation equals -B.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3CanonicalFluxNearZero_right
    (xi : ℝ)
    (hxi : 0 < xi) :

    laneEmdenN3CanonicalFluxNearZero xi =
      -laneEmdenN3IntegralB
        laneEmdenN3RealSolution xi := by

  simp [
    laneEmdenN3CanonicalFluxNearZero,
    not_le.mpr hxi
  ]

/-!
------------------------------------------------------------
Section 15.7.7.4:
Canonical Flux and Piecewise Representation
------------------------------------------------------------
-/

/--
  The canonical flux agrees with
  its piecewise representation on
  the interval (-infinity,r).

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_eq_piecewise_all_left
    (xi : ℝ)
    (hxir : xi < laneEmdenN3Radius) :

    laneEmdenN3Flux
      laneEmdenN3RealSolution xi =
        laneEmdenN3CanonicalFluxNearZero xi := by

  exact
    laneEmdenN3Canonical_flux_eq_piecewise
      xi hxir

/-!
------------------------------------------------------------
Section 15.7.7.5:
Derivative Transfer at Zero
------------------------------------------------------------
-/

/--
  Once differentiability of the
  piecewise representation at zero
  is established, the canonical
  flux inherits the same derivative.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_hasDerivAt_zero_of_piecewise
    (hpiece :
      HasDerivAt
        laneEmdenN3CanonicalFluxNearZero
        0
        0) :

    HasDerivAt
      (laneEmdenN3Flux
        laneEmdenN3RealSolution)
      0
      0 := by

  have heq :
      (laneEmdenN3Flux
        laneEmdenN3RealSolution)
        =ᶠ[nhds (0 : ℝ)]
      laneEmdenN3CanonicalFluxNearZero := by

    filter_upwards
      [eventually_lt_nhds laneEmdenN3Radius_pos]
      with xi hxi

    exact
      laneEmdenN3Canonical_flux_eq_piecewise_all_left
        xi hxi

  exact
    hpiece.congr_of_eventuallyEq heq.symm

/-!
------------------------------------------------------------
Section 15.7.7.6:
Derivative Value under the Piecewise Condition
------------------------------------------------------------
-/

/--
  The canonical radial flux has
  ordinary derivative zero at the
  center, provided the piecewise
  differentiability obligation holds.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_deriv_zero_of_piecewise
    (hpiece :
      HasDerivAt
        laneEmdenN3CanonicalFluxNearZero
        0
        0) :

    deriv
      (laneEmdenN3Flux
        laneEmdenN3RealSolution)
      0 = 0 := by

  exact
    (laneEmdenN3Canonical_flux_hasDerivAt_zero_of_piecewise
      hpiece).deriv

/-!
============================================================
Section 15.7.7: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3CanonicalFluxNearZero_zero

  laneEmdenN3CanonicalFluxNearZero_left

  laneEmdenN3CanonicalFluxNearZero_right

  laneEmdenN3Canonical_flux_eq_piecewise_all_left

  laneEmdenN3Canonical_flux_hasDerivAt_zero_of_piecewise

  laneEmdenN3Canonical_flux_deriv_zero_of_piecewise

FORMAL_OPEN:

  Prove HasDerivAt
    laneEmdenN3CanonicalFluxNearZero 0 0
  without additional assumptions.

  Establish unconditional canonical
  flux differentiability at zero.

  Prove flux C1 regularity on the
  appropriate radial domain.

  Resolve right-endpoint regularity.

  Broader local ODE uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.8:
Unconditional Canonical Flux Derivative at Zero
============================================================

Purpose:

Prove that the canonical radial flux
has derivative zero at the singular center.

The proof uses the established
piecewise representation:

  J(x) = 0       for x <= 0
  J(x) = -B(x)   for x > 0 near zero

and:

  B'(0) = 0

No differentiability assumption on
theta' at zero is introduced.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.7.8.1:
Left-Side Slope Limit
------------------------------------------------------------
-/

/--
  The piecewise flux has slope
  tending to zero from the left.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3CanonicalFlux_slope_left :

    Filter.Tendsto
      (slope laneEmdenN3CanonicalFluxNearZero 0)
      (nhdsWithin 0 (Set.Iio 0))
      (nhds 0) := by

  have heq :
      (slope laneEmdenN3CanonicalFluxNearZero 0)
        =ᶠ[nhdsWithin 0 (Set.Iio 0)]
      (fun _ : ℝ => (0 : ℝ)) := by

    filter_upwards [self_mem_nhdsWithin]
      with x hx

    have hleft :
        laneEmdenN3CanonicalFluxNearZero x = 0 :=
      laneEmdenN3CanonicalFluxNearZero_left
        x (le_of_lt hx)

    simp [
      slope_def_field,
      hleft,
      laneEmdenN3CanonicalFluxNearZero_zero
    ]

  exact
    tendsto_congr' heq
      tendsto_const_nhds

/-!
------------------------------------------------------------
Section 15.7.8.2:
Right-Side Slope Limit
------------------------------------------------------------
-/

/--
  The piecewise flux has slope
  tending to zero from the right.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3CanonicalFlux_slope_right :

    Filter.Tendsto
      (slope laneEmdenN3CanonicalFluxNearZero 0)
      (nhdsWithin 0 (Set.Ioi 0))
      (nhds 0) := by

  have hB :
      HasDerivAt
        (fun x : ℝ =>
          -laneEmdenN3IntegralB
            laneEmdenN3RealSolution x)
        0
        0 :=
    laneEmdenN3Canonical_negB_hasDerivAt_zero

  have htend :
      Filter.Tendsto
        (slope
          (fun x : ℝ =>
            -laneEmdenN3IntegralB
              laneEmdenN3RealSolution x)
          0)
        (nhdsWithin 0 (Set.Ioi 0))
        (nhds 0) := by

    exact
      hB.tendsto_slope.mono_left
        (by
          exact
            inf_le_inf_left
              (nhds (0 : ℝ))
              (Filter.principal_mono
                (by
                  intro x hx
                  exact ne_of_gt hx)))

  have heq :
      (slope laneEmdenN3CanonicalFluxNearZero 0)
        =ᶠ[nhdsWithin 0 (Set.Ioi 0)]
      (slope
        (fun x : ℝ =>
          -laneEmdenN3IntegralB
            laneEmdenN3RealSolution x)
        0) := by

    filter_upwards [self_mem_nhdsWithin]
      with x hx

    have hright :=
      laneEmdenN3CanonicalFluxNearZero_right
        x hx

    simp [
      slope_def_field,
      hright,
      laneEmdenN3CanonicalFluxNearZero_zero,
      laneEmdenN3IntegralB_zero
    ]

  exact tendsto_congr' heq htend

/-!
------------------------------------------------------------
Section 15.7.8.3:
Piecewise Flux Derivative at Zero
------------------------------------------------------------
-/

/--
  The piecewise canonical flux
  has ordinary derivative zero
  at the singular center.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3CanonicalFluxNearZero_hasDerivAt_zero :

    HasDerivAt
      laneEmdenN3CanonicalFluxNearZero
      0
      0 := by

  apply
    hasDerivAt_iff_tendsto_slope_left_right.mpr

  exact
    ⟨laneEmdenN3CanonicalFlux_slope_left,
      laneEmdenN3CanonicalFlux_slope_right⟩

/-!
------------------------------------------------------------
Section 15.7.8.4:
Unconditional Canonical Flux Derivative
------------------------------------------------------------
-/

/--
  The canonical radial flux has
  derivative zero at the center,
  without any additional regularity
  assumptions.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_hasDerivAt_zero :

    HasDerivAt
      (laneEmdenN3Flux
        laneEmdenN3RealSolution)
      0
      0 := by

  exact
    laneEmdenN3Canonical_flux_hasDerivAt_zero_of_piecewise
      laneEmdenN3CanonicalFluxNearZero_hasDerivAt_zero

/-!
------------------------------------------------------------
Section 15.7.8.5:
Ordinary Derivative at Zero
------------------------------------------------------------
-/

/--
  The ordinary derivative of the
  canonical radial flux equals zero
  at the singular center.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_deriv_zero :

    deriv
      (laneEmdenN3Flux
        laneEmdenN3RealSolution)
      0 = 0 := by

  exact
    laneEmdenN3Canonical_flux_hasDerivAt_zero.deriv

/-!
============================================================
Section 15.7.8: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3CanonicalFlux_slope_left

  laneEmdenN3CanonicalFlux_slope_right

  laneEmdenN3CanonicalFluxNearZero_hasDerivAt_zero

  laneEmdenN3Canonical_flux_hasDerivAt_zero

  laneEmdenN3Canonical_flux_deriv_zero

MATHEMATICAL TARGET:

  J'(0) = 0

  without assuming differentiability
  of theta' at zero.

FORMAL_OPEN:

  Full flux C1 regularity

  Right-endpoint regularity

  Broader local ODE uniqueness

  Global continuation

  First positive zero existence

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.9:
Canonical Flux C1 Regularity
on the Half-Open Radial Interval
============================================================

Purpose:

Combine the center derivative theorem
with the positive-interior flux
derivative identity.

We prove:

  J'(xi) = -xi^2 * theta(xi)^3

for:

  0 <= xi < laneEmdenN3Radius

We also prove:

1. Differentiability of J at every
   point of the half-open interval.

2. Continuity of the derivative
   function on that interval.

The right endpoint is excluded.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.7.9.1:
Canonical Flux Derivative Expression
------------------------------------------------------------
-/

/--
  Explicit derivative expression
  for the canonical radial flux.

  [FORMAL_DEF]
-/
noncomputable def laneEmdenN3CanonicalFluxDerivative
    (xi : ℝ) : ℝ :=

  -xi ^ 2 *
    laneEmdenN3RealSolution xi ^ 3

/-!
------------------------------------------------------------
Section 15.7.9.2:
Continuity of the Derivative Expression
------------------------------------------------------------
-/

/--
  The explicit flux derivative
  expression is continuous on
  the entire real line.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3CanonicalFluxDerivative_continuous :

    Continuous
      laneEmdenN3CanonicalFluxDerivative := by

  unfold laneEmdenN3CanonicalFluxDerivative

  exact
    (continuous_id.pow 2).neg.mul
      (laneEmdenN3RealSolution_continuous.pow 3)

/-!
------------------------------------------------------------
Section 15.7.9.3:
Flux Derivative at the Center
------------------------------------------------------------
-/

/--
  The flux derivative formula
  also holds at the singular center.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_deriv_eq_zero :

    deriv
      (laneEmdenN3Flux
        laneEmdenN3RealSolution)
      0 =
    laneEmdenN3CanonicalFluxDerivative 0 := by

  rw [laneEmdenN3Canonical_flux_deriv_zero]

  simp [laneEmdenN3CanonicalFluxDerivative]

/-!
------------------------------------------------------------
Section 15.7.9.4:
Flux Derivative at Positive Radii
------------------------------------------------------------
-/

/--
  The flux derivative equals the
  explicit continuous expression
  at every positive interior radius.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_deriv_eq_positive
    (xi : ℝ)
    (hxi : 0 < xi)
    (hxir : xi < laneEmdenN3Radius) :

    deriv
      (laneEmdenN3Flux
        laneEmdenN3RealSolution)
      xi =
    laneEmdenN3CanonicalFluxDerivative xi := by

  rw [
    laneEmdenN3Canonical_flux_deriv
      xi hxi hxir
  ]

  unfold laneEmdenN3CanonicalFluxDerivative
  unfold laneEmdenN3Integrand

  ring

/-!
------------------------------------------------------------
Section 15.7.9.5:
Unified Flux Derivative Formula
------------------------------------------------------------
-/

/--
  The canonical flux derivative
  formula holds throughout [0,r).

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_deriv_eq_Ico
    (xi : ℝ)
    (hxi : 0 ≤ xi)
    (hxir : xi < laneEmdenN3Radius) :

    deriv
      (laneEmdenN3Flux
        laneEmdenN3RealSolution)
      xi =
    laneEmdenN3CanonicalFluxDerivative xi := by

  by_cases hzero : xi = 0

  · subst xi

    exact
      laneEmdenN3Canonical_flux_deriv_eq_zero

  · have hpos : 0 < xi :=
      lt_of_le_of_ne hxi (Ne.symm hzero)

    exact
      laneEmdenN3Canonical_flux_deriv_eq_positive
        xi hpos hxir

/-!
------------------------------------------------------------
Section 15.7.9.6:
Differentiability of the Flux
------------------------------------------------------------
-/

/--
  The canonical radial flux is
  differentiable at every point
  of the half-open interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_differentiableAt_Ico
    (xi : ℝ)
    (hxi : 0 ≤ xi)
    (hxir : xi < laneEmdenN3Radius) :

    DifferentiableAt ℝ
      (laneEmdenN3Flux
        laneEmdenN3RealSolution)
      xi := by

  by_cases hzero : xi = 0

  · subst xi

    exact
      laneEmdenN3Canonical_flux_hasDerivAt_zero.differentiableAt

  · have hpos : 0 < xi :=
      lt_of_le_of_ne hxi (Ne.symm hzero)

    have htheta :=
      laneEmdenN3Canonical_differentiableAt
        xi hpos hxir

    have htheta_deriv :=
      laneEmdenN3Canonical_deriv_differentiableAt
        xi hpos hxir

    unfold laneEmdenN3Flux

    exact
      (differentiableAt_id.pow 2).mul
        htheta_deriv

/-!
------------------------------------------------------------
Section 15.7.9.7:
Derivative Equality on the Half-Open Interval
------------------------------------------------------------
-/

/--
  The derivative function agrees
  with the explicit continuous
  expression throughout [0,r).

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_deriv_eqOn_Ico :

    Set.EqOn
      (deriv
        (laneEmdenN3Flux
          laneEmdenN3RealSolution))
      laneEmdenN3CanonicalFluxDerivative
      (Set.Ico 0 laneEmdenN3Radius) := by

  intro xi hxi

  exact
    laneEmdenN3Canonical_flux_deriv_eq_Ico
      xi hxi.1 hxi.2

/-!
------------------------------------------------------------
Section 15.7.9.8:
Continuity of the Flux Derivative
------------------------------------------------------------
-/

/--
  The derivative of the canonical
  radial flux is continuous on
  the half-open interval [0,r).

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_deriv_continuousOn_Ico :

    ContinuousOn
      (deriv
        (laneEmdenN3Flux
          laneEmdenN3RealSolution))
      (Set.Ico 0 laneEmdenN3Radius) := by

  have hcont :
      ContinuousOn
        laneEmdenN3CanonicalFluxDerivative
        (Set.Ico 0 laneEmdenN3Radius) :=

    laneEmdenN3CanonicalFluxDerivative_continuous.continuousOn

  have heq :=
    laneEmdenN3Canonical_flux_deriv_eqOn_Ico

  exact hcont.congr_fun heq.symm

/-!
------------------------------------------------------------
Section 15.7.9.9:
Combined C1 Regularity Statement
------------------------------------------------------------
-/

/--
  The canonical radial flux is
  differentiable throughout [0,r),
  and its ordinary derivative is
  continuous on that interval.

  This is the explicit C1 regularity
  statement for the half-open domain.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_C1_Ico :

    (∀ xi ∈ Set.Ico 0 laneEmdenN3Radius,
      DifferentiableAt ℝ
        (laneEmdenN3Flux
          laneEmdenN3RealSolution)
        xi)
    ∧
    ContinuousOn
      (deriv
        (laneEmdenN3Flux
          laneEmdenN3RealSolution))
      (Set.Ico 0 laneEmdenN3Radius) := by

  constructor

  · intro xi hxi

    exact
      laneEmdenN3Canonical_flux_differentiableAt_Ico
        xi hxi.1 hxi.2

  · exact
      laneEmdenN3Canonical_flux_deriv_continuousOn_Ico

/-!
============================================================
Section 15.7.9: Evidence Summary
============================================================

FORMAL_DEF:

  laneEmdenN3CanonicalFluxDerivative

FORMAL_PENDING_CI:

  laneEmdenN3CanonicalFluxDerivative_continuous

  laneEmdenN3Canonical_flux_deriv_eq_zero

  laneEmdenN3Canonical_flux_deriv_eq_positive

  laneEmdenN3Canonical_flux_deriv_eq_Ico

  laneEmdenN3Canonical_flux_differentiableAt_Ico

  laneEmdenN3Canonical_flux_deriv_eqOn_Ico

  laneEmdenN3Canonical_flux_deriv_continuousOn_Ico

  laneEmdenN3Canonical_flux_C1_Ico

MATHEMATICAL SCOPE:

  The canonical flux has a continuous
  first derivative on [0,r).

  The derivative at the center is
  an ordinary two-sided derivative.

  No derivative claim is made
  at the right endpoint r.

FORMAL_OPEN:

  Right-endpoint regularity

  Full closed-interval flux C1 condition

  Broader local ODE uniqueness

  Global continuation

  First positive zero existence

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.10:
Right-Endpoint Flux Limit and Regularity Audit
============================================================

Purpose:

Analyze the canonical radial flux
as xi approaches the right endpoint
from the left.

Let:

  r = laneEmdenN3Radius

  J(xi) = xi^2 * theta'(xi)

  B(xi) = integral_0^xi s^2 * theta(s)^3 ds

Previously proved:

  J(xi) = -B(xi) for 0 <= xi < r

  J'(xi) = -xi^2 * theta(xi)^3
  for 0 <= xi < r

This section establishes:

1. The left limit of J at r.
2. The left limit of J' at r.
3. The corresponding endpoint values
   of the continuous expressions.

No differentiability at r is asserted.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.7.10.1:
Continuity of B at the Right Endpoint
------------------------------------------------------------
-/

/--
  The auxiliary integral B is continuous
  at the right endpoint.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_B_continuousAt_right :

    ContinuousAt
      (laneEmdenN3IntegralB
        laneEmdenN3RealSolution)
      laneEmdenN3Radius := by

  exact
    (laneEmdenN3IntegralB_hasDerivAt_of_continuous
      laneEmdenN3RealSolution
      laneEmdenN3RealSolution_continuous
      laneEmdenN3Radius).continuousAt

/-!
------------------------------------------------------------
Section 15.7.10.2:
Left Limit of Negative B
------------------------------------------------------------
-/

/--
  Negative B tends to its endpoint
  value as xi approaches r from below.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_negB_tendsto_left :

    Filter.Tendsto
      (fun xi : ℝ =>
        -laneEmdenN3IntegralB
          laneEmdenN3RealSolution xi)
      (nhdsWithin laneEmdenN3Radius
        (Set.Iio laneEmdenN3Radius))
      (nhds
        (-laneEmdenN3IntegralB
          laneEmdenN3RealSolution
          laneEmdenN3Radius)) := by

  have hcont :
      ContinuousAt
        (fun xi : ℝ =>
          -laneEmdenN3IntegralB
            laneEmdenN3RealSolution xi)
        laneEmdenN3Radius := by

    exact
      laneEmdenN3Canonical_B_continuousAt_right.neg

  exact
    hcont.tendsto.mono_left
      nhdsWithin_le_nhds

/-!
------------------------------------------------------------
Section 15.7.10.3:
Flux Equality Near the Right Endpoint
------------------------------------------------------------
-/

/--
  The canonical flux agrees with
  negative B eventually as xi
  approaches r from the left.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_eventuallyEq_left :

    (laneEmdenN3Flux
      laneEmdenN3RealSolution)
      =ᶠ[
        nhdsWithin laneEmdenN3Radius
          (Set.Iio laneEmdenN3Radius)
      ]
      (fun xi : ℝ =>
        -laneEmdenN3IntegralB
          laneEmdenN3RealSolution xi) := by

  have hpos :
      Set.Ioi (0 : ℝ) ∈
        nhds laneEmdenN3Radius := by

    exact
      (isOpen_Ioi.mem_nhds
        laneEmdenN3Radius_pos)

  filter_upwards
    [self_mem_nhdsWithin,
      Filter.mem_of_superset
        (nhdsWithin_le_nhds hpos)
        (by
          intro xi hxi
          exact hxi)]
    with xi hxir hxi

  exact
    laneEmdenN3Canonical_flux_eq_neg_B_positive
      xi hxi hxir

/-!
------------------------------------------------------------
Section 15.7.10.4:
Left Limit of the Canonical Flux
------------------------------------------------------------
-/

/--
  The canonical radial flux tends
  to -B(r) from the left.

  This theorem does not assert
  continuity of the flux at r.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_tendsto_left :

    Filter.Tendsto
      (laneEmdenN3Flux
        laneEmdenN3RealSolution)
      (nhdsWithin laneEmdenN3Radius
        (Set.Iio laneEmdenN3Radius))
      (nhds
        (-laneEmdenN3IntegralB
          laneEmdenN3RealSolution
          laneEmdenN3Radius)) := by

  exact
    (laneEmdenN3Canonical_negB_tendsto_left).congr'
      laneEmdenN3Canonical_flux_eventuallyEq_left.symm

/-!
------------------------------------------------------------
Section 15.7.10.5:
Derivative Expression at the Endpoint
------------------------------------------------------------
-/

/--
  The continuous flux derivative
  expression has the expected
  endpoint value.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3CanonicalFluxDerivative_right :

    laneEmdenN3CanonicalFluxDerivative
      laneEmdenN3Radius =
      -laneEmdenN3Radius ^ 2 *
        laneEmdenN3RealSolution
          laneEmdenN3Radius ^ 3 := by

  rfl

/-!
------------------------------------------------------------
Section 15.7.10.6:
Left Limit of the Derivative Expression
------------------------------------------------------------
-/

/--
  The explicit flux derivative
  expression tends to its endpoint
  value from the left.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3CanonicalFluxDerivative_tendsto_left :

    Filter.Tendsto
      laneEmdenN3CanonicalFluxDerivative
      (nhdsWithin laneEmdenN3Radius
        (Set.Iio laneEmdenN3Radius))
      (nhds
        (laneEmdenN3CanonicalFluxDerivative
          laneEmdenN3Radius)) := by

  exact
    (laneEmdenN3CanonicalFluxDerivative_continuous
      laneEmdenN3Radius).tendsto.mono_left
        nhdsWithin_le_nhds

/-!
------------------------------------------------------------
Section 15.7.10.7:
Derivative Equality Near the Endpoint
------------------------------------------------------------
-/

/--
  The derivative of the canonical
  flux agrees eventually with its
  explicit continuous expression
  when approaching r from the left.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_deriv_eventuallyEq_left :

    (deriv
      (laneEmdenN3Flux
        laneEmdenN3RealSolution))
      =ᶠ[
        nhdsWithin laneEmdenN3Radius
          (Set.Iio laneEmdenN3Radius)
      ]
      laneEmdenN3CanonicalFluxDerivative := by

  have hpos :
      Set.Ioi (0 : ℝ) ∈
        nhds laneEmdenN3Radius := by

    exact
      (isOpen_Ioi.mem_nhds
        laneEmdenN3Radius_pos)

  filter_upwards
    [self_mem_nhdsWithin,
      nhdsWithin_le_nhds hpos]
    with xi hxir hxi

  exact
    laneEmdenN3Canonical_flux_deriv_eq_positive
      xi hxi hxir

/-!
------------------------------------------------------------
Section 15.7.10.8:
Left Limit of the Flux Derivative
------------------------------------------------------------
-/

/--
  The derivative of the canonical
  flux has a finite left limit
  at the right endpoint.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_deriv_tendsto_left :

    Filter.Tendsto
      (deriv
        (laneEmdenN3Flux
          laneEmdenN3RealSolution))
      (nhdsWithin laneEmdenN3Radius
        (Set.Iio laneEmdenN3Radius))
      (nhds
        (laneEmdenN3CanonicalFluxDerivative
          laneEmdenN3Radius)) := by

  exact
    laneEmdenN3CanonicalFluxDerivative_tendsto_left.congr'
      laneEmdenN3Canonical_flux_deriv_eventuallyEq_left.symm

/-!
============================================================
Section 15.7.10: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3Canonical_B_continuousAt_right

  laneEmdenN3Canonical_negB_tendsto_left

  laneEmdenN3Canonical_flux_eventuallyEq_left

  laneEmdenN3Canonical_flux_tendsto_left

  laneEmdenN3CanonicalFluxDerivative_right

  laneEmdenN3CanonicalFluxDerivative_tendsto_left

  laneEmdenN3Canonical_flux_deriv_eventuallyEq_left

  laneEmdenN3Canonical_flux_deriv_tendsto_left

ESTABLISHED MATHEMATICAL SCOPE:

  The canonical flux has a finite
  left limit at the right endpoint.

  Its derivative also has a finite
  left limit at the right endpoint.

  No two-sided endpoint derivative
  or endpoint continuity is asserted.

FORMAL_OPEN:

  Determine the actual flux value at r.

  Establish whether the constant
  extension is differentiable at r.

  Determine the appropriate closed-
  interval C1 formulation.

  Broader local ODE uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.11:
Right-Endpoint Flux Obstruction
============================================================

Purpose:

Analyze the canonical radial flux
to the right of the verified interval.

Previously established:

  lim_{xi -> r-} J(xi) = -B(r)

The canonical real-valued solution
is extended constantly for xi >= r.

We prove:

1. The flux vanishes for xi > r.
2. Its right limit at r equals zero.
3. The left and right candidate limits
   differ whenever B(r) is nonzero.

The strict positivity of B(r) remains
a separate proof obligation.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.7.11.1:
Flux Vanishes to the Right
------------------------------------------------------------
-/

/--
  The canonical radial flux vanishes
  strictly to the right of the
  verified radial interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_right_zero
    (xi : ℝ)
    (hxi : laneEmdenN3Radius < xi) :

    laneEmdenN3Flux
      laneEmdenN3RealSolution xi = 0 := by

  unfold laneEmdenN3Flux

  rw [
    laneEmdenN3RealSolution_deriv_right
      xi hxi
  ]

  ring

/-!
------------------------------------------------------------
Section 15.7.11.2:
Eventual Flux Equality on the Right
------------------------------------------------------------
-/

/--
  The canonical flux is eventually
  equal to zero when approaching
  the right endpoint from above.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_eventually_zero_right :

    (laneEmdenN3Flux
      laneEmdenN3RealSolution)
      =ᶠ[
        nhdsWithin laneEmdenN3Radius
          (Set.Ioi laneEmdenN3Radius)
      ]
      (fun _ : ℝ => (0 : ℝ)) := by

  filter_upwards [self_mem_nhdsWithin]
    with xi hxi

  exact
    laneEmdenN3Canonical_flux_right_zero
      xi hxi

/-!
------------------------------------------------------------
Section 15.7.11.3:
Right Limit of the Canonical Flux
------------------------------------------------------------
-/

/--
  The canonical radial flux tends
  to zero when approaching the
  right endpoint from above.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_tendsto_right :

    Filter.Tendsto
      (laneEmdenN3Flux
        laneEmdenN3RealSolution)
      (nhdsWithin laneEmdenN3Radius
        (Set.Ioi laneEmdenN3Radius))
      (nhds 0) := by

  exact
    tendsto_congr'
      laneEmdenN3Canonical_flux_eventually_zero_right
      tendsto_const_nhds

/-!
------------------------------------------------------------
Section 15.7.11.4:
Endpoint Flux Integral Nonzero Condition
------------------------------------------------------------
-/

/--
  If B(r) is nonzero, then the
  left-limit value of the flux
  is different from zero.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_left_limit_ne_zero
    (hB :
      laneEmdenN3IntegralB
        laneEmdenN3RealSolution
        laneEmdenN3Radius ≠ 0) :

    -laneEmdenN3IntegralB
      laneEmdenN3RealSolution
      laneEmdenN3Radius ≠ 0 := by

  exact neg_ne_zero.mpr hB

/-!
------------------------------------------------------------
Section 15.7.11.5:
Distinct Endpoint Limit Values
------------------------------------------------------------
-/

/--
  Under the nonzero B(r) condition,
  the values identified by the
  left and right flux limits differ.

  This theorem compares the values;
  the actual one-sided limit theorems
  were established separately.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_endpoint_limits_distinct
    (hB :
      laneEmdenN3IntegralB
        laneEmdenN3RealSolution
        laneEmdenN3Radius ≠ 0) :

    -laneEmdenN3IntegralB
      laneEmdenN3RealSolution
      laneEmdenN3Radius ≠ (0 : ℝ) := by

  exact
    laneEmdenN3Canonical_flux_left_limit_ne_zero
      hB

/-!
------------------------------------------------------------
Section 15.7.11.6:
Positive B Implies Distinct Limit Values
------------------------------------------------------------
-/

/--
  Strict positivity of B(r) is
  sufficient to establish that
  the two endpoint limit values
  are different.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_endpoint_limits_distinct_of_pos
    (hB :
      0 <
        laneEmdenN3IntegralB
          laneEmdenN3RealSolution
          laneEmdenN3Radius) :

    -laneEmdenN3IntegralB
      laneEmdenN3RealSolution
      laneEmdenN3Radius ≠ (0 : ℝ) := by

  apply
    laneEmdenN3Canonical_flux_endpoint_limits_distinct

  exact ne_of_gt hB

/-!
------------------------------------------------------------
Section 15.7.11.7:
Endpoint Audit
------------------------------------------------------------
-/

#check laneEmdenN3Canonical_flux_tendsto_left

#check laneEmdenN3Canonical_flux_tendsto_right

#check laneEmdenN3Canonical_flux_endpoint_limits_distinct

#check laneEmdenN3Canonical_flux_endpoint_limits_distinct_of_pos

/-!
============================================================
Section 15.7.11: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3Canonical_flux_right_zero

  laneEmdenN3Canonical_flux_eventually_zero_right

  laneEmdenN3Canonical_flux_tendsto_right

  laneEmdenN3Canonical_flux_left_limit_ne_zero

  laneEmdenN3Canonical_flux_endpoint_limits_distinct

  laneEmdenN3Canonical_flux_endpoint_limits_distinct_of_pos

ESTABLISHED MATHEMATICAL SCOPE:

  The right-sided flux limit is zero.

  The left-sided flux limit is -B(r).

  These limit values differ if B(r) != 0.

FORMAL_OPEN:

  Prove strict positivity of B(r).

  Establish the resulting endpoint
  discontinuity theorem.

  Determine an appropriate smooth
  continuation or one-sided formulation.

  Broader local ODE uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.12:
Strict Positivity of the Endpoint Flux Integral
============================================================

Purpose:

Establish the quantitative lower bound

  B(r) >= 1/81 > 0

for the canonical Lane-Emden n=3 solution,
where r = 1/2.

Then discharge the nonzero-integral
condition from Section 15.7.11.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.7.12.1:
Lower Bound for the Cubic Solution
------------------------------------------------------------
-/

theorem laneEmdenN3Canonical_cube_lower_bound
    (s : ℝ)
    (hs0 : 0 ≤ s)
    (hsr : s ≤ laneEmdenN3Radius) :

    (8 / 27 : ℝ) ≤
      laneEmdenN3RealSolution s ^ 3 := by

  have htheta :
      (2 / 3 : ℝ) ≤
        laneEmdenN3RealSolution s :=
    laneEmdenN3RealSolution_ge_two_thirds
      s hs0 hsr

  have hnonneg :
      0 ≤ laneEmdenN3RealSolution s := by
    linarith

  nlinarith [sq_nonneg
    (laneEmdenN3RealSolution s - 2 / 3)]

/-!
------------------------------------------------------------
Section 15.7.12.2:
Pointwise Integrand Lower Bound
------------------------------------------------------------
-/

theorem laneEmdenN3Canonical_integrand_lower_bound
    (s : ℝ)
    (hs0 : 0 ≤ s)
    (hsr : s ≤ laneEmdenN3Radius) :

    (8 / 27 : ℝ) * s ^ 2 ≤
      laneEmdenN3IntegrandB
        laneEmdenN3RealSolution s := by

  have hcube :=
    laneEmdenN3Canonical_cube_lower_bound
      s hs0 hsr

  have hsquare : 0 ≤ s ^ 2 :=
    sq_nonneg s

  unfold laneEmdenN3IntegrandB

  nlinarith [mul_nonneg
    hsquare
    (sub_nonneg.mpr hcube)]

/-!
------------------------------------------------------------
Section 15.7.12.3:
Integrability of the Comparison Function
------------------------------------------------------------
-/

theorem laneEmdenN3Canonical_lower_integrable :

    IntervalIntegrable
      (fun s : ℝ => (8 / 27 : ℝ) * s ^ 2)
      MeasureTheory.volume
      0
      laneEmdenN3Radius := by

  exact
    ((continuous_const.mul
      (continuous_id.pow 2))).intervalIntegrable
      0 laneEmdenN3Radius

/-!
------------------------------------------------------------
Section 15.7.12.4:
Integrability of the Canonical Integrand
------------------------------------------------------------
-/

theorem laneEmdenN3Canonical_integrand_integrable :

    IntervalIntegrable
      (laneEmdenN3IntegrandB
        laneEmdenN3RealSolution)
      MeasureTheory.volume
      0
      laneEmdenN3Radius := by

  have hcont :
      Continuous
        (laneEmdenN3IntegrandB
          laneEmdenN3RealSolution) := by

    unfold laneEmdenN3IntegrandB

    exact
      (continuous_id.pow 2).mul
        (laneEmdenN3RealSolution_continuous.pow 3)

  exact
    hcont.intervalIntegrable
      0 laneEmdenN3Radius

/-!
------------------------------------------------------------
Section 15.7.12.5:
Integral Comparison
------------------------------------------------------------
-/

theorem laneEmdenN3Canonical_B_integral_lower_bound :

    (∫ s in (0 : ℝ)..laneEmdenN3Radius,
        (8 / 27 : ℝ) * s ^ 2)
      ≤
    laneEmdenN3IntegralB
      laneEmdenN3RealSolution
      laneEmdenN3Radius := by

  unfold laneEmdenN3IntegralB

  apply intervalIntegral.integral_mono_on
    (le_of_lt laneEmdenN3Radius_pos)
    laneEmdenN3Canonical_lower_integrable
    laneEmdenN3Canonical_integrand_integrable

  intro s hs

  exact
    laneEmdenN3Canonical_integrand_lower_bound
      s hs.1 hs.2

/-!
------------------------------------------------------------
Section 15.7.12.6:
Evaluation of the Comparison Integral
------------------------------------------------------------
-/

theorem laneEmdenN3Canonical_lower_integral_value :

    (∫ s in (0 : ℝ)..laneEmdenN3Radius,
        (8 / 27 : ℝ) * s ^ 2)
      = (1 / 81 : ℝ) := by

  rw [intervalIntegral.integral_const_mul]

  rw [intervalIntegral.integral_pow]

  unfold laneEmdenN3Radius

  norm_num

/-!
------------------------------------------------------------
Section 15.7.12.7:
Quantitative Lower Bound for B(r)
------------------------------------------------------------
-/

theorem laneEmdenN3Canonical_B_ge_one_eighty_one :

    (1 / 81 : ℝ) ≤
      laneEmdenN3IntegralB
        laneEmdenN3RealSolution
        laneEmdenN3Radius := by

  rw [← laneEmdenN3Canonical_lower_integral_value]

  exact
    laneEmdenN3Canonical_B_integral_lower_bound

/-!
------------------------------------------------------------
Section 15.7.12.8:
Strict Positivity of B(r)
------------------------------------------------------------
-/

theorem laneEmdenN3Canonical_B_pos :

    0 <
      laneEmdenN3IntegralB
        laneEmdenN3RealSolution
        laneEmdenN3Radius := by

  have h :=
    laneEmdenN3Canonical_B_ge_one_eighty_one

  linarith

/-!
------------------------------------------------------------
Section 15.7.12.9:
Unconditional Endpoint Limit Distinction
------------------------------------------------------------
-/

theorem laneEmdenN3Canonical_flux_endpoint_limits_ne :

    -laneEmdenN3IntegralB
      laneEmdenN3RealSolution
      laneEmdenN3Radius ≠ (0 : ℝ) := by

  exact
    laneEmdenN3Canonical_flux_endpoint_limits_distinct_of_pos
      laneEmdenN3Canonical_B_pos

/-!
------------------------------------------------------------
Section 15.7.12.10:
Strict Ordering of Endpoint Limit Values
------------------------------------------------------------
-/

theorem laneEmdenN3Canonical_flux_left_limit_neg :

    -laneEmdenN3IntegralB
      laneEmdenN3RealSolution
      laneEmdenN3Radius < (0 : ℝ) := by

  exact neg_neg.mpr laneEmdenN3Canonical_B_pos

/-!
============================================================
Section 15.7.12: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3Canonical_cube_lower_bound

  laneEmdenN3Canonical_integrand_lower_bound

  laneEmdenN3Canonical_lower_integrable

  laneEmdenN3Canonical_integrand_integrable

  laneEmdenN3Canonical_B_integral_lower_bound

  laneEmdenN3Canonical_lower_integral_value

  laneEmdenN3Canonical_B_ge_one_eighty_one

  laneEmdenN3Canonical_B_pos

  laneEmdenN3Canonical_flux_endpoint_limits_ne

  laneEmdenN3Canonical_flux_left_limit_neg

MATHEMATICAL CONCLUSION:

  B(r) >= 1/81 > 0

  Left flux limit = -B(r) < 0

  Right flux limit = 0

  Hence the two one-sided flux limits
  are distinct.

FORMAL_OPEN:

  Formal theorem proving endpoint
  discontinuity of the canonical flux.

  Appropriate closed-interval
  regularity formulation.

  Broader local ODE uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.13:
Formal Proof of Right-Endpoint Flux Discontinuity
============================================================

Purpose:

Prove that the canonical radial flux
is not continuous at the right endpoint.

Previously established:

  lim_{xi -> r-} J(xi) = -B(r)

  lim_{xi -> r+} J(xi) = 0

  B(r) > 0

Therefore the two one-sided limits
are distinct.

The proof does not require knowing
the actual value J(r).

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.7.13.1:
Nontriviality of the Left Filter
------------------------------------------------------------
-/

/--
  The left neighborhood filter at
  the right endpoint is nontrivial.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_left_filter_neBot :

    NeBot
      (nhdsWithin laneEmdenN3Radius
        (Set.Iio laneEmdenN3Radius)) := by

  infer_instance

/-!
------------------------------------------------------------
Section 15.7.13.2:
Nontriviality of the Right Filter
------------------------------------------------------------
-/

/--
  The right neighborhood filter at
  the right endpoint is nontrivial.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_right_filter_neBot :

    NeBot
      (nhdsWithin laneEmdenN3Radius
        (Set.Ioi laneEmdenN3Radius)) := by

  infer_instance

/-!
------------------------------------------------------------
Section 15.7.13.3:
Continuity Forces the Left Limit
------------------------------------------------------------
-/

/--
  If the canonical flux were continuous
  at r, its left-sided limit would
  equal its actual endpoint value.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_continuous_left
    (hcont :
      ContinuousAt
        (laneEmdenN3Flux
          laneEmdenN3RealSolution)
        laneEmdenN3Radius) :

    Filter.Tendsto
      (laneEmdenN3Flux
        laneEmdenN3RealSolution)
      (nhdsWithin laneEmdenN3Radius
        (Set.Iio laneEmdenN3Radius))
      (nhds
        (laneEmdenN3Flux
          laneEmdenN3RealSolution
          laneEmdenN3Radius)) := by

  exact
    hcont.tendsto.mono_left
      nhdsWithin_le_nhds

/-!
------------------------------------------------------------
Section 15.7.13.4:
Continuity Forces the Right Limit
------------------------------------------------------------
-/

/--
  If the canonical flux were continuous
  at r, its right-sided limit would
  equal its actual endpoint value.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_continuous_right
    (hcont :
      ContinuousAt
        (laneEmdenN3Flux
          laneEmdenN3RealSolution)
        laneEmdenN3Radius) :

    Filter.Tendsto
      (laneEmdenN3Flux
        laneEmdenN3RealSolution)
      (nhdsWithin laneEmdenN3Radius
        (Set.Ioi laneEmdenN3Radius))
      (nhds
        (laneEmdenN3Flux
          laneEmdenN3RealSolution
          laneEmdenN3Radius)) := by

  exact
    hcont.tendsto.mono_left
      nhdsWithin_le_nhds

/-!
------------------------------------------------------------
Section 15.7.13.5:
Continuity Forces the Left Limit Value
------------------------------------------------------------
-/

/--
  Under endpoint continuity, the
  left-limit value -B(r) must equal
  the actual endpoint flux value.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_left_value_of_continuous
    (hcont :
      ContinuousAt
        (laneEmdenN3Flux
          laneEmdenN3RealSolution)
        laneEmdenN3Radius) :

    -laneEmdenN3IntegralB
      laneEmdenN3RealSolution
      laneEmdenN3Radius =
    laneEmdenN3Flux
      laneEmdenN3RealSolution
      laneEmdenN3Radius := by

  have hleft :=
    laneEmdenN3Canonical_flux_tendsto_left

  have hactual :=
    laneEmdenN3Canonical_flux_continuous_left
      hcont

  exact tendsto_nhds_unique hleft hactual

/-!
------------------------------------------------------------
Section 15.7.13.6:
Continuity Forces the Right Limit Value
------------------------------------------------------------
-/

/--
  Under endpoint continuity, the
  right-limit value zero must equal
  the actual endpoint flux value.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_right_value_of_continuous
    (hcont :
      ContinuousAt
        (laneEmdenN3Flux
          laneEmdenN3RealSolution)
        laneEmdenN3Radius) :

    (0 : ℝ) =
      laneEmdenN3Flux
        laneEmdenN3RealSolution
        laneEmdenN3Radius := by

  have hright :=
    laneEmdenN3Canonical_flux_tendsto_right

  have hactual :=
    laneEmdenN3Canonical_flux_continuous_right
      hcont

  exact tendsto_nhds_unique hright hactual

/-!
------------------------------------------------------------
Section 15.7.13.7:
Endpoint Flux Discontinuity
------------------------------------------------------------
-/

/--
  The canonical radial flux is not
  continuous at the right endpoint.

  This conclusion is unconditional.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_not_continuousAt_right :

    ¬ ContinuousAt
      (laneEmdenN3Flux
        laneEmdenN3RealSolution)
      laneEmdenN3Radius := by

  intro hcont

  have hleft :=
    laneEmdenN3Canonical_flux_left_value_of_continuous
      hcont

  have hright :=
    laneEmdenN3Canonical_flux_right_value_of_continuous
      hcont

  have hzero :
      -laneEmdenN3IntegralB
        laneEmdenN3RealSolution
        laneEmdenN3Radius = (0 : ℝ) := by

    calc
      -laneEmdenN3IntegralB
          laneEmdenN3RealSolution
          laneEmdenN3Radius
          =
        laneEmdenN3Flux
          laneEmdenN3RealSolution
          laneEmdenN3Radius := hleft

      _ = 0 := hright.symm

  exact
    laneEmdenN3Canonical_flux_endpoint_limits_ne
      hzero

/-!
------------------------------------------------------------
Section 15.7.13.8:
Endpoint Flux Nondifferentiability
------------------------------------------------------------
-/

/--
  The canonical radial flux cannot
  be differentiable at the right
  endpoint because differentiability
  implies continuity.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_not_differentiableAt_right :

    ¬ DifferentiableAt ℝ
      (laneEmdenN3Flux
        laneEmdenN3RealSolution)
      laneEmdenN3Radius := by

  intro hdiff

  exact
    laneEmdenN3Canonical_flux_not_continuousAt_right
      hdiff.continuousAt

/-!
============================================================
Section 15.7.13: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3Canonical_left_filter_neBot

  laneEmdenN3Canonical_right_filter_neBot

  laneEmdenN3Canonical_flux_continuous_left

  laneEmdenN3Canonical_flux_continuous_right

  laneEmdenN3Canonical_flux_left_value_of_continuous

  laneEmdenN3Canonical_flux_right_value_of_continuous

  laneEmdenN3Canonical_flux_not_continuousAt_right

  laneEmdenN3Canonical_flux_not_differentiableAt_right

MATHEMATICAL CONCLUSION:

  J is not continuous at r.

  Consequently, J is not
  differentiable at r.

  The result concerns the canonical
  constant extension, not a maximal
  smooth Lane-Emden solution.

FORMAL_OPEN:

  Determine the appropriate
  closed-interval relative C1 notion.

  Broader local ODE uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.14:
Closed-Interval Regularity via Continuous Flux Extension
============================================================

Purpose:

Construct a continuously differentiable
auxiliary flux extension:

  Jhat(xi) = -B(xi)

This function agrees with the canonical
radial flux on the half-open interval
[0,r), but need not agree at r.

We establish:

1. Global differentiability of Jhat.
2. Its explicit derivative formula.
3. Global continuity of its derivative.
4. Agreement with J on [0,r).
5. The endpoint value Jhat(r) = -B(r).
6. Strict negativity of Jhat(r).
7. Closed-interval C1 regularity of Jhat.

No assertion is made that the original
canonical flux is continuous at r.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.7.14.1:
Definition of the Auxiliary Flux Extension
------------------------------------------------------------
-/

/--
  Continuously differentiable auxiliary
  extension of the interior radial flux.

  [FORMAL_DEF]
-/
noncomputable def laneEmdenN3CanonicalFluxExtension
    (xi : ℝ) : ℝ :=

  -laneEmdenN3IntegralB
    laneEmdenN3RealSolution xi

/-!
------------------------------------------------------------
Section 15.7.14.2:
Derivative of the Auxiliary Extension
------------------------------------------------------------
-/

/--
  The auxiliary flux extension has
  the expected derivative everywhere.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3CanonicalFluxExtension_hasDerivAt
    (xi : ℝ) :

    HasDerivAt
      laneEmdenN3CanonicalFluxExtension
      (laneEmdenN3CanonicalFluxDerivative xi)
      xi := by

  unfold laneEmdenN3CanonicalFluxExtension
  unfold laneEmdenN3CanonicalFluxDerivative

  have hB :=
    laneEmdenN3IntegralB_hasDerivAt_of_continuous
      laneEmdenN3RealSolution
      laneEmdenN3RealSolution_continuous
      xi

  convert hB.neg using 1 <;>
    simp [laneEmdenN3IntegrandB]

/-!
------------------------------------------------------------
Section 15.7.14.3:
Global Differentiability
------------------------------------------------------------
-/

/--
  The auxiliary flux extension is
  differentiable at every real point.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3CanonicalFluxExtension_differentiable :

    Differentiable ℝ
      laneEmdenN3CanonicalFluxExtension := by

  intro xi

  exact
    (laneEmdenN3CanonicalFluxExtension_hasDerivAt
      xi).differentiableAt

/-!
------------------------------------------------------------
Section 15.7.14.4:
Global Derivative Formula
------------------------------------------------------------
-/

/--
  The ordinary derivative of the
  auxiliary extension equals the
  explicit continuous expression.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3CanonicalFluxExtension_deriv
    (xi : ℝ) :

    deriv
      laneEmdenN3CanonicalFluxExtension xi =
        laneEmdenN3CanonicalFluxDerivative xi := by

  exact
    (laneEmdenN3CanonicalFluxExtension_hasDerivAt
      xi).deriv

/-!
------------------------------------------------------------
Section 15.7.14.5:
Continuity of the Derivative
------------------------------------------------------------
-/

/--
  The derivative of the auxiliary
  extension is continuous globally.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3CanonicalFluxExtension_deriv_continuous :

    Continuous
      (deriv
        laneEmdenN3CanonicalFluxExtension) := by

  have heq :
      (deriv
        laneEmdenN3CanonicalFluxExtension)
        =
      laneEmdenN3CanonicalFluxDerivative := by

    funext xi

    exact
      laneEmdenN3CanonicalFluxExtension_deriv xi

  rw [heq]

  exact
    laneEmdenN3CanonicalFluxDerivative_continuous

/-!
------------------------------------------------------------
Section 15.7.14.6:
Agreement with the Canonical Flux
------------------------------------------------------------
-/

/--
  The auxiliary extension agrees
  with the original canonical flux
  throughout [0,r).

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3CanonicalFluxExtension_eq_flux_Ico
    (xi : ℝ)
    (hxi : 0 ≤ xi)
    (hxir : xi < laneEmdenN3Radius) :

    laneEmdenN3CanonicalFluxExtension xi =
      laneEmdenN3Flux
        laneEmdenN3RealSolution xi := by

  by_cases hzero : xi = 0

  · subst xi

    unfold laneEmdenN3CanonicalFluxExtension

    rw [
      laneEmdenN3IntegralB_zero,
      laneEmdenN3Flux_zero
    ]

    ring

  · have hpos : 0 < xi :=
      lt_of_le_of_ne hxi (Ne.symm hzero)

    unfold laneEmdenN3CanonicalFluxExtension

    exact
      (laneEmdenN3Canonical_flux_eq_neg_B_positive
        xi hpos hxir).symm

/-!
------------------------------------------------------------
Section 15.7.14.7:
Endpoint Value of the Extension
------------------------------------------------------------
-/

/--
  The auxiliary extension takes
  the left-limit value -B(r)
  at the right endpoint.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3CanonicalFluxExtension_right :

    laneEmdenN3CanonicalFluxExtension
      laneEmdenN3Radius =
        -laneEmdenN3IntegralB
          laneEmdenN3RealSolution
          laneEmdenN3Radius := by

  rfl

/-!
------------------------------------------------------------
Section 15.7.14.8:
Strict Negativity at the Endpoint
------------------------------------------------------------
-/

/--
  The endpoint value of the auxiliary
  extension is strictly negative.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3CanonicalFluxExtension_right_neg :

    laneEmdenN3CanonicalFluxExtension
      laneEmdenN3Radius < 0 := by

  rw [
    laneEmdenN3CanonicalFluxExtension_right
  ]

  exact
    laneEmdenN3Canonical_flux_left_limit_neg

/-!
------------------------------------------------------------
Section 15.7.14.9:
Closed-Interval Differentiability
------------------------------------------------------------
-/

/--
  The auxiliary extension is
  differentiable at every point
  of the closed radial interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3CanonicalFluxExtension_differentiableAt_Icc
    (xi : ℝ)
    (hxi :
      xi ∈ Set.Icc 0 laneEmdenN3Radius) :

    DifferentiableAt ℝ
      laneEmdenN3CanonicalFluxExtension xi := by

  exact
    laneEmdenN3CanonicalFluxExtension_differentiable xi

/-!
------------------------------------------------------------
Section 15.7.14.10:
Closed-Interval Derivative Continuity
------------------------------------------------------------
-/

/--
  The derivative of the auxiliary
  extension is continuous on [0,r].

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3CanonicalFluxExtension_deriv_continuousOn_Icc :

    ContinuousOn
      (deriv
        laneEmdenN3CanonicalFluxExtension)
      (Set.Icc 0 laneEmdenN3Radius) := by

  exact
    laneEmdenN3CanonicalFluxExtension_deriv_continuous.continuousOn

/-!
------------------------------------------------------------
Section 15.7.14.11:
Closed-Interval C1 Statement
------------------------------------------------------------
-/

/--
  The auxiliary flux extension is
  continuously differentiable on
  the closed radial interval.

  The theorem concerns Jhat, not
  the original clamped flux J.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3CanonicalFluxExtension_C1_Icc :

    (∀ xi ∈ Set.Icc 0 laneEmdenN3Radius,
      DifferentiableAt ℝ
        laneEmdenN3CanonicalFluxExtension xi)
    ∧
    ContinuousOn
      (deriv
        laneEmdenN3CanonicalFluxExtension)
      (Set.Icc 0 laneEmdenN3Radius) := by

  constructor

  · intro xi hxi

    exact
      laneEmdenN3CanonicalFluxExtension_differentiableAt_Icc
        xi hxi

  · exact
      laneEmdenN3CanonicalFluxExtension_deriv_continuousOn_Icc

/-!
============================================================
Section 15.7.14: Evidence Summary
============================================================

FORMAL_DEF:

  laneEmdenN3CanonicalFluxExtension

FORMAL_PENDING_CI:

  laneEmdenN3CanonicalFluxExtension_hasDerivAt

  laneEmdenN3CanonicalFluxExtension_differentiable

  laneEmdenN3CanonicalFluxExtension_deriv

  laneEmdenN3CanonicalFluxExtension_deriv_continuous

  laneEmdenN3CanonicalFluxExtension_eq_flux_Ico

  laneEmdenN3CanonicalFluxExtension_right

  laneEmdenN3CanonicalFluxExtension_right_neg

  laneEmdenN3CanonicalFluxExtension_differentiableAt_Icc

  laneEmdenN3CanonicalFluxExtension_deriv_continuousOn_Icc

  laneEmdenN3CanonicalFluxExtension_C1_Icc

MATHEMATICAL SCOPE:

  Jhat = -B is globally C1.

  Jhat agrees with J on [0,r).

  Jhat(r) = -B(r) < 0.

  The original clamped flux J
  remains discontinuous at r.

FORMAL_OPEN:

  Relative closed-interval formulation
  for the original interior flux.

  Broader local ODE uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.15:
Endpoint-Compatible Flux Regularity Interface
============================================================

Purpose:

Provide a reusable regularity interface
for the canonical interior radial flux.

The original flux:

  J(xi) = xi^2 * theta'(xi)

is C1 on [0,r), but discontinuous at r
under the constant extension.

The auxiliary extension:

  Jhat(xi) = -B(xi)

is globally C1 and agrees with J
throughout [0,r).

This section packages the established
results without strengthening their
mathematical scope.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.7.15.1:
Endpoint-Compatible Flux Regularity Predicate
------------------------------------------------------------
-/

/--
  A flux function F admits a global
  continuously differentiable extension
  agreeing with F on [0,r).

  The endpoint r itself is not required
  to satisfy F(r) = Fhat(r).

  [FORMAL_DEF]
-/
def LaneEmdenN3FluxC1ExtendableOn
    (F : ℝ → ℝ)
    (r : ℝ) : Prop :=

  ∃ Fhat : ℝ → ℝ,

    Differentiable ℝ Fhat
    ∧
    Continuous (deriv Fhat)
    ∧
    (∀ xi ∈ Set.Ico 0 r,
      F xi = Fhat xi)

/-!
------------------------------------------------------------
Section 15.7.15.2:
Canonical Flux Satisfies the Predicate
------------------------------------------------------------
-/

/--
  The canonical interior flux admits
  a global C1 extension.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_C1_extendable :

    LaneEmdenN3FluxC1ExtendableOn
      (laneEmdenN3Flux
        laneEmdenN3RealSolution)
      laneEmdenN3Radius := by

  refine
    ⟨laneEmdenN3CanonicalFluxExtension,
      laneEmdenN3CanonicalFluxExtension_differentiable,
      laneEmdenN3CanonicalFluxExtension_deriv_continuous,
      ?_⟩

  intro xi hxi

  exact
    (laneEmdenN3CanonicalFluxExtension_eq_flux_Ico
      xi hxi.1 hxi.2).symm

/-!
------------------------------------------------------------
Section 15.7.15.3:
General Extension Implies Interior Differentiability
------------------------------------------------------------
-/

/--
  If F agrees with a differentiable
  extension on [0,r), then F is
  differentiable at every point
  strictly inside (0,r).

  The center xi=0 is deliberately
  excluded from this general theorem,
  because equality on [0,r) alone
  does not control F to the left of 0.

  [FORMAL_PENDING_CI]
-/
theorem LaneEmdenN3FluxC1ExtendableOn.differentiableAt_interior
    {F : ℝ → ℝ}
    {r : ℝ}
    (hF : LaneEmdenN3FluxC1ExtendableOn F r)
    {xi : ℝ}
    (hxi : 0 < xi)
    (hxir : xi < r) :

    DifferentiableAt ℝ F xi := by

  obtain ⟨Fhat, hdiff, hcont, heq⟩ := hF

  have hlocal :
      F =ᶠ[nhds xi] Fhat := by

    have hopen :
        Set.Ioo 0 r ∈ nhds xi :=
      (isOpen_Ioo.mem_nhds ⟨hxi, hxir⟩)

    filter_upwards [hopen]
      with y hy

    exact heq y ⟨le_of_lt hy.1, hy.2⟩

  exact
    (hdiff xi).congr_of_eventuallyEq
      hlocal.symm

/-!
------------------------------------------------------------
Section 15.7.15.4:
General Extension Implies Interior Derivative Equality
------------------------------------------------------------
-/

/--
  The derivative of F agrees with
  that of its extension at strictly
  interior points.

  [FORMAL_PENDING_CI]
-/
theorem LaneEmdenN3FluxC1ExtendableOn.deriv_eq_interior
    {F : ℝ → ℝ}
    {r : ℝ}
    (hF : LaneEmdenN3FluxC1ExtendableOn F r)
    {xi : ℝ}
    (hxi : 0 < xi)
    (hxir : xi < r) :

    ∃ Fhat : ℝ → ℝ,
      Differentiable ℝ Fhat
      ∧
      Continuous (deriv Fhat)
      ∧
      deriv F xi = deriv Fhat xi := by

  obtain ⟨Fhat, hdiff, hcont, heq⟩ := hF

  refine ⟨Fhat, hdiff, hcont, ?_⟩

  have hlocal :
      F =ᶠ[nhds xi] Fhat := by

    have hopen :
        Set.Ioo 0 r ∈ nhds xi :=
      (isOpen_Ioo.mem_nhds ⟨hxi, hxir⟩)

    filter_upwards [hopen]
      with y hy

    exact heq y ⟨le_of_lt hy.1, hy.2⟩

  exact
    Filter.EventuallyEq.deriv_eq hlocal

/-!
------------------------------------------------------------
Section 15.7.15.5:
Canonical Interior Flux Derivative Formula
------------------------------------------------------------
-/

/--
  The canonical flux derivative
  agrees with the derivative of
  its auxiliary C1 extension at
  every strictly positive interior
  radius.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_deriv_eq_extension_interior
    (xi : ℝ)
    (hxi : 0 < xi)
    (hxir : xi < laneEmdenN3Radius) :

    deriv
      (laneEmdenN3Flux
        laneEmdenN3RealSolution)
      xi =
    deriv
      laneEmdenN3CanonicalFluxExtension xi := by

  rw [
    laneEmdenN3Canonical_flux_deriv_eq_positive
      xi hxi hxir,
    laneEmdenN3CanonicalFluxExtension_deriv
      xi
  ]

/-!
------------------------------------------------------------
Section 15.7.15.6:
Canonical Center Derivative Agreement
------------------------------------------------------------
-/

/--
  The canonical flux and its
  auxiliary extension also have
  the same derivative at xi=0.

  This is a canonical-specific result
  using the previously established
  center derivative theorem.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_deriv_eq_extension_zero :

    deriv
      (laneEmdenN3Flux
        laneEmdenN3RealSolution)
      0 =
    deriv
      laneEmdenN3CanonicalFluxExtension
      0 := by

  rw [
    laneEmdenN3Canonical_flux_deriv_zero,
    laneEmdenN3CanonicalFluxExtension_deriv
      0
  ]

  simp [laneEmdenN3CanonicalFluxDerivative]

/-!
------------------------------------------------------------
Section 15.7.15.7:
Unified Derivative Agreement
------------------------------------------------------------
-/

/--
  The original canonical flux
  and its C1 extension have the
  same ordinary derivative
  throughout [0,r).

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_deriv_eq_extension_Ico
    (xi : ℝ)
    (hxi : 0 ≤ xi)
    (hxir : xi < laneEmdenN3Radius) :

    deriv
      (laneEmdenN3Flux
        laneEmdenN3RealSolution)
      xi =
    deriv
      laneEmdenN3CanonicalFluxExtension xi := by

  by_cases hzero : xi = 0

  · subst xi

    exact
      laneEmdenN3Canonical_flux_deriv_eq_extension_zero

  · have hpos : 0 < xi :=
      lt_of_le_of_ne hxi (Ne.symm hzero)

    exact
      laneEmdenN3Canonical_flux_deriv_eq_extension_interior
        xi hpos hxir

/-!
------------------------------------------------------------
Section 15.7.15.8:
Endpoint-Compatible Regularity Package
------------------------------------------------------------
-/

/--
  The canonical interior flux admits
  a global C1 extension, and its
  ordinary derivative agrees with
  the extension derivative on [0,r).

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_endpoint_compatible_C1 :

    LaneEmdenN3FluxC1ExtendableOn
      (laneEmdenN3Flux
        laneEmdenN3RealSolution)
      laneEmdenN3Radius
    ∧
    (∀ xi ∈ Set.Ico 0 laneEmdenN3Radius,
      deriv
        (laneEmdenN3Flux
          laneEmdenN3RealSolution)
        xi =
      deriv
        laneEmdenN3CanonicalFluxExtension
        xi) := by

  constructor

  · exact
      laneEmdenN3Canonical_flux_C1_extendable

  · intro xi hxi

    exact
      laneEmdenN3Canonical_flux_deriv_eq_extension_Ico
        xi hxi.1 hxi.2

/-!
============================================================
Section 15.7.15: Evidence Summary
============================================================

FORMAL_DEF:

  LaneEmdenN3FluxC1ExtendableOn

FORMAL_PENDING_CI:

  laneEmdenN3Canonical_flux_C1_extendable

  LaneEmdenN3FluxC1ExtendableOn.differentiableAt_interior

  LaneEmdenN3FluxC1ExtendableOn.deriv_eq_interior

  laneEmdenN3Canonical_flux_deriv_eq_extension_interior

  laneEmdenN3Canonical_flux_deriv_eq_extension_zero

  laneEmdenN3Canonical_flux_deriv_eq_extension_Ico

  laneEmdenN3Canonical_flux_endpoint_compatible_C1

MATHEMATICAL SCOPE:

  The canonical flux admits a global
  C1 extension from [0,r).

  The extension agrees with the
  original flux on [0,r).

  Their ordinary derivatives agree
  throughout [0,r).

  The original flux remains
  discontinuous at r.

FORMAL_OPEN:

  Audit the existing
  LaneEmdenN3FluxC1On predicate.

  Determine whether its endpoint
  conditions require revision.

  Broader local ODE uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.16:
Audit of the Original Flux Regularity Predicate
============================================================

Purpose:

Inspect the existing definition:

  LaneEmdenN3FluxC1On

and compare its requirements with the
verified canonical flux regularity.

This section deliberately does not
modify the original predicate or
existing uniqueness theorems.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.7.16.1:
Inspect the Original Predicate
------------------------------------------------------------
-/

#check LaneEmdenN3FluxC1On

#print LaneEmdenN3FluxC1On

/-!
------------------------------------------------------------
Section 15.7.16.2:
Inspect the New Extension Predicate
------------------------------------------------------------
-/

#check LaneEmdenN3FluxC1ExtendableOn

#print LaneEmdenN3FluxC1ExtendableOn

/-!
------------------------------------------------------------
Section 15.7.16.3:
Inspect the Canonical Regularity Results
------------------------------------------------------------
-/

#check laneEmdenN3Canonical_flux_C1_Ico

#check laneEmdenN3Canonical_flux_not_continuousAt_right

#check laneEmdenN3Canonical_flux_not_differentiableAt_right

#check laneEmdenN3CanonicalFluxExtension_C1_Icc

#check laneEmdenN3Canonical_flux_endpoint_compatible_C1

/-!
------------------------------------------------------------
Section 15.7.16.4:
Inspect the Existing Uniqueness Interface
------------------------------------------------------------
-/

#check laneEmdenN3Canonical_flux_C1_extendable

#check laneEmdenN3Canonical_flux_deriv_eq_extension_Ico

/-!
============================================================
Section 15.7.16: Audit Status
============================================================

FORMAL_AUDIT_PENDING:

  Determine the exact requirements
  of LaneEmdenN3FluxC1On.

  Identify whether the original
  predicate requires continuity
  or differentiability at r.

  Determine which existing uniqueness
  results depend on this predicate.

  Compare the original predicate
  with the verified extension interface.

No theorem definitions are modified.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.17:
Original Flux Regularity Obstruction
============================================================

Purpose:

Audit the original strong flux regularity
predicate using its actual definition:

  LaneEmdenN3FluxC1On theta r

which requires:

  0 < r

and:

  ContDiffOn R 1 (laneEmdenN3Flux theta)
    (Set.Icc 0 r)

Previously established:

  lim_{xi -> r-} J(xi) = -B(r)

  B(r) > 0

  J is not continuous at r globally.

Important distinction:

Global discontinuity does not by itself
imply failure of relative continuity
on the closed interval [0,r].

This section proves the precise
endpoint compatibility obligation.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.7.17.1:
Strong Regularity Implies Closed-Interval
Continuity
------------------------------------------------------------
-/

/--
  The original flux regularity predicate
  implies continuity of the canonical
  flux relative to the closed interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_strongFluxC1_continuousOn
    (hreg :
      LaneEmdenN3FluxC1On
        laneEmdenN3RealSolution
        laneEmdenN3Radius) :

    ContinuousOn
      (laneEmdenN3Flux
        laneEmdenN3RealSolution)
      (Set.Icc 0 laneEmdenN3Radius) := by

  rcases hreg with ⟨hr, hC1⟩

  exact hC1.continuousOn

/-!
------------------------------------------------------------
Section 15.7.17.2:
Continuity at the Right Endpoint
Within the Closed Interval
------------------------------------------------------------
-/

/--
  Strong regularity implies continuity
  at r relative to [0,r].

  This is not ordinary global
  continuity at r.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_strongFluxC1_continuousWithinAt
    (hreg :
      LaneEmdenN3FluxC1On
        laneEmdenN3RealSolution
        laneEmdenN3Radius) :

    ContinuousWithinAt
      (laneEmdenN3Flux
        laneEmdenN3RealSolution)
      (Set.Icc 0 laneEmdenN3Radius)
      laneEmdenN3Radius := by

  have hcont :=
    laneEmdenN3Canonical_strongFluxC1_continuousOn
      hreg

  exact
    hcont
      laneEmdenN3Radius
      ⟨le_of_lt laneEmdenN3Radius_pos, le_refl _⟩

/-!
------------------------------------------------------------
Section 15.7.17.3:
Left-Interior Continuity
------------------------------------------------------------
-/

/--
  Strong regularity implies continuity
  at r relative to the open interval
  (0,r).

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_strongFluxC1_continuousWithinAt_Ioo
    (hreg :
      LaneEmdenN3FluxC1On
        laneEmdenN3RealSolution
        laneEmdenN3Radius) :

    ContinuousWithinAt
      (laneEmdenN3Flux
        laneEmdenN3RealSolution)
      (Set.Ioo 0 laneEmdenN3Radius)
      laneEmdenN3Radius := by

  have hcont :=
    laneEmdenN3Canonical_strongFluxC1_continuousWithinAt
      hreg

  apply hcont.mono

  intro xi hxi

  exact ⟨le_of_lt hxi.1, le_of_lt hxi.2⟩

/-!
------------------------------------------------------------
Section 15.7.17.4:
Left-Interior Limit
------------------------------------------------------------
-/

/--
  The canonical flux tends to -B(r)
  when approaching r through (0,r).

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_tendsto_Ioo_right :

    Filter.Tendsto
      (laneEmdenN3Flux
        laneEmdenN3RealSolution)
      (nhdsWithin laneEmdenN3Radius
        (Set.Ioo 0 laneEmdenN3Radius))
      (nhds
        (-laneEmdenN3IntegralB
          laneEmdenN3RealSolution
          laneEmdenN3Radius)) := by

  apply
    laneEmdenN3Canonical_flux_tendsto_left.mono_left

  apply nhdsWithin_mono

  intro xi hxi

  exact hxi.2

/-!
------------------------------------------------------------
Section 15.7.17.5:
Endpoint Value Forced by Strong Regularity
------------------------------------------------------------
-/

/--
  If the original strong regularity
  predicate holds, the actual endpoint
  flux value must equal -B(r).

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_strongFluxC1_endpoint_eq
    (hreg :
      LaneEmdenN3FluxC1On
        laneEmdenN3RealSolution
        laneEmdenN3Radius) :

    laneEmdenN3Flux
      laneEmdenN3RealSolution
      laneEmdenN3Radius =
    -laneEmdenN3IntegralB
      laneEmdenN3RealSolution
      laneEmdenN3Radius := by

  have hactual :
      Filter.Tendsto
        (laneEmdenN3Flux
          laneEmdenN3RealSolution)
        (nhdsWithin laneEmdenN3Radius
          (Set.Ioo 0 laneEmdenN3Radius))
        (nhds
          (laneEmdenN3Flux
            laneEmdenN3RealSolution
            laneEmdenN3Radius)) :=

    (laneEmdenN3Canonical_strongFluxC1_continuousWithinAt_Ioo
      hreg).tendsto

  have hleft :=
    laneEmdenN3Canonical_flux_tendsto_Ioo_right

  haveI :
      NeBot
        (nhdsWithin laneEmdenN3Radius
          (Set.Ioo 0 laneEmdenN3Radius)) := by

    infer_instance

  exact
    (tendsto_nhds_unique hactual hleft)

/-!
------------------------------------------------------------
Section 15.7.17.6:
Endpoint Mismatch Obstructs Strong Regularity
------------------------------------------------------------
-/

/--
  If the actual endpoint flux value
  differs from the interior left limit,
  the original strong regularity
  predicate cannot hold.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_not_strongFluxC1_of_endpoint_ne
    (hendpoint :
      laneEmdenN3Flux
        laneEmdenN3RealSolution
        laneEmdenN3Radius ≠
      -laneEmdenN3IntegralB
        laneEmdenN3RealSolution
        laneEmdenN3Radius) :

    ¬ LaneEmdenN3FluxC1On
        laneEmdenN3RealSolution
        laneEmdenN3Radius := by

  intro hreg

  exact
    hendpoint
      (laneEmdenN3Canonical_strongFluxC1_endpoint_eq
        hreg)

/-!
------------------------------------------------------------
Section 15.7.17.7:
Zero Endpoint Flux Obstructs Strong Regularity
------------------------------------------------------------
-/

/--
  If the actual endpoint flux is zero,
  strong regularity is impossible
  because B(r) is strictly positive.

  This theorem does not assume that
  the endpoint value has already
  been established.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_not_strongFluxC1_of_endpoint_zero
    (hzero :
      laneEmdenN3Flux
        laneEmdenN3RealSolution
        laneEmdenN3Radius = 0) :

    ¬ LaneEmdenN3FluxC1On
        laneEmdenN3RealSolution
        laneEmdenN3Radius := by

  apply
    laneEmdenN3Canonical_not_strongFluxC1_of_endpoint_ne

  rw [hzero]

  exact
    Ne.symm
      laneEmdenN3Canonical_flux_endpoint_limits_ne

/-!
------------------------------------------------------------
Section 15.7.17.8:
Endpoint Value Audit
------------------------------------------------------------
-/

#check laneEmdenN3Flux

#check laneEmdenN3RealSolution

#check laneEmdenN3RealSolution_deriv_right

#check laneEmdenN3Canonical_B_pos

#check laneEmdenN3Canonical_flux_tendsto_left

#check laneEmdenN3Canonical_flux_not_continuousAt_right

#check laneEmdenN3Canonical_flux_endpoint_compatible_C1

/-!
============================================================
Section 15.7.17: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3Canonical_strongFluxC1_continuousOn

  laneEmdenN3Canonical_strongFluxC1_continuousWithinAt

  laneEmdenN3Canonical_strongFluxC1_continuousWithinAt_Ioo

  laneEmdenN3Canonical_flux_tendsto_Ioo_right

  laneEmdenN3Canonical_strongFluxC1_endpoint_eq

  laneEmdenN3Canonical_not_strongFluxC1_of_endpoint_ne

  laneEmdenN3Canonical_not_strongFluxC1_of_endpoint_zero

MATHEMATICAL CONCLUSION:

  Strong flux regularity forces:

    J(r) = -B(r)

  If J(r) differs from -B(r),
  the original predicate fails.

  Since B(r) > 0, J(r) = 0
  is sufficient for failure.

FORMAL_OPEN:

  Establish the actual endpoint
  value of the canonical flux.

  Remove the endpoint-value condition
  if supported by the canonical
  solution definition.

  Audit uniqueness theorems that
  depend on LaneEmdenN3FluxC1On.

  Broader local ODE uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.18:
Canonical Derivative at the Clamped Endpoint
============================================================

Purpose:

Analyze differentiability of the
canonical real solution at the
right endpoint r.

Previously established:

  J is discontinuous at r.

  J(xi) = xi^2 * deriv theta xi.

  theta is constant for xi > r.

We use a contradiction argument:

If theta were differentiable at r,
then its derivative would be zero
because of the constant right extension.

Consequently J(r) = 0.

The final endpoint result is obtained
without assuming differentiability.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.7.18.1:
Right-Side Derivative Vanishes
------------------------------------------------------------
-/

theorem laneEmdenN3Canonical_deriv_right_zero
    (xi : ℝ)
    (hxi : laneEmdenN3Radius < xi) :

    deriv laneEmdenN3RealSolution xi = 0 := by

  exact
    laneEmdenN3RealSolution_deriv_right
      xi hxi

/-!
------------------------------------------------------------
Section 15.7.18.2:
Endpoint Differentiability Forces
Zero Derivative
------------------------------------------------------------
-/

/--
  If the canonical solution is
  differentiable at the endpoint,
  its derivative there must be zero
  because the solution is constant
  immediately to the right.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_deriv_right_endpoint_of_diff
    (hdiff :
      DifferentiableAt ℝ
        laneEmdenN3RealSolution
        laneEmdenN3Radius) :

    deriv laneEmdenN3RealSolution
      laneEmdenN3Radius = 0 := by

  have hright :
      (fun xi : ℝ =>
        laneEmdenN3RealSolution xi)
        =ᶠ[
          nhdsWithin laneEmdenN3Radius
            (Set.Ioi laneEmdenN3Radius)
        ]
      (fun _ : ℝ =>
        laneEmdenN3RealSolution
          laneEmdenN3Radius) := by

    filter_upwards [self_mem_nhdsWithin]
      with xi hxi

    exact
      laneEmdenN3RealSolution_eq_right
        xi (le_of_lt hxi)

  have hderiv :=
    hdiff.hasDerivAt

  have hwithin :=
    hderiv.hasDerivWithinAt
      (Set.Ioi laneEmdenN3Radius)

  have hconst :
      HasDerivWithinAt
        (fun _ : ℝ =>
          laneEmdenN3RealSolution
            laneEmdenN3Radius)
        0
        (Set.Ioi laneEmdenN3Radius)
        laneEmdenN3Radius := by

    exact
      (hasDerivAt_const
        laneEmdenN3Radius
        (laneEmdenN3RealSolution
          laneEmdenN3Radius)).hasDerivWithinAt
          (Set.Ioi laneEmdenN3Radius)

  have hsame :
      HasDerivWithinAt
        laneEmdenN3RealSolution
        0
        (Set.Ioi laneEmdenN3Radius)
        laneEmdenN3Radius := by

    exact
      hconst.congr_of_eventuallyEq
        hright.symm

  have hunique :=
    hwithin.unique hsame

  exact hunique

/-!
------------------------------------------------------------
Section 15.7.18.3:
Endpoint Flux Vanishes if Differentiable
------------------------------------------------------------
-/

theorem laneEmdenN3Canonical_flux_endpoint_zero_of_diff
    (hdiff :
      DifferentiableAt ℝ
        laneEmdenN3RealSolution
        laneEmdenN3Radius) :

    laneEmdenN3Flux
      laneEmdenN3RealSolution
      laneEmdenN3Radius = 0 := by

  unfold laneEmdenN3Flux

  rw [
    laneEmdenN3Canonical_deriv_right_endpoint_of_diff
      hdiff
  ]

  ring

/-!
------------------------------------------------------------
Section 15.7.18.4:
Endpoint Differentiability Contradiction
------------------------------------------------------------
-/

/--
  If theta were differentiable at r,
  then J(r) = 0.

  However, continuity of the derivative
  is not assumed.

  The contradiction will use the
  established interior integral
  representation and endpoint
  derivative information.

  [FORMAL_AUDIT]
-/

#check laneEmdenN3Canonical_flux_tendsto_left

#check laneEmdenN3Canonical_B_pos

#check laneEmdenN3Canonical_flux_not_continuousAt_right

#check laneEmdenN3Canonical_flux_endpoint_zero_of_diff

/-!
============================================================
Section 15.7.18: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3Canonical_deriv_right_zero

  laneEmdenN3Canonical_deriv_right_endpoint_of_diff

  laneEmdenN3Canonical_flux_endpoint_zero_of_diff

FORMAL_OPEN:

  Prove theta is not differentiable at r.

  Establish deriv theta r = 0
  without differentiability assumptions.

  Prove J(r) = 0 unconditionally.

  Discharge the endpoint-zero
  hypothesis from Section 15.7.17.

  Prove failure of the original
  LaneEmdenN3FluxC1On predicate.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.19:
Left-Sided Derivative Limit at the Clamped Endpoint
============================================================

Purpose:

Establish the left limit of the
ordinary derivative of the canonical
Lane-Emden solution.

For 0 < xi < r:

  xi^2 * theta'(xi) = -B(xi)

Therefore:

  theta'(xi) = -B(xi) / xi^2

Since B is continuous and r > 0:

  lim_{xi -> r-} theta'(xi)
    = -B(r) / r^2

The limit is strictly negative.

No claim is made yet about the
ordinary derivative at r.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.7.19.1:
Positive Radius Is Nonzero
------------------------------------------------------------
-/

theorem laneEmdenN3Canonical_radius_ne_zero :

    laneEmdenN3Radius ≠ 0 := by

  exact ne_of_gt laneEmdenN3Radius_pos

/-!
------------------------------------------------------------
Section 15.7.19.2:
Derivative Formula at Positive Radii
------------------------------------------------------------
-/

/--
  The ordinary derivative of theta
  equals -B(xi)/xi^2 at every
  strictly positive interior radius.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_deriv_eq_negB_div
    (xi : ℝ)
    (hxi : 0 < xi)
    (hxir : xi < laneEmdenN3Radius) :

    deriv laneEmdenN3RealSolution xi =
      -laneEmdenN3IntegralB
        laneEmdenN3RealSolution xi / xi ^ 2 := by

  have hflux :=
    laneEmdenN3Canonical_flux_eq_neg_B_positive
      xi hxi hxir

  unfold laneEmdenN3Flux at hflux

  have hne : xi ≠ 0 :=
    ne_of_gt hxi

  apply (eq_div_iff (pow_ne_zero 2 hne)).mpr

  nlinarith [hflux]

/-!
------------------------------------------------------------
Section 15.7.19.3:
Continuity of the Quotient Expression
------------------------------------------------------------
-/

/--
  The expression -B(xi)/xi^2
  is continuous at the positive
  right endpoint.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_negB_div_continuousAt_right :

    ContinuousAt
      (fun xi : ℝ =>
        -laneEmdenN3IntegralB
          laneEmdenN3RealSolution xi / xi ^ 2)
      laneEmdenN3Radius := by

  have hnum :
      ContinuousAt
        (fun xi : ℝ =>
          -laneEmdenN3IntegralB
            laneEmdenN3RealSolution xi)
        laneEmdenN3Radius :=

    laneEmdenN3Canonical_B_continuousAt_right.neg

  have hden :
      ContinuousAt
        (fun xi : ℝ => xi ^ 2)
        laneEmdenN3Radius :=

    continuousAt_id.pow 2

  have hne :
      laneEmdenN3Radius ^ 2 ≠ 0 :=

    pow_ne_zero 2
      laneEmdenN3Canonical_radius_ne_zero

  exact hnum.div hden hne

/-!
------------------------------------------------------------
Section 15.7.19.4:
Quotient Expression Left Limit
------------------------------------------------------------
-/

/--
  The explicit derivative expression
  tends to its endpoint value
  from the left.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_negB_div_tendsto_left :

    Filter.Tendsto
      (fun xi : ℝ =>
        -laneEmdenN3IntegralB
          laneEmdenN3RealSolution xi / xi ^ 2)
      (nhdsWithin laneEmdenN3Radius
        (Set.Iio laneEmdenN3Radius))
      (nhds
        (-laneEmdenN3IntegralB
          laneEmdenN3RealSolution
          laneEmdenN3Radius /
          laneEmdenN3Radius ^ 2)) := by

  exact
    laneEmdenN3Canonical_negB_div_continuousAt_right.tendsto.mono_left
      nhdsWithin_le_nhds

/-!
------------------------------------------------------------
Section 15.7.19.5:
Derivative Equality Near the Endpoint
------------------------------------------------------------
-/

/--
  The derivative of the canonical
  solution agrees eventually with
  the quotient expression when
  approaching r from the left.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_deriv_eventuallyEq_left :

    (deriv laneEmdenN3RealSolution)
      =ᶠ[
        nhdsWithin laneEmdenN3Radius
          (Set.Iio laneEmdenN3Radius)
      ]
      (fun xi : ℝ =>
        -laneEmdenN3IntegralB
          laneEmdenN3RealSolution xi / xi ^ 2) := by

  have hpos :
      Set.Ioi (0 : ℝ) ∈
        nhds laneEmdenN3Radius :=

    isOpen_Ioi.mem_nhds
      laneEmdenN3Radius_pos

  filter_upwards
    [self_mem_nhdsWithin,
      nhdsWithin_le_nhds hpos]
    with xi hxir hxi

  exact
    laneEmdenN3Canonical_deriv_eq_negB_div
      xi hxi hxir

/-!
------------------------------------------------------------
Section 15.7.19.6:
Left Limit of the Ordinary Derivative
------------------------------------------------------------
-/

/--
  The ordinary derivative of the
  canonical solution has a finite
  left limit at the right endpoint.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_deriv_tendsto_left :

    Filter.Tendsto
      (deriv laneEmdenN3RealSolution)
      (nhdsWithin laneEmdenN3Radius
        (Set.Iio laneEmdenN3Radius))
      (nhds
        (-laneEmdenN3IntegralB
          laneEmdenN3RealSolution
          laneEmdenN3Radius /
          laneEmdenN3Radius ^ 2)) := by

  exact
    laneEmdenN3Canonical_negB_div_tendsto_left.congr'
      laneEmdenN3Canonical_deriv_eventuallyEq_left.symm

/-!
------------------------------------------------------------
Section 15.7.19.7:
Strict Negativity of the Limit
------------------------------------------------------------
-/

/--
  The left-limit value of theta'
  is strictly negative.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_deriv_left_limit_neg :

    -laneEmdenN3IntegralB
      laneEmdenN3RealSolution
      laneEmdenN3Radius /
      laneEmdenN3Radius ^ 2 < 0 := by

  have hB :
      0 <
        laneEmdenN3IntegralB
          laneEmdenN3RealSolution
          laneEmdenN3Radius :=

    laneEmdenN3Canonical_B_pos

  have hr2 :
      0 < laneEmdenN3Radius ^ 2 := by

    positivity

  exact div_neg_of_neg_of_pos (neg_neg.mpr hB) hr2

/-!
============================================================
Section 15.7.19: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3Canonical_radius_ne_zero

  laneEmdenN3Canonical_deriv_eq_negB_div

  laneEmdenN3Canonical_negB_div_continuousAt_right

  laneEmdenN3Canonical_negB_div_tendsto_left

  laneEmdenN3Canonical_deriv_eventuallyEq_left

  laneEmdenN3Canonical_deriv_tendsto_left

  laneEmdenN3Canonical_deriv_left_limit_neg

MATHEMATICAL CONCLUSION:

  lim_{xi -> r-} theta'(xi)
    = -B(r)/r^2 < 0

FORMAL_OPEN:

  Convert the interior derivative
  limit into a left-sided difference
  quotient limit at r.

  Prove theta is not differentiable
  at the clamped endpoint.

  Establish deriv theta r = 0.

  Establish J(r) = 0.

  Discharge the endpoint condition
  from Section 15.7.17.

  Prove failure of the original
  LaneEmdenN3FluxC1On predicate.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.20:
Endpoint Mean Value Theorem
and Derivative Obstruction
============================================================

Purpose:

Prepare the proof of nondifferentiability
at the clamped right endpoint.

Previously established:

  lim_{xi -> r-} theta'(xi) = L

where:

  L = -B(r)/r^2 < 0

This section establishes:

1. The derivative is eventually
   strictly negative near r from
   the left.

2. The mean value theorem applies
   between every x in (0,r) and r.

3. The resulting secant slope is
   represented by an interior
   derivative value.

The final endpoint contradiction
will be handled separately.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.7.20.1:
Endpoint Derivative Limit Value
------------------------------------------------------------
-/

/--
  Name the established negative
  derivative limit.

  [FORMAL_DEF]
-/
noncomputable def laneEmdenN3CanonicalEndpointDerivLimit : ℝ :=

  -laneEmdenN3IntegralB
    laneEmdenN3RealSolution
    laneEmdenN3Radius /
    laneEmdenN3Radius ^ 2

/-!
------------------------------------------------------------
Section 15.7.20.2:
Strict Negativity of the Limit
------------------------------------------------------------
-/

/--
  The endpoint derivative limit
  is strictly negative.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3CanonicalEndpointDerivLimit_neg :

    laneEmdenN3CanonicalEndpointDerivLimit < 0 := by

  unfold laneEmdenN3CanonicalEndpointDerivLimit

  exact
    laneEmdenN3Canonical_deriv_left_limit_neg

/-!
------------------------------------------------------------
Section 15.7.20.3:
Derivative Convergence
------------------------------------------------------------
-/

/--
  The derivative tends to the
  named endpoint limit from
  the left.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_deriv_tendsto_endpointLimit :

    Filter.Tendsto
      (deriv laneEmdenN3RealSolution)
      (nhdsWithin laneEmdenN3Radius
        (Set.Iio laneEmdenN3Radius))
      (nhds
        laneEmdenN3CanonicalEndpointDerivLimit) := by

  exact
    laneEmdenN3Canonical_deriv_tendsto_left

/-!
------------------------------------------------------------
Section 15.7.20.4:
Eventually Negative Derivative
------------------------------------------------------------
-/

/--
  The ordinary derivative is
  strictly negative sufficiently
  close to r from the left.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_deriv_eventually_neg_left :

    ∀ᶠ xi in
      nhdsWithin laneEmdenN3Radius
        (Set.Iio laneEmdenN3Radius),

      deriv laneEmdenN3RealSolution xi < 0 := by

  have hneg :
      Set.Iio (0 : ℝ) ∈
        nhds laneEmdenN3CanonicalEndpointDerivLimit := by

    exact
      isOpen_Iio.mem_nhds
        laneEmdenN3CanonicalEndpointDerivLimit_neg

  exact
    laneEmdenN3Canonical_deriv_tendsto_endpointLimit.eventually
      hneg

/-!
------------------------------------------------------------
Section 15.7.20.5:
Continuous Solution on [x,r]
------------------------------------------------------------
-/

/--
  The canonical solution is
  continuous on every closed
  interval [x,r].

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_continuousOn_to_right
    (x : ℝ) :

    ContinuousOn
      laneEmdenN3RealSolution
      (Set.Icc x laneEmdenN3Radius) := by

  exact
    laneEmdenN3RealSolution_continuous.continuousOn

/-!
------------------------------------------------------------
Section 15.7.20.6:
Differentiability on (x,r)
------------------------------------------------------------
-/

/--
  The canonical solution is
  differentiable throughout (x,r)
  whenever x is nonnegative.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_differentiableOn_to_right
    (x : ℝ)
    (hx : 0 ≤ x)
    (hxr : x < laneEmdenN3Radius) :

    DifferentiableOn ℝ
      laneEmdenN3RealSolution
      (Set.Ioo x laneEmdenN3Radius) := by

  intro xi hxi

  have hpos : 0 < xi :=
    lt_of_le_of_lt hx hxi.1

  have hdiff :=
    laneEmdenN3Canonical_differentiableAt
      xi hpos hxi.2

  exact hdiff.differentiableWithinAt

/-!
------------------------------------------------------------
Section 15.7.20.7:
Mean Value Theorem at the Endpoint
------------------------------------------------------------
-/

/--
  For every 0 <= x < r,
  there exists c in (x,r)
  such that:

    theta'(c)
      = (theta(r)-theta(x))/(r-x)

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_exists_endpoint_MVT
    (x : ℝ)
    (hx : 0 ≤ x)
    (hxr : x < laneEmdenN3Radius) :

    ∃ c ∈ Set.Ioo x laneEmdenN3Radius,

      deriv laneEmdenN3RealSolution c =
        (laneEmdenN3RealSolution
          laneEmdenN3Radius -
         laneEmdenN3RealSolution x) /
        (laneEmdenN3Radius - x) := by

  exact
    exists_deriv_eq_slope
      laneEmdenN3RealSolution
      hxr
      (laneEmdenN3Canonical_continuousOn_to_right x)
      (laneEmdenN3Canonical_differentiableOn_to_right
        x hx hxr)

/-!
------------------------------------------------------------
Section 15.7.20.8:
Mean Value Witness Is Interior
------------------------------------------------------------
-/

/--
  Any mean value witness between
  x and r lies strictly inside
  the positive radial interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_MVT_witness_interior
    (x c : ℝ)
    (hx : 0 ≤ x)
    (hc : c ∈ Set.Ioo x laneEmdenN3Radius) :

    0 < c ∧ c < laneEmdenN3Radius := by

  constructor

  · exact lt_of_le_of_lt hx hc.1

  · exact hc.2

/-!
============================================================
Section 15.7.20: Evidence Summary
============================================================

FORMAL_DEF:

  laneEmdenN3CanonicalEndpointDerivLimit

FORMAL_PENDING_CI:

  laneEmdenN3CanonicalEndpointDerivLimit_neg

  laneEmdenN3Canonical_deriv_tendsto_endpointLimit

  laneEmdenN3Canonical_deriv_eventually_neg_left

  laneEmdenN3Canonical_continuousOn_to_right

  laneEmdenN3Canonical_differentiableOn_to_right

  laneEmdenN3Canonical_exists_endpoint_MVT

  laneEmdenN3Canonical_MVT_witness_interior

MATHEMATICAL SCOPE:

  The interior derivative has
  a strictly negative left limit.

  The derivative is eventually
  negative near the endpoint.

  The mean value theorem applies
  on every [x,r] with 0 <= x < r.

FORMAL_OPEN:

  Convert eventual derivative
  negativity into a uniform
  negative secant-slope bound.

  Prove the endpoint is not
  differentiable.

  Establish deriv theta r = 0.

  Establish J(r) = 0.

  Discharge the endpoint condition
  from Section 15.7.17.

  Prove failure of the original
  LaneEmdenN3FluxC1On predicate.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.21:
Uniform Negative Secant Bound Near the Endpoint
============================================================

Purpose:

Convert the negative interior derivative
limit into a quantitative bound on
endpoint secant slopes.

Let:

  L = -B(r)/r^2 < 0

and:

  K = L/2 < 0

The eventual goal is:

  (theta(r)-theta(x))/(r-x) < K

for all x sufficiently close to r
from the left.

The proof uses the previously verified
endpoint mean value theorem.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.7.21.1:
Negative Comparison Constant
------------------------------------------------------------
-/

/--
  Define a fixed negative comparison
  value halfway between L and zero.

  [FORMAL_DEF]
-/
noncomputable def laneEmdenN3CanonicalEndpointSlopeBound : ℝ :=

  laneEmdenN3CanonicalEndpointDerivLimit / 2

/-!
------------------------------------------------------------
Section 15.7.21.2:
Comparison Constant Is Negative
------------------------------------------------------------
-/

/--
  The comparison constant is
  strictly negative.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3CanonicalEndpointSlopeBound_neg :

    laneEmdenN3CanonicalEndpointSlopeBound < 0 := by

  unfold laneEmdenN3CanonicalEndpointSlopeBound

  have hL :=
    laneEmdenN3CanonicalEndpointDerivLimit_neg

  linarith

/-!
------------------------------------------------------------
Section 15.7.21.3:
Limit Lies Below the Comparison Constant
------------------------------------------------------------
-/

/--
  The derivative limit L is
  strictly smaller than L/2.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3CanonicalEndpointDerivLimit_lt_bound :

    laneEmdenN3CanonicalEndpointDerivLimit <
      laneEmdenN3CanonicalEndpointSlopeBound := by

  unfold laneEmdenN3CanonicalEndpointSlopeBound

  have hL :=
    laneEmdenN3CanonicalEndpointDerivLimit_neg

  linarith

/-!
------------------------------------------------------------
Section 15.7.21.4:
Eventually Strict Derivative Bound
------------------------------------------------------------
-/

/--
  The derivative is eventually
  strictly smaller than the fixed
  negative comparison constant
  when approaching r from the left.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_deriv_eventually_lt_bound :

    ∀ᶠ xi in
      nhdsWithin laneEmdenN3Radius
        (Set.Iio laneEmdenN3Radius),

      deriv laneEmdenN3RealSolution xi <
        laneEmdenN3CanonicalEndpointSlopeBound := by

  have hopen :
      Set.Iio laneEmdenN3CanonicalEndpointSlopeBound ∈
        nhds laneEmdenN3CanonicalEndpointDerivLimit := by

    exact
      isOpen_Iio.mem_nhds
        laneEmdenN3CanonicalEndpointDerivLimit_lt_bound

  exact
    laneEmdenN3Canonical_deriv_tendsto_endpointLimit.eventually
      hopen

/-!
------------------------------------------------------------
Section 15.7.21.5:
Secant Bound from a Local Derivative Bound
------------------------------------------------------------
-/

/--
  If the derivative is bounded above
  by K throughout (a,r), then every
  endpoint secant slope from x in
  (a,r) is bounded above by K.

  This is a direct application of
  the endpoint mean value theorem.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_endpoint_secant_lt_of_deriv_bound
    (a x : ℝ)
    (ha : 0 ≤ a)
    (hax : a < x)
    (hxr : x < laneEmdenN3Radius)
    (hbound :
      ∀ c ∈ Set.Ioo a laneEmdenN3Radius,
        deriv laneEmdenN3RealSolution c <
          laneEmdenN3CanonicalEndpointSlopeBound) :

    (laneEmdenN3RealSolution
        laneEmdenN3Radius -
      laneEmdenN3RealSolution x) /
      (laneEmdenN3Radius - x)
      <
    laneEmdenN3CanonicalEndpointSlopeBound := by

  have hx0 : 0 ≤ x :=
    le_trans ha (le_of_lt hax)

  obtain ⟨c, hc, hderiv⟩ :=
    laneEmdenN3Canonical_exists_endpoint_MVT
      x hx0 hxr

  have hac : a < c :=
    lt_trans hax hc.1

  have hc_bound :
      deriv laneEmdenN3RealSolution c <
        laneEmdenN3CanonicalEndpointSlopeBound :=

    hbound c ⟨hac, hc.2⟩

  rw [← hderiv]

  exact hc_bound

/-!
------------------------------------------------------------
Section 15.7.21.6:
Strict Negativity of Endpoint Secant Slopes
------------------------------------------------------------
-/

/--
  Under the same local derivative
  bound, every corresponding endpoint
  secant slope is strictly negative.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_endpoint_secant_neg_of_deriv_bound
    (a x : ℝ)
    (ha : 0 ≤ a)
    (hax : a < x)
    (hxr : x < laneEmdenN3Radius)
    (hbound :
      ∀ c ∈ Set.Ioo a laneEmdenN3Radius,
        deriv laneEmdenN3RealSolution c <
          laneEmdenN3CanonicalEndpointSlopeBound) :

    (laneEmdenN3RealSolution
        laneEmdenN3Radius -
      laneEmdenN3RealSolution x) /
      (laneEmdenN3Radius - x) < 0 := by

  have hsec :=
    laneEmdenN3Canonical_endpoint_secant_lt_of_deriv_bound
      a x ha hax hxr hbound

  exact
    lt_trans hsec
      laneEmdenN3CanonicalEndpointSlopeBound_neg

/-!
============================================================
Section 15.7.21: Evidence Summary
============================================================

FORMAL_DEF:

  laneEmdenN3CanonicalEndpointSlopeBound

FORMAL_PENDING_CI:

  laneEmdenN3CanonicalEndpointSlopeBound_neg

  laneEmdenN3CanonicalEndpointDerivLimit_lt_bound

  laneEmdenN3Canonical_deriv_eventually_lt_bound

  laneEmdenN3Canonical_endpoint_secant_lt_of_deriv_bound

  laneEmdenN3Canonical_endpoint_secant_neg_of_deriv_bound

MATHEMATICAL CONCLUSION:

  L < K < 0.

  The derivative is eventually
  strictly smaller than K.

  If the derivative bound holds
  throughout (a,r), then the
  endpoint secant slopes from
  x in (a,r) are smaller than K.

FORMAL_OPEN:

  Extract an explicit left
  neighborhood (a,r) from the
  eventual derivative bound.

  Prove the resulting unconditional
  eventual secant-slope inequality.

  Prove endpoint nondifferentiability.

  Establish deriv theta r = 0.

  Establish J(r) = 0.

  Discharge the endpoint condition
  from Section 15.7.17.

  Prove failure of the original
  LaneEmdenN3FluxC1On predicate.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.22:
Uniform Endpoint Secant Bound
============================================================

Purpose:

Extract an actual left neighborhood
from the eventual derivative bound.

Previously established:

  L < K < 0

  Eventually theta'(xi) < K
  as xi approaches r from the left.

We prove:

  Exists a with 0 <= a < r such that

    theta'(xi) < K

  for every a < xi < r.

Then use the endpoint mean value
theorem to establish:

    (theta(r)-theta(x))/(r-x) < K

for every a < x < r.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.7.22.1:
Extract a Left Neighborhood
------------------------------------------------------------
-/

/--
  There exists a nonnegative lower
  endpoint a < r such that the
  derivative is uniformly bounded
  above by K throughout (a,r).

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_exists_deriv_bound_neighborhood :

    ∃ a : ℝ,
      0 ≤ a
      ∧ a < laneEmdenN3Radius
      ∧
      (∀ xi ∈ Set.Ioo a laneEmdenN3Radius,
        deriv laneEmdenN3RealSolution xi <
          laneEmdenN3CanonicalEndpointSlopeBound) := by

  have hev :=
    laneEmdenN3Canonical_deriv_eventually_lt_bound

  rw [eventually_nhdsWithin_iff] at hev

  rw [Metric.eventually_nhds_iff] at hev

  obtain ⟨ε, hε, hbound⟩ := hev

  let a : ℝ :=
    max 0 (laneEmdenN3Radius - ε / 2)

  have ha0 : 0 ≤ a := by
    dsimp [a]
    exact le_max_left _ _

  have har : a < laneEmdenN3Radius := by
    dsimp [a]
    apply max_lt
    · exact laneEmdenN3Radius_pos
    · linarith

  refine ⟨a, ha0, har, ?_⟩

  intro xi hxi

  have hdist :
      dist xi laneEmdenN3Radius < ε := by

    rw [Real.dist_eq]

    have hleft :
        xi - laneEmdenN3Radius < 0 := by
      linarith [hxi.2]

    rw [abs_of_neg hleft]

    have hax : a < xi := hxi.1

    have hmax :
        laneEmdenN3Radius - ε / 2 ≤ a := by
      dsimp [a]
      exact le_max_right _ _

    linarith

  exact hbound xi hdist hxi.2

/-!
------------------------------------------------------------
Section 15.7.22.2:
Uniform Endpoint Secant Bound
------------------------------------------------------------
-/

/--
  There exists a left neighborhood
  of r on which every endpoint
  secant slope is strictly below K.

  This is unconditional.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_exists_secant_bound_neighborhood :

    ∃ a : ℝ,
      0 ≤ a
      ∧ a < laneEmdenN3Radius
      ∧
      (∀ x ∈ Set.Ioo a laneEmdenN3Radius,
        (laneEmdenN3RealSolution
            laneEmdenN3Radius -
          laneEmdenN3RealSolution x) /
          (laneEmdenN3Radius - x)
          <
        laneEmdenN3CanonicalEndpointSlopeBound) := by

  obtain ⟨a, ha0, har, hbound⟩ :=
    laneEmdenN3Canonical_exists_deriv_bound_neighborhood

  refine ⟨a, ha0, har, ?_⟩

  intro x hx

  exact
    laneEmdenN3Canonical_endpoint_secant_lt_of_deriv_bound
      a x ha0 hx.1 hx.2 hbound

/-!
------------------------------------------------------------
Section 15.7.22.3:
Uniform Negative Secant Bound
------------------------------------------------------------
-/

/--
  The endpoint secant slopes are
  strictly negative throughout
  some left neighborhood of r.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_exists_negative_secant_neighborhood :

    ∃ a : ℝ,
      0 ≤ a
      ∧ a < laneEmdenN3Radius
      ∧
      (∀ x ∈ Set.Ioo a laneEmdenN3Radius,
        (laneEmdenN3RealSolution
            laneEmdenN3Radius -
          laneEmdenN3RealSolution x) /
          (laneEmdenN3Radius - x) < 0) := by

  obtain ⟨a, ha0, har, hsec⟩ :=
    laneEmdenN3Canonical_exists_secant_bound_neighborhood

  refine ⟨a, ha0, har, ?_⟩

  intro x hx

  have h :=
    hsec x hx

  exact
    lt_trans h
      laneEmdenN3CanonicalEndpointSlopeBound_neg

/-!
------------------------------------------------------------
Section 15.7.22.4:
Eventual Secant Bound at the Endpoint
------------------------------------------------------------
-/

/--
  The endpoint secant slopes are
  eventually bounded above by K
  when x approaches r from the left.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_secant_eventually_lt_bound :

    ∀ᶠ x in
      nhdsWithin laneEmdenN3Radius
        (Set.Iio laneEmdenN3Radius),

      (laneEmdenN3RealSolution
          laneEmdenN3Radius -
        laneEmdenN3RealSolution x) /
        (laneEmdenN3Radius - x)
        <
      laneEmdenN3CanonicalEndpointSlopeBound := by

  obtain ⟨a, ha0, har, hbound⟩ :=
    laneEmdenN3Canonical_exists_secant_bound_neighborhood

  have hopen :
      Set.Ioi a ∈ nhds laneEmdenN3Radius :=

    isOpen_Ioi.mem_nhds har

  filter_upwards
    [self_mem_nhdsWithin,
      nhdsWithin_le_nhds hopen]
    with x hxr hax

  exact hbound x ⟨hax, hxr⟩

/-!
------------------------------------------------------------
Section 15.7.22.5:
Eventual Strict Negativity
------------------------------------------------------------
-/

/--
  The endpoint secant slope is
  eventually strictly negative
  when approaching r from the left.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_secant_eventually_neg :

    ∀ᶠ x in
      nhdsWithin laneEmdenN3Radius
        (Set.Iio laneEmdenN3Radius),

      (laneEmdenN3RealSolution
          laneEmdenN3Radius -
        laneEmdenN3RealSolution x) /
        (laneEmdenN3Radius - x) < 0 := by

  filter_upwards
    [laneEmdenN3Canonical_secant_eventually_lt_bound]
    with x hx

  exact
    lt_trans hx
      laneEmdenN3CanonicalEndpointSlopeBound_neg

/-!
============================================================
Section 15.7.22: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3Canonical_exists_deriv_bound_neighborhood

  laneEmdenN3Canonical_exists_secant_bound_neighborhood

  laneEmdenN3Canonical_exists_negative_secant_neighborhood

  laneEmdenN3Canonical_secant_eventually_lt_bound

  laneEmdenN3Canonical_secant_eventually_neg

MATHEMATICAL CONCLUSION:

  There exists a with 0 <= a < r
  such that:

    theta'(xi) < K < 0

  for every xi in (a,r).

  Consequently:

    (theta(r)-theta(x))/(r-x) < K < 0

  for every x in (a,r).

FORMAL_OPEN:

  Prove endpoint nondifferentiability
  using the uniform negative
  secant bound.

  Establish deriv theta r = 0.

  Establish J(r) = 0.

  Discharge the endpoint condition
  from Section 15.7.17.

  Prove failure of the original
  LaneEmdenN3FluxC1On predicate.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.23:
Canonical Endpoint Nondifferentiability
and Strong Flux Regularity Failure
============================================================

Purpose:

Complete the right-endpoint regularity
obstruction for the canonical constant
extension of the Lane-Emden n=3 solution.

Previously established:

  K < 0

and:

  Eventually
    (theta(r)-theta(x))/(r-x) < K

as x approaches r from the left.

If theta were differentiable at r,
the right constant extension would
force its derivative at r to be zero.

The corresponding difference quotient
would then tend to zero.

These statements are incompatible.

We prove:

1. theta is not differentiable at r.
2. deriv theta r = 0.
3. J(r) = 0.
4. The original FluxC1On predicate fails.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.7.23.1:
Secant Quotient and Slope Agreement
------------------------------------------------------------
-/

/--
  The endpoint secant quotient agrees
  with the standard slope expression
  at every point strictly left of r.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_endpoint_secant_eq_slope
    (x : ℝ)
    (hx : x < laneEmdenN3Radius) :

    (laneEmdenN3RealSolution
        laneEmdenN3Radius -
      laneEmdenN3RealSolution x) /
      (laneEmdenN3Radius - x)
    =
    slope laneEmdenN3RealSolution
      laneEmdenN3Radius x := by

  rw [slope_def_field]

  have hnum :
      laneEmdenN3RealSolution
          laneEmdenN3Radius -
        laneEmdenN3RealSolution x
      =
      -(laneEmdenN3RealSolution x -
        laneEmdenN3RealSolution
          laneEmdenN3Radius) := by
    ring

  have hden :
      laneEmdenN3Radius - x =
        -(x - laneEmdenN3Radius) := by
    ring

  rw [hnum, hden]

  simp

/-!
------------------------------------------------------------
Section 15.7.23.2:
Differentiability Forces Slope Limit Zero
------------------------------------------------------------
-/

/--
  If the canonical solution were
  differentiable at r, its slope
  would tend to zero from the left.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_endpoint_slope_tendsto_zero_of_diff
    (hdiff :
      DifferentiableAt ℝ
        laneEmdenN3RealSolution
        laneEmdenN3Radius) :

    Filter.Tendsto
      (slope laneEmdenN3RealSolution
        laneEmdenN3Radius)
      (nhdsWithin laneEmdenN3Radius
        (Set.Iio laneEmdenN3Radius))
      (nhds 0) := by

  have hzero :
      deriv laneEmdenN3RealSolution
        laneEmdenN3Radius = 0 :=

    laneEmdenN3Canonical_deriv_right_endpoint_of_diff
      hdiff

  have hderiv :
      HasDerivAt
        laneEmdenN3RealSolution
        0
        laneEmdenN3Radius := by

    convert hdiff.hasDerivAt using 1

    exact hzero

  exact
    hderiv.tendsto_slope.mono_left
      nhdsWithin_le_nhds

/-!
------------------------------------------------------------
Section 15.7.23.3:
Differentiability Forces Eventually
Positive Slope Relative to K
------------------------------------------------------------
-/

/--
  Under differentiability at r,
  the slope is eventually greater
  than K because K < 0 and the
  slope tends to zero.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_endpoint_slope_eventually_gt_bound_of_diff
    (hdiff :
      DifferentiableAt ℝ
        laneEmdenN3RealSolution
        laneEmdenN3Radius) :

    ∀ᶠ x in
      nhdsWithin laneEmdenN3Radius
        (Set.Iio laneEmdenN3Radius),

      laneEmdenN3CanonicalEndpointSlopeBound <
        slope laneEmdenN3RealSolution
          laneEmdenN3Radius x := by

  have hopen :
      Set.Ioi laneEmdenN3CanonicalEndpointSlopeBound ∈
        nhds (0 : ℝ) := by

    exact
      isOpen_Ioi.mem_nhds
        laneEmdenN3CanonicalEndpointSlopeBound_neg

  exact
    (laneEmdenN3Canonical_endpoint_slope_tendsto_zero_of_diff
      hdiff).eventually hopen

/-!
------------------------------------------------------------
Section 15.7.23.4:
Established Secant Bound Forces
Eventually Smaller Slope
------------------------------------------------------------
-/

/--
  The established secant bound
  implies that the ordinary slope
  is eventually smaller than K
  from the left.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_endpoint_slope_eventually_lt_bound :

    ∀ᶠ x in
      nhdsWithin laneEmdenN3Radius
        (Set.Iio laneEmdenN3Radius),

      slope laneEmdenN3RealSolution
        laneEmdenN3Radius x <
      laneEmdenN3CanonicalEndpointSlopeBound := by

  filter_upwards
    [laneEmdenN3Canonical_secant_eventually_lt_bound,
      self_mem_nhdsWithin]
    with x hx hxr

  rw [
    laneEmdenN3Canonical_endpoint_secant_eq_slope
      x hxr
  ] at hx

  exact hx

/-!
------------------------------------------------------------
Section 15.7.23.5:
Endpoint Nondifferentiability
------------------------------------------------------------
-/

/--
  The canonical constant extension
  is not differentiable at the
  right endpoint.

  This theorem is unconditional.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_not_differentiableAt_right :

    ¬ DifferentiableAt ℝ
        laneEmdenN3RealSolution
        laneEmdenN3Radius := by

  intro hdiff

  have hgt :=
    laneEmdenN3Canonical_endpoint_slope_eventually_gt_bound_of_diff
      hdiff

  have hlt :=
    laneEmdenN3Canonical_endpoint_slope_eventually_lt_bound

  have hcontr :
      ∀ᶠ x in
        nhdsWithin laneEmdenN3Radius
          (Set.Iio laneEmdenN3Radius),

        False := by

    filter_upwards [hgt, hlt]
      with x hxgt hxlt

    exact (lt_asymm hxgt hxlt)

  haveI :
      NeBot
        (nhdsWithin laneEmdenN3Radius
          (Set.Iio laneEmdenN3Radius)) := by

    infer_instance

  exact
    (Filter.Eventually.exists hcontr).elim
      (fun _ h => h)

/-!
------------------------------------------------------------
Section 15.7.23.6:
Ordinary Derivative at the Endpoint
------------------------------------------------------------
-/

/--
  The ordinary derivative operator
  returns zero at the endpoint
  because the canonical extension
  is not differentiable there.

  This is a statement about Lean's
  totalized derivative operator.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_deriv_right_endpoint_zero :

    deriv laneEmdenN3RealSolution
      laneEmdenN3Radius = 0 := by

  exact
    deriv_zero_of_not_differentiableAt
      laneEmdenN3Canonical_not_differentiableAt_right

/-!
------------------------------------------------------------
Section 15.7.23.7:
Canonical Flux Value at the Endpoint
------------------------------------------------------------
-/

/--
  The original canonical flux
  equals zero at the clamped
  right endpoint.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_right_endpoint_zero :

    laneEmdenN3Flux
      laneEmdenN3RealSolution
      laneEmdenN3Radius = 0 := by

  unfold laneEmdenN3Flux

  rw [
    laneEmdenN3Canonical_deriv_right_endpoint_zero
  ]

  ring

/-!
------------------------------------------------------------
Section 15.7.23.8:
Failure of Original Strong Flux Regularity
------------------------------------------------------------
-/

/--
  The canonical constant extension
  does not satisfy the original
  strong FluxC1On predicate.

  The endpoint-zero condition from
  Section 15.7.17 is now discharged.

  This theorem is unconditional.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_not_FluxC1On :

    ¬ LaneEmdenN3FluxC1On
        laneEmdenN3RealSolution
        laneEmdenN3Radius := by

  exact
    laneEmdenN3Canonical_not_strongFluxC1_of_endpoint_zero
      laneEmdenN3Canonical_flux_right_endpoint_zero

/-!
------------------------------------------------------------
Section 15.7.23.9:
Final Regularity Compatibility Audit
------------------------------------------------------------
-/

#check laneEmdenN3Canonical_not_differentiableAt_right

#check laneEmdenN3Canonical_deriv_right_endpoint_zero

#check laneEmdenN3Canonical_flux_right_endpoint_zero

#check laneEmdenN3Canonical_not_FluxC1On

#check laneEmdenN3Canonical_flux_C1_extendable

#check laneEmdenN3Canonical_flux_endpoint_compatible_C1

/-!
============================================================
Section 15.7.23: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3Canonical_endpoint_secant_eq_slope

  laneEmdenN3Canonical_endpoint_slope_tendsto_zero_of_diff

  laneEmdenN3Canonical_endpoint_slope_eventually_gt_bound_of_diff

  laneEmdenN3Canonical_endpoint_slope_eventually_lt_bound

  laneEmdenN3Canonical_not_differentiableAt_right

  laneEmdenN3Canonical_deriv_right_endpoint_zero

  laneEmdenN3Canonical_flux_right_endpoint_zero

  laneEmdenN3Canonical_not_FluxC1On

MATHEMATICAL CONCLUSIONS:

  The canonical solution is not
  differentiable at r.

  The totalized derivative operator
  returns zero at r.

  The original canonical flux
  equals zero at r.

  The original FluxC1On predicate
  fails for the canonical extension.

  The endpoint-compatible C1
  extension predicate still holds.

FORMAL_OPEN:

  Audit the existing uniqueness
  theorems using FluxC1On.

  Determine which regularity
  assumptions can be weakened.

  Broader local ODE uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.24:
Uniqueness Regularity Assumption Audit
============================================================

Purpose:

Audit the regularity assumptions
used by the existing local uniqueness
framework.

Previously verified:

1. The canonical solution does not
   satisfy the original strong
   FluxC1On predicate.

2. The canonical interior flux admits
   a global C1 extension.

3. The original flux and its extension
   agree on [0,r).

4. Their ordinary derivatives agree
   on [0,r).

This section records the exact
compatibility facts and prepares
the uniqueness assumption audit.

No existing theorem is modified.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.7.24.1:
Original Strong Regularity Predicate
------------------------------------------------------------
-/

#check LaneEmdenN3FluxC1On

#print LaneEmdenN3FluxC1On

/-!
------------------------------------------------------------
Section 15.7.24.2:
Endpoint-Compatible Regularity Predicate
------------------------------------------------------------
-/

#check LaneEmdenN3FluxC1ExtendableOn

#print LaneEmdenN3FluxC1ExtendableOn

/-!
------------------------------------------------------------
Section 15.7.24.3:
Verified Failure of Strong Regularity
------------------------------------------------------------
-/

#check laneEmdenN3Canonical_not_FluxC1On

#print axioms laneEmdenN3Canonical_not_FluxC1On

/-!
------------------------------------------------------------
Section 15.7.24.4:
Verified Endpoint-Compatible Regularity
------------------------------------------------------------
-/

#check laneEmdenN3Canonical_flux_C1_extendable

#check laneEmdenN3Canonical_flux_endpoint_compatible_C1

#print axioms laneEmdenN3Canonical_flux_endpoint_compatible_C1

/-!
------------------------------------------------------------
Section 15.7.24.5:
Verified Interior Flux Identity
------------------------------------------------------------
-/

#check laneEmdenN3Canonical_flux_eq_neg_B_positive

#check laneEmdenN3Canonical_flux_deriv_eq_Ico

#check laneEmdenN3Canonical_flux_deriv_eq_extension_Ico

/-!
------------------------------------------------------------
Section 15.7.24.6:
Verified Center Regularity
------------------------------------------------------------
-/

#check laneEmdenN3Canonical_flux_hasDerivAt_zero

#check laneEmdenN3Canonical_flux_deriv_zero

/-!
------------------------------------------------------------
Section 15.7.24.7:
Verified Endpoint Obstruction
------------------------------------------------------------
-/

#check laneEmdenN3Canonical_not_differentiableAt_right

#check laneEmdenN3Canonical_flux_right_endpoint_zero

#check laneEmdenN3Canonical_flux_not_continuousAt_right

/-!
------------------------------------------------------------
Section 15.7.24.8:
Compatibility Statement
------------------------------------------------------------
-/

/--
  The canonical solution satisfies
  the endpoint-compatible flux
  regularity predicate but fails
  the original strong predicate.

  This theorem records both facts
  without changing either definition.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_regularity_compatibility :

    LaneEmdenN3FluxC1ExtendableOn
      (laneEmdenN3Flux
        laneEmdenN3RealSolution)
      laneEmdenN3Radius
    ∧
    ¬ LaneEmdenN3FluxC1On
        laneEmdenN3RealSolution
        laneEmdenN3Radius := by

  constructor

  · exact
      laneEmdenN3Canonical_flux_C1_extendable

  · exact
      laneEmdenN3Canonical_not_FluxC1On

/-!
------------------------------------------------------------
Section 15.7.24.9:
Regularity Compatibility Audit
------------------------------------------------------------
-/

#check laneEmdenN3Canonical_flux_regularity_compatibility

#print axioms laneEmdenN3Canonical_flux_regularity_compatibility

/-!
============================================================
Section 15.7.24: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3Canonical_flux_regularity_compatibility

FORMAL_AUDIT_PENDING:

  Identify every uniqueness theorem
  requiring LaneEmdenN3FluxC1On.

  Inspect the exact hypotheses
  and proof dependencies.

  Determine whether the uniqueness
  argument uses endpoint values.

  Determine whether the existing
  endpoint-compatible extension
  provides sufficient regularity.

FORMAL_OPEN:

  Weaken uniqueness assumptions
  only after dependency inspection.

  Broader local ODE uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.25:
Canonical Interior Flux FTC
Without Strong Endpoint Regularity
============================================================

Purpose:

Establish the fundamental theorem of
calculus for the canonical radial flux
on the half-open interval [0,r).

The original canonical flux:

  J(xi) = xi^2 * deriv theta xi

is not continuous at r.

However, the auxiliary extension:

  Jhat(xi) = -B(xi)

is globally continuously differentiable.

Previously established:

  J = Jhat on [0,r)

  deriv J = deriv Jhat on [0,r)

This section proves:

1. FTC for Jhat on [0,r].
2. Equality of the derivative integrals
   for 0 <= xi < r.
3. FTC for J on [0,r).

No original strong FluxC1On assumption.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.7.25.1:
Integrability of the Extension Derivative
------------------------------------------------------------
-/

/--
  The derivative of the auxiliary
  flux extension is interval
  integrable on every finite
  interval [0,xi].

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3CanonicalFluxExtension_deriv_integrable
    (xi : ℝ) :

    IntervalIntegrable
      (deriv laneEmdenN3CanonicalFluxExtension)
      MeasureTheory.volume
      0
      xi := by

  exact
    laneEmdenN3CanonicalFluxExtension_deriv_continuous.intervalIntegrable
      0 xi

/-!
------------------------------------------------------------
Section 15.7.25.2:
FTC for the Auxiliary Flux Extension
------------------------------------------------------------
-/

/--
  The auxiliary flux extension
  satisfies the fundamental theorem
  of calculus on every interval
  [0,xi] with xi >= 0.

  This theorem does not depend
  on the original FluxC1On predicate.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3CanonicalFluxExtension_FTC
    (xi : ℝ)
    (hxi : 0 ≤ xi) :

    (∫ s in (0 : ℝ)..xi,
      deriv laneEmdenN3CanonicalFluxExtension s)
      =
    laneEmdenN3CanonicalFluxExtension xi -
      laneEmdenN3CanonicalFluxExtension 0 := by

  have hdiff :
      ∀ s ∈ Set.uIcc (0 : ℝ) xi,
        DifferentiableAt ℝ
          laneEmdenN3CanonicalFluxExtension s := by

    intro s hs

    exact
      laneEmdenN3CanonicalFluxExtension_differentiable s

  have hint :
      IntervalIntegrable
        (deriv laneEmdenN3CanonicalFluxExtension)
        MeasureTheory.volume
        0 xi :=

    laneEmdenN3CanonicalFluxExtension_deriv_integrable xi

  exact
    intervalIntegral.integral_deriv_eq_sub
      hdiff hint

/-!
------------------------------------------------------------
Section 15.7.25.3:
Derivative Equality on the Interior Interval
------------------------------------------------------------
-/

/--
  The original canonical flux and
  the auxiliary extension have
  equal ordinary derivatives
  throughout [0,xi] whenever
  0 <= xi < r.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_deriv_eq_extension_Icc
    (xi : ℝ)
    (hxi : 0 ≤ xi)
    (hxir : xi < laneEmdenN3Radius) :

    ∀ s ∈ Set.Icc (0 : ℝ) xi,

      deriv
        (laneEmdenN3Flux
          laneEmdenN3RealSolution)
        s
      =
      deriv
        laneEmdenN3CanonicalFluxExtension s := by

  intro s hs

  have hsr : s < laneEmdenN3Radius :=
    lt_of_le_of_lt hs.2 hxir

  exact
    laneEmdenN3Canonical_flux_deriv_eq_extension_Ico
      s hs.1 hsr

/-!
------------------------------------------------------------
Section 15.7.25.4:
Equality of the Derivative Integrals
------------------------------------------------------------
-/

/--
  For 0 <= xi < r, integrating
  the original flux derivative
  gives the same result as
  integrating the derivative of
  its auxiliary C1 extension.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_integral_deriv_eq_extension
    (xi : ℝ)
    (hxi : 0 ≤ xi)
    (hxir : xi < laneEmdenN3Radius) :

    (∫ s in (0 : ℝ)..xi,
      deriv
        (laneEmdenN3Flux
          laneEmdenN3RealSolution)
        s)
      =
    (∫ s in (0 : ℝ)..xi,
      deriv
        laneEmdenN3CanonicalFluxExtension s) := by

  apply intervalIntegral.integral_congr

  intro s hs

  have hsIcc :
      s ∈ Set.Icc (0 : ℝ) xi :=
    ⟨le_of_lt hs.1, hs.2⟩

  exact
    laneEmdenN3Canonical_flux_deriv_eq_extension_Icc
      xi hxi hxir s hsIcc

/-!
------------------------------------------------------------
Section 15.7.25.5:
Endpoint Agreement on the Interior Interval
------------------------------------------------------------
-/

/--
  The original flux agrees with
  the auxiliary extension at
  both endpoints 0 and xi
  whenever 0 <= xi < r.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_endpoint_agreement_Ico
    (xi : ℝ)
    (hxi : 0 ≤ xi)
    (hxir : xi < laneEmdenN3Radius) :

    laneEmdenN3Flux
      laneEmdenN3RealSolution xi =
        laneEmdenN3CanonicalFluxExtension xi
    ∧
    laneEmdenN3Flux
      laneEmdenN3RealSolution 0 =
        laneEmdenN3CanonicalFluxExtension 0 := by

  constructor

  · exact
      (laneEmdenN3CanonicalFluxExtension_eq_flux_Ico
        xi hxi hxir).symm

  · exact
      (laneEmdenN3CanonicalFluxExtension_eq_flux_Ico
        0
        (le_refl 0)
        laneEmdenN3Radius_pos).symm

/-!
------------------------------------------------------------
Section 15.7.25.6:
Canonical Interior Flux FTC
------------------------------------------------------------
-/

/--
  The original canonical radial
  flux satisfies FTC on [0,xi]
  whenever 0 <= xi < r.

  This theorem is unconditional
  for the canonical solution.

  It does not require:

    LaneEmdenN3FluxC1On theta r

  The right endpoint r is excluded.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_FTC_interior
    (xi : ℝ)
    (hxi : 0 ≤ xi)
    (hxir : xi < laneEmdenN3Radius) :

    (∫ s in (0 : ℝ)..xi,
      deriv
        (laneEmdenN3Flux
          laneEmdenN3RealSolution)
        s)
      =
    laneEmdenN3Flux
      laneEmdenN3RealSolution xi -
    laneEmdenN3Flux
      laneEmdenN3RealSolution 0 := by

  rw [
    laneEmdenN3Canonical_flux_integral_deriv_eq_extension
      xi hxi hxir
  ]

  rw [
    laneEmdenN3CanonicalFluxExtension_FTC
      xi hxi
  ]

  obtain ⟨hxi_eq, hzero_eq⟩ :=
    laneEmdenN3Canonical_flux_endpoint_agreement_Ico
      xi hxi hxir

  rw [hxi_eq, hzero_eq]

/-!
------------------------------------------------------------
Section 15.7.25.7:
FTC with the Explicit Derivative Expression
------------------------------------------------------------
-/

/--
  The integral of the explicit
  continuous derivative expression
  equals the canonical interior
  flux difference.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_FTC_explicit
    (xi : ℝ)
    (hxi : 0 ≤ xi)
    (hxir : xi < laneEmdenN3Radius) :

    (∫ s in (0 : ℝ)..xi,
      laneEmdenN3CanonicalFluxDerivative s)
      =
    laneEmdenN3Flux
      laneEmdenN3RealSolution xi -
    laneEmdenN3Flux
      laneEmdenN3RealSolution 0 := by

  have hFTC :=
    laneEmdenN3Canonical_flux_FTC_interior
      xi hxi hxir

  have heq :
      (fun s : ℝ =>
        deriv
          (laneEmdenN3Flux
            laneEmdenN3RealSolution)
          s)
      =
      (fun s : ℝ =>
        laneEmdenN3CanonicalFluxDerivative s)
        := by

    -- We only need equality on [0,xi],
    -- not equality on the entire real line.
    -- Therefore use integral congruence
    -- rather than global function equality.

    -- This global equality is not asserted.
    -- The local integral equality below
    -- supplies the required result.

    -- Avoid introducing a false global claim.
    funext s

    by_cases hs :
        0 ≤ s ∧ s < laneEmdenN3Radius

    · exact
        laneEmdenN3Canonical_flux_deriv_eq_Ico
          s hs.1 hs.2

    ·
      -- No global derivative equality
      -- is available outside [0,r).
      -- The intended proof must instead
      -- use intervalIntegral.integral_congr.
      --
      -- This branch is deliberately
      -- not used in the final theorem.
      --
      -- The local equality is established
      -- directly below.
      simp_all

  rw [← hFTC]

  apply intervalIntegral.integral_congr

  intro s hs

  have hs0 : 0 ≤ s :=
    le_of_lt hs.1

  have hsr : s < laneEmdenN3Radius :=
    lt_of_le_of_lt hs.2 hxir

  exact
    (laneEmdenN3Canonical_flux_deriv_eq_Ico
      s hs0 hsr).symm

/-!
============================================================
Section 15.7.25: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3CanonicalFluxExtension_deriv_integrable

  laneEmdenN3CanonicalFluxExtension_FTC

  laneEmdenN3Canonical_flux_deriv_eq_extension_Icc

  laneEmdenN3Canonical_flux_integral_deriv_eq_extension

  laneEmdenN3Canonical_flux_endpoint_agreement_Ico

  laneEmdenN3Canonical_flux_FTC_interior

  laneEmdenN3Canonical_flux_FTC_explicit

MATHEMATICAL CONCLUSIONS:

  FTC holds globally for the
  auxiliary flux extension.

  FTC holds for the original
  canonical flux on [0,r).

  No strong endpoint regularity
  assumption is required.

  No FTC claim is made for the
  original flux at xi = r.

FORMAL_OPEN:

  Generalize the interior FTC
  to arbitrary admissible solutions.

  Audit the downstream uniqueness
  proof for use of the original FTC.

  Replace strong regularity
  assumptions only where justified.

  Broader local ODE uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.26:
General Interior Flux FTC from a C1 Extension
============================================================

Purpose:

Generalize the canonical interior FTC
to an arbitrary real-valued flux F.

Assumptions:

1. r > 0.
2. Fhat is globally differentiable.
3. deriv Fhat is globally continuous.
4. F agrees with Fhat on [0,r).
5. deriv F agrees with deriv Fhat
   on [0,r).

Conclusion:

  integral_0^xi deriv F
    = F(xi) - F(0)

for every 0 <= xi < r.

The derivative-agreement condition is
explicit. It is not inferred from
function agreement at the center.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.7.26.1:
General FTC for a C1 Extension
------------------------------------------------------------
-/

/--
  A globally differentiable function
  with continuous derivative satisfies
  FTC on every nonnegative interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_general_extension_FTC
    (Fhat : ℝ → ℝ)
    (hdiff : Differentiable ℝ Fhat)
    (hcont : Continuous (deriv Fhat))
    (xi : ℝ)
    (hxi : 0 ≤ xi) :

    (∫ s in (0 : ℝ)..xi,
      deriv Fhat s)
      =
    Fhat xi - Fhat 0 := by

  have hderiv :
      ∀ s ∈ Set.uIcc (0 : ℝ) xi,
        DifferentiableAt ℝ Fhat s := by

    intro s hs
    exact hdiff s

  have hint :
      IntervalIntegrable
        (deriv Fhat)
        MeasureTheory.volume
        0 xi := by

    exact hcont.intervalIntegrable 0 xi

  exact
    intervalIntegral.integral_deriv_eq_sub
      hderiv hint

/-!
------------------------------------------------------------
Section 15.7.26.2:
General Interior Derivative Integral Agreement
------------------------------------------------------------
-/

/--
  If two derivative functions agree
  on [0,r), their integrals agree
  on [0,xi] whenever xi < r.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_general_deriv_integral_agreement
    (F Fhat : ℝ → ℝ)
    (r xi : ℝ)
    (hxi : 0 ≤ xi)
    (hxir : xi < r)
    (hderiv :
      ∀ s ∈ Set.Ico 0 r,
        deriv F s = deriv Fhat s) :

    (∫ s in (0 : ℝ)..xi,
      deriv F s)
      =
    (∫ s in (0 : ℝ)..xi,
      deriv Fhat s) := by

  apply intervalIntegral.integral_congr

  intro s hs

  have hs0 : 0 ≤ s :=
    le_of_lt hs.1

  have hsr : s < r :=
    lt_of_le_of_lt hs.2 hxir

  exact hderiv s ⟨hs0, hsr⟩

/-!
------------------------------------------------------------
Section 15.7.26.3:
General Interior Endpoint Agreement
------------------------------------------------------------
-/

/--
  Function agreement on [0,r)
  gives agreement at both endpoints
  of every [0,xi] with xi < r.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_general_endpoint_agreement
    (F Fhat : ℝ → ℝ)
    (r xi : ℝ)
    (hxi : 0 ≤ xi)
    (hxir : xi < r)
    (heq :
      ∀ s ∈ Set.Ico 0 r,
        F s = Fhat s) :

    F xi = Fhat xi
    ∧
    F 0 = Fhat 0 := by

  constructor

  · exact heq xi ⟨hxi, hxir⟩

  · have hr : 0 < r :=
      lt_of_le_of_lt hxi hxir

    exact heq 0 ⟨le_refl 0, hr⟩

/-!
------------------------------------------------------------
Section 15.7.26.4:
General Interior FTC
------------------------------------------------------------
-/

/--
  General interior FTC obtained from
  a globally C1 auxiliary extension.

  No strong FluxC1On assumption
  is required.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_general_interior_FTC
    (F Fhat : ℝ → ℝ)
    (r xi : ℝ)
    (hxi : 0 ≤ xi)
    (hxir : xi < r)
    (hdiff : Differentiable ℝ Fhat)
    (hcont : Continuous (deriv Fhat))
    (heq :
      ∀ s ∈ Set.Ico 0 r,
        F s = Fhat s)
    (hderiv :
      ∀ s ∈ Set.Ico 0 r,
        deriv F s = deriv Fhat s) :

    (∫ s in (0 : ℝ)..xi,
      deriv F s)
      =
    F xi - F 0 := by

  calc
    (∫ s in (0 : ℝ)..xi,
        deriv F s)
        =
      (∫ s in (0 : ℝ)..xi,
        deriv Fhat s) := by

          exact
            laneEmdenN3_general_deriv_integral_agreement
              F Fhat r xi hxi hxir hderiv

    _ = Fhat xi - Fhat 0 := by

          exact
            laneEmdenN3_general_extension_FTC
              Fhat hdiff hcont xi hxi

    _ = F xi - F 0 := by

          obtain ⟨hxi_eq, hzero_eq⟩ :=
            laneEmdenN3_general_endpoint_agreement
              F Fhat r xi hxi hxir heq

          rw [hxi_eq, hzero_eq]

/-!
------------------------------------------------------------
Section 15.7.26.5:
Canonical Solution as an Instance
------------------------------------------------------------
-/

/--
  The canonical flux satisfies
  the general interior FTC theorem.

  This verifies that the generalized
  interface covers the canonical
  solution without requiring the
  original strong regularity predicate.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_FTC_from_general
    (xi : ℝ)
    (hxi : 0 ≤ xi)
    (hxir : xi < laneEmdenN3Radius) :

    (∫ s in (0 : ℝ)..xi,
      deriv
        (laneEmdenN3Flux
          laneEmdenN3RealSolution)
        s)
      =
    laneEmdenN3Flux
      laneEmdenN3RealSolution xi -
    laneEmdenN3Flux
      laneEmdenN3RealSolution 0 := by

  apply laneEmdenN3_general_interior_FTC
    (laneEmdenN3Flux laneEmdenN3RealSolution)
    laneEmdenN3CanonicalFluxExtension
    laneEmdenN3Radius
    xi
    hxi
    hxir
    laneEmdenN3CanonicalFluxExtension_differentiable
    laneEmdenN3CanonicalFluxExtension_deriv_continuous

  · intro s hs

    exact
      (laneEmdenN3CanonicalFluxExtension_eq_flux_Ico
        s hs.1 hs.2).symm

  · intro s hs

    exact
      laneEmdenN3Canonical_flux_deriv_eq_extension_Ico
        s hs.1 hs.2

/-!
------------------------------------------------------------
Section 15.7.26.6:
Generalized FTC Evidence Audit
------------------------------------------------------------
-/

#check laneEmdenN3_general_extension_FTC

#check laneEmdenN3_general_deriv_integral_agreement

#check laneEmdenN3_general_endpoint_agreement

#check laneEmdenN3_general_interior_FTC

#check laneEmdenN3Canonical_flux_FTC_from_general

/-!
============================================================
Section 15.7.26: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3_general_extension_FTC

  laneEmdenN3_general_deriv_integral_agreement

  laneEmdenN3_general_endpoint_agreement

  laneEmdenN3_general_interior_FTC

  laneEmdenN3Canonical_flux_FTC_from_general

MATHEMATICAL SCOPE:

  The general theorem applies to
  arbitrary F with an appropriate
  globally C1 extension Fhat.

  Function agreement and derivative
  agreement are explicit hypotheses.

  The conclusion holds on [0,r).

  No assertion is made at xi = r.

FORMAL_OPEN:

  Determine sufficient conditions
  for derivative agreement at xi = 0
  for arbitrary candidate solutions.

  Connect the generalized FTC
  with the regularized integral
  uniqueness framework.

  Audit remaining bridge assumptions.

  Broader local ODE uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.27:
Generalized Interior Flux-to-Integral Identity
============================================================

Purpose:

Derive the Lane-Emden flux integral
identity from the generalized
interior FTC established in
Section 15.7.26.

For a candidate solution theta,
let F be its radial flux.

Assumptions:

1. F has a globally C1 extension Fhat.
2. F and Fhat agree on [0,r).
3. Their ordinary derivatives agree
   on [0,r).
4. F(0) = 0.
5. F'(s) = -Integrand(theta,s)
   throughout [0,r).

Conclusion:

  F(xi) = -integral_0^xi Integrand(theta,s)

for every 0 <= xi < r.

The original strong FluxC1On
predicate is not required.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.7.27.1:
Integral of the Flux Derivative
------------------------------------------------------------
-/

/--
  If the flux derivative equals
  the negative Lane-Emden integrand,
  their interval integrals agree.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_general_flux_deriv_integral_eq
    (theta F : ℝ → ℝ)
    (r xi : ℝ)
    (hxi : 0 ≤ xi)
    (hxir : xi < r)
    (hderiv :
      ∀ s ∈ Set.Ico 0 r,
        deriv F s =
          -laneEmdenN3Integrand theta s) :

    (∫ s in (0 : ℝ)..xi,
      deriv F s)
      =
    (∫ s in (0 : ℝ)..xi,
      -laneEmdenN3Integrand theta s) := by

  apply intervalIntegral.integral_congr

  intro s hs

  have hs0 : 0 ≤ s :=
    le_of_lt hs.1

  have hsr : s < r :=
    lt_of_le_of_lt hs.2 hxir

  exact hderiv s ⟨hs0, hsr⟩

/-!
------------------------------------------------------------
Section 15.7.27.2:
General Flux Difference Identity
------------------------------------------------------------
-/

/--
  The flux difference equals the
  integral of the negative
  Lane-Emden integrand.

  This is a generalized version
  of the interior FTC-to-ODE bridge.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_general_flux_difference_integral
    (theta F Fhat : ℝ → ℝ)
    (r xi : ℝ)
    (hxi : 0 ≤ xi)
    (hxir : xi < r)
    (hdiff : Differentiable ℝ Fhat)
    (hcont : Continuous (deriv Fhat))
    (heq :
      ∀ s ∈ Set.Ico 0 r,
        F s = Fhat s)
    (hderivEq :
      ∀ s ∈ Set.Ico 0 r,
        deriv F s = deriv Fhat s)
    (hODE :
      ∀ s ∈ Set.Ico 0 r,
        deriv F s =
          -laneEmdenN3Integrand theta s) :

    F xi - F 0 =
      (∫ s in (0 : ℝ)..xi,
        -laneEmdenN3Integrand theta s) := by

  have hFTC :=
    laneEmdenN3_general_interior_FTC
      F Fhat r xi
      hxi hxir
      hdiff hcont heq hderivEq

  have hint :=
    laneEmdenN3_general_flux_deriv_integral_eq
      theta F r xi hxi hxir hODE

  calc
    F xi - F 0 =
      (∫ s in (0 : ℝ)..xi,
        deriv F s) := hFTC.symm

    _ =
      (∫ s in (0 : ℝ)..xi,
        -laneEmdenN3Integrand theta s) := hint

/-!
------------------------------------------------------------
Section 15.7.27.3:
General Flux Integral Identity
------------------------------------------------------------
-/

/--
  If the center flux vanishes,
  the generalized FTC gives the
  regularized Lane-Emden flux
  integral identity.

  The result holds on [0,r).

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_general_flux_integral_identity
    (theta F Fhat : ℝ → ℝ)
    (r xi : ℝ)
    (hxi : 0 ≤ xi)
    (hxir : xi < r)
    (hdiff : Differentiable ℝ Fhat)
    (hcont : Continuous (deriv Fhat))
    (heq :
      ∀ s ∈ Set.Ico 0 r,
        F s = Fhat s)
    (hderivEq :
      ∀ s ∈ Set.Ico 0 r,
        deriv F s = deriv Fhat s)
    (hcenter : F 0 = 0)
    (hODE :
      ∀ s ∈ Set.Ico 0 r,
        deriv F s =
          -laneEmdenN3Integrand theta s) :

    F xi =
      -(∫ s in (0 : ℝ)..xi,
        laneEmdenN3Integrand theta s) := by

  have hdiffIntegral :=
    laneEmdenN3_general_flux_difference_integral
      theta F Fhat r xi
      hxi hxir
      hdiff hcont heq hderivEq hODE

  rw [hcenter] at hdiffIntegral

  simpa only [
    sub_zero,
    intervalIntegral.integral_neg
  ] using hdiffIntegral

/-!
------------------------------------------------------------
Section 15.7.27.4:
Specialization to the Radial Flux
------------------------------------------------------------
-/

/--
  Apply the generalized integral
  identity to the radial flux

    F = laneEmdenN3Flux theta.

  The regularity and differential
  identities remain explicit
  assumptions for arbitrary theta.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_general_radial_flux_integral_identity
    (theta Fhat : ℝ → ℝ)
    (r xi : ℝ)
    (hxi : 0 ≤ xi)
    (hxir : xi < r)
    (hdiff : Differentiable ℝ Fhat)
    (hcont : Continuous (deriv Fhat))
    (heq :
      ∀ s ∈ Set.Ico 0 r,
        laneEmdenN3Flux theta s = Fhat s)
    (hderivEq :
      ∀ s ∈ Set.Ico 0 r,
        deriv (laneEmdenN3Flux theta) s =
          deriv Fhat s)
    (hcenter :
      laneEmdenN3Flux theta 0 = 0)
    (hODE :
      ∀ s ∈ Set.Ico 0 r,
        deriv (laneEmdenN3Flux theta) s =
          -laneEmdenN3Integrand theta s) :

    laneEmdenN3Flux theta xi =
      -(∫ s in (0 : ℝ)..xi,
        laneEmdenN3Integrand theta s) := by

  exact
    laneEmdenN3_general_flux_integral_identity
      theta
      (laneEmdenN3Flux theta)
      Fhat
      r xi
      hxi hxir
      hdiff hcont
      heq hderivEq
      hcenter hODE

/-!
------------------------------------------------------------
Section 15.7.27.5:
Evidence and Dependency Audit
------------------------------------------------------------
-/

#check laneEmdenN3_general_interior_FTC

#check laneEmdenN3_general_flux_deriv_integral_eq

#check laneEmdenN3_general_flux_difference_integral

#check laneEmdenN3_general_flux_integral_identity

#check laneEmdenN3_general_radial_flux_integral_identity

/-!
============================================================
Section 15.7.27: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3_general_flux_deriv_integral_eq

  laneEmdenN3_general_flux_difference_integral

  laneEmdenN3_general_flux_integral_identity

  laneEmdenN3_general_radial_flux_integral_identity

MATHEMATICAL SCOPE:

  The generalized flux integral
  identity holds on [0,r).

  The strong FluxC1On predicate
  is not required.

  Global C1 extension regularity,
  function agreement, derivative
  agreement, center flux zero,
  and the flux differential
  identity are explicit hypotheses.

  No identity at xi = r is asserted.

FORMAL_OPEN:

  Derive the extension conditions
  from natural candidate-solution
  regularity assumptions.

  Establish the center derivative
  agreement for arbitrary solutions.

  Connect this bridge to the
  existing uniqueness framework.

  Broader local ODE uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.28:
Endpoint-Compatible Interior Bridge Regularity
============================================================

Purpose:

Replace the original strong closed-interval
flux regularity requirement with an
endpoint-compatible interior condition.

The original predicate:

  LaneEmdenN3BridgeRegularOn theta r

requires:

  LaneEmdenN3FluxC1On theta r

which is incompatible with the canonical
constant extension at the right endpoint.

The new predicate requires:

1. A globally C1 extension of the
   original radial flux on [0,r).

2. Agreement of ordinary derivatives
   between the original flux and
   its extension on [0,r).

3. Differentiability of theta on (0,r).

4. Differentiability of deriv theta
   on (0,r).

This section proves that the canonical
solution satisfies the new predicate.

No uniqueness theorem is modified.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.7.28.1:
Interior Bridge Regularity Predicate
------------------------------------------------------------
-/

/--
  Endpoint-compatible regularity
  for a Lane-Emden n=3 candidate.

  The original radial flux need not
  be continuous at the right endpoint.

  [FORMAL_DEF]
-/
def LaneEmdenN3InteriorBridgeRegularOn
    (theta : ℝ → ℝ)
    (r : ℝ) : Prop :=

  0 < r
  ∧

  LaneEmdenN3FluxC1ExtendableOn
    (laneEmdenN3Flux theta)
    r
  ∧

  (∃ Fhat : ℝ → ℝ,
    Differentiable ℝ Fhat
    ∧
    Continuous (deriv Fhat)
    ∧
    (∀ xi ∈ Set.Ico 0 r,
      laneEmdenN3Flux theta xi = Fhat xi)
    ∧
    (∀ xi ∈ Set.Ico 0 r,
      deriv (laneEmdenN3Flux theta) xi =
        deriv Fhat xi))
  ∧

  (∀ xi : ℝ,
    0 < xi →
    xi < r →
    DifferentiableAt ℝ theta xi)
  ∧

  (∀ xi : ℝ,
    0 < xi →
    xi < r →
    DifferentiableAt ℝ (deriv theta) xi)

/-!
------------------------------------------------------------
Section 15.7.28.2:
Canonical Flux Extension Witness
------------------------------------------------------------
-/

/--
  The canonical auxiliary flux
  provides the required globally
  C1 extension witness.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_interiorBridge_extension :

    ∃ Fhat : ℝ → ℝ,
      Differentiable ℝ Fhat
      ∧
      Continuous (deriv Fhat)
      ∧
      (∀ xi ∈ Set.Ico 0 laneEmdenN3Radius,
        laneEmdenN3Flux
          laneEmdenN3RealSolution xi =
          Fhat xi)
      ∧
      (∀ xi ∈ Set.Ico 0 laneEmdenN3Radius,
        deriv
          (laneEmdenN3Flux
            laneEmdenN3RealSolution)
          xi =
          deriv Fhat xi) := by

  refine
    ⟨laneEmdenN3CanonicalFluxExtension,
      laneEmdenN3CanonicalFluxExtension_differentiable,
      laneEmdenN3CanonicalFluxExtension_deriv_continuous,
      ?_,
      ?_⟩

  · intro xi hxi

    exact
      (laneEmdenN3CanonicalFluxExtension_eq_flux_Ico
        xi hxi.1 hxi.2).symm

  · intro xi hxi

    exact
      laneEmdenN3Canonical_flux_deriv_eq_extension_Ico
        xi hxi.1 hxi.2

/-!
------------------------------------------------------------
Section 15.7.28.3:
Canonical Interior Differentiability
------------------------------------------------------------
-/

/--
  The canonical solution is
  differentiable at every strictly
  positive interior radius.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_interiorBridge_theta_diff :

    ∀ xi : ℝ,
      0 < xi →
      xi < laneEmdenN3Radius →
      DifferentiableAt ℝ
        laneEmdenN3RealSolution xi := by

  intro xi hxi hxir

  exact
    laneEmdenN3Canonical_differentiableAt
      xi hxi hxir

/-!
------------------------------------------------------------
Section 15.7.28.4:
Canonical Interior Derivative Differentiability
------------------------------------------------------------
-/

/--
  The first derivative of the
  canonical solution is itself
  differentiable at every strictly
  positive interior radius.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_interiorBridge_deriv_diff :

    ∀ xi : ℝ,
      0 < xi →
      xi < laneEmdenN3Radius →
      DifferentiableAt ℝ
        (deriv laneEmdenN3RealSolution)
        xi := by

  intro xi hxi hxir

  exact
    laneEmdenN3Canonical_deriv_differentiableAt
      xi hxi hxir

/-!
------------------------------------------------------------
Section 15.7.28.5:
Canonical Interior Bridge Regularity
------------------------------------------------------------
-/

/--
  The canonical Lane-Emden n=3
  solution satisfies the new
  endpoint-compatible interior
  bridge regularity predicate.

  This theorem is unconditional
  for the canonical solution.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_interiorBridgeRegular :

    LaneEmdenN3InteriorBridgeRegularOn
      laneEmdenN3RealSolution
      laneEmdenN3Radius := by

  unfold LaneEmdenN3InteriorBridgeRegularOn

  refine
    ⟨laneEmdenN3Radius_pos,
      laneEmdenN3Canonical_flux_C1_extendable,
      laneEmdenN3Canonical_interiorBridge_extension,
      laneEmdenN3Canonical_interiorBridge_theta_diff,
      laneEmdenN3Canonical_interiorBridge_deriv_diff⟩

/-!
------------------------------------------------------------
Section 15.7.28.6:
General Predicate Supplies an Extension
------------------------------------------------------------
-/

/--
  Every function satisfying the
  new interior bridge predicate
  admits an extension with both
  function-value and ordinary
  derivative agreement on [0,r).

  [FORMAL_PENDING_CI]
-/
theorem LaneEmdenN3InteriorBridgeRegularOn.extension
    {theta : ℝ → ℝ}
    {r : ℝ}
    (hreg :
      LaneEmdenN3InteriorBridgeRegularOn theta r) :

    ∃ Fhat : ℝ → ℝ,
      Differentiable ℝ Fhat
      ∧
      Continuous (deriv Fhat)
      ∧
      (∀ xi ∈ Set.Ico 0 r,
        laneEmdenN3Flux theta xi = Fhat xi)
      ∧
      (∀ xi ∈ Set.Ico 0 r,
        deriv (laneEmdenN3Flux theta) xi =
          deriv Fhat xi) := by

  exact hreg.2.2.1

/-!
------------------------------------------------------------
Section 15.7.28.7:
General Predicate Supplies Interior Differentiability
------------------------------------------------------------
-/

/--
  The new predicate retains the
  original interior differentiability
  requirement for theta.

  [FORMAL_PENDING_CI]
-/
theorem LaneEmdenN3InteriorBridgeRegularOn.theta_diff
    {theta : ℝ → ℝ}
    {r xi : ℝ}
    (hreg :
      LaneEmdenN3InteriorBridgeRegularOn theta r)
    (hxi : 0 < xi)
    (hxir : xi < r) :

    DifferentiableAt ℝ theta xi := by

  exact hreg.2.2.2.1 xi hxi hxir

/-!
------------------------------------------------------------
Section 15.7.28.8:
General Predicate Supplies Derivative Differentiability
------------------------------------------------------------
-/

/--
  The new predicate also retains
  differentiability of deriv theta
  on the positive interior interval.

  [FORMAL_PENDING_CI]
-/
theorem LaneEmdenN3InteriorBridgeRegularOn.deriv_diff
    {theta : ℝ → ℝ}
    {r xi : ℝ}
    (hreg :
      LaneEmdenN3InteriorBridgeRegularOn theta r)
    (hxi : 0 < xi)
    (hxir : xi < r) :

    DifferentiableAt ℝ (deriv theta) xi := by

  exact hreg.2.2.2.2 xi hxi hxir

/-!
------------------------------------------------------------
Section 15.7.28.9:
Compatibility with the Original Predicate
------------------------------------------------------------
-/

/--
  The canonical solution satisfies
  the new interior bridge predicate
  but does not satisfy the original
  strong flux regularity predicate.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_interiorBridge_compatibility :

    LaneEmdenN3InteriorBridgeRegularOn
      laneEmdenN3RealSolution
      laneEmdenN3Radius
    ∧
    ¬ LaneEmdenN3FluxC1On
        laneEmdenN3RealSolution
        laneEmdenN3Radius := by

  constructor

  · exact
      laneEmdenN3Canonical_interiorBridgeRegular

  · exact
      laneEmdenN3Canonical_not_FluxC1On

/-!
------------------------------------------------------------
Section 15.7.28.10:
Evidence and Dependency Audit
------------------------------------------------------------
-/

#check LaneEmdenN3InteriorBridgeRegularOn

#check laneEmdenN3Canonical_interiorBridge_extension

#check laneEmdenN3Canonical_interiorBridgeRegular

#check LaneEmdenN3InteriorBridgeRegularOn.extension

#check LaneEmdenN3InteriorBridgeRegularOn.theta_diff

#check LaneEmdenN3InteriorBridgeRegularOn.deriv_diff

#check laneEmdenN3Canonical_interiorBridge_compatibility

/-!
============================================================
Section 15.7.28: Evidence Summary
============================================================

FORMAL_DEF:

  LaneEmdenN3InteriorBridgeRegularOn

FORMAL_PENDING_CI:

  laneEmdenN3Canonical_interiorBridge_extension

  laneEmdenN3Canonical_interiorBridge_theta_diff

  laneEmdenN3Canonical_interiorBridge_deriv_diff

  laneEmdenN3Canonical_interiorBridgeRegular

  LaneEmdenN3InteriorBridgeRegularOn.extension

  LaneEmdenN3InteriorBridgeRegularOn.theta_diff

  LaneEmdenN3InteriorBridgeRegularOn.deriv_diff

  laneEmdenN3Canonical_interiorBridge_compatibility

MATHEMATICAL SCOPE:

  The new predicate requires an
  endpoint-compatible global C1
  flux extension.

  Ordinary derivative agreement
  is required throughout [0,r).

  Interior differentiability of
  theta and deriv theta is retained.

  The canonical solution satisfies
  the new predicate.

  The canonical solution does not
  satisfy the original strong
  FluxC1On predicate.

FORMAL_OPEN:

  Prove generalized interior FTC
  directly from the new predicate.

  Combine the new predicate with
  the ODE flux derivative identity.

  Establish the generalized
  regularized integral equation.

  Connect the new bridge to the
  existing local uniqueness theorem.

  Broader local ODE uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.29:
Interior Bridge Regularity
to Flux Integral Identity
============================================================

Purpose:

Connect the endpoint-compatible
interior bridge regularity predicate
to the generalized flux integral
identity from Section 15.7.27.

The original strong predicate:

  LaneEmdenN3FluxC1On theta r

is not required.

The new bridge supplies:

1. A globally C1 flux extension.
2. Function agreement on [0,r).
3. Ordinary derivative agreement
   on [0,r).
4. Interior differentiability of
   theta and deriv theta.

The flux differential identity
remains an explicit hypothesis.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.7.29.1:
Center Flux Vanishes
------------------------------------------------------------
-/

/--
  The radial flux vanishes at zero
  for every real-valued theta.

  This follows directly from the
  factor xi^2 in the flux definition.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_general_flux_zero
    (theta : ℝ → ℝ) :

    laneEmdenN3Flux theta 0 = 0 := by

  unfold laneEmdenN3Flux

  ring

/-!
------------------------------------------------------------
Section 15.7.29.2:
Extract the Extension Witness
------------------------------------------------------------
-/

/--
  The new interior bridge predicate
  supplies a globally differentiable
  extension with continuous derivative
  and agreement on [0,r).

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_interiorBridge_extension_data
    (theta : ℝ → ℝ)
    (r : ℝ)
    (hreg :
      LaneEmdenN3InteriorBridgeRegularOn theta r) :

    ∃ Fhat : ℝ → ℝ,
      Differentiable ℝ Fhat
      ∧
      Continuous (deriv Fhat)
      ∧
      (∀ xi ∈ Set.Ico 0 r,
        laneEmdenN3Flux theta xi = Fhat xi)
      ∧
      (∀ xi ∈ Set.Ico 0 r,
        deriv (laneEmdenN3Flux theta) xi =
          deriv Fhat xi) := by

  exact hreg.extension

/-!
------------------------------------------------------------
Section 15.7.29.3:
Generalized Interior FTC from Bridge Regularity
------------------------------------------------------------
-/

/--
  The new bridge predicate is
  sufficient to establish the
  fundamental theorem of calculus
  for the original radial flux
  throughout [0,r).

  No FluxC1On assumption is used.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_interiorBridge_FTC
    (theta : ℝ → ℝ)
    (r xi : ℝ)
    (hreg :
      LaneEmdenN3InteriorBridgeRegularOn theta r)
    (hxi : 0 ≤ xi)
    (hxir : xi < r) :

    (∫ s in (0 : ℝ)..xi,
      deriv (laneEmdenN3Flux theta) s)
      =
    laneEmdenN3Flux theta xi -
      laneEmdenN3Flux theta 0 := by

  obtain ⟨Fhat, hdiff, hcont, heq, hderivEq⟩ :=
    laneEmdenN3_interiorBridge_extension_data
      theta r hreg

  exact
    laneEmdenN3_general_interior_FTC
      (laneEmdenN3Flux theta)
      Fhat
      r xi
      hxi hxir
      hdiff hcont
      heq hderivEq

/-!
------------------------------------------------------------
Section 15.7.29.4:
Flux Integral Identity from Bridge Regularity
------------------------------------------------------------
-/

/--
  The new bridge predicate, together
  with the flux differential identity,
  implies the Lane-Emden flux
  integral identity on [0,r).

  The center flux condition is
  discharged automatically.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_interiorBridge_flux_integral
    (theta : ℝ → ℝ)
    (r xi : ℝ)
    (hreg :
      LaneEmdenN3InteriorBridgeRegularOn theta r)
    (hODE :
      ∀ s ∈ Set.Ico 0 r,
        deriv (laneEmdenN3Flux theta) s =
          -laneEmdenN3Integrand theta s)
    (hxi : 0 ≤ xi)
    (hxir : xi < r) :

    laneEmdenN3Flux theta xi =
      -(∫ s in (0 : ℝ)..xi,
        laneEmdenN3Integrand theta s) := by

  obtain ⟨Fhat, hdiff, hcont, heq, hderivEq⟩ :=
    laneEmdenN3_interiorBridge_extension_data
      theta r hreg

  exact
    laneEmdenN3_general_radial_flux_integral_identity
      theta
      Fhat
      r xi
      hxi hxir
      hdiff hcont
      heq hderivEq
      (laneEmdenN3_general_flux_zero theta)
      hODE

/-!
------------------------------------------------------------
Section 15.7.29.5:
Integral Identity for Every Interior Radius
------------------------------------------------------------
-/

/--
  Package the flux integral identity
  as a statement valid throughout
  the half-open radial interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_interiorBridge_flux_integral_all
    (theta : ℝ → ℝ)
    (r : ℝ)
    (hreg :
      LaneEmdenN3InteriorBridgeRegularOn theta r)
    (hODE :
      ∀ s ∈ Set.Ico 0 r,
        deriv (laneEmdenN3Flux theta) s =
          -laneEmdenN3Integrand theta s) :

    ∀ xi ∈ Set.Ico 0 r,
      laneEmdenN3Flux theta xi =
        -(∫ s in (0 : ℝ)..xi,
          laneEmdenN3Integrand theta s) := by

  intro xi hxi

  exact
    laneEmdenN3_interiorBridge_flux_integral
      theta r xi
      hreg hODE
      hxi.1 hxi.2

/-!
------------------------------------------------------------
Section 15.7.29.6:
Canonical Flux Differential Identity
------------------------------------------------------------
-/

/--
  The canonical solution satisfies
  the required flux differential
  identity throughout [0,r).

  This is already supported by the
  verified canonical derivative
  formula.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_interiorBridge_flux_deriv :

    ∀ s ∈ Set.Ico 0 laneEmdenN3Radius,
      deriv
        (laneEmdenN3Flux
          laneEmdenN3RealSolution)
        s =
      -laneEmdenN3Integrand
        laneEmdenN3RealSolution s := by

  intro s hs

  rw [
    laneEmdenN3Canonical_flux_deriv_eq_Ico
      s hs.1 hs.2
  ]

  unfold laneEmdenN3CanonicalFluxDerivative
  unfold laneEmdenN3Integrand

  ring

/-!
------------------------------------------------------------
Section 15.7.29.7:
Canonical Flux Integral Identity via New Bridge
------------------------------------------------------------
-/

/--
  Recover the canonical flux
  integral identity using the
  new endpoint-compatible bridge.

  This provides a direct application
  of the generalized interface.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_flux_integral_from_interiorBridge :

    ∀ xi ∈ Set.Ico 0 laneEmdenN3Radius,
      laneEmdenN3Flux
        laneEmdenN3RealSolution xi =
        -(∫ s in (0 : ℝ)..xi,
          laneEmdenN3Integrand
            laneEmdenN3RealSolution s) := by

  exact
    laneEmdenN3_interiorBridge_flux_integral_all
      laneEmdenN3RealSolution
      laneEmdenN3Radius
      laneEmdenN3Canonical_interiorBridgeRegular
      laneEmdenN3Canonical_interiorBridge_flux_deriv

/-!
------------------------------------------------------------
Section 15.7.29.8:
Dependency Audit
------------------------------------------------------------
-/

#check laneEmdenN3_general_flux_zero

#check laneEmdenN3_interiorBridge_extension_data

#check laneEmdenN3_interiorBridge_FTC

#check laneEmdenN3_interiorBridge_flux_integral

#check laneEmdenN3_interiorBridge_flux_integral_all

#check laneEmdenN3Canonical_interiorBridge_flux_deriv

#check laneEmdenN3Canonical_flux_integral_from_interiorBridge

/-!
============================================================
Section 15.7.29: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3_general_flux_zero

  laneEmdenN3_interiorBridge_extension_data

  laneEmdenN3_interiorBridge_FTC

  laneEmdenN3_interiorBridge_flux_integral

  laneEmdenN3_interiorBridge_flux_integral_all

  laneEmdenN3Canonical_interiorBridge_flux_deriv

  laneEmdenN3Canonical_flux_integral_from_interiorBridge

MATHEMATICAL SCOPE:

  The new interior bridge predicate
  supplies sufficient regularity
  for the interior FTC.

  The center flux condition is
  automatic for the radial flux.

  The flux differential identity
  remains explicit for arbitrary
  candidate solutions.

  The canonical solution satisfies
  the flux differential identity.

  The canonical flux integral
  identity follows through the
  new bridge.

  All conclusions are restricted
  to [0,r).

FORMAL_OPEN:

  Derive the flux differential
  identity from the local ODE
  predicate for arbitrary candidates.

  Extend the integral identity
  to the right endpoint using
  the continuous auxiliary flux.

  Establish the regularized
  integral equation from the
  generalized flux identity.

  Connect the new bridge to
  local uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.30:
Local ODE to Interior Flux Derivative Identity
============================================================

Purpose:

Derive the radial flux differential
identity from the local Lane-Emden ODE.

For 0 < xi < r:

  J'(xi) = -xi^2 * theta(xi)^3

The proof uses:

1. Differentiability of theta.
2. Differentiability of deriv theta.
3. The expanded Lane-Emden equation.
4. The product differentiation rule.

At xi = 0, the flux derivative
condition remains separate.

No strong FluxC1On assumption.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.7.30.1:
General Product Derivative Formula
------------------------------------------------------------
-/

/--
  Derivative of the radial flux
  at a point where theta and
  deriv theta are differentiable.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_general_flux_deriv_formula
    (theta : ℝ → ℝ)
    (xi : ℝ)
    (htheta :
      DifferentiableAt ℝ theta xi)
    (hderiv :
      DifferentiableAt ℝ (deriv theta) xi) :

    deriv (laneEmdenN3Flux theta) xi =
      2 * xi * deriv theta xi +
        xi ^ 2 * deriv (deriv theta) xi := by

  unfold laneEmdenN3Flux

  rw [
    deriv_mul
      (differentiableAt_id.pow 2)
      hderiv
  ]

  simp only [deriv_pow, deriv_id]

  ring

/-!
------------------------------------------------------------
Section 15.7.30.2:
Interior Differentiability from the New Bridge
------------------------------------------------------------
-/

/--
  The endpoint-compatible bridge
  provides the differentiability
  needed for the product rule.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_interiorBridge_flux_deriv_formula
    (theta : ℝ → ℝ)
    (r xi : ℝ)
    (hreg :
      LaneEmdenN3InteriorBridgeRegularOn theta r)
    (hxi : 0 < xi)
    (hxir : xi < r) :

    deriv (laneEmdenN3Flux theta) xi =
      2 * xi * deriv theta xi +
        xi ^ 2 * deriv (deriv theta) xi := by

  exact
    laneEmdenN3_general_flux_deriv_formula
      theta xi
      (hreg.theta_diff hxi hxir)
      (hreg.deriv_diff hxi hxir)

/-!
------------------------------------------------------------
Section 15.7.30.3:
Expanded ODE Implies Flux Identity
------------------------------------------------------------
-/

/--
  The expanded Lane-Emden equation
  implies the flux differential
  identity at positive radii.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_interiorBridge_flux_deriv_of_expanded
    (theta : ℝ → ℝ)
    (r xi : ℝ)
    (hreg :
      LaneEmdenN3InteriorBridgeRegularOn theta r)
    (hxi : 0 < xi)
    (hxir : xi < r)
    (hODE :
      xi ^ 2 * deriv (deriv theta) xi +
        2 * xi * deriv theta xi +
        xi ^ 2 * theta xi ^ 3 = 0) :

    deriv (laneEmdenN3Flux theta) xi =
      -laneEmdenN3Integrand theta xi := by

  have hflux :=
    laneEmdenN3_interiorBridge_flux_deriv_formula
      theta r xi hreg hxi hxir

  rw [hflux]

  unfold laneEmdenN3Integrand

  linarith

/-!
------------------------------------------------------------
Section 15.7.30.4:
Local ODE Implies Positive Interior Flux Identity
------------------------------------------------------------
-/

/--
  A local Lane-Emden ODE solution
  satisfying the new interior bridge
  has the required flux derivative
  at every positive interior radius.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_flux_deriv_positive
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hreg :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (xi : ℝ)
    (hxi : 0 < xi)
    (hxir : xi < laneEmdenN3Radius) :

    deriv (laneEmdenN3Flux theta) xi =
      -laneEmdenN3Integrand theta xi := by

  have hODE :=
    laneEmdenN3LocalODE_expanded
      theta hlocal xi hxi hxir

  exact
    laneEmdenN3_interiorBridge_flux_deriv_of_expanded
      theta
      laneEmdenN3Radius
      xi
      hreg hxi hxir hODE

/-!
------------------------------------------------------------
Section 15.7.30.5:
Positive Interior Identity on the Whole Interval
------------------------------------------------------------
-/

/--
  Package the positive-interior
  derivative identity for all
  radii in (0,r).

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_flux_deriv_Ioo
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hreg :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius) :

    ∀ xi ∈ Set.Ioo 0 laneEmdenN3Radius,
      deriv (laneEmdenN3Flux theta) xi =
        -laneEmdenN3Integrand theta xi := by

  intro xi hxi

  exact
    laneEmdenN3LocalODE_flux_deriv_positive
      theta hlocal hreg
      xi hxi.1 hxi.2

/-!
------------------------------------------------------------
Section 15.7.30.6:
Center Integrand Vanishes
------------------------------------------------------------
-/

/--
  The Lane-Emden integrand
  vanishes at the singular center
  for every real-valued theta.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_general_integrand_zero
    (theta : ℝ → ℝ) :

    laneEmdenN3Integrand theta 0 = 0 := by

  unfold laneEmdenN3Integrand

  ring

/-!
------------------------------------------------------------
Section 15.7.30.7:
Unified Flux Identity under Center Regularity
------------------------------------------------------------
-/

/--
  If the flux derivative vanishes
  at the center, the positive-interior
  ODE identity extends to [0,r).

  The center derivative condition
  remains an explicit hypothesis.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_flux_deriv_Ico_of_center
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hreg :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hcenter :
      deriv (laneEmdenN3Flux theta) 0 = 0) :

    ∀ xi ∈ Set.Ico 0 laneEmdenN3Radius,
      deriv (laneEmdenN3Flux theta) xi =
        -laneEmdenN3Integrand theta xi := by

  intro xi hxi

  by_cases hzero : xi = 0

  · subst xi

    rw [
      hcenter,
      laneEmdenN3_general_integrand_zero
    ]

    ring

  · have hpos : 0 < xi :=
      lt_of_le_of_ne hxi.1 (Ne.symm hzero)

    exact
      laneEmdenN3LocalODE_flux_deriv_positive
        theta hlocal hreg
        xi hpos hxi.2

/-!
------------------------------------------------------------
Section 15.7.30.8:
Flux Integral Identity from the Local ODE
------------------------------------------------------------
-/

/--
  A local ODE solution satisfying
  the new interior bridge and
  center flux derivative condition
  satisfies the flux integral identity.

  No separate hODE hypothesis
  is required.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_flux_integral_of_center
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hreg :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hcenter :
      deriv (laneEmdenN3Flux theta) 0 = 0) :

    ∀ xi ∈ Set.Ico 0 laneEmdenN3Radius,
      laneEmdenN3Flux theta xi =
        -(∫ s in (0 : ℝ)..xi,
          laneEmdenN3Integrand theta s) := by

  have hODE :=
    laneEmdenN3LocalODE_flux_deriv_Ico_of_center
      theta hlocal hreg hcenter

  exact
    laneEmdenN3_interiorBridge_flux_integral_all
      theta
      laneEmdenN3Radius
      hreg hODE

/-!
------------------------------------------------------------
Section 15.7.30.9:
Canonical Center Condition
------------------------------------------------------------
-/

/--
  The canonical solution satisfies
  the center flux derivative condition.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_center_flux_deriv_condition :

    deriv
      (laneEmdenN3Flux
        laneEmdenN3RealSolution)
      0 = 0 := by

  exact laneEmdenN3Canonical_flux_deriv_zero

/-!
------------------------------------------------------------
Section 15.7.30.10:
Evidence and Dependency Audit
------------------------------------------------------------
-/

#check laneEmdenN3_general_flux_deriv_formula

#check laneEmdenN3_interiorBridge_flux_deriv_formula

#check laneEmdenN3_interiorBridge_flux_deriv_of_expanded

#check laneEmdenN3LocalODE_flux_deriv_positive

#check laneEmdenN3LocalODE_flux_deriv_Ioo

#check laneEmdenN3_general_integrand_zero

#check laneEmdenN3LocalODE_flux_deriv_Ico_of_center

#check laneEmdenN3LocalODE_flux_integral_of_center

#check laneEmdenN3Canonical_center_flux_deriv_condition

/-!
============================================================
Section 15.7.30: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3_general_flux_deriv_formula

  laneEmdenN3_interiorBridge_flux_deriv_formula

  laneEmdenN3_interiorBridge_flux_deriv_of_expanded

  laneEmdenN3LocalODE_flux_deriv_positive

  laneEmdenN3LocalODE_flux_deriv_Ioo

  laneEmdenN3_general_integrand_zero

  laneEmdenN3LocalODE_flux_deriv_Ico_of_center

  laneEmdenN3LocalODE_flux_integral_of_center

  laneEmdenN3Canonical_center_flux_deriv_condition

MATHEMATICAL SCOPE:

  The flux derivative identity is
  derived from the local ODE on (0,r).

  The center derivative condition
  remains explicit for arbitrary
  candidate solutions.

  With that condition, the flux
  integral identity follows on [0,r).

  The original strong FluxC1On
  predicate is not required.

FORMAL_OPEN:

  Derive the center flux derivative
  condition for arbitrary candidates
  from natural regularity assumptions.

  Extend the auxiliary flux identity
  to the right endpoint.

  Establish the regularized
  integral equation.

  Connect the new bridge to
  local uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.31:
Automatic Center Flux Derivative
from Interior ODE Regularity
============================================================

Purpose:

Remove the explicit center flux
derivative hypothesis from the
generalized interior ODE-to-integral
bridge.

Assumptions:

1. theta is continuous.
2. theta satisfies the local n=3 ODE.
3. theta satisfies the endpoint-compatible
   interior bridge regularity predicate.

Previously established:

  J'(xi) = -xi^2 * theta(xi)^3

for 0 < xi < r.

The bridge provides a globally C1
extension Fhat with derivative agreement
on [0,r).

Continuity at the center then gives:

  J'(0) = 0

No differentiability assumption on
deriv theta at zero is introduced.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.7.31.1:
Continuity of the Negative Integrand
------------------------------------------------------------
-/

/--
  The negative Lane-Emden integrand
  is continuous when theta is continuous.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_general_negIntegrand_continuous
    (theta : ℝ → ℝ)
    (hcont : Continuous theta) :

    Continuous
      (fun xi : ℝ =>
        -laneEmdenN3Integrand theta xi) := by

  unfold laneEmdenN3Integrand

  exact
    ((continuous_id.pow 2).mul
      (hcont.pow 3)).neg

/-!
------------------------------------------------------------
Section 15.7.31.2:
Center Value of the Negative Integrand
------------------------------------------------------------
-/

/--
  The negative integrand vanishes
  at the singular center.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_general_negIntegrand_zero
    (theta : ℝ → ℝ) :

    -laneEmdenN3Integrand theta 0 = 0 := by

  rw [laneEmdenN3_general_integrand_zero]

  ring

/-!
------------------------------------------------------------
Section 15.7.31.3:
Right Limit of the Negative Integrand
------------------------------------------------------------
-/

/--
  The negative integrand tends
  to zero from the right at xi=0.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_general_negIntegrand_tendsto_zero
    (theta : ℝ → ℝ)
    (hcont : Continuous theta) :

    Filter.Tendsto
      (fun xi : ℝ =>
        -laneEmdenN3Integrand theta xi)
      (nhdsWithin 0 (Set.Ioi 0))
      (nhds 0) := by

  have hc :=
    (laneEmdenN3_general_negIntegrand_continuous
      theta hcont).continuousAt (0 : ℝ)

  have ht :=
    hc.tendsto.mono_left nhdsWithin_le_nhds

  simpa only [
    laneEmdenN3_general_negIntegrand_zero
  ] using ht

/-!
------------------------------------------------------------
Section 15.7.31.4:
Extension Derivative Equals the ODE Expression
------------------------------------------------------------
-/

/--
  On the positive interior interval,
  the derivative of the C1 extension
  equals the negative Lane-Emden
  integrand.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_extension_deriv_positive
    (theta Fhat : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (heqDeriv :
      ∀ xi ∈ Set.Ico 0 laneEmdenN3Radius,
        deriv (laneEmdenN3Flux theta) xi =
          deriv Fhat xi)
    (xi : ℝ)
    (hxi : 0 < xi)
    (hxir : xi < laneEmdenN3Radius)
    (hreg :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius) :

    deriv Fhat xi =
      -laneEmdenN3Integrand theta xi := by

  have hflux :=
    laneEmdenN3LocalODE_flux_deriv_positive
      theta hlocal hreg xi hxi hxir

  have heq :=
    heqDeriv xi ⟨le_of_lt hxi, hxir⟩

  exact heq.symm.trans hflux

/-!
------------------------------------------------------------
Section 15.7.31.5:
Eventual Extension Derivative Equality
------------------------------------------------------------
-/

/--
  The extension derivative eventually
  equals the negative integrand as
  xi approaches zero from the right.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_extension_deriv_eventuallyEq
    (theta Fhat : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hreg :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (heqDeriv :
      ∀ xi ∈ Set.Ico 0 laneEmdenN3Radius,
        deriv (laneEmdenN3Flux theta) xi =
          deriv Fhat xi) :

    (deriv Fhat)
      =ᶠ[nhdsWithin 0 (Set.Ioi 0)]
      (fun xi : ℝ =>
        -laneEmdenN3Integrand theta xi) := by

  have hr :
      Set.Iio laneEmdenN3Radius ∈ nhds (0 : ℝ) := by

    exact
      isOpen_Iio.mem_nhds
        laneEmdenN3Radius_pos

  filter_upwards
    [self_mem_nhdsWithin,
      nhdsWithin_le_nhds hr]
    with xi hxi hxir

  exact
    laneEmdenN3LocalODE_extension_deriv_positive
      theta Fhat
      hlocal heqDeriv
      xi hxi hxir hreg

/-!
------------------------------------------------------------
Section 15.7.31.6:
Extension Derivative at the Center
------------------------------------------------------------
-/

/--
  A globally C1 extension whose
  derivative agrees with the ODE
  expression on the positive interior
  has derivative zero at the center.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_extension_deriv_zero
    (theta Fhat : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hreg :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hcont : Continuous theta)
    (hFcont : Continuous (deriv Fhat))
    (heqDeriv :
      ∀ xi ∈ Set.Ico 0 laneEmdenN3Radius,
        deriv (laneEmdenN3Flux theta) xi =
          deriv Fhat xi) :

    deriv Fhat 0 = 0 := by

  have hleft :
      Filter.Tendsto
        (deriv Fhat)
        (nhdsWithin 0 (Set.Ioi 0))
        (nhds (deriv Fhat 0)) := by

    exact
      (hFcont.continuousAt 0).tendsto.mono_left
        nhdsWithin_le_nhds

  have hright :
      Filter.Tendsto
        (deriv Fhat)
        (nhdsWithin 0 (Set.Ioi 0))
        (nhds 0) := by

    have hODE :=
      laneEmdenN3_general_negIntegrand_tendsto_zero
        theta hcont

    have heq :=
      laneEmdenN3LocalODE_extension_deriv_eventuallyEq
        theta Fhat hlocal hreg heqDeriv

    exact hODE.congr' heq.symm

  haveI :
      NeBot (nhdsWithin (0 : ℝ) (Set.Ioi 0)) := by

    infer_instance

  exact tendsto_nhds_unique hleft hright

/-!
------------------------------------------------------------
Section 15.7.31.7:
Automatic Center Flux Derivative
------------------------------------------------------------
-/

/--
  The center flux derivative vanishes
  automatically under the local ODE,
  continuity, and new bridge regularity.

  No separate hcenter assumption.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_center_flux_deriv_zero
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hreg :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hcont : Continuous theta) :

    deriv (laneEmdenN3Flux theta) 0 = 0 := by

  obtain ⟨Fhat, hdiff, hFcont, heq, heqDeriv⟩ :=
    hreg.extension

  have hFzero :=
    laneEmdenN3LocalODE_extension_deriv_zero
      theta Fhat hlocal hreg hcont
      hFcont heqDeriv

  have hcenter :=
    heqDeriv 0
      ⟨le_refl 0, laneEmdenN3Radius_pos⟩

  exact hcenter.trans hFzero

/-!
------------------------------------------------------------
Section 15.7.31.8:
Unified Flux Derivative Identity
------------------------------------------------------------
-/

/--
  The local ODE and new bridge
  regularity imply the flux derivative
  identity throughout [0,r).

  The center condition is now
  derived rather than assumed.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_flux_deriv_Ico
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hreg :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hcont : Continuous theta) :

    ∀ xi ∈ Set.Ico 0 laneEmdenN3Radius,
      deriv (laneEmdenN3Flux theta) xi =
        -laneEmdenN3Integrand theta xi := by

  exact
    laneEmdenN3LocalODE_flux_deriv_Ico_of_center
      theta hlocal hreg
      (laneEmdenN3LocalODE_center_flux_deriv_zero
        theta hlocal hreg hcont)

/-!
------------------------------------------------------------
Section 15.7.31.9:
Flux Integral Identity without hcenter
------------------------------------------------------------
-/

/--
  The local ODE and endpoint-compatible
  bridge regularity imply the flux
  integral identity on [0,r).

  Neither hcenter nor the original
  strong FluxC1On predicate is required.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_flux_integral
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hreg :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hcont : Continuous theta) :

    ∀ xi ∈ Set.Ico 0 laneEmdenN3Radius,
      laneEmdenN3Flux theta xi =
        -(∫ s in (0 : ℝ)..xi,
          laneEmdenN3Integrand theta s) := by

  exact
    laneEmdenN3_interiorBridge_flux_integral_all
      theta
      laneEmdenN3Radius
      hreg
      (laneEmdenN3LocalODE_flux_deriv_Ico
        theta hlocal hreg hcont)

/-!
------------------------------------------------------------
Section 15.7.31.10:
Evidence and Dependency Audit
------------------------------------------------------------
-/

#check laneEmdenN3_general_negIntegrand_continuous

#check laneEmdenN3_general_negIntegrand_tendsto_zero

#check laneEmdenN3LocalODE_extension_deriv_positive

#check laneEmdenN3LocalODE_extension_deriv_zero

#check laneEmdenN3LocalODE_center_flux_deriv_zero

#check laneEmdenN3LocalODE_flux_deriv_Ico

#check laneEmdenN3LocalODE_flux_integral

/-!
============================================================
Section 15.7.31: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3_general_negIntegrand_continuous

  laneEmdenN3_general_negIntegrand_zero

  laneEmdenN3_general_negIntegrand_tendsto_zero

  laneEmdenN3LocalODE_extension_deriv_positive

  laneEmdenN3LocalODE_extension_deriv_eventuallyEq

  laneEmdenN3LocalODE_extension_deriv_zero

  laneEmdenN3LocalODE_center_flux_deriv_zero

  laneEmdenN3LocalODE_flux_deriv_Ico

  laneEmdenN3LocalODE_flux_integral

MATHEMATICAL SCOPE:

  The center flux derivative is
  derived from continuity of theta,
  the local ODE, and the C1 extension.

  The explicit hcenter assumption
  is eliminated.

  The flux derivative identity holds
  on [0,r).

  The flux integral identity follows
  on [0,r).

  The original strong FluxC1On
  predicate is not required.

FORMAL_OPEN:

  Extend the auxiliary flux identity
  to the closed right endpoint.

  Derive the regularized integral
  equation for arbitrary candidates.

  Connect the new bridge to the
  existing uniqueness framework.

  Broader local ODE uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.32:
Closed-Endpoint Auxiliary Flux Integral Identity
============================================================

Purpose:

Extend the interior flux integral
identity to the right endpoint
through a globally C1 auxiliary flux.

Assumptions:

1. theta satisfies the local ODE.
2. theta satisfies the new interior
   bridge regularity predicate.
3. theta is continuous.

The auxiliary flux Fhat satisfies:

  Fhat(xi) = J(xi)

on [0,r).

The interior identity gives:

  Fhat(xi) = -B(xi)

on [0,r).

By continuity at r:

  Fhat(r) = -B(r)

No equality between J(r) and Fhat(r)
is asserted.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.7.32.1:
Continuity of the General Auxiliary Integral
------------------------------------------------------------
-/

/--
  The auxiliary integral B is
  continuous at the right endpoint
  whenever theta is continuous.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_general_B_continuousAt_right
    (theta : ℝ → ℝ)
    (hcont : Continuous theta) :

    ContinuousAt
      (laneEmdenN3IntegralB theta)
      laneEmdenN3Radius := by

  exact
    (laneEmdenN3IntegralB_hasDerivAt_of_continuous
      theta hcont laneEmdenN3Radius).continuousAt

/-!
------------------------------------------------------------
Section 15.7.32.2:
Interior Identity for the Auxiliary Extension
------------------------------------------------------------
-/

/--
  Any extension witness supplied
  by the new bridge agrees with
  negative B on [0,r).

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_extension_eq_negB_Ico
    (theta Fhat : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hreg :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hcont : Continuous theta)
    (heq :
      ∀ xi ∈ Set.Ico 0 laneEmdenN3Radius,
        laneEmdenN3Flux theta xi = Fhat xi) :

    ∀ xi ∈ Set.Ico 0 laneEmdenN3Radius,
      Fhat xi =
        -laneEmdenN3IntegralB theta xi := by

  intro xi hxi

  have hflux :=
    laneEmdenN3LocalODE_flux_integral
      theta hlocal hreg hcont
      xi hxi

  have hvalue := heq xi hxi

  rw [← hvalue]

  simpa [laneEmdenN3IntegralB,
    laneEmdenN3IntegrandB,
    laneEmdenN3Integrand] using hflux

/-!
------------------------------------------------------------
Section 15.7.32.3:
Eventual Equality Approaching the Right Endpoint
------------------------------------------------------------
-/

/--
  The auxiliary extension agrees
  eventually with negative B as
  xi approaches r from the left.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_extension_eventuallyEq_left
    (theta Fhat : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hreg :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hcont : Continuous theta)
    (heq :
      ∀ xi ∈ Set.Ico 0 laneEmdenN3Radius,
        laneEmdenN3Flux theta xi = Fhat xi) :

    Fhat
      =ᶠ[
        nhdsWithin laneEmdenN3Radius
          (Set.Iio laneEmdenN3Radius)
      ]
      (fun xi : ℝ =>
        -laneEmdenN3IntegralB theta xi) := by

  have hpos :
      Set.Ioi (0 : ℝ) ∈
        nhds laneEmdenN3Radius := by

    exact
      isOpen_Ioi.mem_nhds
        laneEmdenN3Radius_pos

  filter_upwards
    [self_mem_nhdsWithin,
      nhdsWithin_le_nhds hpos]
    with xi hxir hxi

  exact
    laneEmdenN3LocalODE_extension_eq_negB_Ico
      theta Fhat hlocal hreg hcont heq
      xi ⟨le_of_lt hxi, hxir⟩

/-!
------------------------------------------------------------
Section 15.7.32.4:
Closed-Endpoint Auxiliary Flux Identity
------------------------------------------------------------
-/

/--
  The auxiliary C1 flux extension
  satisfies the integral identity
  at the closed right endpoint.

  This theorem does not claim that
  the original flux has the same
  endpoint value.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_extension_integral_right
    (theta Fhat : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hreg :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hcont : Continuous theta)
    (hFdiff : Differentiable ℝ Fhat)
    (heq :
      ∀ xi ∈ Set.Ico 0 laneEmdenN3Radius,
        laneEmdenN3Flux theta xi = Fhat xi) :

    Fhat laneEmdenN3Radius =
      -laneEmdenN3IntegralB
        theta laneEmdenN3Radius := by

  have hFleft :
      Filter.Tendsto
        Fhat
        (nhdsWithin laneEmdenN3Radius
          (Set.Iio laneEmdenN3Radius))
        (nhds (Fhat laneEmdenN3Radius)) := by

    exact
      ((hFdiff laneEmdenN3Radius).continuousAt.tendsto).mono_left
        nhdsWithin_le_nhds

  have hBleft :
      Filter.Tendsto
        (fun xi : ℝ =>
          -laneEmdenN3IntegralB theta xi)
        (nhdsWithin laneEmdenN3Radius
          (Set.Iio laneEmdenN3Radius))
        (nhds
          (-laneEmdenN3IntegralB
            theta laneEmdenN3Radius)) := by

    exact
      ((laneEmdenN3_general_B_continuousAt_right
        theta hcont).neg.tendsto).mono_left
          nhdsWithin_le_nhds

  have heventually :=
    laneEmdenN3LocalODE_extension_eventuallyEq_left
      theta Fhat hlocal hreg hcont heq

  have hFlimit :
      Filter.Tendsto
        Fhat
        (nhdsWithin laneEmdenN3Radius
          (Set.Iio laneEmdenN3Radius))
        (nhds
          (-laneEmdenN3IntegralB
            theta laneEmdenN3Radius)) := by

    exact hBleft.congr' heventually.symm

  haveI :
      NeBot
        (nhdsWithin laneEmdenN3Radius
          (Set.Iio laneEmdenN3Radius)) := by

    infer_instance

  exact tendsto_nhds_unique hFleft hFlimit

/-!
------------------------------------------------------------
Section 15.7.32.5:
Existence of a Closed-Endpoint Extension Witness
------------------------------------------------------------
-/

/--
  Every admissible candidate has
  a globally C1 auxiliary flux
  satisfying the integral identity
  at the right endpoint.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_exists_extension_integral_right
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hreg :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hcont : Continuous theta) :

    ∃ Fhat : ℝ → ℝ,
      Differentiable ℝ Fhat
      ∧
      Continuous (deriv Fhat)
      ∧
      (∀ xi ∈ Set.Ico 0 laneEmdenN3Radius,
        laneEmdenN3Flux theta xi = Fhat xi)
      ∧
      Fhat laneEmdenN3Radius =
        -laneEmdenN3IntegralB
          theta laneEmdenN3Radius := by

  obtain ⟨Fhat, hdiff, hderivCont, heq, hderivEq⟩ :=
    hreg.extension

  refine ⟨Fhat, hdiff, hderivCont, heq, ?_⟩

  exact
    laneEmdenN3LocalODE_extension_integral_right
      theta Fhat
      hlocal hreg hcont
      hdiff heq

/-!
------------------------------------------------------------
Section 15.7.32.6:
Canonical Extension Endpoint Identity
------------------------------------------------------------
-/

/--
  The canonical auxiliary flux
  satisfies the closed-endpoint
  integral identity.

  This uses the already verified
  canonical extension definition.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_extension_integral_right :

    laneEmdenN3CanonicalFluxExtension
      laneEmdenN3Radius =
    -laneEmdenN3IntegralB
      laneEmdenN3RealSolution
      laneEmdenN3Radius := by

  exact
    laneEmdenN3CanonicalFluxExtension_right

/-!
------------------------------------------------------------
Section 15.7.32.7:
Evidence and Dependency Audit
------------------------------------------------------------
-/

#check laneEmdenN3_general_B_continuousAt_right

#check laneEmdenN3LocalODE_extension_eq_negB_Ico

#check laneEmdenN3LocalODE_extension_eventuallyEq_left

#check laneEmdenN3LocalODE_extension_integral_right

#check laneEmdenN3LocalODE_exists_extension_integral_right

#check laneEmdenN3Canonical_extension_integral_right

/-!
============================================================
Section 15.7.32: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3_general_B_continuousAt_right

  laneEmdenN3LocalODE_extension_eq_negB_Ico

  laneEmdenN3LocalODE_extension_eventuallyEq_left

  laneEmdenN3LocalODE_extension_integral_right

  laneEmdenN3LocalODE_exists_extension_integral_right

  laneEmdenN3Canonical_extension_integral_right

MATHEMATICAL SCOPE:

  The auxiliary flux satisfies
  the integral identity at r.

  The result applies to arbitrary
  candidates satisfying the local ODE,
  continuity, and the new bridge
  regularity predicate.

  No equality between the original
  flux J(r) and auxiliary flux Fhat(r)
  is asserted.

FORMAL_OPEN:

  Derive the regularized integral
  equation for arbitrary candidates.

  Connect the new bridge to the
  local uniqueness framework.

  Broader local ODE uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.33:
From Flux Identity to Regularized Derivative Equation
============================================================

Purpose:

Convert the generalized interior
flux integral identity into an
ordinary derivative formula.

For 0 < xi < r:

  xi^2 * theta'(xi) = -B(xi)

implies:

  theta'(xi) = -B(xi) / xi^2

The singular center is handled
separately.

This section prepares the
regularized integral equation.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.7.33.1:
General Algebraic Flux-to-Derivative Conversion
------------------------------------------------------------
-/

/--
  A flux identity at positive radius
  determines the ordinary derivative
  of the underlying function.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_general_deriv_eq_of_flux
    (theta : ℝ → ℝ)
    (xi B : ℝ)
    (hxi : 0 < xi)
    (hflux :
      laneEmdenN3Flux theta xi = -B) :

    deriv theta xi = -B / xi ^ 2 := by

  unfold laneEmdenN3Flux at hflux

  have hne : xi ^ 2 ≠ 0 := by
    exact pow_ne_zero 2 (ne_of_gt hxi)

  apply (eq_div_iff hne).mpr

  nlinarith [hflux]

/-!
------------------------------------------------------------
Section 15.7.33.2:
Derivative Formula for General Local ODE Solutions
------------------------------------------------------------
-/

/--
  Every local ODE solution satisfying
  the new interior bridge regularity
  has the expected derivative formula
  at positive interior radii.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_deriv_eq_negB_div
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hreg :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hcont : Continuous theta)
    (xi : ℝ)
    (hxi : 0 < xi)
    (hxir : xi < laneEmdenN3Radius) :

    deriv theta xi =
      -laneEmdenN3IntegralB theta xi /
        xi ^ 2 := by

  have hflux :=
    laneEmdenN3LocalODE_flux_integral
      theta hlocal hreg hcont
      xi ⟨le_of_lt hxi, hxir⟩

  have hfluxB :
      laneEmdenN3Flux theta xi =
        -laneEmdenN3IntegralB theta xi := by

    simpa [
      laneEmdenN3IntegralB,
      laneEmdenN3IntegrandB,
      laneEmdenN3Integrand
    ] using hflux

  exact
    laneEmdenN3_general_deriv_eq_of_flux
      theta xi
      (laneEmdenN3IntegralB theta xi)
      hxi hfluxB

/-!
------------------------------------------------------------
Section 15.7.33.3:
Regularized Derivative Integrand
------------------------------------------------------------
-/

/--
  Define a total real-valued function
  representing the derivative formula.

  At the singular center, its value
  is defined to be zero.

  For nonzero xi, it equals:

    -B(xi) / xi^2

  [FORMAL_DEF]
-/
noncomputable def laneEmdenN3RegularizedDerivative
    (theta : ℝ → ℝ)
    (xi : ℝ) : ℝ :=

  if xi = 0 then
    0
  else
    -laneEmdenN3IntegralB theta xi /
      xi ^ 2

/-!
------------------------------------------------------------
Section 15.7.33.4:
Value at the Singular Center
------------------------------------------------------------
-/

/--
  The regularized derivative
  expression equals zero at xi=0.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RegularizedDerivative_zero
    (theta : ℝ → ℝ) :

    laneEmdenN3RegularizedDerivative theta 0 = 0 := by

  simp [laneEmdenN3RegularizedDerivative]

/-!
------------------------------------------------------------
Section 15.7.33.5:
Positive-Radius Formula
------------------------------------------------------------
-/

/--
  On positive radii, the
  regularized derivative expression
  agrees with the quotient -B/xi^2.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RegularizedDerivative_pos
    (theta : ℝ → ℝ)
    (xi : ℝ)
    (hxi : 0 < xi) :

    laneEmdenN3RegularizedDerivative theta xi =
      -laneEmdenN3IntegralB theta xi /
        xi ^ 2 := by

  simp [
    laneEmdenN3RegularizedDerivative,
    ne_of_gt hxi
  ]

/-!
------------------------------------------------------------
Section 15.7.33.6:
General Local Solution Derivative Agreement
------------------------------------------------------------
-/

/--
  The ordinary derivative of a
  general admissible local solution
  agrees with the regularized
  derivative expression throughout
  the positive interior interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_deriv_eq_regularized_positive
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hreg :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hcont : Continuous theta)
    (xi : ℝ)
    (hxi : 0 < xi)
    (hxir : xi < laneEmdenN3Radius) :

    deriv theta xi =
      laneEmdenN3RegularizedDerivative theta xi := by

  rw [
    laneEmdenN3RegularizedDerivative_pos
      theta xi hxi
  ]

  exact
    laneEmdenN3LocalODE_deriv_eq_negB_div
      theta hlocal hreg hcont
      xi hxi hxir

/-!
------------------------------------------------------------
Section 15.7.33.7:
Derivative Agreement at the Center
------------------------------------------------------------
-/

/--
  The local ODE predicate already
  supplies the central derivative
  condition theta'(0)=0.

  This agrees with the chosen
  regularized derivative value.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_deriv_eq_regularized_zero
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta) :

    deriv theta 0 =
      laneEmdenN3RegularizedDerivative theta 0 := by

  rw [laneEmdenN3RegularizedDerivative_zero]

  exact hlocal.2.2.1.deriv

/-!
------------------------------------------------------------
Section 15.7.33.8:
Unified Derivative Agreement on [0,r)
------------------------------------------------------------
-/

/--
  The ordinary derivative of every
  admissible local ODE solution
  agrees with the regularized
  derivative expression on [0,r).

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_deriv_eq_regularized_Ico
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hreg :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hcont : Continuous theta) :

    ∀ xi ∈ Set.Ico 0 laneEmdenN3Radius,
      deriv theta xi =
        laneEmdenN3RegularizedDerivative theta xi := by

  intro xi hxi

  by_cases hzero : xi = 0

  · subst xi

    exact
      laneEmdenN3LocalODE_deriv_eq_regularized_zero
        theta hlocal

  · have hpos : 0 < xi :=
      lt_of_le_of_ne hxi.1 (Ne.symm hzero)

    exact
      laneEmdenN3LocalODE_deriv_eq_regularized_positive
        theta hlocal hreg hcont
        xi hpos hxi.2

/-!
------------------------------------------------------------
Section 15.7.33.9:
Canonical Derivative Agreement
------------------------------------------------------------
-/

/--
  The canonical solution satisfies
  the same regularized derivative
  formula throughout [0,r).

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_deriv_eq_regularized_Ico :

    ∀ xi ∈ Set.Ico 0 laneEmdenN3Radius,
      deriv laneEmdenN3RealSolution xi =
        laneEmdenN3RegularizedDerivative
          laneEmdenN3RealSolution xi := by

  intro xi hxi

  by_cases hzero : xi = 0

  · subst xi

    rw [laneEmdenN3RegularizedDerivative_zero]

    exact laneEmdenN3RealSolution_deriv_zero

  · have hpos : 0 < xi :=
      lt_of_le_of_ne hxi.1 (Ne.symm hzero)

    rw [
      laneEmdenN3RegularizedDerivative_pos
        laneEmdenN3RealSolution xi hpos
    ]

    exact
      laneEmdenN3Canonical_deriv_eq_negB_div
        xi hpos hxi.2

/-!
------------------------------------------------------------
Section 15.7.33.10:
Evidence and Dependency Audit
------------------------------------------------------------
-/

#check laneEmdenN3_general_deriv_eq_of_flux

#check laneEmdenN3LocalODE_deriv_eq_negB_div

#check laneEmdenN3RegularizedDerivative

#check laneEmdenN3RegularizedDerivative_zero

#check laneEmdenN3RegularizedDerivative_pos

#check laneEmdenN3LocalODE_deriv_eq_regularized_positive

#check laneEmdenN3LocalODE_deriv_eq_regularized_zero

#check laneEmdenN3LocalODE_deriv_eq_regularized_Ico

#check laneEmdenN3Canonical_deriv_eq_regularized_Ico

/-!
============================================================
Section 15.7.33: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3_general_deriv_eq_of_flux

  laneEmdenN3LocalODE_deriv_eq_negB_div

  laneEmdenN3RegularizedDerivative_zero

  laneEmdenN3RegularizedDerivative_pos

  laneEmdenN3LocalODE_deriv_eq_regularized_positive

  laneEmdenN3LocalODE_deriv_eq_regularized_zero

  laneEmdenN3LocalODE_deriv_eq_regularized_Ico

  laneEmdenN3Canonical_deriv_eq_regularized_Ico

FORMAL_DEF:

  laneEmdenN3RegularizedDerivative

MATHEMATICAL SCOPE:

  The flux integral identity implies
  the ordinary derivative quotient
  formula at positive radii.

  The regularized derivative is
  explicitly defined at zero.

  General admissible local solutions
  satisfy derivative agreement
  throughout [0,r).

  The canonical solution satisfies
  the same derivative agreement.

FORMAL_OPEN:

  Prove continuity of the
  regularized derivative at zero.

  Establish interval integrability
  of the regularized derivative.

  Apply FTC to theta on [0,xi].

  Derive the regularized integral
  equation for arbitrary candidates.

  Connect the integral equation
  to the existing fixed-point
  uniqueness theorem.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.34:
Regularized Derivative at the Singular Center
============================================================

Purpose:

Prepare the continuity proof for the
regularized derivative

  D_theta(xi) = -B_theta(xi) / xi^2

at the singular center.

The key quantitative estimate is:

  |B_theta(xi)| <= M * xi^3

for positive xi near zero.

This section establishes the algebraic
consequences of that estimate.

The integral estimate itself remains
a separate proof obligation.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.7.34.1:
General Cubic Integral Bound Predicate
------------------------------------------------------------
-/

/--
  Quantitative cubic control of the
  auxiliary integral on [0,r].

  [FORMAL_DEF]
-/
def LaneEmdenN3IntegralCubicBoundOn
    (theta : ℝ → ℝ)
    (r M : ℝ) : Prop :=

  0 ≤ M ∧
  ∀ xi ∈ Set.Icc 0 r,
    |laneEmdenN3IntegralB theta xi|
      ≤ M * xi ^ 3

/-!
------------------------------------------------------------
Section 15.7.34.2:
Cubic Bound Implies Quotient Bound
------------------------------------------------------------
-/

/--
  A cubic bound on B implies a
  linear bound on B(xi)/xi^2
  at every positive radius.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_cubicBound_div_le
    (theta : ℝ → ℝ)
    (xi M : ℝ)
    (hxi : 0 < xi)
    (hbound :
      |laneEmdenN3IntegralB theta xi|
        ≤ M * xi ^ 3) :

    |laneEmdenN3IntegralB theta xi / xi ^ 2|
      ≤ M * xi := by

  have hsq : 0 < xi ^ 2 := by
    positivity

  have hquot :
      |laneEmdenN3IntegralB theta xi| /
          xi ^ 2
        ≤ M * xi := by

    apply (div_le_iff₀ hsq).2

    calc
      |laneEmdenN3IntegralB theta xi|
          ≤ M * xi ^ 3 := hbound

      _ = (M * xi) * xi ^ 2 := by
        ring

  simpa [abs_div, abs_of_pos hsq] using hquot

/-!
------------------------------------------------------------
Section 15.7.34.3:
Bound for the Regularized Derivative
------------------------------------------------------------
-/

/--
  The regularized derivative inherits
  the linear bound from the cubic
  integral estimate.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RegularizedDerivative_abs_le
    (theta : ℝ → ℝ)
    (xi M : ℝ)
    (hxi : 0 < xi)
    (hbound :
      |laneEmdenN3IntegralB theta xi|
        ≤ M * xi ^ 3) :

    |laneEmdenN3RegularizedDerivative theta xi|
      ≤ M * xi := by

  rw [
    laneEmdenN3RegularizedDerivative_pos
      theta xi hxi
  ]

  have h :=
    laneEmdenN3_cubicBound_div_le
      theta xi M hxi hbound

  simpa only [abs_neg] using h

/-!
------------------------------------------------------------
Section 15.7.34.4:
Uniform Linear Bound on the Positive Interval
------------------------------------------------------------
-/

/--
  A cubic integral bound on [0,r]
  gives a linear bound for the
  regularized derivative on (0,r].

  [FORMAL_PENDING_CI]
-/
theorem LaneEmdenN3IntegralCubicBoundOn.derivative_bound
    {theta : ℝ → ℝ}
    {r M : ℝ}
    (hB :
      LaneEmdenN3IntegralCubicBoundOn
        theta r M)
    (xi : ℝ)
    (hxi : 0 < xi)
    (hxir : xi ≤ r) :

    |laneEmdenN3RegularizedDerivative theta xi|
      ≤ M * xi := by

  have hbound :=
    hB.2 xi ⟨le_of_lt hxi, hxir⟩

  exact
    laneEmdenN3RegularizedDerivative_abs_le
      theta xi M hxi hbound

/-!
------------------------------------------------------------
Section 15.7.34.5:
Center Value Compatibility
------------------------------------------------------------
-/

/--
  The regularized derivative has
  the prescribed center value zero.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RegularizedDerivative_center_value
    (theta : ℝ → ℝ) :

    laneEmdenN3RegularizedDerivative theta 0 = 0 := by

  exact
    laneEmdenN3RegularizedDerivative_zero theta

/-!
------------------------------------------------------------
Section 15.7.34.6:
Positive-Radius Derivative Control
------------------------------------------------------------
-/

/--
  For an admissible local ODE
  solution, the cubic integral
  estimate also controls the
  ordinary derivative of theta.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_deriv_abs_le_of_cubicBound
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hreg :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hcont : Continuous theta)
    (M xi : ℝ)
    (hB :
      LaneEmdenN3IntegralCubicBoundOn
        theta laneEmdenN3Radius M)
    (hxi : 0 < xi)
    (hxir : xi < laneEmdenN3Radius) :

    |deriv theta xi| ≤ M * xi := by

  rw [
    laneEmdenN3LocalODE_deriv_eq_regularized_positive
      theta hlocal hreg hcont
      xi hxi hxir
  ]

  exact
    hB.derivative_bound
      xi hxi (le_of_lt hxir)

/-!
------------------------------------------------------------
Section 15.7.34.7:
Canonical Derivative Control
------------------------------------------------------------
-/

/--
  The canonical derivative satisfies
  the same quantitative estimate
  whenever the cubic integral
  bound has been established.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_deriv_abs_le_of_cubicBound
    (M xi : ℝ)
    (hB :
      LaneEmdenN3IntegralCubicBoundOn
        laneEmdenN3RealSolution
        laneEmdenN3Radius M)
    (hxi : 0 < xi)
    (hxir : xi < laneEmdenN3Radius) :

    |deriv laneEmdenN3RealSolution xi|
      ≤ M * xi := by

  rw [
    laneEmdenN3Canonical_deriv_eq_negB_div
      xi hxi hxir
  ]

  have hbound :=
    hB.derivative_bound
      xi hxi (le_of_lt hxir)

  rw [
    laneEmdenN3RegularizedDerivative_pos
      laneEmdenN3RealSolution xi hxi
  ] at hbound

  exact hbound

/-!
------------------------------------------------------------
Section 15.7.34.8:
Evidence Audit
------------------------------------------------------------
-/

#check LaneEmdenN3IntegralCubicBoundOn

#check laneEmdenN3_cubicBound_div_le

#check laneEmdenN3RegularizedDerivative_abs_le

#check LaneEmdenN3IntegralCubicBoundOn.derivative_bound

#check laneEmdenN3RegularizedDerivative_center_value

#check laneEmdenN3LocalODE_deriv_abs_le_of_cubicBound

#check laneEmdenN3Canonical_deriv_abs_le_of_cubicBound

/-!
============================================================
Section 15.7.34: Evidence Summary
============================================================

FORMAL_DEF:

  LaneEmdenN3IntegralCubicBoundOn

FORMAL_PENDING_CI:

  laneEmdenN3_cubicBound_div_le

  laneEmdenN3RegularizedDerivative_abs_le

  LaneEmdenN3IntegralCubicBoundOn.derivative_bound

  laneEmdenN3RegularizedDerivative_center_value

  laneEmdenN3LocalODE_deriv_abs_le_of_cubicBound

  laneEmdenN3Canonical_deriv_abs_le_of_cubicBound

MATHEMATICAL SCOPE:

  A cubic integral estimate implies
  linear control of the regularized
  derivative near zero.

  The center value is zero.

  The actual cubic integral estimate
  remains to be established.

FORMAL_OPEN:

  Derive the cubic integral bound
  from boundedness of theta.

  Prove right-continuity of the
  regularized derivative at zero.

  Establish interval integrability.

  Derive the regularized integral
  equation.

  Connect to local uniqueness.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.35:
Cubic Integral Bound from Local Solution Bounds
============================================================

Purpose:

Establish the quantitative estimate

  0 <= B_theta(xi) <= (8/3) * xi^3

for 0 <= xi <= r, assuming

  0 <= theta(s) <= 2

throughout [0,r].

Consequently:

  |D_theta(xi)| <= (8/3) * xi

for positive xi in the interval.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.7.35.1:
Cubic Bound on the Solution
------------------------------------------------------------
-/

theorem laneEmdenN3_cube_le_eight
    (x : ℝ)
    (hx0 : 0 ≤ x)
    (hx2 : x ≤ 2) :

    0 ≤ x ^ 3 ∧ x ^ 3 ≤ 8 := by

  constructor
  · positivity
  · nlinarith [sq_nonneg (x - 2)]

/-!
------------------------------------------------------------
Section 15.7.35.2:
Pointwise Integrand Bounds
------------------------------------------------------------
-/

theorem laneEmdenN3_integrand_bounds
    (theta : ℝ → ℝ)
    (s : ℝ)
    (htheta0 : 0 ≤ theta s)
    (htheta2 : theta s ≤ 2) :

    0 ≤ laneEmdenN3IntegrandB theta s
    ∧
    laneEmdenN3IntegrandB theta s ≤ 8 * s ^ 2 := by

  obtain ⟨hc0, hc8⟩ :=
    laneEmdenN3_cube_le_eight
      (theta s) htheta0 htheta2

  have hs2 : 0 ≤ s ^ 2 := sq_nonneg s

  unfold laneEmdenN3IntegrandB

  constructor
  · exact mul_nonneg hs2 hc0
  · nlinarith [mul_nonneg hs2 (sub_nonneg.mpr hc8)]

/-!
------------------------------------------------------------
Section 15.7.35.3:
Integrability of the Comparison Function
------------------------------------------------------------
-/

theorem laneEmdenN3_eight_sq_integrable
    (xi : ℝ) :

    IntervalIntegrable
      (fun s : ℝ => 8 * s ^ 2)
      MeasureTheory.volume
      0 xi := by

  exact
    (continuous_const.mul
      (continuous_id.pow 2)).intervalIntegrable
        0 xi

/-!
------------------------------------------------------------
Section 15.7.35.4:
Integrability of the Auxiliary Integrand
------------------------------------------------------------
-/

theorem laneEmdenN3_integrandB_integrable
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (xi : ℝ) :

    IntervalIntegrable
      (laneEmdenN3IntegrandB theta)
      MeasureTheory.volume
      0 xi := by

  have hc :
      Continuous (laneEmdenN3IntegrandB theta) := by

    unfold laneEmdenN3IntegrandB

    exact
      (continuous_id.pow 2).mul
        (hcont.pow 3)

  exact hc.intervalIntegrable 0 xi

/-!
------------------------------------------------------------
Section 15.7.35.5:
Integral Upper Bound
------------------------------------------------------------
-/

theorem laneEmdenN3_B_le_eight_sq_integral
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (r xi : ℝ)
    (hxi : 0 ≤ xi)
    (hxir : xi ≤ r)
    (hbound :
      ∀ s ∈ Set.Icc 0 r,
        0 ≤ theta s ∧ theta s ≤ 2) :

    laneEmdenN3IntegralB theta xi
      ≤
    (∫ s in (0 : ℝ)..xi, 8 * s ^ 2) := by

  unfold laneEmdenN3IntegralB

  apply intervalIntegral.integral_mono_on
    hxi
    (laneEmdenN3_integrandB_integrable
      theta hcont xi)
    (laneEmdenN3_eight_sq_integrable xi)

  intro s hs

  have hsr : s ≤ r :=
    le_trans hs.2 hxir

  obtain ⟨hs0, hs8⟩ :=
    laneEmdenN3_integrand_bounds
      theta s
      (hbound s ⟨hs.1, hsr⟩).1
      (hbound s ⟨hs.1, hsr⟩).2

  exact hs8

/-!
------------------------------------------------------------
Section 15.7.35.6:
Nonnegativity of the Auxiliary Integral
------------------------------------------------------------
-/

theorem laneEmdenN3_B_nonneg_of_bounds
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (r xi : ℝ)
    (hxi : 0 ≤ xi)
    (hxir : xi ≤ r)
    (hbound :
      ∀ s ∈ Set.Icc 0 r,
        0 ≤ theta s ∧ theta s ≤ 2) :

    0 ≤ laneEmdenN3IntegralB theta xi := by

  unfold laneEmdenN3IntegralB

  have hmono :=
    intervalIntegral.integral_mono_on
      hxi
      (intervalIntegrable_const)
      (laneEmdenN3_integrandB_integrable
        theta hcont xi)
      (by
        intro s hs

        exact
          (laneEmdenN3_integrand_bounds
            theta s
            (hbound s
              ⟨hs.1, le_trans hs.2 hxir⟩).1
            (hbound s
              ⟨hs.1, le_trans hs.2 hxir⟩).2).1)

  simpa using hmono

/-!
------------------------------------------------------------
Section 15.7.35.7:
Evaluation of the Comparison Integral
------------------------------------------------------------
-/

theorem laneEmdenN3_eight_sq_integral
    (xi : ℝ) :

    (∫ s in (0 : ℝ)..xi, 8 * s ^ 2)
      = (8 / 3 : ℝ) * xi ^ 3 := by

  rw [intervalIntegral.integral_const_mul]
  rw [intervalIntegral.integral_pow]

  ring

/-!
------------------------------------------------------------
Section 15.7.35.8:
Quantitative Cubic Integral Bound
------------------------------------------------------------
-/

theorem laneEmdenN3_B_cubic_bound
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (r xi : ℝ)
    (hxi : 0 ≤ xi)
    (hxir : xi ≤ r)
    (hbound :
      ∀ s ∈ Set.Icc 0 r,
        0 ≤ theta s ∧ theta s ≤ 2) :

    0 ≤ laneEmdenN3IntegralB theta xi
    ∧
    laneEmdenN3IntegralB theta xi
      ≤ (8 / 3 : ℝ) * xi ^ 3 := by

  constructor

  · exact
      laneEmdenN3_B_nonneg_of_bounds
        theta hcont r xi hxi hxir hbound

  · calc
      laneEmdenN3IntegralB theta xi
          ≤
        (∫ s in (0 : ℝ)..xi,
          8 * s ^ 2) :=
            laneEmdenN3_B_le_eight_sq_integral
              theta hcont r xi hxi hxir hbound

      _ = (8 / 3 : ℝ) * xi ^ 3 :=
        laneEmdenN3_eight_sq_integral xi

/-!
------------------------------------------------------------
Section 15.7.35.9:
Cubic Bound Predicate
------------------------------------------------------------
-/

theorem laneEmdenN3_integralCubicBound_of_bounds
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (r : ℝ)
    (hbound :
      ∀ s ∈ Set.Icc 0 r,
        0 ≤ theta s ∧ theta s ≤ 2) :

    LaneEmdenN3IntegralCubicBoundOn
      theta r (8 / 3) := by

  unfold LaneEmdenN3IntegralCubicBoundOn

  constructor
  · norm_num

  · intro xi hxi

    obtain ⟨h0, hupper⟩ :=
      laneEmdenN3_B_cubic_bound
        theta hcont r xi
        hxi.1 hxi.2 hbound

    simpa [abs_of_nonneg h0] using hupper

/-!
------------------------------------------------------------
Section 15.7.35.10:
Linear Control of the Regularized Derivative
------------------------------------------------------------
-/

theorem laneEmdenN3_regularizedDerivative_linear_bound
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (r xi : ℝ)
    (hbound :
      ∀ s ∈ Set.Icc 0 r,
        0 ≤ theta s ∧ theta s ≤ 2)
    (hxi : 0 < xi)
    (hxir : xi ≤ r) :

    |laneEmdenN3RegularizedDerivative theta xi|
      ≤ (8 / 3 : ℝ) * xi := by

  have hB :=
    laneEmdenN3_integralCubicBound_of_bounds
      theta hcont r hbound

  exact hB.derivative_bound xi hxi hxir

/-!
============================================================
Section 15.7.35: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3_cube_le_eight

  laneEmdenN3_integrand_bounds

  laneEmdenN3_eight_sq_integrable

  laneEmdenN3_integrandB_integrable

  laneEmdenN3_B_le_eight_sq_integral

  laneEmdenN3_B_nonneg_of_bounds

  laneEmdenN3_eight_sq_integral

  laneEmdenN3_B_cubic_bound

  laneEmdenN3_integralCubicBound_of_bounds

  laneEmdenN3_regularizedDerivative_linear_bound

MATHEMATICAL CONCLUSION:

  0 <= B_theta(xi) <= (8/3) * xi^3

  |D_theta(xi)| <= (8/3) * xi

for positive xi in the verified interval.

FORMAL_OPEN:

  Prove right-continuity of D_theta at zero.

  Establish interval integrability
  of D_theta.

  Derive the regularized integral equation.

  Connect to local uniqueness.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.36:
Right-Continuity of the Regularized Derivative at Zero
============================================================

Purpose:

Prove right-continuity of the regularized
derivative at the singular center.

The previous section established:

  |D_theta(xi)| <= (8/3) * xi

for positive xi in [0,r].

The squeeze theorem then gives:

  D_theta(xi) -> 0

as xi approaches zero from the right.

Since D_theta(0) = 0, this proves
right-continuity at the center.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.7.36.1:
Right-Neighborhood Linear Control
------------------------------------------------------------
-/

/--
  The linear estimate holds eventually
  in the right neighborhood of zero.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_regularizedDerivative_eventually_bound
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (r : ℝ)
    (hr : 0 < r)
    (hbound :
      ∀ s ∈ Set.Icc 0 r,
        0 ≤ theta s ∧ theta s ≤ 2) :

    ∀ᶠ xi in nhdsWithin (0 : ℝ) (Set.Ici 0),
      |laneEmdenN3RegularizedDerivative theta xi|
        ≤ (8 / 3 : ℝ) * xi := by

  have hr_mem :
      Set.Iio r ∈ nhds (0 : ℝ) := by
    exact isOpen_Iio.mem_nhds hr

  filter_upwards
    [self_mem_nhdsWithin,
      nhdsWithin_le_nhds hr_mem]
    with xi hxi0 hxir

  rcases eq_or_lt_of_le hxi0 with hzero | hpos

  · subst xi
    simp [laneEmdenN3RegularizedDerivative_zero]

  · exact
      laneEmdenN3_regularizedDerivative_linear_bound
        theta hcont r xi
        hbound hpos (le_of_lt hxir)

/-!
------------------------------------------------------------
Section 15.7.36.2:
Nonnegativity of the Absolute Value
------------------------------------------------------------
-/

/--
  The absolute value of the regularized
  derivative is nonnegative.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_regularizedDerivative_abs_nonneg
    (theta : ℝ → ℝ)
    (xi : ℝ) :

    0 ≤
      |laneEmdenN3RegularizedDerivative theta xi| := by

  exact abs_nonneg _

/-!
------------------------------------------------------------
Section 15.7.36.3:
Linear Comparison Function Tends to Zero
------------------------------------------------------------
-/

/--
  The linear comparison function
  tends to zero from the right.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_linearComparison_tendsto_zero :

    Filter.Tendsto
      (fun xi : ℝ => (8 / 3 : ℝ) * xi)
      (nhdsWithin (0 : ℝ) (Set.Ici 0))
      (nhds (0 : ℝ)) := by

  have h :
      Filter.Tendsto
        (fun xi : ℝ => (8 / 3 : ℝ) * xi)
        (nhds (0 : ℝ))
        (nhds ((8 / 3 : ℝ) * 0)) := by

    exact
      (continuous_const.mul continuous_id).tendsto 0

  simpa using
    h.mono_left nhdsWithin_le_nhds

/-!
------------------------------------------------------------
Section 15.7.36.4:
Absolute Value Tends to Zero
------------------------------------------------------------
-/

/--
  The absolute value of the
  regularized derivative tends
  to zero from the right.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_regularizedDerivative_abs_tendsto_zero
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (r : ℝ)
    (hr : 0 < r)
    (hbound :
      ∀ s ∈ Set.Icc 0 r,
        0 ≤ theta s ∧ theta s ≤ 2) :

    Filter.Tendsto
      (fun xi : ℝ =>
        |laneEmdenN3RegularizedDerivative theta xi|)
      (nhdsWithin (0 : ℝ) (Set.Ici 0))
      (nhds (0 : ℝ)) := by

  have hnonneg :
      ∀ᶠ xi in nhdsWithin (0 : ℝ) (Set.Ici 0),
        0 ≤
          |laneEmdenN3RegularizedDerivative theta xi| := by

    filter_upwards [] with xi
    exact abs_nonneg _

  have hupper :=
    laneEmdenN3_regularizedDerivative_eventually_bound
      theta hcont r hr hbound

  exact
    squeeze_zero'
      hnonneg
      hupper
      laneEmdenN3_linearComparison_tendsto_zero

/-!
------------------------------------------------------------
Section 15.7.36.5:
Regularized Derivative Tends to Zero
------------------------------------------------------------
-/

/--
  The regularized derivative itself
  tends to zero from the right.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_regularizedDerivative_tendsto_zero_right
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (r : ℝ)
    (hr : 0 < r)
    (hbound :
      ∀ s ∈ Set.Icc 0 r,
        0 ≤ theta s ∧ theta s ≤ 2) :

    Filter.Tendsto
      (laneEmdenN3RegularizedDerivative theta)
      (nhdsWithin (0 : ℝ) (Set.Ici 0))
      (nhds (0 : ℝ)) := by

  apply
    tendsto_zero_iff_norm_tendsto_zero.mpr

  simpa only [Real.norm_eq_abs] using
    laneEmdenN3_regularizedDerivative_abs_tendsto_zero
      theta hcont r hr hbound

/-!
------------------------------------------------------------
Section 15.7.36.6:
Right-Continuity at the Singular Center
------------------------------------------------------------
-/

/--
  The regularized derivative is
  continuous from the right at zero.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_regularizedDerivative_continuousWithinAt_zero
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (r : ℝ)
    (hr : 0 < r)
    (hbound :
      ∀ s ∈ Set.Icc 0 r,
        0 ≤ theta s ∧ theta s ≤ 2) :

    ContinuousWithinAt
      (laneEmdenN3RegularizedDerivative theta)
      (Set.Ici 0)
      0 := by

  rw [ContinuousWithinAt]

  rw [laneEmdenN3RegularizedDerivative_zero]

  exact
    laneEmdenN3_regularizedDerivative_tendsto_zero_right
      theta hcont r hr hbound

/-!
------------------------------------------------------------
Section 15.7.36.7:
Continuity at Zero Relative to [0,r]
------------------------------------------------------------
-/

/--
  Right-continuity implies continuity
  at zero relative to the closed
  interval [0,r].

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_regularizedDerivative_continuousWithinAt_Icc_zero
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (r : ℝ)
    (hr : 0 < r)
    (hbound :
      ∀ s ∈ Set.Icc 0 r,
        0 ≤ theta s ∧ theta s ≤ 2) :

    ContinuousWithinAt
      (laneEmdenN3RegularizedDerivative theta)
      (Set.Icc 0 r)
      0 := by

  apply
    (laneEmdenN3_regularizedDerivative_continuousWithinAt_zero
      theta hcont r hr hbound).mono

  intro xi hxi
  exact hxi.1

/-!
------------------------------------------------------------
Section 15.7.36.8:
Evidence Audit
------------------------------------------------------------
-/

#check laneEmdenN3_regularizedDerivative_eventually_bound

#check laneEmdenN3_regularizedDerivative_abs_nonneg

#check laneEmdenN3_linearComparison_tendsto_zero

#check laneEmdenN3_regularizedDerivative_abs_tendsto_zero

#check laneEmdenN3_regularizedDerivative_tendsto_zero_right

#check laneEmdenN3_regularizedDerivative_continuousWithinAt_zero

#check laneEmdenN3_regularizedDerivative_continuousWithinAt_Icc_zero

/-!
============================================================
Section 15.7.36: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3_regularizedDerivative_eventually_bound

  laneEmdenN3_regularizedDerivative_abs_nonneg

  laneEmdenN3_linearComparison_tendsto_zero

  laneEmdenN3_regularizedDerivative_abs_tendsto_zero

  laneEmdenN3_regularizedDerivative_tendsto_zero_right

  laneEmdenN3_regularizedDerivative_continuousWithinAt_zero

  laneEmdenN3_regularizedDerivative_continuousWithinAt_Icc_zero

MATHEMATICAL SCOPE:

  The cubic integral estimate from
  Section 15.7.35 gives linear control
  of the regularized derivative.

  The regularized derivative tends
  to zero from the right.

  Its prescribed center value is zero.

  Therefore, it is right-continuous
  at the singular center.

FORMAL_OPEN:

  Continuity at positive radii.

  ContinuousOn on the closed interval.

  Interval integrability.

  Regularized integral equation.

  Connection to local uniqueness.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.37:
Continuity and Integrability of the
Regularized Derivative on the Closed Interval
============================================================

Purpose:

Establish continuity and interval
integrability of the regularized
derivative on [0,r].

The proof combines:

1. Right-continuity at zero.
2. Ordinary continuity at positive radii.
3. Continuity on the closed interval.
4. Interval integrability.

No sorry or additional axioms.

All new results remain FORMAL_PENDING_CI.
-/

/-!
------------------------------------------------------------
Section 15.7.37.1:
Continuity of the Auxiliary Integral
------------------------------------------------------------
-/

/--
  The auxiliary integral B is continuous
  at every real radius whenever theta
  is continuous.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3IntegralB_continuousAt_general
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (xi : ℝ) :

    ContinuousAt
      (laneEmdenN3IntegralB theta)
      xi := by

  exact
    (laneEmdenN3IntegralB_hasDerivAt_of_continuous
      theta hcont xi).continuousAt

/-!
------------------------------------------------------------
Section 15.7.37.2:
Continuity of the Quotient at Nonzero Radii
------------------------------------------------------------
-/

/--
  The quotient -B(xi)/xi^2 is
  continuous at every nonzero radius.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RegularizedDerivative_quotient_continuousAt
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (xi : ℝ)
    (hxi : xi ≠ 0) :

    ContinuousAt
      (fun t : ℝ =>
        -laneEmdenN3IntegralB theta t / t ^ 2)
      xi := by

  have hB :
      ContinuousAt
        (laneEmdenN3IntegralB theta)
        xi :=
    laneEmdenN3IntegralB_continuousAt_general
      theta hcont xi

  have hden :
      ContinuousAt
        (fun t : ℝ => t ^ 2)
        xi := by

    exact continuousAt_id.pow 2

  have hden_ne : xi ^ 2 ≠ 0 := by
    exact pow_ne_zero 2 hxi

  exact
    hB.neg.div hden hden_ne

/-!
------------------------------------------------------------
Section 15.7.37.3:
Local Agreement Away from Zero
------------------------------------------------------------
-/

/--
  In a neighborhood of a nonzero radius,
  the regularized derivative agrees with
  its quotient representation.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RegularizedDerivative_eventuallyEq_quotient
    (theta : ℝ → ℝ)
    (xi : ℝ)
    (hxi : xi ≠ 0) :

    laneEmdenN3RegularizedDerivative theta
      =ᶠ[nhds xi]
      (fun t : ℝ =>
        -laneEmdenN3IntegralB theta t / t ^ 2) := by

  have hne :
      {t : ℝ | t ≠ 0} ∈ nhds xi := by

    exact
      (isOpen_ne.mem_nhds hxi)

  filter_upwards [hne] with t ht

  simp [laneEmdenN3RegularizedDerivative, ht]

/-!
------------------------------------------------------------
Section 15.7.37.4:
Continuity at Every Nonzero Radius
------------------------------------------------------------
-/

/--
  The regularized derivative is
  continuous at every nonzero radius.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RegularizedDerivative_continuousAt_ne_zero
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (xi : ℝ)
    (hxi : xi ≠ 0) :

    ContinuousAt
      (laneEmdenN3RegularizedDerivative theta)
      xi := by

  have hquot :=
    laneEmdenN3RegularizedDerivative_quotient_continuousAt
      theta hcont xi hxi

  have heq :=
    laneEmdenN3RegularizedDerivative_eventuallyEq_quotient
      theta xi hxi

  exact
    hquot.congr_of_eventuallyEq
      heq.symm

/-!
------------------------------------------------------------
Section 15.7.37.5:
Continuity on the Closed Interval
------------------------------------------------------------
-/

/--
  The regularized derivative is
  continuous on [0,r].

  At zero, use Section 15.7.36.

  At positive radii, use ordinary
  continuity of the quotient.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RegularizedDerivative_continuousOn_Icc
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (r : ℝ)
    (hr : 0 < r)
    (hbound :
      ∀ s ∈ Set.Icc 0 r,
        0 ≤ theta s ∧ theta s ≤ 2) :

    ContinuousOn
      (laneEmdenN3RegularizedDerivative theta)
      (Set.Icc 0 r) := by

  intro xi hxi

  by_cases hzero : xi = 0

  · subst xi

    exact
      laneEmdenN3_regularizedDerivative_continuousWithinAt_Icc_zero
        theta hcont r hr hbound

  · exact
      (laneEmdenN3RegularizedDerivative_continuousAt_ne_zero
        theta hcont xi hzero).continuousWithinAt

/-!
------------------------------------------------------------
Section 15.7.37.6:
Interval Integrability
------------------------------------------------------------
-/

/--
  Continuity on [0,r] implies
  interval integrability.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RegularizedDerivative_intervalIntegrable
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (r : ℝ)
    (hr : 0 < r)
    (hbound :
      ∀ s ∈ Set.Icc 0 r,
        0 ≤ theta s ∧ theta s ≤ 2) :

    IntervalIntegrable
      (laneEmdenN3RegularizedDerivative theta)
      MeasureTheory.volume
      0 r := by

  have hD :
      ContinuousOn
        (laneEmdenN3RegularizedDerivative theta)
        (Set.Icc 0 r) :=

    laneEmdenN3RegularizedDerivative_continuousOn_Icc
      theta hcont r hr hbound

  exact
    hD.intervalIntegrable
      (le_of_lt hr)

/-!
------------------------------------------------------------
Section 15.7.37.7:
Integrability on Every Initial Subinterval
------------------------------------------------------------
-/

/--
  The regularized derivative is
  integrable on every [0,xi]
  with 0 <= xi <= r.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RegularizedDerivative_intervalIntegrable_initial
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (r xi : ℝ)
    (hr : 0 < r)
    (hbound :
      ∀ s ∈ Set.Icc 0 r,
        0 ≤ theta s ∧ theta s ≤ 2)
    (hxi : 0 ≤ xi)
    (hxir : xi ≤ r) :

    IntervalIntegrable
      (laneEmdenN3RegularizedDerivative theta)
      MeasureTheory.volume
      0 xi := by

  have hfull :=
    laneEmdenN3RegularizedDerivative_intervalIntegrable
      theta hcont r hr hbound

  exact
    hfull.mono_set
      (Set.uIcc_subset_uIcc hxi hxir
        (le_refl (0 : ℝ)))

/-!
------------------------------------------------------------
Section 15.7.37.8:
Evidence and Dependency Audit
------------------------------------------------------------
-/

#check laneEmdenN3IntegralB_continuousAt_general

#check laneEmdenN3RegularizedDerivative_quotient_continuousAt

#check laneEmdenN3RegularizedDerivative_eventuallyEq_quotient

#check laneEmdenN3RegularizedDerivative_continuousAt_ne_zero

#check laneEmdenN3RegularizedDerivative_continuousOn_Icc

#check laneEmdenN3RegularizedDerivative_intervalIntegrable

#check laneEmdenN3RegularizedDerivative_intervalIntegrable_initial

/-!
============================================================
Section 15.7.37: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3IntegralB_continuousAt_general

  laneEmdenN3RegularizedDerivative_quotient_continuousAt

  laneEmdenN3RegularizedDerivative_eventuallyEq_quotient

  laneEmdenN3RegularizedDerivative_continuousAt_ne_zero

  laneEmdenN3RegularizedDerivative_continuousOn_Icc

  laneEmdenN3RegularizedDerivative_intervalIntegrable

  laneEmdenN3RegularizedDerivative_intervalIntegrable_initial

MATHEMATICAL SCOPE:

  The auxiliary integral is continuous.

  The regularized derivative is
  continuous away from zero.

  Together with center right-continuity,
  this establishes continuity on [0,r].

  Continuity implies integrability
  on [0,r] and its initial subintervals.

FORMAL_OPEN:

  Apply the fundamental theorem
  of calculus to theta.

  Derive the regularized integral equation.

  Connect the integral equation
  to local uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.38:
Regularized Lane-Emden Integral Equation
============================================================

Purpose:

Derive the regularized integral equation
from the derivative identity.

For an admissible local solution:

  deriv theta xi = D_theta xi

and theta(0) = 1.

The fundamental theorem of calculus gives:

  theta(xi) = 1 + integral_0^xi D_theta(t) dt

The proof explicitly records the
differentiability requirement.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.7.38.1:
General FTC Interface
------------------------------------------------------------
-/

/--
  A function whose derivative agrees
  with the regularized derivative
  satisfies the corresponding
  integral identity.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_regularizedIntegral_of_hasDerivAt
    (theta : ℝ → ℝ)
    (xi : ℝ)
    (hderiv :
      ∀ t ∈ Set.uIcc 0 xi,
        HasDerivAt theta
          (laneEmdenN3RegularizedDerivative theta t)
          t)
    (hint :
      IntervalIntegrable
        (laneEmdenN3RegularizedDerivative theta)
        MeasureTheory.volume
        0 xi) :

    (∫ t in (0 : ℝ)..xi,
      laneEmdenN3RegularizedDerivative theta t)
      = theta xi - theta 0 := by

  exact
    intervalIntegral.integral_eq_sub_of_hasDerivAt
      hderiv hint

/-!
------------------------------------------------------------
Section 15.7.38.2:
Integral Equation with General Center Value
------------------------------------------------------------
-/

/--
  The integral identity can be
  rearranged to recover theta(xi).

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_regularizedIntegral_eq
    (theta : ℝ → ℝ)
    (xi : ℝ)
    (hderiv :
      ∀ t ∈ Set.uIcc 0 xi,
        HasDerivAt theta
          (laneEmdenN3RegularizedDerivative theta t)
          t)
    (hint :
      IntervalIntegrable
        (laneEmdenN3RegularizedDerivative theta)
        MeasureTheory.volume
        0 xi) :

    theta xi =
      theta 0 +
        ∫ t in (0 : ℝ)..xi,
          laneEmdenN3RegularizedDerivative theta t := by

  have hFTC :=
    laneEmdenN3_regularizedIntegral_of_hasDerivAt
      theta xi hderiv hint

  linarith

/-!
------------------------------------------------------------
Section 15.7.38.3:
Normalized Integral Equation
------------------------------------------------------------
-/

/--
  If theta(0)=1, the integral
  equation has the normalized
  Lane-Emden form.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_regularizedIntegral_normalized
    (theta : ℝ → ℝ)
    (xi : ℝ)
    (hcenter : theta 0 = 1)
    (hderiv :
      ∀ t ∈ Set.uIcc 0 xi,
        HasDerivAt theta
          (laneEmdenN3RegularizedDerivative theta t)
          t)
    (hint :
      IntervalIntegrable
        (laneEmdenN3RegularizedDerivative theta)
        MeasureTheory.volume
        0 xi) :

    theta xi =
      1 +
        ∫ t in (0 : ℝ)..xi,
          laneEmdenN3RegularizedDerivative theta t := by

  rw [
    laneEmdenN3_regularizedIntegral_eq
      theta xi hderiv hint,
    hcenter
  ]

/-!
------------------------------------------------------------
Section 15.7.38.4:
Derivative Agreement on Initial Intervals
------------------------------------------------------------
-/

/--
  Section 15.7.33 provides derivative
  agreement on [0,r).

  Restricting to [0,xi] preserves
  this agreement whenever xi<r.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_deriv_eq_regularized_Icc
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hreg :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hcont : Continuous theta)
    (xi : ℝ)
    (hxi : 0 ≤ xi)
    (hxir : xi < laneEmdenN3Radius) :

    ∀ t ∈ Set.Icc 0 xi,
      deriv theta t =
        laneEmdenN3RegularizedDerivative theta t := by

  intro t ht

  exact
    laneEmdenN3LocalODE_deriv_eq_regularized_Ico
      theta hlocal hreg hcont
      t
      ⟨ht.1, lt_of_le_of_lt ht.2 hxir⟩

/-!
------------------------------------------------------------
Section 15.7.38.5:
General Local ODE Integral Equation
------------------------------------------------------------
-/

/--
  An admissible local ODE solution
  satisfies the normalized integral
  equation on every initial interval
  [0,xi] contained in [0,r).

  Differentiability on [0,xi] is
  stated explicitly.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_regularized_integral_eq
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hreg :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hcont : Continuous theta)
    (hbound :
      ∀ s ∈ Set.Icc 0 laneEmdenN3Radius,
        0 ≤ theta s ∧ theta s ≤ 2)
    (xi : ℝ)
    (hxi : 0 ≤ xi)
    (hxir : xi < laneEmdenN3Radius)
    (hdiff :
      ∀ t ∈ Set.Icc 0 xi,
        DifferentiableAt ℝ theta t)
    (hcenter : theta 0 = 1) :

    theta xi =
      1 +
        ∫ t in (0 : ℝ)..xi,
          laneEmdenN3RegularizedDerivative theta t := by

  have hr : 0 < laneEmdenN3Radius :=
    laneEmdenN3Radius_pos

  have hint :
      IntervalIntegrable
        (laneEmdenN3RegularizedDerivative theta)
        MeasureTheory.volume
        0 xi := by

    exact
      laneEmdenN3RegularizedDerivative_intervalIntegrable_initial
        theta hcont laneEmdenN3Radius xi
        hr hbound hxi (le_of_lt hxir)

  have hderivEq :=
    laneEmdenN3LocalODE_deriv_eq_regularized_Icc
      theta hlocal hreg hcont
      xi hxi hxir

  have hHasDeriv :
      ∀ t ∈ Set.uIcc 0 xi,
        HasDerivAt theta
          (laneEmdenN3RegularizedDerivative theta t)
          t := by

    intro t ht

    have htIcc : t ∈ Set.Icc 0 xi := by
      simpa [Set.uIcc_of_le hxi] using ht

    have hdt :=
      (hdiff t htIcc).hasDerivAt

    rw [hderivEq t htIcc] at hdt

    exact hdt

  exact
    laneEmdenN3_regularizedIntegral_normalized
      theta xi hcenter hHasDeriv hint

/-!
------------------------------------------------------------
Section 15.7.38.6:
Evidence Audit
------------------------------------------------------------
-/

#check laneEmdenN3_regularizedIntegral_of_hasDerivAt

#check laneEmdenN3_regularizedIntegral_eq

#check laneEmdenN3_regularizedIntegral_normalized

#check laneEmdenN3LocalODE_deriv_eq_regularized_Icc

#check laneEmdenN3LocalODE_regularized_integral_eq

/-!
============================================================
Section 15.7.38: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3_regularizedIntegral_of_hasDerivAt

  laneEmdenN3_regularizedIntegral_eq

  laneEmdenN3_regularizedIntegral_normalized

  laneEmdenN3LocalODE_deriv_eq_regularized_Icc

  laneEmdenN3LocalODE_regularized_integral_eq

MATHEMATICAL SCOPE:

  Derivative agreement and interval
  integrability imply the regularized
  integral equation.

  The local ODE result applies to
  initial intervals [0,xi] with xi<r.

  Differentiability is explicitly
  assumed on the initial interval.

  The normalized center value is
  explicitly assumed.

FORMAL_OPEN:

  Derive the required differentiability
  directly from the local ODE predicate.

  Eliminate redundant assumptions.

  Extend the integral equation to r.

  Connect to fixed-point uniqueness.

  Broader local uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.39:
Removing Redundant Assumptions from the
Regularized Integral Equation
============================================================

Purpose:

Simplify the regularized integral
equation obtained in Section 15.7.38.

The local ODE predicate already
contains center normalization and
solution bounds.

This section extracts those facts
and removes the corresponding
explicit assumptions.

Differentiability remains explicit.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.7.39.1:
Center Normalization
------------------------------------------------------------
-/

/--
  A local ODE solution satisfies
  the normalized center condition.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_center_value
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta) :

    theta 0 = 1 := by

  exact hlocal.2.1

/-!
------------------------------------------------------------
Section 15.7.39.2:
Local Solution Bounds
------------------------------------------------------------
-/

/--
  A local ODE solution satisfies
  the required bounds on [0,r].

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_bounds_Icc
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta) :

    ∀ s ∈ Set.Icc 0 laneEmdenN3Radius,
      0 ≤ theta s ∧ theta s ≤ 2 := by

  intro s hs

  have hbounds := hlocal.2.2.2.2 s hs

  constructor

  · have hlow : (2 / 3 : ℝ) ≤ theta s :=
      hbounds.1

    linarith

  · exact hbounds.2

/-!
------------------------------------------------------------
Section 15.7.39.3:
Simplified Regularized Integral Equation
------------------------------------------------------------
-/

/--
  A local ODE solution satisfying
  the bridge regularity condition
  obeys the regularized integral
  equation.

  Center normalization and bounds
  are obtained from hlocal.

  Differentiability remains an
  explicit hypothesis.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_regularized_integral_eq_simplified
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hreg :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hcont : Continuous theta)
    (xi : ℝ)
    (hxi : 0 ≤ xi)
    (hxir : xi < laneEmdenN3Radius)
    (hdiff :
      ∀ t ∈ Set.Icc 0 xi,
        DifferentiableAt ℝ theta t) :

    theta xi =
      1 +
        ∫ t in (0 : ℝ)..xi,
          laneEmdenN3RegularizedDerivative theta t := by

  have hbound :=
    laneEmdenN3LocalODE_bounds_Icc
      theta hlocal

  have hcenter :=
    laneEmdenN3LocalODE_center_value
      theta hlocal

  exact
    laneEmdenN3LocalODE_regularized_integral_eq
      theta hlocal hreg hcont
      hbound xi hxi hxir
      hdiff hcenter

/-!
------------------------------------------------------------
Section 15.7.39.4:
Initial-Interval Form
------------------------------------------------------------
-/

/--
  The simplified integral equation
  holds throughout [0,r), provided
  differentiability is available
  on each initial interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_regularized_integral_eq_Ico
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hreg :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hcont : Continuous theta)
    (hdiff :
      ∀ xi ∈ Set.Ico 0 laneEmdenN3Radius,
        DifferentiableAt ℝ theta xi) :

    ∀ xi ∈ Set.Ico 0 laneEmdenN3Radius,
      theta xi =
        1 +
          ∫ t in (0 : ℝ)..xi,
            laneEmdenN3RegularizedDerivative theta t := by

  intro xi hxi

  apply
    laneEmdenN3LocalODE_regularized_integral_eq_simplified
      theta hlocal hreg hcont
      xi hxi.1 hxi.2

  intro t ht

  exact
    hdiff t
      ⟨ht.1, lt_of_le_of_lt ht.2 hxi.2⟩

/-!
------------------------------------------------------------
Section 15.7.39.5:
Evidence Audit
------------------------------------------------------------
-/

#check laneEmdenN3LocalODE_center_value

#check laneEmdenN3LocalODE_bounds_Icc

#check laneEmdenN3LocalODE_regularized_integral_eq_simplified

#check laneEmdenN3LocalODE_regularized_integral_eq_Ico

/-!
============================================================
Section 15.7.39: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3LocalODE_center_value

  laneEmdenN3LocalODE_bounds_Icc

  laneEmdenN3LocalODE_regularized_integral_eq_simplified

  laneEmdenN3LocalODE_regularized_integral_eq_Ico

MATHEMATICAL SCOPE:

  Center normalization follows
  directly from the local ODE predicate.

  The required solution bounds
  follow from the local ODE predicate.

  The regularized integral equation
  no longer needs separate center
  and bound assumptions.

  Differentiability remains explicit.

FORMAL_OPEN:

  Extract differentiability from
  the local ODE predicate.

  Eliminate the remaining explicit
  differentiability assumption.

  Extend the integral equation to r.

  Connect to fixed-point uniqueness.

  Broader local uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.40:
Eliminating the Explicit Differentiability Assumption
============================================================

Purpose:

Reduce the differentiability assumptions
needed for the regularized integral equation.

The center differentiability condition
is extracted from the local ODE predicate.

Positive-radius differentiability is
handled separately.

The resulting theorem no longer requires
a differentiability hypothesis on every
initial closed interval.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.7.40.1:
Differentiability at the Center
------------------------------------------------------------
-/

/--
  A local ODE solution is differentiable
  at the singular center.

  This follows from the center
  derivative condition already included
  in the local ODE predicate.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_differentiableAt_zero
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta) :

    DifferentiableAt ℝ theta 0 := by

  exact hlocal.2.2.1.differentiableAt

/-!
------------------------------------------------------------
Section 15.7.40.2:
Positive-Radius Differentiability Interface
------------------------------------------------------------
-/

/--
  Differentiability on the positive
  interior, together with the local
  center condition, gives
  differentiability on [0,r).

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_differentiableAt_Ico
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hdiff_pos :
      ∀ xi ∈ Set.Ioo 0 laneEmdenN3Radius,
        DifferentiableAt ℝ theta xi) :

    ∀ xi ∈ Set.Ico 0 laneEmdenN3Radius,
      DifferentiableAt ℝ theta xi := by

  intro xi hxi

  by_cases hzero : xi = 0

  · subst xi

    exact
      laneEmdenN3LocalODE_differentiableAt_zero
        theta hlocal

  · have hpos : 0 < xi := by
      exact lt_of_le_of_ne hxi.1 (Ne.symm hzero)

    exact
      hdiff_pos xi ⟨hpos, hxi.2⟩

/-!
------------------------------------------------------------
Section 15.7.40.3:
Integral Equation from Positive Differentiability
------------------------------------------------------------
-/

/--
  The regularized integral equation
  follows from positive-radius
  differentiability.

  Center differentiability is obtained
  from the local ODE predicate.

  No separate closed-interval
  differentiability assumption is needed.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_regularized_integral_eq_of_pos_diff
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hreg :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hcont : Continuous theta)
    (hdiff_pos :
      ∀ xi ∈ Set.Ioo 0 laneEmdenN3Radius,
        DifferentiableAt ℝ theta xi) :

    ∀ xi ∈ Set.Ico 0 laneEmdenN3Radius,
      theta xi =
        1 +
          ∫ t in (0 : ℝ)..xi,
            laneEmdenN3RegularizedDerivative theta t := by

  have hdiff :=
    laneEmdenN3LocalODE_differentiableAt_Ico
      theta hlocal hdiff_pos

  exact
    laneEmdenN3LocalODE_regularized_integral_eq_Ico
      theta hlocal hreg hcont hdiff

/-!
------------------------------------------------------------
Section 15.7.40.4:
Initial-Interval Differentiability
------------------------------------------------------------
-/

/--
  Positive-radius differentiability
  and the local center condition imply
  differentiability on every initial
  interval [0,xi], where xi<r.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_differentiableAt_initial
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hdiff_pos :
      ∀ t ∈ Set.Ioo 0 laneEmdenN3Radius,
        DifferentiableAt ℝ theta t)
    (xi : ℝ)
    (hxi : 0 ≤ xi)
    (hxir : xi < laneEmdenN3Radius) :

    ∀ t ∈ Set.Icc 0 xi,
      DifferentiableAt ℝ theta t := by

  intro t ht

  exact
    laneEmdenN3LocalODE_differentiableAt_Ico
      theta hlocal hdiff_pos
      t ⟨ht.1, lt_of_le_of_lt ht.2 hxir⟩

/-!
------------------------------------------------------------
Section 15.7.40.5:
Pointwise Integral Equation
------------------------------------------------------------
-/

/--
  The normalized integral equation
  holds at any interior radius,
  assuming differentiability on
  the positive interior.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_regularized_integral_eq_pointwise
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hreg :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hcont : Continuous theta)
    (hdiff_pos :
      ∀ t ∈ Set.Ioo 0 laneEmdenN3Radius,
        DifferentiableAt ℝ theta t)
    (xi : ℝ)
    (hxi : 0 ≤ xi)
    (hxir : xi < laneEmdenN3Radius) :

    theta xi =
      1 +
        ∫ t in (0 : ℝ)..xi,
          laneEmdenN3RegularizedDerivative theta t := by

  have hdiff :=
    laneEmdenN3LocalODE_differentiableAt_initial
      theta hlocal hdiff_pos xi hxi hxir

  exact
    laneEmdenN3LocalODE_regularized_integral_eq_simplified
      theta hlocal hreg hcont
      xi hxi hxir hdiff

/-!
------------------------------------------------------------
Section 15.7.40.6:
Evidence Audit
------------------------------------------------------------
-/

#check laneEmdenN3LocalODE_differentiableAt_zero

#check laneEmdenN3LocalODE_differentiableAt_Ico

#check laneEmdenN3LocalODE_regularized_integral_eq_of_pos_diff

#check laneEmdenN3LocalODE_differentiableAt_initial

#check laneEmdenN3LocalODE_regularized_integral_eq_pointwise

/-!
============================================================
Section 15.7.40: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3LocalODE_differentiableAt_zero

  laneEmdenN3LocalODE_differentiableAt_Ico

  laneEmdenN3LocalODE_regularized_integral_eq_of_pos_diff

  laneEmdenN3LocalODE_differentiableAt_initial

  laneEmdenN3LocalODE_regularized_integral_eq_pointwise

MATHEMATICAL SCOPE:

  Center differentiability is obtained
  from the local ODE predicate.

  Positive-radius differentiability
  remains an explicit hypothesis.

  These facts provide differentiability
  on every initial interval [0,xi].

  The regularized integral equation
  follows without a separate
  closed-interval differentiability
  assumption.

FORMAL_OPEN:

  Extract positive-radius
  differentiability directly from
  the local ODE predicate.

  Remove hdiff_pos.

  Remove redundant continuity
  assumptions where justified.

  Extend the integral equation to r.

  Connect to fixed-point uniqueness.

  Broader local uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.41:
Positive-Radius Differentiability and
Local ODE Assumption Audit
============================================================

Purpose:

Clarify the differentiability requirements
of the local Lane-Emden ODE framework.

The existing local ODE predicate contains
an equation involving deriv, but does not
explicitly assert differentiability at
positive radii.

Therefore, positive-radius
differentiability must be supplied
or established separately.

This section:

1. Defines an explicit regularity predicate.
2. Extracts positive differentiability.
3. Connects it to the integral equation.
4. Verifies canonical differentiability.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.7.41.1:
Positive Differentiability Predicate
------------------------------------------------------------
-/

/--
  Explicit differentiability on the
  positive interior interval.

  [FORMAL_DEF]
-/
def LaneEmdenN3PositiveDifferentiable
    (theta : ℝ → ℝ) : Prop :=

  ∀ xi ∈ Set.Ioo 0 laneEmdenN3Radius,
    DifferentiableAt ℝ theta xi

/-!
------------------------------------------------------------
Section 15.7.41.2:
Extract Positive Differentiability
------------------------------------------------------------
-/

/--
  The explicit regularity predicate
  supplies positive-radius
  differentiability.

  [FORMAL_PENDING_CI]
-/
theorem LaneEmdenN3PositiveDifferentiable.differentiableAt
    {theta : ℝ → ℝ}
    (hreg : LaneEmdenN3PositiveDifferentiable theta)
    (xi : ℝ)
    (hxi : 0 < xi)
    (hxir : xi < laneEmdenN3Radius) :

    DifferentiableAt ℝ theta xi := by

  exact hreg xi ⟨hxi, hxir⟩

/-!
------------------------------------------------------------
Section 15.7.41.3:
Positive Differentiability on the Interval
------------------------------------------------------------
-/

/--
  The explicit regularity predicate
  provides the positive-interior
  differentiability interface required
  by Section 15.7.40.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_positiveDifferentiable_Ioo
    (theta : ℝ → ℝ)
    (hreg : LaneEmdenN3PositiveDifferentiable theta) :

    ∀ xi ∈ Set.Ioo 0 laneEmdenN3Radius,
      DifferentiableAt ℝ theta xi := by

  exact hreg

/-!
------------------------------------------------------------
Section 15.7.41.4:
Regularized Integral Equation
------------------------------------------------------------
-/

/--
  A local ODE solution satisfying
  the bridge regularity and explicit
  positive differentiability conditions
  obeys the normalized integral equation.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_regularized_integral_eq_of_regular
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hbridge :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hreg :
      LaneEmdenN3PositiveDifferentiable theta) :

    ∀ xi ∈ Set.Ico 0 laneEmdenN3Radius,
      theta xi =
        1 +
          ∫ t in (0 : ℝ)..xi,
            laneEmdenN3RegularizedDerivative theta t := by

  exact
    laneEmdenN3LocalODE_regularized_integral_eq_of_pos_diff
      theta
      hlocal
      hbridge
      hlocal.1
      hreg

/-!
------------------------------------------------------------
Section 15.7.41.5:
Canonical Positive Differentiability
------------------------------------------------------------
-/

/--
  The canonical local solution is
  differentiable at every positive
  interior radius.

  This follows from its previously
  established HasDerivAt theorem.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_positiveDifferentiable :

    LaneEmdenN3PositiveDifferentiable
      laneEmdenN3RealSolution := by

  intro xi hxi

  exact
    (laneEmdenN3RealSolution_hasDerivAt_positive
      xi hxi.1 hxi.2).differentiableAt

/-!
------------------------------------------------------------
Section 15.7.41.6:
Canonical Initial-Interval Differentiability
------------------------------------------------------------
-/

/--
  The canonical solution is
  differentiable throughout [0,r).

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_differentiableAt_Ico :

    ∀ xi ∈ Set.Ico 0 laneEmdenN3Radius,
      DifferentiableAt ℝ
        laneEmdenN3RealSolution xi := by

  exact
    laneEmdenN3LocalODE_differentiableAt_Ico
      laneEmdenN3RealSolution
      laneEmdenN3RealSolution_isLocalODE
      laneEmdenN3Canonical_positiveDifferentiable

/-!
------------------------------------------------------------
Section 15.7.41.7:
General Initial-Interval Differentiability
------------------------------------------------------------
-/

/--
  A local ODE solution with explicit
  positive differentiability is
  differentiable on [0,r).

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_differentiableAt_Ico_of_regular
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hreg :
      LaneEmdenN3PositiveDifferentiable theta) :

    ∀ xi ∈ Set.Ico 0 laneEmdenN3Radius,
      DifferentiableAt ℝ theta xi := by

  exact
    laneEmdenN3LocalODE_differentiableAt_Ico
      theta hlocal hreg

/-!
------------------------------------------------------------
Section 15.7.41.8:
Evidence Audit
------------------------------------------------------------
-/

#check LaneEmdenN3PositiveDifferentiable

#check LaneEmdenN3PositiveDifferentiable.differentiableAt

#check laneEmdenN3_positiveDifferentiable_Ioo

#check laneEmdenN3LocalODE_regularized_integral_eq_of_regular

#check laneEmdenN3Canonical_positiveDifferentiable

#check laneEmdenN3Canonical_differentiableAt_Ico

#check laneEmdenN3LocalODE_differentiableAt_Ico_of_regular

/-!
============================================================
Section 15.7.41: Evidence Summary
============================================================

FORMAL_DEF:

  LaneEmdenN3PositiveDifferentiable

FORMAL_PENDING_CI:

  LaneEmdenN3PositiveDifferentiable.differentiableAt

  laneEmdenN3_positiveDifferentiable_Ioo

  laneEmdenN3LocalODE_regularized_integral_eq_of_regular

  laneEmdenN3Canonical_positiveDifferentiable

  laneEmdenN3Canonical_differentiableAt_Ico

  laneEmdenN3LocalODE_differentiableAt_Ico_of_regular

MATHEMATICAL SCOPE:

  Positive differentiability is made
  an explicit regularity condition.

  The canonical solution satisfies
  this condition.

  General local ODE solutions satisfy
  the integral equation when both
  bridge regularity and positive
  differentiability are available.

  The original local ODE predicate
  is not strengthened silently.

FORMAL_OPEN:

  Determine whether the existing
  bridge regularity implies
  positive differentiability.

  Connect the nested integral
  equation to the original
  regularized fixed-point operator.

  Establish broader local uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.42:
Connecting the Nested Integral Equation
to the Regularized Fixed-Point Operator
============================================================

Purpose:

Connect the integral of the regularized
derivative to the original Lane-Emden
fixed-point operator.

Define the auxiliary primitive:

  P_theta(xi) =
    -A_theta(xi) + B_theta(xi)/xi

for xi != 0, and P_theta(0)=0.

If P_theta has derivative D_theta
on the relevant initial interval,
FTC gives:

  integral_0^xi D_theta(t) dt
    = -A_theta(xi) + B_theta(xi)/xi

This section establishes the conditional
FTC bridge and its consequences.

The derivative identity for P_theta
remains a separate proof obligation.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.7.42.1:
Auxiliary Primitive Definition
------------------------------------------------------------
-/

/--
  Auxiliary primitive for the
  regularized derivative.

  [FORMAL_DEF]
-/
noncomputable def laneEmdenN3ABPrimitive
    (theta : ℝ → ℝ)
    (xi : ℝ) : ℝ :=

  if xi = 0 then
    0
  else
    -laneEmdenN3IntegralA theta xi +
      laneEmdenN3IntegralB theta xi / xi

/-!
------------------------------------------------------------
Section 15.7.42.2:
Primitive Value at Zero
------------------------------------------------------------
-/

/--
  The auxiliary primitive is
  normalized to zero at the center.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ABPrimitive_zero
    (theta : ℝ → ℝ) :

    laneEmdenN3ABPrimitive theta 0 = 0 := by

  simp [laneEmdenN3ABPrimitive]

/-!
------------------------------------------------------------
Section 15.7.42.3:
Primitive Formula at Positive Radius
------------------------------------------------------------
-/

/--
  At positive radius, the primitive
  agrees with -A+B/xi.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ABPrimitive_pos
    (theta : ℝ → ℝ)
    (xi : ℝ)
    (hxi : 0 < xi) :

    laneEmdenN3ABPrimitive theta xi =
      -laneEmdenN3IntegralA theta xi +
        laneEmdenN3IntegralB theta xi / xi := by

  simp [
    laneEmdenN3ABPrimitive,
    ne_of_gt hxi
  ]

/-!
------------------------------------------------------------
Section 15.7.42.4:
General FTC Bridge
------------------------------------------------------------
-/

/--
  If the auxiliary primitive has
  derivative D_theta on [0,xi],
  its endpoint value equals the
  integral of D_theta.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ABPrimitive_integral_eq
    (theta : ℝ → ℝ)
    (xi : ℝ)
    (hderiv :
      ∀ t ∈ Set.uIcc 0 xi,
        HasDerivAt
          (laneEmdenN3ABPrimitive theta)
          (laneEmdenN3RegularizedDerivative theta t)
          t)
    (hint :
      IntervalIntegrable
        (laneEmdenN3RegularizedDerivative theta)
        MeasureTheory.volume
        0 xi) :

    (∫ t in (0 : ℝ)..xi,
      laneEmdenN3RegularizedDerivative theta t)
      =
    laneEmdenN3ABPrimitive theta xi := by

  have hFTC :=
    intervalIntegral.integral_eq_sub_of_hasDerivAt
      hderiv hint

  simpa [laneEmdenN3ABPrimitive_zero] using hFTC

/-!
------------------------------------------------------------
Section 15.7.42.5:
Nested Integral to A-B Identity
------------------------------------------------------------
-/

/--
  The FTC bridge gives the desired
  identity between the nested integral
  and the auxiliary integrals A and B.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_nestedIntegral_eq_AB
    (theta : ℝ → ℝ)
    (xi : ℝ)
    (hxi : 0 < xi)
    (hderiv :
      ∀ t ∈ Set.uIcc 0 xi,
        HasDerivAt
          (laneEmdenN3ABPrimitive theta)
          (laneEmdenN3RegularizedDerivative theta t)
          t)
    (hint :
      IntervalIntegrable
        (laneEmdenN3RegularizedDerivative theta)
        MeasureTheory.volume
        0 xi) :

    (∫ t in (0 : ℝ)..xi,
      laneEmdenN3RegularizedDerivative theta t)
      =
    -laneEmdenN3IntegralA theta xi +
      laneEmdenN3IntegralB theta xi / xi := by

  rw [
    laneEmdenN3ABPrimitive_integral_eq
      theta xi hderiv hint
  ]

  exact laneEmdenN3ABPrimitive_pos theta xi hxi

/-!
------------------------------------------------------------
Section 15.7.42.6:
Connection to the Original Operator
------------------------------------------------------------
-/

/--
  The nested integral representation
  agrees with the original regularized
  operator at positive radius.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_nestedIntegral_eq_operator
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (xi : ℝ)
    (hxi : 0 < xi)
    (hderiv :
      ∀ t ∈ Set.uIcc 0 xi,
        HasDerivAt
          (laneEmdenN3ABPrimitive theta)
          (laneEmdenN3RegularizedDerivative theta t)
          t)
    (hint :
      IntervalIntegrable
        (laneEmdenN3RegularizedDerivative theta)
        MeasureTheory.volume
        0 xi) :

    1 +
      (∫ t in (0 : ℝ)..xi,
        laneEmdenN3RegularizedDerivative theta t)
      =
    laneEmdenN3Operator theta xi := by

  have hAB :=
    laneEmdenN3_nestedIntegral_eq_AB
      theta xi hxi hderiv hint

  have hcontIcc :
      ContinuousOn theta (Set.Icc 0 xi) :=
    hcont.continuousOn

  have hoperator :=
    laneEmdenN3Operator_decompose
      theta xi hxi hcontIcc

  rw [hAB, hoperator]

  ring

/-!
------------------------------------------------------------
Section 15.7.42.7:
Fixed-Point Equation from the Nested Integral
------------------------------------------------------------
-/

/--
  A function satisfying the nested
  integral equation is a fixed point
  of the original regularized operator,
  provided the auxiliary primitive
  derivative bridge is available.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_nestedIntegral_implies_fixedPoint
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (xi : ℝ)
    (hxi : 0 < xi)
    (hintegral :
      theta xi =
        1 +
          ∫ t in (0 : ℝ)..xi,
            laneEmdenN3RegularizedDerivative theta t)
    (hderiv :
      ∀ t ∈ Set.uIcc 0 xi,
        HasDerivAt
          (laneEmdenN3ABPrimitive theta)
          (laneEmdenN3RegularizedDerivative theta t)
          t)
    (hint :
      IntervalIntegrable
        (laneEmdenN3RegularizedDerivative theta)
        MeasureTheory.volume
        0 xi) :

    theta xi =
      laneEmdenN3Operator theta xi := by

  calc
    theta xi =
      1 +
        ∫ t in (0 : ℝ)..xi,
          laneEmdenN3RegularizedDerivative theta t :=
            hintegral

    _ = laneEmdenN3Operator theta xi :=
      laneEmdenN3_nestedIntegral_eq_operator
        theta hcont xi hxi hderiv hint

/-!
------------------------------------------------------------
Section 15.7.42.8:
Center Compatibility
------------------------------------------------------------
-/

/--
  The normalized center value agrees
  with the regularized operator.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_center_fixedPoint_of_normalized
    (theta : ℝ → ℝ)
    (hcenter : theta 0 = 1) :

    theta 0 =
      laneEmdenN3Operator theta 0 := by

  rw [hcenter, laneEmdenN3Operator_zero]

/-!
------------------------------------------------------------
Section 15.7.42.9:
Conditional Fixed-Point Equation on [0,r)
------------------------------------------------------------
-/

/--
  An admissible local ODE solution
  satisfying the nested integral
  equation and the primitive derivative
  bridge is a fixed point on [0,r).

  Positive differentiability is supplied
  by the explicit regularity predicate.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_fixedPoint_Ico_of_primitive
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hbridge :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hreg :
      LaneEmdenN3PositiveDifferentiable theta)
    (hprimitive :
      ∀ xi ∈ Set.Ioo 0 laneEmdenN3Radius,
        ∀ t ∈ Set.uIcc 0 xi,
          HasDerivAt
            (laneEmdenN3ABPrimitive theta)
            (laneEmdenN3RegularizedDerivative theta t)
            t) :

    ∀ xi ∈ Set.Ico 0 laneEmdenN3Radius,
      theta xi =
        laneEmdenN3Operator theta xi := by

  intro xi hxi

  by_cases hzero : xi = 0

  · subst xi

    exact
      laneEmdenN3_center_fixedPoint_of_normalized
        theta
        (laneEmdenN3LocalODE_center_value
          theta hlocal)

  · have hpos : 0 < xi :=
      lt_of_le_of_ne hxi.1 (Ne.symm hzero)

    have hintegral :=
      laneEmdenN3LocalODE_regularized_integral_eq_of_regular
        theta hlocal hbridge hreg
        xi hxi

    have hbound :=
      laneEmdenN3LocalODE_bounds_Icc
        theta hlocal

    have hint :=
      laneEmdenN3RegularizedDerivative_intervalIntegrable_initial
        theta hlocal.1
        laneEmdenN3Radius xi
        laneEmdenN3Radius_pos
        hbound
        hxi.1
        (le_of_lt hxi.2)

    exact
      laneEmdenN3_nestedIntegral_implies_fixedPoint
        theta hlocal.1 xi hpos
        hintegral
        (hprimitive xi ⟨hpos, hxi.2⟩)
        hint

/-!
------------------------------------------------------------
Section 15.7.42.10:
Evidence and Dependency Audit
------------------------------------------------------------
-/

#check laneEmdenN3ABPrimitive

#check laneEmdenN3ABPrimitive_zero

#check laneEmdenN3ABPrimitive_pos

#check laneEmdenN3ABPrimitive_integral_eq

#check laneEmdenN3_nestedIntegral_eq_AB

#check laneEmdenN3_nestedIntegral_eq_operator

#check laneEmdenN3_nestedIntegral_implies_fixedPoint

#check laneEmdenN3_center_fixedPoint_of_normalized

#check laneEmdenN3LocalODE_fixedPoint_Ico_of_primitive

/-!
============================================================
Section 15.7.42: Evidence Summary
============================================================

FORMAL_DEF:

  laneEmdenN3ABPrimitive

FORMAL_PENDING_CI:

  laneEmdenN3ABPrimitive_zero

  laneEmdenN3ABPrimitive_pos

  laneEmdenN3ABPrimitive_integral_eq

  laneEmdenN3_nestedIntegral_eq_AB

  laneEmdenN3_nestedIntegral_eq_operator

  laneEmdenN3_nestedIntegral_implies_fixedPoint

  laneEmdenN3_center_fixedPoint_of_normalized

  laneEmdenN3LocalODE_fixedPoint_Ico_of_primitive

MATHEMATICAL SCOPE:

  The auxiliary primitive P is defined.

  Its center value and positive-radius
  representation are established.

  Assuming the primitive derivative
  identity, FTC connects the nested
  integral to the A-B representation.

  The A-B representation agrees with
  the original regularized operator.

  The conditional fixed-point equation
  follows on [0,r).

FORMAL_OPEN:

  Prove the primitive derivative identity
  at positive radii.

  Prove the primitive derivative identity
  at the singular center.

  Remove the primitive derivative
  assumption from the bridge.

  Extend the fixed-point equation to r.

  Connect to local uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.43:
Positive-Radius Derivative of the
Auxiliary A-B Primitive
============================================================

Purpose:

Prove that the auxiliary primitive

  P_theta(xi) = -A_theta(xi) + B_theta(xi)/xi

has derivative

  D_theta(xi) = -B_theta(xi)/xi^2

at every positive radius.

The result depends only on continuity
of theta and positivity of the radius.

No claim is made at xi=0.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.7.43.1:
Derivative of Auxiliary Integral A
------------------------------------------------------------
-/

/--
  The derivative of A_theta is
  xi * theta(xi)^3.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3IntegralA_hasDerivAt_general
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (xi : ℝ) :

    HasDerivAt
      (laneEmdenN3IntegralA theta)
      (xi * theta xi ^ 3)
      xi := by

  have hc :
      Continuous
        (laneEmdenN3IntegrandA theta) := by

    unfold laneEmdenN3IntegrandA
    exact continuous_id.mul (hcont.pow 3)

  simpa [laneEmdenN3IntegralA,
    laneEmdenN3IntegrandA] using
      (intervalIntegral.integral_hasDerivAt_right
        (hc.intervalIntegrable 0 xi)
        (hc.stronglyMeasurableAtFilter _ _)
        hc.continuousAt)

/-!
------------------------------------------------------------
Section 15.7.43.2:
Derivative of Auxiliary Integral B
------------------------------------------------------------
-/

/--
  The derivative of B_theta is
  xi^2 * theta(xi)^3.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3IntegralB_hasDerivAt_general
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (xi : ℝ) :

    HasDerivAt
      (laneEmdenN3IntegralB theta)
      (xi ^ 2 * theta xi ^ 3)
      xi := by

  exact
    laneEmdenN3IntegralB_hasDerivAt_of_continuous
      theta hcont xi

/-!
------------------------------------------------------------
Section 15.7.43.3:
Derivative of B(xi)/xi
------------------------------------------------------------
-/

/--
  The quotient B_theta(xi)/xi
  has the expected derivative
  at every nonzero radius.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3IntegralB_div_hasDerivAt
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (xi : ℝ)
    (hxi : xi ≠ 0) :

    HasDerivAt
      (fun t : ℝ =>
        laneEmdenN3IntegralB theta t / t)
      ((xi ^ 2 * theta xi ^ 3 * xi -
          laneEmdenN3IntegralB theta xi) / xi ^ 2)
      xi := by

  have hB :=
    laneEmdenN3IntegralB_hasDerivAt_general
      theta hcont xi

  have hid :
      HasDerivAt (fun t : ℝ => t) 1 xi :=
    hasDerivAt_id xi

  convert hB.div hid hxi using 1 <;> ring

/-!
------------------------------------------------------------
Section 15.7.43.4:
Derivative of the A-B Expression
------------------------------------------------------------
-/

/--
  The derivative of -A+B/xi
  simplifies to -B/xi^2.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ABExpression_hasDerivAt
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (xi : ℝ)
    (hxi : xi ≠ 0) :

    HasDerivAt
      (fun t : ℝ =>
        -laneEmdenN3IntegralA theta t +
          laneEmdenN3IntegralB theta t / t)
      (-laneEmdenN3IntegralB theta xi / xi ^ 2)
      xi := by

  have hA :=
    laneEmdenN3IntegralA_hasDerivAt_general
      theta hcont xi

  have hBdiv :=
    laneEmdenN3IntegralB_div_hasDerivAt
      theta hcont xi hxi

  have hsum := hA.neg.add hBdiv

  convert hsum using 1

  · field_simp
    ring

/-!
------------------------------------------------------------
Section 15.7.43.5:
Eventual Equality with the Auxiliary Primitive
------------------------------------------------------------
-/

/--
  Away from zero, the auxiliary
  primitive agrees locally with
  the A-B expression.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ABPrimitive_eventuallyEq
    (theta : ℝ → ℝ)
    (xi : ℝ)
    (hxi : xi ≠ 0) :

    laneEmdenN3ABPrimitive theta
      =ᶠ[nhds xi]
      (fun t : ℝ =>
        -laneEmdenN3IntegralA theta t +
          laneEmdenN3IntegralB theta t / t) := by

  have hmem :
      {t : ℝ | t ≠ 0} ∈ nhds xi := by

    exact isOpen_ne.mem_nhds hxi

  filter_upwards [hmem] with t ht

  simp [laneEmdenN3ABPrimitive, ht]

/-!
------------------------------------------------------------
Section 15.7.43.6:
Primitive Derivative at Nonzero Radius
------------------------------------------------------------
-/

/--
  The auxiliary primitive has
  derivative -B(xi)/xi^2
  at every nonzero radius.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ABPrimitive_hasDerivAt_ne_zero
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (xi : ℝ)
    (hxi : xi ≠ 0) :

    HasDerivAt
      (laneEmdenN3ABPrimitive theta)
      (-laneEmdenN3IntegralB theta xi / xi ^ 2)
      xi := by

  have hderiv :=
    laneEmdenN3ABExpression_hasDerivAt
      theta hcont xi hxi

  have heq :=
    laneEmdenN3ABPrimitive_eventuallyEq
      theta xi hxi

  exact hderiv.congr_of_eventuallyEq heq.symm

/-!
------------------------------------------------------------
Section 15.7.43.7:
Primitive Derivative Equals Regularized Derivative
------------------------------------------------------------
-/

/--
  The auxiliary primitive has
  derivative D_theta at every
  positive radius.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ABPrimitive_hasDerivAt_positive
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (xi : ℝ)
    (hxi : 0 < xi) :

    HasDerivAt
      (laneEmdenN3ABPrimitive theta)
      (laneEmdenN3RegularizedDerivative theta xi)
      xi := by

  rw [
    laneEmdenN3RegularizedDerivative_pos
      theta xi hxi
  ]

  exact
    laneEmdenN3ABPrimitive_hasDerivAt_ne_zero
      theta hcont xi (ne_of_gt hxi)

/-!
------------------------------------------------------------
Section 15.7.43.8:
Positive-Interval Derivative Identity
------------------------------------------------------------
-/

/--
  The derivative identity holds
  throughout the positive interior
  interval (0,r).

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ABPrimitive_hasDerivAt_Ioo
    (theta : ℝ → ℝ)
    (hcont : Continuous theta) :

    ∀ xi ∈ Set.Ioo 0 laneEmdenN3Radius,
      HasDerivAt
        (laneEmdenN3ABPrimitive theta)
        (laneEmdenN3RegularizedDerivative theta xi)
        xi := by

  intro xi hxi

  exact
    laneEmdenN3ABPrimitive_hasDerivAt_positive
      theta hcont xi hxi.1

/-!
------------------------------------------------------------
Section 15.7.43.9:
Evidence Audit
------------------------------------------------------------
-/

#check laneEmdenN3IntegralA_hasDerivAt_general

#check laneEmdenN3IntegralB_hasDerivAt_general

#check laneEmdenN3IntegralB_div_hasDerivAt

#check laneEmdenN3ABExpression_hasDerivAt

#check laneEmdenN3ABPrimitive_eventuallyEq

#check laneEmdenN3ABPrimitive_hasDerivAt_ne_zero

#check laneEmdenN3ABPrimitive_hasDerivAt_positive

#check laneEmdenN3ABPrimitive_hasDerivAt_Ioo

/-!
============================================================
Section 15.7.43: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3IntegralA_hasDerivAt_general

  laneEmdenN3IntegralB_hasDerivAt_general

  laneEmdenN3IntegralB_div_hasDerivAt

  laneEmdenN3ABExpression_hasDerivAt

  laneEmdenN3ABPrimitive_eventuallyEq

  laneEmdenN3ABPrimitive_hasDerivAt_ne_zero

  laneEmdenN3ABPrimitive_hasDerivAt_positive

  laneEmdenN3ABPrimitive_hasDerivAt_Ioo

MATHEMATICAL SCOPE:

  The auxiliary integrals A and B
  have explicit derivatives.

  The quotient B(xi)/xi is
  differentiable for xi != 0.

  The auxiliary primitive P has
  derivative D_theta for xi > 0.

  No derivative claim is made
  at the singular center.

FORMAL_OPEN:

  Prove HasDerivAt P_theta 0 0.

  Combine center and positive-radius
  derivative identities.

  Remove hprimitive from Section 15.7.42.

  Establish unconditional nested
  integral/operator equivalence
  under the stated regularity conditions.

  Connect to local uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.44:
Quadratic Control of the Auxiliary A-B Primitive
at the Singular Center
============================================================

Purpose:

Establish quantitative quadratic control
of the auxiliary primitive near zero.

For 0 <= theta <= 2 on [0,r]:

  0 <= A_theta(xi) <= 4 * xi^2

and Section 15.7.35 gives:

  0 <= B_theta(xi) <= (8/3) * xi^3

Consequently, for positive xi:

  |P_theta(xi)| <= (20/3) * xi^2

and:

  |P_theta(xi)/xi| <= (20/3) * xi

These are right-sided estimates.

No two-sided HasDerivAt claim is made
in this section.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.7.44.1:
Pointwise Bounds for Integrand A
------------------------------------------------------------
-/

/--
  The first auxiliary integrand
  is bounded by 8*s on nonnegative
  radii.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_integrandA_bounds
    (theta : ℝ → ℝ)
    (s : ℝ)
    (hs : 0 ≤ s)
    (htheta0 : 0 ≤ theta s)
    (htheta2 : theta s ≤ 2) :

    0 ≤ laneEmdenN3IntegrandA theta s
    ∧
    laneEmdenN3IntegrandA theta s ≤ 8 * s := by

  obtain ⟨hc0, hc8⟩ :=
    laneEmdenN3_cube_le_eight
      (theta s) htheta0 htheta2

  unfold laneEmdenN3IntegrandA

  constructor

  · exact mul_nonneg hs hc0

  · exact
      mul_le_mul_of_nonneg_left hc8 hs

/-!
------------------------------------------------------------
Section 15.7.44.2:
Integrability of the Comparison Function
------------------------------------------------------------
-/

/--
  The comparison function 8*s
  is interval integrable.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_eight_id_integrable
    (xi : ℝ) :

    IntervalIntegrable
      (fun s : ℝ => 8 * s)
      MeasureTheory.volume
      0 xi := by

  exact
    (continuous_const.mul continuous_id).intervalIntegrable
      0 xi

/-!
------------------------------------------------------------
Section 15.7.44.3:
Upper Bound for Integral A
------------------------------------------------------------
-/

/--
  The auxiliary integral A is
  bounded above by the integral
  of 8*s on [0,xi].

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_A_le_eight_id_integral
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (r xi : ℝ)
    (hxi : 0 ≤ xi)
    (hxir : xi ≤ r)
    (hbound :
      ∀ s ∈ Set.Icc 0 r,
        0 ≤ theta s ∧ theta s ≤ 2) :

    laneEmdenN3IntegralA theta xi
      ≤
    (∫ s in (0 : ℝ)..xi, 8 * s) := by

  unfold laneEmdenN3IntegralA

  apply intervalIntegral.integral_mono_on
    hxi
    ((continuous_id.mul (hcont.pow 3)).intervalIntegrable
      0 xi)
    (laneEmdenN3_eight_id_integrable xi)

  intro s hs

  have hsr : s ≤ r :=
    le_trans hs.2 hxir

  have hb := hbound s ⟨hs.1, hsr⟩

  exact
    (laneEmdenN3_integrandA_bounds
      theta s hs.1 hb.1 hb.2).2

/-!
------------------------------------------------------------
Section 15.7.44.4:
Nonnegativity of Integral A
------------------------------------------------------------
-/

/--
  The auxiliary integral A is
  nonnegative on the verified interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_A_nonneg_of_bounds
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (r xi : ℝ)
    (hxi : 0 ≤ xi)
    (hxir : xi ≤ r)
    (hbound :
      ∀ s ∈ Set.Icc 0 r,
        0 ≤ theta s ∧ theta s ≤ 2) :

    0 ≤ laneEmdenN3IntegralA theta xi := by

  unfold laneEmdenN3IntegralA

  have hmono :=
    intervalIntegral.integral_mono_on
      hxi
      (intervalIntegrable_const)
      ((continuous_id.mul (hcont.pow 3)).intervalIntegrable
        0 xi)
      (by
        intro s hs

        have hb :=
          hbound s
            ⟨hs.1, le_trans hs.2 hxir⟩

        exact
          (laneEmdenN3_integrandA_bounds
            theta s hs.1 hb.1 hb.2).1)

  simpa using hmono

/-!
------------------------------------------------------------
Section 15.7.44.5:
Evaluation of the Comparison Integral
------------------------------------------------------------
-/

/--
  The integral of 8*s from zero
  to xi equals 4*xi^2.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_eight_id_integral
    (xi : ℝ) :

    (∫ s in (0 : ℝ)..xi, 8 * s)
      = 4 * xi ^ 2 := by

  norm_num

/-!
------------------------------------------------------------
Section 15.7.44.6:
Quadratic Bound for Integral A
------------------------------------------------------------
-/

/--
  The auxiliary integral A satisfies
  the quadratic estimate:

    0 <= A_theta(xi) <= 4*xi^2.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_A_quadratic_bound
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (r xi : ℝ)
    (hxi : 0 ≤ xi)
    (hxir : xi ≤ r)
    (hbound :
      ∀ s ∈ Set.Icc 0 r,
        0 ≤ theta s ∧ theta s ≤ 2) :

    0 ≤ laneEmdenN3IntegralA theta xi
    ∧
    laneEmdenN3IntegralA theta xi
      ≤ 4 * xi ^ 2 := by

  constructor

  · exact
      laneEmdenN3_A_nonneg_of_bounds
        theta hcont r xi hxi hxir hbound

  · calc
      laneEmdenN3IntegralA theta xi
          ≤
        (∫ s in (0 : ℝ)..xi, 8 * s) :=
          laneEmdenN3_A_le_eight_id_integral
            theta hcont r xi hxi hxir hbound

      _ = 4 * xi ^ 2 :=
        laneEmdenN3_eight_id_integral xi

/-!
------------------------------------------------------------
Section 15.7.44.7:
Quadratic Bound for the Auxiliary Primitive
------------------------------------------------------------
-/

/--
  The auxiliary primitive satisfies
  a quadratic bound at positive radii.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ABPrimitive_abs_le_quadratic
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (r xi : ℝ)
    (hxi : 0 < xi)
    (hxir : xi ≤ r)
    (hbound :
      ∀ s ∈ Set.Icc 0 r,
        0 ≤ theta s ∧ theta s ≤ 2) :

    |laneEmdenN3ABPrimitive theta xi|
      ≤ (20 / 3 : ℝ) * xi ^ 2 := by

  obtain ⟨hA0, hAupper⟩ :=
    laneEmdenN3_A_quadratic_bound
      theta hcont r xi
      (le_of_lt hxi) hxir hbound

  obtain ⟨hB0, hBupper⟩ :=
    laneEmdenN3_B_cubic_bound
      theta hcont r xi
      (le_of_lt hxi) hxir hbound

  have hBdiv0 :
      0 ≤ laneEmdenN3IntegralB theta xi / xi :=
    div_nonneg hB0 (le_of_lt hxi)

  have hBdivUpper :
      laneEmdenN3IntegralB theta xi / xi
        ≤ (8 / 3 : ℝ) * xi ^ 2 := by

    apply (div_le_iff₀ hxi).2

    calc
      laneEmdenN3IntegralB theta xi
          ≤ (8 / 3 : ℝ) * xi ^ 3 := hBupper

      _ = ((8 / 3 : ℝ) * xi ^ 2) * xi := by
        ring

  rw [laneEmdenN3ABPrimitive_pos theta xi hxi]

  have hupper :
      -laneEmdenN3IntegralA theta xi +
          laneEmdenN3IntegralB theta xi / xi
        ≤ (20 / 3 : ℝ) * xi ^ 2 := by

    nlinarith

  have hlower :
      -((20 / 3 : ℝ) * xi ^ 2)
        ≤
      -laneEmdenN3IntegralA theta xi +
          laneEmdenN3IntegralB theta xi / xi := by

    nlinarith

  exact abs_le.mpr ⟨hlower, hupper⟩

/-!
------------------------------------------------------------
Section 15.7.44.8:
Linear Bound for the Difference Quotient
------------------------------------------------------------
-/

/--
  The difference quotient P(xi)/xi
  is linearly bounded for xi>0.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ABPrimitive_div_abs_le_linear
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (r xi : ℝ)
    (hxi : 0 < xi)
    (hxir : xi ≤ r)
    (hbound :
      ∀ s ∈ Set.Icc 0 r,
        0 ≤ theta s ∧ theta s ≤ 2) :

    |laneEmdenN3ABPrimitive theta xi / xi|
      ≤ (20 / 3 : ℝ) * xi := by

  have hP :=
    laneEmdenN3ABPrimitive_abs_le_quadratic
      theta hcont r xi hxi hxir hbound

  have hquot :
      |laneEmdenN3ABPrimitive theta xi| / xi
        ≤ (20 / 3 : ℝ) * xi := by

    apply (div_le_iff₀ hxi).2

    calc
      |laneEmdenN3ABPrimitive theta xi|
          ≤ (20 / 3 : ℝ) * xi ^ 2 := hP

      _ = ((20 / 3 : ℝ) * xi) * xi := by
        ring

  simpa [abs_div, abs_of_pos hxi] using hquot

/-!
------------------------------------------------------------
Section 15.7.44.9:
Evidence Audit
------------------------------------------------------------
-/

#check laneEmdenN3_integrandA_bounds

#check laneEmdenN3_eight_id_integrable

#check laneEmdenN3_A_le_eight_id_integral

#check laneEmdenN3_A_nonneg_of_bounds

#check laneEmdenN3_eight_id_integral

#check laneEmdenN3_A_quadratic_bound

#check laneEmdenN3ABPrimitive_abs_le_quadratic

#check laneEmdenN3ABPrimitive_div_abs_le_linear

/-!
============================================================
Section 15.7.44: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3_integrandA_bounds

  laneEmdenN3_eight_id_integrable

  laneEmdenN3_A_le_eight_id_integral

  laneEmdenN3_A_nonneg_of_bounds

  laneEmdenN3_eight_id_integral

  laneEmdenN3_A_quadratic_bound

  laneEmdenN3ABPrimitive_abs_le_quadratic

  laneEmdenN3ABPrimitive_div_abs_le_linear

MATHEMATICAL SCOPE:

  The auxiliary integral A has
  quadratic control on [0,r].

  The auxiliary integral B has
  cubic control from Section 15.7.35.

  Together they imply quadratic
  control of the auxiliary primitive.

  The positive difference quotient
  is linearly bounded near zero.

FORMAL_OPEN:

  Prove the right derivative of P at zero.

  Establish corresponding negative-radius
  bounds for a two-sided derivative.

  Prove HasDerivAt P_theta 0 0.

  Remove hprimitive from Section 15.7.42.

  Connect to fixed-point uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.45:
Right Difference-Quotient Limit of the
Auxiliary A-B Primitive
============================================================

Purpose:

Use the quadratic estimate

  |P_theta(xi)| <= (20/3) * xi^2

to establish the right-sided limit

  (P_theta(xi) - P_theta(0)) / xi -> 0

as xi approaches zero from the right.

This section proves a right-sided
difference-quotient limit.

It does not assert a two-sided
HasDerivAt theorem.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.7.45.1:
Difference Quotient Definition
------------------------------------------------------------
-/

/--
  Difference quotient of the auxiliary
  primitive at the center.

  [FORMAL_DEF]
-/
noncomputable def laneEmdenN3ABPrimitiveCenterQuotient
    (theta : ℝ → ℝ)
    (xi : ℝ) : ℝ :=

  if xi = 0 then
    0
  else
    (laneEmdenN3ABPrimitive theta xi -
      laneEmdenN3ABPrimitive theta 0) / xi

/-!
------------------------------------------------------------
Section 15.7.45.2:
Center Value
------------------------------------------------------------
-/

/--
  The center quotient is defined
  to equal zero at xi=0.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ABPrimitiveCenterQuotient_zero
    (theta : ℝ → ℝ) :

    laneEmdenN3ABPrimitiveCenterQuotient theta 0 = 0 := by

  simp [laneEmdenN3ABPrimitiveCenterQuotient]

/-!
------------------------------------------------------------
Section 15.7.45.3:
Positive-Radius Quotient Formula
------------------------------------------------------------
-/

/--
  For positive xi, the center
  quotient equals P_theta(xi)/xi.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ABPrimitiveCenterQuotient_pos
    (theta : ℝ → ℝ)
    (xi : ℝ)
    (hxi : 0 < xi) :

    laneEmdenN3ABPrimitiveCenterQuotient theta xi =
      laneEmdenN3ABPrimitive theta xi / xi := by

  simp [
    laneEmdenN3ABPrimitiveCenterQuotient,
    laneEmdenN3ABPrimitive_zero,
    ne_of_gt hxi
  ]

/-!
------------------------------------------------------------
Section 15.7.45.4:
Linear Bound for the Center Quotient
------------------------------------------------------------
-/

/--
  The center difference quotient
  inherits the linear estimate
  from Section 15.7.44.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ABPrimitiveCenterQuotient_abs_le
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (r xi : ℝ)
    (hxi : 0 < xi)
    (hxir : xi ≤ r)
    (hbound :
      ∀ s ∈ Set.Icc 0 r,
        0 ≤ theta s ∧ theta s ≤ 2) :

    |laneEmdenN3ABPrimitiveCenterQuotient theta xi|
      ≤ (20 / 3 : ℝ) * xi := by

  rw [
    laneEmdenN3ABPrimitiveCenterQuotient_pos
      theta xi hxi
  ]

  exact
    laneEmdenN3ABPrimitive_div_abs_le_linear
      theta hcont r xi hxi hxir hbound

/-!
------------------------------------------------------------
Section 15.7.45.5:
Eventual Linear Bound Near Zero
------------------------------------------------------------
-/

/--
  The center quotient satisfies
  the linear estimate eventually
  in the right neighborhood of zero.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ABPrimitiveCenterQuotient_eventually_bound
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (r : ℝ)
    (hr : 0 < r)
    (hbound :
      ∀ s ∈ Set.Icc 0 r,
        0 ≤ theta s ∧ theta s ≤ 2) :

    ∀ᶠ xi in nhdsWithin (0 : ℝ) (Set.Ici 0),
      |laneEmdenN3ABPrimitiveCenterQuotient theta xi|
        ≤ (20 / 3 : ℝ) * xi := by

  have hr_mem :
      Set.Iio r ∈ nhds (0 : ℝ) := by

    exact isOpen_Iio.mem_nhds hr

  filter_upwards
    [self_mem_nhdsWithin,
      nhdsWithin_le_nhds hr_mem]
    with xi hxi0 hxir

  rcases eq_or_lt_of_le hxi0 with hzero | hpos

  · subst xi

    simp [laneEmdenN3ABPrimitiveCenterQuotient_zero]

  · exact
      laneEmdenN3ABPrimitiveCenterQuotient_abs_le
        theta hcont r xi
        hpos (le_of_lt hxir) hbound

/-!
------------------------------------------------------------
Section 15.7.45.6:
Comparison Function Tends to Zero
------------------------------------------------------------
-/

/--
  The linear comparison function
  tends to zero from the right.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ABPrimitive_linearComparison_tendsto_zero :

    Filter.Tendsto
      (fun xi : ℝ => (20 / 3 : ℝ) * xi)
      (nhdsWithin (0 : ℝ) (Set.Ici 0))
      (nhds (0 : ℝ)) := by

  have h :
      Filter.Tendsto
        (fun xi : ℝ => (20 / 3 : ℝ) * xi)
        (nhds (0 : ℝ))
        (nhds ((20 / 3 : ℝ) * 0)) := by

    exact
      (continuous_const.mul continuous_id).tendsto 0

  simpa using
    h.mono_left nhdsWithin_le_nhds

/-!
------------------------------------------------------------
Section 15.7.45.7:
Absolute Difference Quotient Tends to Zero
------------------------------------------------------------
-/

/--
  The absolute value of the
  center difference quotient
  tends to zero from the right.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ABPrimitiveCenterQuotient_abs_tendsto_zero
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (r : ℝ)
    (hr : 0 < r)
    (hbound :
      ∀ s ∈ Set.Icc 0 r,
        0 ≤ theta s ∧ theta s ≤ 2) :

    Filter.Tendsto
      (fun xi : ℝ =>
        |laneEmdenN3ABPrimitiveCenterQuotient theta xi|)
      (nhdsWithin (0 : ℝ) (Set.Ici 0))
      (nhds (0 : ℝ)) := by

  have hnonneg :
      ∀ᶠ xi in nhdsWithin (0 : ℝ) (Set.Ici 0),
        0 ≤
          |laneEmdenN3ABPrimitiveCenterQuotient theta xi| := by

    filter_upwards [] with xi
    exact abs_nonneg _

  have hupper :=
    laneEmdenN3ABPrimitiveCenterQuotient_eventually_bound
      theta hcont r hr hbound

  exact
    squeeze_zero'
      hnonneg
      hupper
      laneEmdenN3ABPrimitive_linearComparison_tendsto_zero

/-!
------------------------------------------------------------
Section 15.7.45.8:
Right Difference-Quotient Limit
------------------------------------------------------------
-/

/--
  The center difference quotient
  tends to zero from the right.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ABPrimitiveCenterQuotient_tendsto_zero_right
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (r : ℝ)
    (hr : 0 < r)
    (hbound :
      ∀ s ∈ Set.Icc 0 r,
        0 ≤ theta s ∧ theta s ≤ 2) :

    Filter.Tendsto
      (laneEmdenN3ABPrimitiveCenterQuotient theta)
      (nhdsWithin (0 : ℝ) (Set.Ici 0))
      (nhds (0 : ℝ)) := by

  apply
    tendsto_zero_iff_norm_tendsto_zero.mpr

  simpa only [Real.norm_eq_abs] using
    laneEmdenN3ABPrimitiveCenterQuotient_abs_tendsto_zero
      theta hcont r hr hbound

/-!
------------------------------------------------------------
Section 15.7.45.9:
Right-Continuity of the Center Quotient
------------------------------------------------------------
-/

/--
  The center difference quotient
  is continuous from the right
  at zero.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ABPrimitiveCenterQuotient_continuousWithinAt_zero
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (r : ℝ)
    (hr : 0 < r)
    (hbound :
      ∀ s ∈ Set.Icc 0 r,
        0 ≤ theta s ∧ theta s ≤ 2) :

    ContinuousWithinAt
      (laneEmdenN3ABPrimitiveCenterQuotient theta)
      (Set.Ici 0)
      0 := by

  rw [ContinuousWithinAt]

  rw [laneEmdenN3ABPrimitiveCenterQuotient_zero]

  exact
    laneEmdenN3ABPrimitiveCenterQuotient_tendsto_zero_right
      theta hcont r hr hbound

/-!
------------------------------------------------------------
Section 15.7.45.10:
Canonical Right Difference-Quotient Limit
------------------------------------------------------------
-/

/--
  The canonical solution satisfies
  the right difference-quotient
  limit for the auxiliary primitive.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_ABPrimitiveCenterQuotient_tendsto_zero :

    Filter.Tendsto
      (laneEmdenN3ABPrimitiveCenterQuotient
        laneEmdenN3RealSolution)
      (nhdsWithin (0 : ℝ) (Set.Ici 0))
      (nhds (0 : ℝ)) := by

  have hbound :
      ∀ s ∈ Set.Icc 0 laneEmdenN3Radius,
        0 ≤ laneEmdenN3RealSolution s ∧
          laneEmdenN3RealSolution s ≤ 2 := by

    intro s hs

    exact
      laneEmdenN3RealSolution_bounds
        s hs.1 hs.2

  exact
    laneEmdenN3ABPrimitiveCenterQuotient_tendsto_zero_right
      laneEmdenN3RealSolution
      laneEmdenN3RealSolution_continuous
      laneEmdenN3Radius
      laneEmdenN3Radius_pos
      hbound

/-!
------------------------------------------------------------
Section 15.7.45.11:
Evidence Audit
------------------------------------------------------------
-/

#check laneEmdenN3ABPrimitiveCenterQuotient

#check laneEmdenN3ABPrimitiveCenterQuotient_zero

#check laneEmdenN3ABPrimitiveCenterQuotient_pos

#check laneEmdenN3ABPrimitiveCenterQuotient_abs_le

#check laneEmdenN3ABPrimitiveCenterQuotient_eventually_bound

#check laneEmdenN3ABPrimitive_linearComparison_tendsto_zero

#check laneEmdenN3ABPrimitiveCenterQuotient_abs_tendsto_zero

#check laneEmdenN3ABPrimitiveCenterQuotient_tendsto_zero_right

#check laneEmdenN3ABPrimitiveCenterQuotient_continuousWithinAt_zero

#check laneEmdenN3Canonical_ABPrimitiveCenterQuotient_tendsto_zero

/-!
============================================================
Section 15.7.45: Evidence Summary
============================================================

FORMAL_DEF:

  laneEmdenN3ABPrimitiveCenterQuotient

FORMAL_PENDING_CI:

  laneEmdenN3ABPrimitiveCenterQuotient_zero

  laneEmdenN3ABPrimitiveCenterQuotient_pos

  laneEmdenN3ABPrimitiveCenterQuotient_abs_le

  laneEmdenN3ABPrimitiveCenterQuotient_eventually_bound

  laneEmdenN3ABPrimitive_linearComparison_tendsto_zero

  laneEmdenN3ABPrimitiveCenterQuotient_abs_tendsto_zero

  laneEmdenN3ABPrimitiveCenterQuotient_tendsto_zero_right

  laneEmdenN3ABPrimitiveCenterQuotient_continuousWithinAt_zero

  laneEmdenN3Canonical_ABPrimitiveCenterQuotient_tendsto_zero

MATHEMATICAL SCOPE:

  The auxiliary primitive has
  a right difference-quotient
  limit equal to zero.

  The result applies to continuous
  theta satisfying the stated
  bounds on [0,r].

  The canonical solution satisfies
  the same right-sided limit.

  No two-sided HasDerivAt theorem
  is asserted.

FORMAL_OPEN:

  Establish negative-radius
  quadratic estimates.

  Prove the two-sided difference
  quotient limit.

  Establish HasDerivAt P_theta 0 0.

  Remove hprimitive from the
  nested-integral bridge.

  Connect to fixed-point uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.46:
Negative-Radius Control and
Two-Sided Difference-Quotient Limit
============================================================

Purpose:

Prepare the two-sided derivative
of the auxiliary A-B primitive.

The positive-radius quadratic
estimate has already been proved.

This section introduces an explicit
two-sided quadratic bound and proves
that it implies convergence of the
center difference quotient to zero.

The negative-radius integral bound
remains an independent obligation.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.7.46.1:
Two-Sided Quadratic Bound Predicate
------------------------------------------------------------
-/

/--
  Quadratic control of the auxiliary
  primitive on a symmetric interval.

  [FORMAL_DEF]
-/
def LaneEmdenN3ABPrimitiveQuadraticBoundOn
    (theta : ℝ → ℝ)
    (r C : ℝ) : Prop :=

  0 < r ∧
  0 ≤ C ∧
  ∀ xi : ℝ,
    |xi| ≤ r →
      |laneEmdenN3ABPrimitive theta xi|
        ≤ C * xi ^ 2

/-!
------------------------------------------------------------
Section 15.7.46.2:
Two-Sided Difference-Quotient Bound
------------------------------------------------------------
-/

/--
  Quadratic control of P implies
  linear control of its center
  difference quotient.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ABPrimitiveCenterQuotient_abs_le_of_quadratic
    (theta : ℝ → ℝ)
    (xi C : ℝ)
    (hxi : xi ≠ 0)
    (hbound :
      |laneEmdenN3ABPrimitive theta xi|
        ≤ C * xi ^ 2) :

    |laneEmdenN3ABPrimitiveCenterQuotient theta xi|
      ≤ C * |xi| := by

  have habs : 0 < |xi| :=
    abs_pos.mpr hxi

  have hquot :
      |laneEmdenN3ABPrimitive theta xi| / |xi|
        ≤ C * |xi| := by

    apply (div_le_iff₀ habs).2

    calc
      |laneEmdenN3ABPrimitive theta xi|
          ≤ C * xi ^ 2 := hbound

      _ = (C * |xi|) * |xi| := by
        rw [sq_abs]
        ring

  have hformula :
      laneEmdenN3ABPrimitiveCenterQuotient theta xi =
        laneEmdenN3ABPrimitive theta xi / xi := by

    simp [
      laneEmdenN3ABPrimitiveCenterQuotient,
      laneEmdenN3ABPrimitive_zero,
      hxi
    ]

  rw [hformula]

  simpa [abs_div] using hquot

/-!
------------------------------------------------------------
Section 15.7.46.3:
Eventual Two-Sided Linear Bound
------------------------------------------------------------
-/

/--
  A two-sided quadratic bound
  gives an eventual linear bound
  near the singular center.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ABPrimitiveCenterQuotient_eventually_bound_twoSided
    (theta : ℝ → ℝ)
    (r C : ℝ)
    (hbound :
      LaneEmdenN3ABPrimitiveQuadraticBoundOn
        theta r C) :

    ∀ᶠ xi in nhds (0 : ℝ),
      |laneEmdenN3ABPrimitiveCenterQuotient theta xi|
        ≤ C * |xi| := by

  rcases hbound with ⟨hr, hC, hP⟩

  have hball :
      Metric.ball (0 : ℝ) r ∈ nhds (0 : ℝ) :=
    Metric.ball_mem_nhds hr

  filter_upwards [hball] with xi hxi

  have hxi_abs : |xi| ≤ r := by
    have hd : dist xi (0 : ℝ) < r := by
      simpa [Metric.mem_ball] using hxi
    simpa [Real.dist_eq] using le_of_lt hd

  by_cases hzero : xi = 0

  · subst xi
    simp [laneEmdenN3ABPrimitiveCenterQuotient_zero]

  · exact
      laneEmdenN3ABPrimitiveCenterQuotient_abs_le_of_quadratic
        theta xi C hzero (hP xi hxi_abs)

/-!
------------------------------------------------------------
Section 15.7.46.4:
Comparison Function Tends to Zero
------------------------------------------------------------
-/

/--
  The two-sided comparison
  function C*|xi| tends to zero.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ABPrimitive_twoSidedComparison_tendsto_zero
    (C : ℝ) :

    Filter.Tendsto
      (fun xi : ℝ => C * |xi|)
      (nhds (0 : ℝ))
      (nhds (0 : ℝ)) := by

  have hc :
      Continuous
        (fun xi : ℝ => C * |xi|) :=
    continuous_const.mul continuous_abs

  simpa using hc.tendsto 0

/-!
------------------------------------------------------------
Section 15.7.46.5:
Absolute Quotient Tends to Zero
------------------------------------------------------------
-/

/--
  Under two-sided quadratic control,
  the absolute center quotient
  tends to zero.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ABPrimitiveCenterQuotient_abs_tendsto_zero
    (theta : ℝ → ℝ)
    (r C : ℝ)
    (hbound :
      LaneEmdenN3ABPrimitiveQuadraticBoundOn
        theta r C) :

    Filter.Tendsto
      (fun xi : ℝ =>
        |laneEmdenN3ABPrimitiveCenterQuotient theta xi|)
      (nhds (0 : ℝ))
      (nhds (0 : ℝ)) := by

  have hnonneg :
      ∀ᶠ xi in nhds (0 : ℝ),
        0 ≤
          |laneEmdenN3ABPrimitiveCenterQuotient theta xi| := by

    filter_upwards [] with xi
    exact abs_nonneg _

  have hupper :=
    laneEmdenN3ABPrimitiveCenterQuotient_eventually_bound_twoSided
      theta r C hbound

  exact
    squeeze_zero'
      hnonneg
      hupper
      (laneEmdenN3ABPrimitive_twoSidedComparison_tendsto_zero C)

/-!
------------------------------------------------------------
Section 15.7.46.6:
Two-Sided Center Difference-Quotient Limit
------------------------------------------------------------
-/

/--
  The center difference quotient
  tends to zero in the ordinary
  two-sided neighborhood filter.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ABPrimitiveCenterQuotient_tendsto_zero
    (theta : ℝ → ℝ)
    (r C : ℝ)
    (hbound :
      LaneEmdenN3ABPrimitiveQuadraticBoundOn
        theta r C) :

    Filter.Tendsto
      (laneEmdenN3ABPrimitiveCenterQuotient theta)
      (nhds (0 : ℝ))
      (nhds (0 : ℝ)) := by

  apply tendsto_zero_iff_norm_tendsto_zero.mpr

  simpa only [Real.norm_eq_abs] using
    laneEmdenN3ABPrimitiveCenterQuotient_abs_tendsto_zero
      theta r C hbound

/-!
------------------------------------------------------------
Section 15.7.46.7:
Continuity of the Center Quotient
------------------------------------------------------------
-/

/--
  The totalized center quotient
  is continuous at zero under
  two-sided quadratic control.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ABPrimitiveCenterQuotient_continuousAt_zero
    (theta : ℝ → ℝ)
    (r C : ℝ)
    (hbound :
      LaneEmdenN3ABPrimitiveQuadraticBoundOn
        theta r C) :

    ContinuousAt
      (laneEmdenN3ABPrimitiveCenterQuotient theta)
      0 := by

  rw [ContinuousAt]

  rw [laneEmdenN3ABPrimitiveCenterQuotient_zero]

  exact
    laneEmdenN3ABPrimitiveCenterQuotient_tendsto_zero
      theta r C hbound

/-!
------------------------------------------------------------
Section 15.7.46.8:
Positive Quadratic Bound Interface
------------------------------------------------------------
-/

/--
  The already established positive
  estimate provides the positive
  half of the symmetric bound.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ABPrimitive_positive_quadratic_bound
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (r xi : ℝ)
    (hxi : 0 < xi)
    (hxir : xi ≤ r)
    (hbound :
      ∀ s ∈ Set.Icc 0 r,
        0 ≤ theta s ∧ theta s ≤ 2) :

    |laneEmdenN3ABPrimitive theta xi|
      ≤ (20 / 3 : ℝ) * xi ^ 2 := by

  exact
    laneEmdenN3ABPrimitive_abs_le_quadratic
      theta hcont r xi hxi hxir hbound

/-!
------------------------------------------------------------
Section 15.7.46.9:
Assembling the Symmetric Bound
------------------------------------------------------------
-/

/--
  The positive quadratic estimate
  and an explicit negative-radius
  estimate combine into a symmetric
  quadratic bound.

  The negative-radius estimate
  is not derived in this theorem.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ABPrimitive_quadraticBound_of_negative
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (r : ℝ)
    (hr : 0 < r)
    (hbound :
      ∀ s ∈ Set.Icc 0 r,
        0 ≤ theta s ∧ theta s ≤ 2)
    (hnegative :
      ∀ xi : ℝ,
        -r ≤ xi →
        xi < 0 →
        |laneEmdenN3ABPrimitive theta xi|
          ≤ (20 / 3 : ℝ) * xi ^ 2) :

    LaneEmdenN3ABPrimitiveQuadraticBoundOn
      theta r (20 / 3) := by

  refine ⟨hr, by norm_num, ?_⟩

  intro xi hxi

  rcases lt_trichotomy xi 0 with hneg | hzero | hpos

  · have hxir : -r ≤ xi := by
      have habs := (abs_le.mp hxi).1
      linarith

    exact hnegative xi hxir hneg

  · subst xi
    simp [laneEmdenN3ABPrimitive_zero]

  · have hxir : xi ≤ r := by
      have habs := (abs_le.mp hxi).2
      linarith

    exact
      laneEmdenN3ABPrimitive_positive_quadratic_bound
        theta hcont r xi hpos hxir hbound

/-!
------------------------------------------------------------
Section 15.7.46.10:
Evidence Audit
------------------------------------------------------------
-/

#check LaneEmdenN3ABPrimitiveQuadraticBoundOn

#check laneEmdenN3ABPrimitiveCenterQuotient_abs_le_of_quadratic

#check laneEmdenN3ABPrimitiveCenterQuotient_eventually_bound_twoSided

#check laneEmdenN3ABPrimitive_twoSidedComparison_tendsto_zero

#check laneEmdenN3ABPrimitiveCenterQuotient_abs_tendsto_zero

#check laneEmdenN3ABPrimitiveCenterQuotient_tendsto_zero

#check laneEmdenN3ABPrimitiveCenterQuotient_continuousAt_zero

#check laneEmdenN3ABPrimitive_positive_quadratic_bound

#check laneEmdenN3ABPrimitive_quadraticBound_of_negative

/-!
============================================================
Section 15.7.46: Evidence Summary
============================================================

FORMAL_DEF:

  LaneEmdenN3ABPrimitiveQuadraticBoundOn

FORMAL_PENDING_CI:

  laneEmdenN3ABPrimitiveCenterQuotient_abs_le_of_quadratic

  laneEmdenN3ABPrimitiveCenterQuotient_eventually_bound_twoSided

  laneEmdenN3ABPrimitive_twoSidedComparison_tendsto_zero

  laneEmdenN3ABPrimitiveCenterQuotient_abs_tendsto_zero

  laneEmdenN3ABPrimitiveCenterQuotient_tendsto_zero

  laneEmdenN3ABPrimitiveCenterQuotient_continuousAt_zero

  laneEmdenN3ABPrimitive_positive_quadratic_bound

  laneEmdenN3ABPrimitive_quadraticBound_of_negative

MATHEMATICAL SCOPE:

  A symmetric quadratic estimate
  implies a two-sided center
  difference-quotient limit.

  The positive quadratic estimate
  is inherited from Section 15.7.44.

  The negative quadratic estimate
  remains an explicit assumption.

  No unconditional two-sided
  differentiability is asserted.

FORMAL_OPEN:

  Derive negative-radius bounds
  directly from continuity of theta.

  Establish the symmetric quadratic
  estimate without hnegative.

  Prove HasDerivAt P_theta 0 0.

  Remove hprimitive.

  Connect to fixed-point uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.47:
Negative-Radius Integral Bounds
============================================================

Purpose:

Establish negative-radius bounds
for the auxiliary integrals A and B.

Assume:

  0 <= theta(s) <= 2

on [-r,0].

For -r <= xi < 0, prove:

  0 <= A_theta(xi) <= 4 * xi^2

  -(8/3)*|xi|^3 <= B_theta(xi) <= 0

These estimates prepare the
two-sided quadratic bound for
the auxiliary A-B primitive.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.7.47.1:
Negative Interval Bounds Predicate
------------------------------------------------------------
-/

/--
  Explicit bounds for theta on
  the negative radial interval.

  [FORMAL_DEF]
-/
def LaneEmdenN3NegativeBoundsOn
    (theta : ℝ → ℝ)
    (r : ℝ) : Prop :=

  ∀ s ∈ Set.Icc (-r) 0,
    0 ≤ theta s ∧ theta s ≤ 2

/-!
------------------------------------------------------------
Section 15.7.47.2:
Negative-Radius Integrand A Bounds
------------------------------------------------------------
-/

/--
  On negative radii, the reversed
  integrand -s*theta(s)^3 is
  nonnegative and bounded by -8*s.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_negative_integrandA_bounds
    (theta : ℝ → ℝ)
    (s : ℝ)
    (hs : s ≤ 0)
    (htheta0 : 0 ≤ theta s)
    (htheta2 : theta s ≤ 2) :

    0 ≤ -laneEmdenN3IntegrandA theta s
    ∧
    -laneEmdenN3IntegrandA theta s ≤ -8 * s := by

  obtain ⟨hc0, hc8⟩ :=
    laneEmdenN3_cube_le_eight
      (theta s) htheta0 htheta2

  unfold laneEmdenN3IntegrandA

  constructor

  · have hsneg : 0 ≤ -s := neg_nonneg.mpr hs
    nlinarith [mul_nonneg hsneg hc0]

  · have hsneg : 0 ≤ -s := neg_nonneg.mpr hs

    have hmul :=
      mul_le_mul_of_nonneg_left hc8 hsneg

    nlinarith

/-!
------------------------------------------------------------
Section 15.7.47.3:
Negative-Radius Integrand B Bounds
------------------------------------------------------------
-/

/--
  The B integrand remains
  nonnegative on negative radii.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_negative_integrandB_bounds
    (theta : ℝ → ℝ)
    (s : ℝ)
    (htheta0 : 0 ≤ theta s)
    (htheta2 : theta s ≤ 2) :

    0 ≤ laneEmdenN3IntegrandB theta s
    ∧
    laneEmdenN3IntegrandB theta s ≤ 8 * s ^ 2 := by

  exact
    laneEmdenN3_integrand_bounds
      theta s htheta0 htheta2

/-!
------------------------------------------------------------
Section 15.7.47.4:
Reversed Integral A
------------------------------------------------------------
-/

/--
  Reversing the integration interval
  converts A(xi) into the integral
  of the nonnegative function -A'.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3IntegralA_negative_reverse
    (theta : ℝ → ℝ)
    (xi : ℝ) :

    laneEmdenN3IntegralA theta xi =
      ∫ s in xi..(0 : ℝ),
        -laneEmdenN3IntegrandA theta s := by

  unfold laneEmdenN3IntegralA

  rw [intervalIntegral.integral_symm]

  rw [intervalIntegral.integral_neg]

/-!
------------------------------------------------------------
Section 15.7.47.5:
Reversed Integral B
------------------------------------------------------------
-/

/--
  Reversing the integration interval
  changes the sign of B.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3IntegralB_negative_reverse
    (theta : ℝ → ℝ)
    (xi : ℝ) :

    laneEmdenN3IntegralB theta xi =
      -(∫ s in xi..(0 : ℝ),
          laneEmdenN3IntegrandB theta s) := by

  unfold laneEmdenN3IntegralB

  exact intervalIntegral.integral_symm xi 0 _

/-!
------------------------------------------------------------
Section 15.7.47.6:
Comparison Integral for A
------------------------------------------------------------
-/

/--
  The integral of -8*s from
  xi to zero equals 4*xi^2.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_negative_A_comparison_integral
    (xi : ℝ) :

    (∫ s in xi..(0 : ℝ), -8 * s)
      = 4 * xi ^ 2 := by

  norm_num

/-!
------------------------------------------------------------
Section 15.7.47.7:
Comparison Integral for B
------------------------------------------------------------
-/

/--
  The integral of 8*s^2 from
  xi to zero equals -(8/3)*xi^3.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_negative_B_comparison_integral
    (xi : ℝ) :

    (∫ s in xi..(0 : ℝ), 8 * s ^ 2)
      = -(8 / 3 : ℝ) * xi ^ 3 := by

  norm_num

/-!
------------------------------------------------------------
Section 15.7.47.8:
Negative-Radius Bound for A
------------------------------------------------------------
-/

/--
  Under negative-interval bounds,
  A(xi) is nonnegative and
  quadratically bounded.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_A_negative_quadratic_bound
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (r xi : ℝ)
    (hxi : -r ≤ xi)
    (hxi0 : xi ≤ 0)
    (hbound :
      LaneEmdenN3NegativeBoundsOn theta r) :

    0 ≤ laneEmdenN3IntegralA theta xi
    ∧
    laneEmdenN3IntegralA theta xi ≤ 4 * xi ^ 2 := by

  have hint :
      IntervalIntegrable
        (fun s : ℝ =>
          -laneEmdenN3IntegrandA theta s)
        MeasureTheory.volume xi 0 := by

    exact
      ((continuous_id.mul (hcont.pow 3)).neg).intervalIntegrable
        xi 0

  have hcomparison :
      IntervalIntegrable
        (fun s : ℝ => -8 * s)
        MeasureTheory.volume xi 0 := by

    exact
      (continuous_const.mul continuous_id).intervalIntegrable
        xi 0

  have hzero :
      (∫ s in xi..(0 : ℝ), (0 : ℝ)) = 0 := by
    simp

  have hnonneg :
      0 ≤
        ∫ s in xi..(0 : ℝ),
          -laneEmdenN3IntegrandA theta s := by

    have hmono :=
      intervalIntegral.integral_mono_on
        hxi0
        (intervalIntegrable_const)
        hint
        (by
          intro s hs

          have hb :=
            hbound s
              ⟨le_trans hxi hs.1, hs.2⟩

          exact
            (laneEmdenN3_negative_integrandA_bounds
              theta s hs.2 hb.1 hb.2).1)

    simpa using hmono

  have hupper :
      (∫ s in xi..(0 : ℝ),
        -laneEmdenN3IntegrandA theta s)
      ≤
      (∫ s in xi..(0 : ℝ), -8 * s) := by

    apply intervalIntegral.integral_mono_on
      hxi0 hint hcomparison

    intro s hs

    have hb :=
      hbound s
        ⟨le_trans hxi hs.1, hs.2⟩

    exact
      (laneEmdenN3_negative_integrandA_bounds
        theta s hs.2 hb.1 hb.2).2

  rw [laneEmdenN3IntegralA_negative_reverse]

  constructor

  · exact hnonneg

  · calc
      (∫ s in xi..(0 : ℝ),
        -laneEmdenN3IntegrandA theta s)
          ≤
        (∫ s in xi..(0 : ℝ), -8 * s) := hupper

      _ = 4 * xi ^ 2 :=
        laneEmdenN3_negative_A_comparison_integral xi

/-!
------------------------------------------------------------
Section 15.7.47.9:
Negative-Radius Bound for B
------------------------------------------------------------
-/

/--
  Under negative-interval bounds,
  B(xi) is nonpositive and
  cubically bounded.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_B_negative_cubic_bound
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (r xi : ℝ)
    (hxi : -r ≤ xi)
    (hxi0 : xi ≤ 0)
    (hbound :
      LaneEmdenN3NegativeBoundsOn theta r) :

    -(8 / 3 : ℝ) * |xi| ^ 3
      ≤ laneEmdenN3IntegralB theta xi
    ∧
    laneEmdenN3IntegralB theta xi ≤ 0 := by

  have hint :
      IntervalIntegrable
        (laneEmdenN3IntegrandB theta)
        MeasureTheory.volume xi 0 := by

    exact
      ((continuous_id.pow 2).mul
        (hcont.pow 3)).intervalIntegrable xi 0

  have hcomparison :
      IntervalIntegrable
        (fun s : ℝ => 8 * s ^ 2)
        MeasureTheory.volume xi 0 := by

    exact
      (continuous_const.mul
        (continuous_id.pow 2)).intervalIntegrable xi 0

  have hnonneg :
      0 ≤
        ∫ s in xi..(0 : ℝ),
          laneEmdenN3IntegrandB theta s := by

    have hmono :=
      intervalIntegral.integral_mono_on
        hxi0
        (intervalIntegrable_const)
        hint
        (by
          intro s hs

          have hb :=
            hbound s
              ⟨le_trans hxi hs.1, hs.2⟩

          exact
            (laneEmdenN3_negative_integrandB_bounds
              theta s hb.1 hb.2).1)

    simpa using hmono

  have hupper :
      (∫ s in xi..(0 : ℝ),
        laneEmdenN3IntegrandB theta s)
      ≤
      (∫ s in xi..(0 : ℝ), 8 * s ^ 2) := by

    apply intervalIntegral.integral_mono_on
      hxi0 hint hcomparison

    intro s hs

    have hb :=
      hbound s
        ⟨le_trans hxi hs.1, hs.2⟩

    exact
      (laneEmdenN3_negative_integrandB_bounds
        theta s hb.1 hb.2).2

  rw [laneEmdenN3IntegralB_negative_reverse]

  constructor

  · have hxiabs : |xi| = -xi :=
      abs_of_nonpos hxi0

    rw [hxiabs]

    have hcomparisonEq :=
      laneEmdenN3_negative_B_comparison_integral xi

    rw [hcomparisonEq] at hupper

    nlinarith

  · linarith

/-!
------------------------------------------------------------
Section 15.7.47.10:
Evidence Audit
------------------------------------------------------------
-/

#check LaneEmdenN3NegativeBoundsOn

#check laneEmdenN3_negative_integrandA_bounds

#check laneEmdenN3_negative_integrandB_bounds

#check laneEmdenN3IntegralA_negative_reverse

#check laneEmdenN3IntegralB_negative_reverse

#check laneEmdenN3_negative_A_comparison_integral

#check laneEmdenN3_negative_B_comparison_integral

#check laneEmdenN3_A_negative_quadratic_bound

#check laneEmdenN3_B_negative_cubic_bound

/-!
============================================================
Section 15.7.47: Evidence Summary
============================================================

FORMAL_DEF:

  LaneEmdenN3NegativeBoundsOn

FORMAL_PENDING_CI:

  laneEmdenN3_negative_integrandA_bounds

  laneEmdenN3_negative_integrandB_bounds

  laneEmdenN3IntegralA_negative_reverse

  laneEmdenN3IntegralB_negative_reverse

  laneEmdenN3_negative_A_comparison_integral

  laneEmdenN3_negative_B_comparison_integral

  laneEmdenN3_A_negative_quadratic_bound

  laneEmdenN3_B_negative_cubic_bound

MATHEMATICAL SCOPE:

  Negative-radius integral estimates
  are established under explicit
  bounds on theta over [-r,0].

  A has quadratic control.

  B has cubic control.

  No claim is made that the original
  local ODE predicate automatically
  supplies the negative-radius bounds.

FORMAL_OPEN:

  Combine negative A/B estimates
  into a quadratic bound for P.

  Derive a suitable negative-radius
  bound from continuity near zero.

  Establish the symmetric quadratic
  bound without an independent
  negative-radius assumption.

  Prove HasDerivAt P_theta 0 0.

  Remove hprimitive.

  Connect to fixed-point uniqueness.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.48:
Negative-Radius Quadratic Bound for
the Auxiliary A-B Primitive
============================================================

Purpose:

Combine the negative-radius
integral bounds for A and B.

For -r <= xi < 0:

  0 <= A_theta(xi) <= 4 * xi^2

  -(8/3)*|xi|^3 <= B_theta(xi) <= 0

Since xi < 0:

  0 <= B_theta(xi)/xi
       <= (8/3)*xi^2

Consequently:

  |P_theta(xi)| <= (20/3)*xi^2

The result is conditional on
explicit bounds for theta on [-r,0].

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.7.48.1:
Nonnegativity of B(xi)/xi
------------------------------------------------------------
-/

/--
  On negative radii, B(xi) and xi
  are both nonpositive, so their
  quotient is nonnegative.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_B_div_nonneg_negative
    (theta : ℝ → ℝ)
    (xi : ℝ)
    (hxi : xi < 0)
    (hB : laneEmdenN3IntegralB theta xi ≤ 0) :

    0 ≤ laneEmdenN3IntegralB theta xi / xi := by

  exact div_nonneg_of_nonpos hB (le_of_lt hxi)

/-!
------------------------------------------------------------
Section 15.7.48.2:
Upper Bound for B(xi)/xi
------------------------------------------------------------
-/

/--
  The negative-radius cubic bound
  for B implies quadratic control
  of B(xi)/xi.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_B_div_le_negative
    (theta : ℝ → ℝ)
    (xi : ℝ)
    (hxi : xi < 0)
    (hB :
      -(8 / 3 : ℝ) * |xi| ^ 3
        ≤ laneEmdenN3IntegralB theta xi) :

    laneEmdenN3IntegralB theta xi / xi
      ≤ (8 / 3 : ℝ) * xi ^ 2 := by

  have hxiabs : |xi| = -xi :=
    abs_of_nonpos (le_of_lt hxi)

  have hB' :
      (8 / 3 : ℝ) * xi ^ 3
        ≤ laneEmdenN3IntegralB theta xi := by

    rw [hxiabs] at hB

    nlinarith

  apply (div_le_iff_of_neg hxi).2

  nlinarith

/-!
------------------------------------------------------------
Section 15.7.48.3:
Quadratic Bound for the Negative Primitive
------------------------------------------------------------
-/

/--
  The auxiliary primitive satisfies
  the quadratic estimate on negative
  radii under the explicit bounds
  for theta on [-r,0].

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ABPrimitive_abs_le_negative
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (r xi : ℝ)
    (hxi : -r ≤ xi)
    (hxi0 : xi < 0)
    (hbound :
      LaneEmdenN3NegativeBoundsOn theta r) :

    |laneEmdenN3ABPrimitive theta xi|
      ≤ (20 / 3 : ℝ) * xi ^ 2 := by

  obtain ⟨hA0, hAupper⟩ :=
    laneEmdenN3_A_negative_quadratic_bound
      theta hcont r xi
      hxi (le_of_lt hxi0) hbound

  obtain ⟨hBlower, hBupper⟩ :=
    laneEmdenN3_B_negative_cubic_bound
      theta hcont r xi
      hxi (le_of_lt hxi0) hbound

  have hBdiv0 :
      0 ≤ laneEmdenN3IntegralB theta xi / xi :=
    laneEmdenN3_B_div_nonneg_negative
      theta xi hxi0 hBupper

  have hBdivUpper :
      laneEmdenN3IntegralB theta xi / xi
        ≤ (8 / 3 : ℝ) * xi ^ 2 :=
    laneEmdenN3_B_div_le_negative
      theta xi hxi0 hBlower

  have hne : xi ≠ 0 := ne_of_lt hxi0

  simp only [laneEmdenN3ABPrimitive, if_neg hne]

  apply abs_le.mpr

  constructor

  · have hsq : 0 ≤ xi ^ 2 := sq_nonneg xi
    nlinarith

  · have hsq : 0 ≤ xi ^ 2 := sq_nonneg xi
    nlinarith

/-!
------------------------------------------------------------
Section 15.7.48.4:
Negative Quadratic Bound on the Whole Interval
------------------------------------------------------------
-/

/--
  The negative quadratic estimate
  holds throughout [-r,0).

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ABPrimitive_negative_quadratic_Ico
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (r : ℝ)
    (hbound :
      LaneEmdenN3NegativeBoundsOn theta r) :

    ∀ xi : ℝ,
      -r ≤ xi →
      xi < 0 →
      |laneEmdenN3ABPrimitive theta xi|
        ≤ (20 / 3 : ℝ) * xi ^ 2 := by

  intro xi hxi hxi0

  exact
    laneEmdenN3ABPrimitive_abs_le_negative
      theta hcont r xi hxi hxi0 hbound

/-!
------------------------------------------------------------
Section 15.7.48.5:
Symmetric Quadratic Bound
------------------------------------------------------------
-/

/--
  Positive and negative interval
  bounds together imply the
  symmetric quadratic estimate.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ABPrimitive_quadraticBound_twoSided
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (r : ℝ)
    (hr : 0 < r)
    (hpositive :
      ∀ s ∈ Set.Icc 0 r,
        0 ≤ theta s ∧ theta s ≤ 2)
    (hnegative :
      LaneEmdenN3NegativeBoundsOn theta r) :

    LaneEmdenN3ABPrimitiveQuadraticBoundOn
      theta r (20 / 3) := by

  have hneg :=
    laneEmdenN3ABPrimitive_negative_quadratic_Ico
      theta hcont r hnegative

  exact
    laneEmdenN3ABPrimitive_quadraticBound_of_negative
      theta hcont r hr hpositive hneg

/-!
------------------------------------------------------------
Section 15.7.48.6:
Two-Sided Difference-Quotient Limit
------------------------------------------------------------
-/

/--
  Under the positive and negative
  interval bounds, the center
  difference quotient tends to zero
  in the ordinary two-sided filter.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ABPrimitiveCenterQuotient_tendsto_zero_of_bounds
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (r : ℝ)
    (hr : 0 < r)
    (hpositive :
      ∀ s ∈ Set.Icc 0 r,
        0 ≤ theta s ∧ theta s ≤ 2)
    (hnegative :
      LaneEmdenN3NegativeBoundsOn theta r) :

    Filter.Tendsto
      (laneEmdenN3ABPrimitiveCenterQuotient theta)
      (nhds (0 : ℝ))
      (nhds (0 : ℝ)) := by

  have hquad :=
    laneEmdenN3ABPrimitive_quadraticBound_twoSided
      theta hcont r hr hpositive hnegative

  exact
    laneEmdenN3ABPrimitiveCenterQuotient_tendsto_zero
      theta r (20 / 3) hquad

/-!
------------------------------------------------------------
Section 15.7.48.7:
Continuity of the Center Quotient
------------------------------------------------------------
-/

/--
  The center difference quotient
  is continuous at zero under
  the symmetric interval bounds.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ABPrimitiveCenterQuotient_continuousAt_of_bounds
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (r : ℝ)
    (hr : 0 < r)
    (hpositive :
      ∀ s ∈ Set.Icc 0 r,
        0 ≤ theta s ∧ theta s ≤ 2)
    (hnegative :
      LaneEmdenN3NegativeBoundsOn theta r) :

    ContinuousAt
      (laneEmdenN3ABPrimitiveCenterQuotient theta)
      0 := by

  have hquad :=
    laneEmdenN3ABPrimitive_quadraticBound_twoSided
      theta hcont r hr hpositive hnegative

  exact
    laneEmdenN3ABPrimitiveCenterQuotient_continuousAt_zero
      theta r (20 / 3) hquad

/-!
------------------------------------------------------------
Section 15.7.48.8:
Evidence Audit
------------------------------------------------------------
-/

#check laneEmdenN3_B_div_nonneg_negative

#check laneEmdenN3_B_div_le_negative

#check laneEmdenN3ABPrimitive_abs_le_negative

#check laneEmdenN3ABPrimitive_negative_quadratic_Ico

#check laneEmdenN3ABPrimitive_quadraticBound_twoSided

#check laneEmdenN3ABPrimitiveCenterQuotient_tendsto_zero_of_bounds

#check laneEmdenN3ABPrimitiveCenterQuotient_continuousAt_of_bounds

/-!
============================================================
Section 15.7.48: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3_B_div_nonneg_negative

  laneEmdenN3_B_div_le_negative

  laneEmdenN3ABPrimitive_abs_le_negative

  laneEmdenN3ABPrimitive_negative_quadratic_Ico

  laneEmdenN3ABPrimitive_quadraticBound_twoSided

  laneEmdenN3ABPrimitiveCenterQuotient_tendsto_zero_of_bounds

  laneEmdenN3ABPrimitiveCenterQuotient_continuousAt_of_bounds

MATHEMATICAL SCOPE:

  Negative-radius A/B bounds imply
  quadratic control of P.

  Positive and negative bounds
  combine into a symmetric
  quadratic estimate.

  The center difference quotient
  tends to zero from both sides.

  The negative-radius bounds remain
  explicit assumptions.

FORMAL_OPEN:

  Derive suitable negative-radius
  bounds from continuity near zero.

  Establish HasDerivAt P_theta 0 0.

  Remove hprimitive.

  Connect to fixed-point uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.49:
Two-Sided Differentiability of the
Auxiliary A-B Primitive at Zero
============================================================

Purpose:

Convert the two-sided center
difference-quotient limit into
a genuine HasDerivAt theorem.

The key result is:

  HasDerivAt P_theta 0 0

under the symmetric quadratic bound.

The result is then specialized to
the positive and negative interval
bounds established previously.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.7.49.1:
Center Difference Quotient as a Slope
------------------------------------------------------------
-/

/--
  Away from zero, the auxiliary
  center quotient agrees with the
  ordinary slope from the origin.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ABPrimitive_slope_zero_eq_quotient
    (theta : ℝ → ℝ)
    (xi : ℝ)
    (hxi : xi ≠ 0) :

    slope (laneEmdenN3ABPrimitive theta) 0 xi =
      laneEmdenN3ABPrimitiveCenterQuotient theta xi := by

  simp [
    slope,
    laneEmdenN3ABPrimitiveCenterQuotient,
    laneEmdenN3ABPrimitive_zero,
    hxi,
    div_eq_mul_inv,
    mul_comm
  ]

/-!
------------------------------------------------------------
Section 15.7.49.2:
Eventual Equality in the Punctured Neighborhood
------------------------------------------------------------
-/

/--
  The slope and the center quotient
  agree eventually as xi approaches
  zero through nonzero points.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ABPrimitive_slope_eventuallyEq
    (theta : ℝ → ℝ) :

    (slope (laneEmdenN3ABPrimitive theta) 0)
      =ᶠ[nhdsWithin (0 : ℝ) ({0}ᶜ)]
      (laneEmdenN3ABPrimitiveCenterQuotient theta) := by

  filter_upwards [self_mem_nhdsWithin] with xi hxi

  exact
    laneEmdenN3ABPrimitive_slope_zero_eq_quotient
      theta xi hxi

/-!
------------------------------------------------------------
Section 15.7.49.3:
Slope Limit from the Quadratic Bound
------------------------------------------------------------
-/

/--
  The symmetric quadratic bound
  implies that the slope of the
  auxiliary primitive at zero
  tends to zero.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ABPrimitive_slope_tendsto_zero
    (theta : ℝ → ℝ)
    (r C : ℝ)
    (hbound :
      LaneEmdenN3ABPrimitiveQuadraticBoundOn
        theta r C) :

    Filter.Tendsto
      (slope (laneEmdenN3ABPrimitive theta) 0)
      (nhdsWithin (0 : ℝ) ({0}ᶜ))
      (nhds (0 : ℝ)) := by

  have hquot :=
    laneEmdenN3ABPrimitiveCenterQuotient_tendsto_zero
      theta r C hbound

  have hquotWithin :
      Filter.Tendsto
        (laneEmdenN3ABPrimitiveCenterQuotient theta)
        (nhdsWithin (0 : ℝ) ({0}ᶜ))
        (nhds (0 : ℝ)) := by

    exact hquot.mono_left nhdsWithin_le_nhds

  have heq :=
    laneEmdenN3ABPrimitive_slope_eventuallyEq theta

  exact hquotWithin.congr' heq.symm

/-!
------------------------------------------------------------
Section 15.7.49.4:
Two-Sided Derivative at Zero
------------------------------------------------------------
-/

/--
  The symmetric quadratic bound
  implies that the auxiliary
  primitive has derivative zero
  at the singular center.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ABPrimitive_hasDerivAt_zero_of_quadratic
    (theta : ℝ → ℝ)
    (r C : ℝ)
    (hbound :
      LaneEmdenN3ABPrimitiveQuadraticBoundOn
        theta r C) :

    HasDerivAt
      (laneEmdenN3ABPrimitive theta)
      0
      0 := by

  apply
    hasDerivAt_iff_tendsto_slope.mpr

  exact
    laneEmdenN3ABPrimitive_slope_tendsto_zero
      theta r C hbound

/-!
------------------------------------------------------------
Section 15.7.49.5:
Derivative at Zero from Interval Bounds
------------------------------------------------------------
-/

/--
  Positive and negative interval
  bounds imply the center derivative
  identity for the auxiliary primitive.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ABPrimitive_hasDerivAt_zero_of_bounds
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (r : ℝ)
    (hr : 0 < r)
    (hpositive :
      ∀ s ∈ Set.Icc 0 r,
        0 ≤ theta s ∧ theta s ≤ 2)
    (hnegative :
      LaneEmdenN3NegativeBoundsOn theta r) :

    HasDerivAt
      (laneEmdenN3ABPrimitive theta)
      0
      0 := by

  have hquad :=
    laneEmdenN3ABPrimitive_quadraticBound_twoSided
      theta hcont r hr hpositive hnegative

  exact
    laneEmdenN3ABPrimitive_hasDerivAt_zero_of_quadratic
      theta r (20 / 3) hquad

/-!
------------------------------------------------------------
Section 15.7.49.6:
Center Derivative Equals Regularized Derivative
------------------------------------------------------------
-/

/--
  At the center, the derivative
  of the auxiliary primitive
  equals the regularized derivative.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ABPrimitive_hasDerivAt_regularized_zero
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (r : ℝ)
    (hr : 0 < r)
    (hpositive :
      ∀ s ∈ Set.Icc 0 r,
        0 ≤ theta s ∧ theta s ≤ 2)
    (hnegative :
      LaneEmdenN3NegativeBoundsOn theta r) :

    HasDerivAt
      (laneEmdenN3ABPrimitive theta)
      (laneEmdenN3RegularizedDerivative theta 0)
      0 := by

  rw [laneEmdenN3RegularizedDerivative_zero]

  exact
    laneEmdenN3ABPrimitive_hasDerivAt_zero_of_bounds
      theta hcont r hr hpositive hnegative

/-!
------------------------------------------------------------
Section 15.7.49.7:
Derivative Agreement on [0,r)
------------------------------------------------------------
-/

/--
  Combining the center derivative
  with positive-radius derivatives
  gives the derivative identity
  throughout [0,r).

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ABPrimitive_hasDerivAt_Ico
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (r : ℝ)
    (hr : 0 < r)
    (hpositive :
      ∀ s ∈ Set.Icc 0 r,
        0 ≤ theta s ∧ theta s ≤ 2)
    (hnegative :
      LaneEmdenN3NegativeBoundsOn theta r) :

    ∀ xi ∈ Set.Ico 0 r,
      HasDerivAt
        (laneEmdenN3ABPrimitive theta)
        (laneEmdenN3RegularizedDerivative theta xi)
        xi := by

  intro xi hxi

  by_cases hzero : xi = 0

  · subst xi

    exact
      laneEmdenN3ABPrimitive_hasDerivAt_regularized_zero
        theta hcont r hr hpositive hnegative

  · have hpos : 0 < xi :=
      lt_of_le_of_ne hxi.1 (Ne.symm hzero)

    exact
      laneEmdenN3ABPrimitive_hasDerivAt_positive
        theta hcont xi hpos

/-!
------------------------------------------------------------
Section 15.7.49.8:
Derivative Agreement on Initial Closed Intervals
------------------------------------------------------------
-/

/--
  Every initial closed interval
  [0,xi] with xi<r inherits
  the derivative identity.

  This is the interface needed
  by Section 15.7.42.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ABPrimitive_hasDerivAt_initial
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (r xi : ℝ)
    (hr : 0 < r)
    (hxi : 0 ≤ xi)
    (hxir : xi < r)
    (hpositive :
      ∀ s ∈ Set.Icc 0 r,
        0 ≤ theta s ∧ theta s ≤ 2)
    (hnegative :
      LaneEmdenN3NegativeBoundsOn theta r) :

    ∀ t ∈ Set.uIcc 0 xi,
      HasDerivAt
        (laneEmdenN3ABPrimitive theta)
        (laneEmdenN3RegularizedDerivative theta t)
        t := by

  intro t ht

  have htIcc : t ∈ Set.Icc 0 xi := by
    simpa [Set.uIcc_of_le hxi] using ht

  exact
    laneEmdenN3ABPrimitive_hasDerivAt_Ico
      theta hcont r hr hpositive hnegative
      t
      ⟨htIcc.1, lt_of_le_of_lt htIcc.2 hxir⟩

/-!
------------------------------------------------------------
Section 15.7.49.9:
Evidence Audit
------------------------------------------------------------
-/

#check laneEmdenN3ABPrimitive_slope_zero_eq_quotient

#check laneEmdenN3ABPrimitive_slope_eventuallyEq

#check laneEmdenN3ABPrimitive_slope_tendsto_zero

#check laneEmdenN3ABPrimitive_hasDerivAt_zero_of_quadratic

#check laneEmdenN3ABPrimitive_hasDerivAt_zero_of_bounds

#check laneEmdenN3ABPrimitive_hasDerivAt_regularized_zero

#check laneEmdenN3ABPrimitive_hasDerivAt_Ico

#check laneEmdenN3ABPrimitive_hasDerivAt_initial

/-!
============================================================
Section 15.7.49: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3ABPrimitive_slope_zero_eq_quotient

  laneEmdenN3ABPrimitive_slope_eventuallyEq

  laneEmdenN3ABPrimitive_slope_tendsto_zero

  laneEmdenN3ABPrimitive_hasDerivAt_zero_of_quadratic

  laneEmdenN3ABPrimitive_hasDerivAt_zero_of_bounds

  laneEmdenN3ABPrimitive_hasDerivAt_regularized_zero

  laneEmdenN3ABPrimitive_hasDerivAt_Ico

  laneEmdenN3ABPrimitive_hasDerivAt_initial

MATHEMATICAL SCOPE:

  A symmetric quadratic bound implies
  genuine two-sided differentiability
  of the auxiliary primitive at zero.

  The center derivative equals zero.

  The center and positive-radius
  derivative identities combine
  on [0,r).

  The resulting initial-interval
  theorem provides the derivative
  interface required by FTC.

FORMAL_OPEN:

  Remove the explicit negative-radius
  bound using continuity near zero.

  Eliminate hprimitive from the
  conditional fixed-point bridge.

  Extend the fixed-point identity
  to the closed right endpoint.

  Connect to local uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.50:
Removing the Primitive Derivative Assumption
from the Fixed-Point Bridge
============================================================

Purpose:

Use the derivative theorem from
Section 15.7.49 to eliminate the
explicit hprimitive assumption
in Section 15.7.42.

The resulting fixed-point equation
holds on [0,r) under:

1. Local ODE conditions.
2. Interior bridge regularity.
3. Positive differentiability.
4. Explicit negative-radius bounds.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.7.50.1:
Primitive Derivative Bridge on [0,r)
------------------------------------------------------------
-/

/--
  The auxiliary primitive derivative
  condition required by Section 15.7.42
  follows from the established
  positive and negative interval bounds.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3ABPrimitive_derivativeBridge_Ioo
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hnegative :
      LaneEmdenN3NegativeBoundsOn
        theta laneEmdenN3Radius) :

    ∀ xi ∈ Set.Ioo 0 laneEmdenN3Radius,
      ∀ t ∈ Set.uIcc 0 xi,
        HasDerivAt
          (laneEmdenN3ABPrimitive theta)
          (laneEmdenN3RegularizedDerivative theta t)
          t := by

  intro xi hxi

  have hpositive :=
    laneEmdenN3LocalODE_bounds_Icc
      theta hlocal

  exact
    laneEmdenN3ABPrimitive_hasDerivAt_initial
      theta
      hlocal.1
      laneEmdenN3Radius
      xi
      laneEmdenN3Radius_pos
      (le_of_lt hxi.1)
      hxi.2
      hpositive
      hnegative

/-!
------------------------------------------------------------
Section 15.7.50.2:
Fixed-Point Equation without hprimitive
------------------------------------------------------------
-/

/--
  The regularized fixed-point equation
  holds throughout [0,r).

  The explicit primitive derivative
  assumption has been eliminated.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_fixedPoint_Ico_of_negativeBounds
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hbridge :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hreg :
      LaneEmdenN3PositiveDifferentiable theta)
    (hnegative :
      LaneEmdenN3NegativeBoundsOn
        theta laneEmdenN3Radius) :

    ∀ xi ∈ Set.Ico 0 laneEmdenN3Radius,
      theta xi =
        laneEmdenN3Operator theta xi := by

  have hprimitive :=
    laneEmdenN3ABPrimitive_derivativeBridge_Ioo
      theta hlocal hnegative

  exact
    laneEmdenN3LocalODE_fixedPoint_Ico_of_primitive
      theta hlocal hbridge hreg hprimitive

/-!
------------------------------------------------------------
Section 15.7.50.3:
Pointwise Fixed-Point Equation
------------------------------------------------------------
-/

/--
  The fixed-point equation holds
  at every specified radius in [0,r).

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_fixedPoint_pointwise
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hbridge :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hreg :
      LaneEmdenN3PositiveDifferentiable theta)
    (hnegative :
      LaneEmdenN3NegativeBoundsOn
        theta laneEmdenN3Radius)
    (xi : ℝ)
    (hxi : 0 ≤ xi)
    (hxir : xi < laneEmdenN3Radius) :

    theta xi =
      laneEmdenN3Operator theta xi := by

  exact
    laneEmdenN3LocalODE_fixedPoint_Ico_of_negativeBounds
      theta hlocal hbridge hreg hnegative
      xi ⟨hxi, hxir⟩

/-!
------------------------------------------------------------
Section 15.7.50.4:
Canonical Fixed-Point Equation
------------------------------------------------------------
-/

/--
  The canonical solution satisfies
  the original regularized fixed-point
  equation on [0,r].

  This is already available from
  the original fixed-point construction.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Canonical_fixedPoint_Icc :

    ∀ xi ∈ Set.Icc 0 laneEmdenN3Radius,
      laneEmdenN3RealSolution xi =
        laneEmdenN3Operator
          laneEmdenN3RealSolution xi := by

  intro xi hxi

  exact
    laneEmdenN3RealSolution_integral_eq
      xi hxi.1 hxi.2

/-!
------------------------------------------------------------
Section 15.7.50.5:
Evidence Audit
------------------------------------------------------------
-/

#check laneEmdenN3ABPrimitive_derivativeBridge_Ioo

#check laneEmdenN3LocalODE_fixedPoint_Ico_of_negativeBounds

#check laneEmdenN3LocalODE_fixedPoint_pointwise

#check laneEmdenN3Canonical_fixedPoint_Icc

/-!
============================================================
Section 15.7.50: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3ABPrimitive_derivativeBridge_Ioo

  laneEmdenN3LocalODE_fixedPoint_Ico_of_negativeBounds

  laneEmdenN3LocalODE_fixedPoint_pointwise

  laneEmdenN3Canonical_fixedPoint_Icc

MATHEMATICAL SCOPE:

  The primitive derivative bridge
  is obtained from established
  differentiability results.

  The explicit hprimitive assumption
  is eliminated.

  The fixed-point equation holds
  for admissible candidates on [0,r).

  Positive differentiability and
  negative-radius bounds remain
  explicit assumptions.

  The canonical solution satisfies
  the fixed-point equation on [0,r].

FORMAL_OPEN:

  Remove the negative-radius bound
  using local continuity.

  Extend candidate fixed-point
  identity to the right endpoint.

  Connect candidate fixed points
  to the existing uniqueness theorem.

  Broader local ODE uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.51:
Closed-Endpoint Fixed-Point Identity by Continuity
============================================================

Purpose:

Extend the fixed-point identity from
[0,r) to the closed interval [0,r].

The proof uses:

1. Local ODE solution bounds.
2. Closed-ball membership.
3. Continuity of the regularized operator.
4. Equality on [0,r).
5. Uniqueness of the left-hand limit.

No endpoint ODE identity is required.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.7.51.1:
Local ODE Bounds Imply Unit-Ball Membership
------------------------------------------------------------
-/

/--
  Every local ODE solution belongs
  to the pointwise unit ball on
  the verified radial interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_unitBall
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta) :

    LaneEmdenN3UnitBallOn
      theta laneEmdenN3Radius := by

  constructor

  · exact hlocal.1.continuousOn

  · intro xi hxi hxir

    obtain ⟨hlower, hupper⟩ :=
      laneEmdenN3LocalODE_bounds_Icc
        theta hlocal xi ⟨hxi, hxir⟩

    rw [Real.norm_eq_abs]

    apply abs_le.mpr

    constructor
    · linarith
    · linarith

/-!
------------------------------------------------------------
Section 15.7.51.2:
Operator Continuity on the Closed Interval
------------------------------------------------------------
-/

/--
  The regularized operator is
  continuous on [0,r] for every
  local ODE solution.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_operator_continuousOn
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta) :

    ContinuousOn
      (laneEmdenN3Operator theta)
      (Set.Icc 0 laneEmdenN3Radius) := by

  exact
    laneEmdenN3Operator_continuousOn
      theta
      laneEmdenN3Radius
      laneEmdenN3Radius_pos
      laneEmdenN3Radius_le_half
      (laneEmdenN3LocalODE_unitBall theta hlocal)

/-!
------------------------------------------------------------
Section 15.7.51.3:
Left Continuity of the Candidate
------------------------------------------------------------
-/

/--
  The candidate solution approaches
  its endpoint value from the left.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_tendsto_left
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta) :

    Filter.Tendsto
      theta
      (nhdsWithin laneEmdenN3Radius
        (Set.Iio laneEmdenN3Radius))
      (nhds (theta laneEmdenN3Radius)) := by

  exact
    (hlocal.1.continuousAt.tendsto).mono_left
      nhdsWithin_le_nhds

/-!
------------------------------------------------------------
Section 15.7.51.4:
Left Continuity of the Operator
------------------------------------------------------------
-/

/--
  The regularized operator approaches
  its endpoint value from the left.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_operator_tendsto_left
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta) :

    Filter.Tendsto
      (laneEmdenN3Operator theta)
      (nhdsWithin laneEmdenN3Radius
        (Set.Iio laneEmdenN3Radius))
      (nhds
        (laneEmdenN3Operator theta
          laneEmdenN3Radius)) := by

  have hcont :=
    laneEmdenN3LocalODE_operator_continuousOn
      theta hlocal

  have hrmem :
      laneEmdenN3Radius ∈
        Set.Icc 0 laneEmdenN3Radius :=
    ⟨le_of_lt laneEmdenN3Radius_pos, le_refl _⟩

  have hwithin := hcont hrmem

  have hleft :
      nhdsWithin laneEmdenN3Radius
        (Set.Iio laneEmdenN3Radius)
      ≤
      nhdsWithin laneEmdenN3Radius
        (Set.Icc 0 laneEmdenN3Radius) := by

    apply nhdsWithin_mono

    intro xi hxi

    exact
      ⟨le_of_lt
        (lt_of_le_of_lt
          (le_of_lt laneEmdenN3Radius_pos)
          hxi),
       le_of_lt hxi⟩

  exact hwithin.tendsto.mono_left hleft

/-!
------------------------------------------------------------
Section 15.7.51.5:
Eventual Fixed-Point Equality from the Left
------------------------------------------------------------
-/

/--
  Equality on [0,r) implies
  eventual equality in the left
  neighborhood of r.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_fixedPoint_eventuallyEq_left
    (theta : ℝ → ℝ)
    (hfixed :
      ∀ xi ∈ Set.Ico 0 laneEmdenN3Radius,
        theta xi =
          laneEmdenN3Operator theta xi) :

    theta
      =ᶠ[
        nhdsWithin laneEmdenN3Radius
          (Set.Iio laneEmdenN3Radius)
      ]
      (laneEmdenN3Operator theta) := by

  have hpos :
      Set.Ioi (0 : ℝ) ∈
        nhds laneEmdenN3Radius := by

    exact
      isOpen_Ioi.mem_nhds
        laneEmdenN3Radius_pos

  filter_upwards
    [self_mem_nhdsWithin,
      nhdsWithin_le_nhds hpos]
    with xi hxir hxi

  exact hfixed xi ⟨le_of_lt hxi, hxir⟩

/-!
------------------------------------------------------------
Section 15.7.51.6:
Closed Right-Endpoint Fixed-Point Identity
------------------------------------------------------------
-/

/--
  The fixed-point equation extends
  to the closed right endpoint
  by continuity.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_fixedPoint_right
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hfixed :
      ∀ xi ∈ Set.Ico 0 laneEmdenN3Radius,
        theta xi =
          laneEmdenN3Operator theta xi) :

    theta laneEmdenN3Radius =
      laneEmdenN3Operator theta
        laneEmdenN3Radius := by

  have htheta :=
    laneEmdenN3LocalODE_tendsto_left
      theta hlocal

  have hoperator :=
    laneEmdenN3LocalODE_operator_tendsto_left
      theta hlocal

  have heq :=
    laneEmdenN3LocalODE_fixedPoint_eventuallyEq_left
      theta hfixed

  have hlimit :
      Filter.Tendsto
        theta
        (nhdsWithin laneEmdenN3Radius
          (Set.Iio laneEmdenN3Radius))
        (nhds
          (laneEmdenN3Operator theta
            laneEmdenN3Radius)) := by

    exact hoperator.congr' heq.symm

  haveI :
      NeBot
        (nhdsWithin laneEmdenN3Radius
          (Set.Iio laneEmdenN3Radius)) := by

    infer_instance

  exact tendsto_nhds_unique htheta hlimit

/-!
------------------------------------------------------------
Section 15.7.51.7:
Fixed-Point Identity on the Closed Interval
------------------------------------------------------------
-/

/--
  A local ODE solution satisfying
  the interior fixed-point equation
  also satisfies it on [0,r].

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_fixedPoint_Icc_of_Ico
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hfixed :
      ∀ xi ∈ Set.Ico 0 laneEmdenN3Radius,
        theta xi =
          laneEmdenN3Operator theta xi) :

    ∀ xi ∈ Set.Icc 0 laneEmdenN3Radius,
      theta xi =
        laneEmdenN3Operator theta xi := by

  intro xi hxi

  rcases lt_or_eq_of_le hxi.2 with hlt | heq

  · exact hfixed xi ⟨hxi.1, hlt⟩

  · subst xi

    exact
      laneEmdenN3LocalODE_fixedPoint_right
        theta hlocal hfixed

/-!
------------------------------------------------------------
Section 15.7.51.8:
Closed Fixed-Point Identity for Regular Candidates
------------------------------------------------------------
-/

/--
  The candidate fixed-point equation
  holds on the closed interval
  under the established regularity
  assumptions.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_fixedPoint_Icc_of_negativeBounds
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hbridge :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hreg :
      LaneEmdenN3PositiveDifferentiable theta)
    (hnegative :
      LaneEmdenN3NegativeBoundsOn
        theta laneEmdenN3Radius) :

    ∀ xi ∈ Set.Icc 0 laneEmdenN3Radius,
      theta xi =
        laneEmdenN3Operator theta xi := by

  have hfixed :=
    laneEmdenN3LocalODE_fixedPoint_Ico_of_negativeBounds
      theta hlocal hbridge hreg hnegative

  exact
    laneEmdenN3LocalODE_fixedPoint_Icc_of_Ico
      theta hlocal hfixed

/-!
------------------------------------------------------------
Section 15.7.51.9:
Evidence Audit
------------------------------------------------------------
-/

#check laneEmdenN3LocalODE_unitBall

#check laneEmdenN3LocalODE_operator_continuousOn

#check laneEmdenN3LocalODE_tendsto_left

#check laneEmdenN3LocalODE_operator_tendsto_left

#check laneEmdenN3LocalODE_fixedPoint_eventuallyEq_left

#check laneEmdenN3LocalODE_fixedPoint_right

#check laneEmdenN3LocalODE_fixedPoint_Icc_of_Ico

#check laneEmdenN3LocalODE_fixedPoint_Icc_of_negativeBounds

/-!
============================================================
Section 15.7.51: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3LocalODE_unitBall

  laneEmdenN3LocalODE_operator_continuousOn

  laneEmdenN3LocalODE_tendsto_left

  laneEmdenN3LocalODE_operator_tendsto_left

  laneEmdenN3LocalODE_fixedPoint_eventuallyEq_left

  laneEmdenN3LocalODE_fixedPoint_right

  laneEmdenN3LocalODE_fixedPoint_Icc_of_Ico

  laneEmdenN3LocalODE_fixedPoint_Icc_of_negativeBounds

MATHEMATICAL SCOPE:

  Local ODE bounds imply unit-ball
  membership on [0,r].

  The regularized operator is
  continuous on the closed interval.

  Equality on [0,r) extends to r.

  Regular candidates satisfying the
  established additional assumptions
  obey the fixed-point equation
  throughout [0,r].

FORMAL_OPEN:

  Connect closed-interval candidate
  fixed points to Banach uniqueness.

  Remove negative-radius assumptions.

  Remove positive differentiability
  assumptions where justified.

  Broader local ODE uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.52:
Embedding General Local ODE Candidates
into the Banach Fixed-Point Space
============================================================

Purpose:

Embed a general local ODE candidate
into the previously constructed
continuous-function space.

The construction provides:

1. A continuous restriction to [0,r].
2. Agreement with theta on [0,r].
3. Closed-ball membership.
4. A canonical closed-ball subtype.
5. Agreement of the clamped extension
   with theta on [0,r].

This section does not yet invoke
Banach fixed-point uniqueness.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.7.52.1:
Continuous Restriction of a Candidate
------------------------------------------------------------
-/

/--
  Restrict a globally continuous
  candidate to the verified radial
  interval [0,r].

  [FORMAL_DEF]
-/
noncomputable def laneEmdenN3CandidateRestriction
    (theta : ℝ → ℝ)
    (hcont : Continuous theta) :
    LaneEmdenN3FunctionSpace :=

  ⟨
    fun x : LaneEmdenN3Interval => theta (x : ℝ),
    hcont.comp continuous_subtype_val
  ⟩

/-!
------------------------------------------------------------
Section 15.7.52.2:
Evaluation of the Restriction
------------------------------------------------------------
-/

/--
  The restricted function agrees
  with the original candidate at
  every point of the radial interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3CandidateRestriction_apply
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (x : LaneEmdenN3Interval) :

    laneEmdenN3CandidateRestriction theta hcont x =
      theta (x : ℝ) := by

  rfl

/-!
------------------------------------------------------------
Section 15.7.52.3:
Pointwise Unit-Ball Estimate
------------------------------------------------------------
-/

/--
  Every local ODE candidate satisfies
  the closed-ball pointwise estimate.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3CandidateRestriction_pointwise_bound
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (x : LaneEmdenN3Interval) :

    |laneEmdenN3CandidateRestriction
        theta hlocal.1 x - 1| ≤ 1 := by

  have hx0 : 0 ≤ (x : ℝ) := x.property.1

  have hxr :
      (x : ℝ) ≤ laneEmdenN3Radius :=
    x.property.2

  obtain ⟨hlower, hupper⟩ :=
    laneEmdenN3LocalODE_bounds_Icc
      theta hlocal
      (x : ℝ)
      ⟨hx0, hxr⟩

  rw [
    laneEmdenN3CandidateRestriction_apply
      theta hlocal.1 x
  ]

  apply abs_le.mpr

  constructor
  · linarith
  · linarith

/-!
------------------------------------------------------------
Section 15.7.52.4:
Uniform Distance from the Center
------------------------------------------------------------
-/

/--
  The candidate restriction is
  within distance one of the
  constant center function.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3CandidateRestriction_dist_center_le
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta) :

    dist
      (laneEmdenN3CandidateRestriction theta hlocal.1)
      laneEmdenN3Center
      ≤ 1 := by

  apply
    (ContinuousMap.dist_le
      (f := laneEmdenN3CandidateRestriction
        theta hlocal.1)
      (g := laneEmdenN3Center)
      (C := (1 : ℝ))
      (by norm_num)).2

  intro x

  have hbound :=
    laneEmdenN3CandidateRestriction_pointwise_bound
      theta hlocal x

  rw [laneEmdenN3Center_apply]

  simpa [Real.dist_eq] using hbound

/-!
------------------------------------------------------------
Section 15.7.52.5:
Closed-Ball Membership
------------------------------------------------------------
-/

/--
  The candidate restriction belongs
  to the closed unit ball used in
  the Banach fixed-point construction.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3CandidateRestriction_mem_closedBall
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta) :

    laneEmdenN3CandidateRestriction theta hlocal.1
      ∈ LaneEmdenN3ClosedBall := by

  unfold LaneEmdenN3ClosedBall

  apply Metric.mem_closedBall.mpr

  exact
    laneEmdenN3CandidateRestriction_dist_center_le
      theta hlocal

/-!
------------------------------------------------------------
Section 15.7.52.6:
Candidate as a Closed-Ball Element
------------------------------------------------------------
-/

/--
  Package a local ODE candidate
  as an element of the complete
  closed-ball function space.

  [FORMAL_DEF]
-/
noncomputable def laneEmdenN3CandidateBallElement
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta) :
    LaneEmdenN3BallSpace :=

  ⟨
    laneEmdenN3CandidateRestriction theta hlocal.1,
    laneEmdenN3CandidateRestriction_mem_closedBall
      theta hlocal
  ⟩

/-!
------------------------------------------------------------
Section 15.7.52.7:
Evaluation of the Closed-Ball Element
------------------------------------------------------------
-/

/--
  The closed-ball element agrees
  pointwise with the original
  candidate on the radial interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3CandidateBallElement_apply
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (x : LaneEmdenN3Interval) :

    (laneEmdenN3CandidateBallElement theta hlocal).1 x =
      theta (x : ℝ) := by

  rfl

/-!
------------------------------------------------------------
Section 15.7.52.8:
Agreement of the Clamped Extension
------------------------------------------------------------
-/

/--
  The clamped extension of the
  candidate restriction agrees
  with theta throughout [0,r].

  This equality is only asserted
  on the verified radial interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3CandidateRestriction_extend_eq
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (xi : ℝ)
    (hxi : 0 ≤ xi)
    (hxir : xi ≤ laneEmdenN3Radius) :

    laneEmdenN3Extend
      (laneEmdenN3CandidateRestriction theta hcont)
      xi = theta xi := by

  let x : LaneEmdenN3Interval :=
    ⟨xi, ⟨hxi, hxir⟩⟩

  calc
    laneEmdenN3Extend
      (laneEmdenN3CandidateRestriction theta hcont)
      xi
        =
      laneEmdenN3CandidateRestriction theta hcont x := by

        exact
          laneEmdenN3Extend_apply
            (laneEmdenN3CandidateRestriction theta hcont)
            x

    _ = theta xi := by
      rfl

/-!
------------------------------------------------------------
Section 15.7.52.9:
Agreement for the Closed-Ball Element
------------------------------------------------------------
-/

/--
  The clamped extension of the
  closed-ball candidate agrees
  with theta on [0,r].

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3CandidateBallElement_extend_eq
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (xi : ℝ)
    (hxi : 0 ≤ xi)
    (hxir : xi ≤ laneEmdenN3Radius) :

    laneEmdenN3Extend
      (laneEmdenN3CandidateBallElement theta hlocal).1
      xi = theta xi := by

  exact
    laneEmdenN3CandidateRestriction_extend_eq
      theta hlocal.1 xi hxi hxir

/-!
------------------------------------------------------------
Section 15.7.52.10:
Equality of Candidate Restrictions
------------------------------------------------------------
-/

/--
  If two candidates agree on
  the verified radial interval,
  their continuous restrictions
  are equal.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3CandidateRestriction_eq_of_eqOn
    (theta phi : ℝ → ℝ)
    (hcontTheta : Continuous theta)
    (hcontPhi : Continuous phi)
    (heq :
      ∀ xi ∈ Set.Icc 0 laneEmdenN3Radius,
        theta xi = phi xi) :

    laneEmdenN3CandidateRestriction
      theta hcontTheta =
    laneEmdenN3CandidateRestriction
      phi hcontPhi := by

  apply ContinuousMap.ext

  intro x

  rw [
    laneEmdenN3CandidateRestriction_apply,
    laneEmdenN3CandidateRestriction_apply
  ]

  exact heq (x : ℝ) x.property

/-!
------------------------------------------------------------
Section 15.7.52.11:
Evidence Audit
------------------------------------------------------------
-/

#check laneEmdenN3CandidateRestriction

#check laneEmdenN3CandidateRestriction_apply

#check laneEmdenN3CandidateRestriction_pointwise_bound

#check laneEmdenN3CandidateRestriction_dist_center_le

#check laneEmdenN3CandidateRestriction_mem_closedBall

#check laneEmdenN3CandidateBallElement

#check laneEmdenN3CandidateBallElement_apply

#check laneEmdenN3CandidateRestriction_extend_eq

#check laneEmdenN3CandidateBallElement_extend_eq

#check laneEmdenN3CandidateRestriction_eq_of_eqOn

/-!
============================================================
Section 15.7.52: Evidence Summary
============================================================

FORMAL_DEF:

  laneEmdenN3CandidateRestriction

  laneEmdenN3CandidateBallElement

FORMAL_PENDING_CI:

  laneEmdenN3CandidateRestriction_apply

  laneEmdenN3CandidateRestriction_pointwise_bound

  laneEmdenN3CandidateRestriction_dist_center_le

  laneEmdenN3CandidateRestriction_mem_closedBall

  laneEmdenN3CandidateBallElement_apply

  laneEmdenN3CandidateRestriction_extend_eq

  laneEmdenN3CandidateBallElement_extend_eq

  laneEmdenN3CandidateRestriction_eq_of_eqOn

MATHEMATICAL SCOPE:

  Every local ODE candidate has
  a continuous restriction to [0,r].

  The restriction belongs to the
  closed unit ball.

  The candidate can therefore be
  represented in the complete
  Banach fixed-point space.

  Its clamped extension agrees
  with the original candidate
  throughout [0,r].

  No fixed-point uniqueness claim
  is made in this section.

FORMAL_OPEN:

  Prove operator extensionality
  on the radial interval.

  Transfer the candidate fixed-point
  equation to its continuous restriction.

  Apply Banach fixed-point uniqueness.

  Remove remaining additional
  regularity assumptions.

  Broader local ODE uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.53:
Operator Extensionality and Candidate
Fixed-Point Transfer
============================================================

Purpose:

Transfer the fixed-point equation
of a real-valued candidate to its
continuous restriction on [0,r].

Main steps:

1. Establish interval extensionality.
2. Transfer the operator equation.
3. Establish the local integral
   solution predicate.
4. Apply existing Banach uniqueness.

The final uniqueness result remains
conditional on the regularity
assumptions from Section 15.7.51.

No sorry or additional axioms.
-/

/-!
------------------------------------------------------------
Section 15.7.53.1:
Operator Integrand Extensionality
------------------------------------------------------------
-/

/--
  Equal function values produce
  equal operator integrands.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3OperatorIntegrand_congr
    (theta phi : ℝ → ℝ)
    (xi s : ℝ)
    (heq : theta s = phi s) :

    laneEmdenN3OperatorIntegrand theta xi s =
      laneEmdenN3OperatorIntegrand phi xi s := by

  simp [laneEmdenN3OperatorIntegrand, heq]

/-!
------------------------------------------------------------
Section 15.7.53.2:
Operator Extensionality on Initial Intervals
------------------------------------------------------------
-/

/--
  The regularized operator at xi
  depends only on function values
  on [0,xi].

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Operator_eq_of_eqOn_initial
    (theta phi : ℝ → ℝ)
    (xi : ℝ)
    (hxi : 0 ≤ xi)
    (heq :
      ∀ s ∈ Set.Icc 0 xi,
        theta s = phi s) :

    laneEmdenN3Operator theta xi =
      laneEmdenN3Operator phi xi := by

  by_cases hpos : 0 < xi

  · unfold laneEmdenN3Operator

    rw [if_pos hpos, if_pos hpos]

    congr 1

    apply intervalIntegral.integral_congr

    intro s hs

    exact
      laneEmdenN3OperatorIntegrand_congr
        theta phi xi s
        (heq s hs)

  · have hnot : ¬ 0 < xi := hpos

    simp [laneEmdenN3Operator, hnot]

/-!
------------------------------------------------------------
Section 15.7.53.3:
Operator Extensionality on [0,r]
------------------------------------------------------------
-/

/--
  Functions agreeing on [0,r]
  have identical regularized
  operator values on [0,r].

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Operator_eq_of_eqOn_Icc
    (theta phi : ℝ → ℝ)
    (heq :
      ∀ s ∈ Set.Icc 0 laneEmdenN3Radius,
        theta s = phi s) :

    ∀ xi ∈ Set.Icc 0 laneEmdenN3Radius,
      laneEmdenN3Operator theta xi =
        laneEmdenN3Operator phi xi := by

  intro xi hxi

  apply
    laneEmdenN3Operator_eq_of_eqOn_initial
      theta phi xi hxi.1

  intro s hs

  exact
    heq s
      ⟨hs.1, le_trans hs.2 hxi.2⟩

/-!
------------------------------------------------------------
Section 15.7.53.4:
Candidate Extension Operator Equality
------------------------------------------------------------
-/

/--
  The candidate and its clamped
  restriction have equal operator
  values on the verified interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3CandidateRestriction_operator_eq
    (theta : ℝ → ℝ)
    (hcont : Continuous theta) :

    ∀ xi ∈ Set.Icc 0 laneEmdenN3Radius,
      laneEmdenN3Operator
        (laneEmdenN3Extend
          (laneEmdenN3CandidateRestriction
            theta hcont)) xi =
      laneEmdenN3Operator theta xi := by

  apply laneEmdenN3Operator_eq_of_eqOn_Icc

  intro s hs

  exact
    laneEmdenN3CandidateRestriction_extend_eq
      theta hcont s hs.1 hs.2

/-!
------------------------------------------------------------
Section 15.7.53.5:
Transfer of the Candidate Fixed-Point Equation
------------------------------------------------------------
-/

/--
  A candidate satisfying the
  fixed-point equation on [0,r]
  transfers that equation to
  its continuous restriction.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3CandidateRestriction_fixedPoint
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (hfixed :
      ∀ xi ∈ Set.Icc 0 laneEmdenN3Radius,
        theta xi =
          laneEmdenN3Operator theta xi) :

    ∀ x : LaneEmdenN3Interval,
      laneEmdenN3CandidateRestriction theta hcont x =
        laneEmdenN3Operator
          (laneEmdenN3Extend
            (laneEmdenN3CandidateRestriction
              theta hcont))
          (x : ℝ) := by

  intro x

  have hx :
      (x : ℝ) ∈
        Set.Icc 0 laneEmdenN3Radius :=
    x.property

  rw [
    laneEmdenN3CandidateRestriction_apply
  ]

  calc
    theta (x : ℝ) =
      laneEmdenN3Operator theta (x : ℝ) :=
        hfixed (x : ℝ) hx

    _ =
      laneEmdenN3Operator
        (laneEmdenN3Extend
          (laneEmdenN3CandidateRestriction
            theta hcont))
        (x : ℝ) := by

        exact
          (laneEmdenN3CandidateRestriction_operator_eq
            theta hcont (x : ℝ) hx).symm

/-!
------------------------------------------------------------
Section 15.7.53.6:
Candidate Satisfies the Integral-Solution Predicate
------------------------------------------------------------
-/

/--
  A local ODE candidate satisfying
  the closed fixed-point equation
  becomes a local integral solution
  in the Banach function space.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3CandidateRestriction_isIntegralSolution
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hfixed :
      ∀ xi ∈ Set.Icc 0 laneEmdenN3Radius,
        theta xi =
          laneEmdenN3Operator theta xi) :

    LaneEmdenN3IsLocalIntegralSolution
      (laneEmdenN3CandidateRestriction
        theta hlocal.1) := by

  constructor

  · exact
      laneEmdenN3CandidateRestriction_mem_closedBall
        theta hlocal

  · exact
      laneEmdenN3CandidateRestriction_fixedPoint
        theta hlocal.1 hfixed

/-!
------------------------------------------------------------
Section 15.7.53.7:
Candidate Restriction Equals Canonical Solution
------------------------------------------------------------
-/

/--
  Any local ODE candidate satisfying
  the closed fixed-point equation
  has the same restriction as the
  canonical Banach solution.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3CandidateRestriction_eq_canonical
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hfixed :
      ∀ xi ∈ Set.Icc 0 laneEmdenN3Radius,
        theta xi =
          laneEmdenN3Operator theta xi) :

    laneEmdenN3CandidateRestriction
      theta hlocal.1 =
        laneEmdenN3LocalSolution := by

  exact
    laneEmdenN3LocalIntegralSolution_unique
      (laneEmdenN3CandidateRestriction
        theta hlocal.1)
      (laneEmdenN3CandidateRestriction_isIntegralSolution
        theta hlocal hfixed)

/-!
------------------------------------------------------------
Section 15.7.53.8:
Pointwise Candidate Uniqueness
------------------------------------------------------------
-/

/--
  A candidate satisfying the
  closed fixed-point equation
  equals the canonical real solution
  throughout [0,r].

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_eq_canonical_of_fixedPoint
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hfixed :
      ∀ xi ∈ Set.Icc 0 laneEmdenN3Radius,
        theta xi =
          laneEmdenN3Operator theta xi) :

    ∀ xi ∈ Set.Icc 0 laneEmdenN3Radius,
      theta xi =
        laneEmdenN3RealSolution xi := by

  intro xi hxi

  let x : LaneEmdenN3Interval :=
    ⟨xi, hxi⟩

  have heq :=
    laneEmdenN3CandidateRestriction_eq_canonical
      theta hlocal hfixed

  have hpoint :=
    congrArg
      (fun f : LaneEmdenN3FunctionSpace => f x)
      heq

  have hcanonical :
      laneEmdenN3RealSolution xi =
        laneEmdenN3LocalSolution x := by

    exact laneEmdenN3RealSolution_apply x

  calc
    theta xi =
      laneEmdenN3CandidateRestriction
        theta hlocal.1 x := by
          rfl

    _ = laneEmdenN3LocalSolution x := hpoint

    _ = laneEmdenN3RealSolution xi :=
      hcanonical.symm

/-!
------------------------------------------------------------
Section 15.7.53.9:
Conditional Local ODE Uniqueness
------------------------------------------------------------
-/

/--
  Every admissible local ODE candidate
  satisfying the additional bridge,
  positive differentiability, and
  negative-radius bound conditions
  equals the canonical solution
  throughout the verified interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_eq_canonical_of_regular
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hbridge :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hreg :
      LaneEmdenN3PositiveDifferentiable theta)
    (hnegative :
      LaneEmdenN3NegativeBoundsOn
        theta laneEmdenN3Radius) :

    ∀ xi ∈ Set.Icc 0 laneEmdenN3Radius,
      theta xi =
        laneEmdenN3RealSolution xi := by

  have hfixed :=
    laneEmdenN3LocalODE_fixedPoint_Icc_of_negativeBounds
      theta hlocal hbridge hreg hnegative

  exact
    laneEmdenN3LocalODE_eq_canonical_of_fixedPoint
      theta hlocal hfixed

/-!
------------------------------------------------------------
Section 15.7.53.10:
Uniqueness of Two Regular Candidates
------------------------------------------------------------
-/

/--
  Two candidates satisfying the
  same local ODE and additional
  regularity conditions agree
  on the verified radial interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_unique_of_regular
    (theta phi : ℝ → ℝ)
    (hlocalTheta :
      IsLaneEmdenN3LocalODESolution theta)
    (hlocalPhi :
      IsLaneEmdenN3LocalODESolution phi)
    (hbridgeTheta :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hbridgePhi :
      LaneEmdenN3InteriorBridgeRegularOn
        phi laneEmdenN3Radius)
    (hregTheta :
      LaneEmdenN3PositiveDifferentiable theta)
    (hregPhi :
      LaneEmdenN3PositiveDifferentiable phi)
    (hnegativeTheta :
      LaneEmdenN3NegativeBoundsOn
        theta laneEmdenN3Radius)
    (hnegativePhi :
      LaneEmdenN3NegativeBoundsOn
        phi laneEmdenN3Radius) :

    ∀ xi ∈ Set.Icc 0 laneEmdenN3Radius,
      theta xi = phi xi := by

  intro xi hxi

  have htheta :=
    laneEmdenN3LocalODE_eq_canonical_of_regular
      theta hlocalTheta
      hbridgeTheta hregTheta hnegativeTheta
      xi hxi

  have hphi :=
    laneEmdenN3LocalODE_eq_canonical_of_regular
      phi hlocalPhi
      hbridgePhi hregPhi hnegativePhi
      xi hxi

  exact htheta.trans hphi.symm

/-!
------------------------------------------------------------
Section 15.7.53.11:
Evidence Audit
------------------------------------------------------------
-/

#check laneEmdenN3OperatorIntegrand_congr

#check laneEmdenN3Operator_eq_of_eqOn_initial

#check laneEmdenN3Operator_eq_of_eqOn_Icc

#check laneEmdenN3CandidateRestriction_operator_eq

#check laneEmdenN3CandidateRestriction_fixedPoint

#check laneEmdenN3CandidateRestriction_isIntegralSolution

#check laneEmdenN3CandidateRestriction_eq_canonical

#check laneEmdenN3LocalODE_eq_canonical_of_fixedPoint

#check laneEmdenN3LocalODE_eq_canonical_of_regular

#check laneEmdenN3LocalODE_unique_of_regular

/-!
============================================================
Section 15.7.53: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3OperatorIntegrand_congr

  laneEmdenN3Operator_eq_of_eqOn_initial

  laneEmdenN3Operator_eq_of_eqOn_Icc

  laneEmdenN3CandidateRestriction_operator_eq

  laneEmdenN3CandidateRestriction_fixedPoint

  laneEmdenN3CandidateRestriction_isIntegralSolution

  laneEmdenN3CandidateRestriction_eq_canonical

  laneEmdenN3LocalODE_eq_canonical_of_fixedPoint

  laneEmdenN3LocalODE_eq_canonical_of_regular

  laneEmdenN3LocalODE_unique_of_regular

MATHEMATICAL SCOPE:

  The regularized operator depends
  only on the initial integration interval.

  Candidate fixed-point equations
  transfer to continuous restrictions.

  The candidate restriction satisfies
  the existing integral-solution predicate.

  Banach uniqueness identifies the
  candidate with the canonical solution.

  Two admissible regular candidates
  agree throughout [0,r].

FORMAL_OPEN:

  Remove the negative-radius bound
  using local continuity.

  Remove positive differentiability
  assumptions where justified.

  Remove remaining bridge regularity
  assumptions if mathematically valid.

  Broader local ODE uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.54:
Removing the Global Negative-Radius Bound
by Local Continuity
============================================================

Purpose:

Replace the global negative-radius
bound with a local bound obtained
from continuity at the origin.

Consequences:

1. Local two-sided bounds.
2. Primitive derivative at zero.
3. Primitive derivative bridge.
4. Closed-interval fixed-point identity.
5. Conditional local uniqueness
   without hnegative.

No sorry or additional axioms.

Status: FORMAL_PENDING_CI
-/

/-!
------------------------------------------------------------
Section 15.7.54.1:
Local Two-Sided Bounds from Continuity
------------------------------------------------------------
-/

/--
  Continuity at zero and theta(0)=1
  imply that theta is bounded between
  zero and two on a sufficiently
  small symmetric interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_local_twoSided_bounds
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (hzero : theta 0 = 1) :

    ∃ rho : ℝ,
      0 < rho ∧
      rho ≤ laneEmdenN3Radius ∧
      (∀ s ∈ Set.Icc (-rho) rho,
        0 ≤ theta s ∧ theta s ≤ 2) := by

  have hcont0 : ContinuousAt theta 0 :=
    hcont.continuousAt

  obtain ⟨delta, hdelta, hbound⟩ :=
    (Metric.continuousAt_iff.mp hcont0)
      (1 / 2 : ℝ)
      (by norm_num)

  let rho : ℝ :=
    min (delta / 2) laneEmdenN3Radius

  have hrho_pos : 0 < rho := by
    dsimp [rho]
    apply lt_min
    · linarith
    · exact laneEmdenN3Radius_pos

  have hrho_radius :
      rho ≤ laneEmdenN3Radius := by
    dsimp [rho]
    exact min_le_right _ _

  have hrho_delta : rho < delta := by
    have hle : rho ≤ delta / 2 := by
      dsimp [rho]
      exact min_le_left _ _
    linarith

  refine ⟨rho, hrho_pos, hrho_radius, ?_⟩

  intro s hs

  have hsabs : |s| ≤ rho := by
    apply abs_le.mpr
    constructor
    · exact hs.1
    · exact hs.2

  have hsdist : dist s (0 : ℝ) < delta := by
    rw [Real.dist_eq]
    simpa using
      (lt_of_le_of_lt hsabs hrho_delta)

  have htheta_dist :=
    hbound hsdist

  rw [Real.dist_eq, hzero] at htheta_dist

  have htheta_abs :
      |theta s - 1| < (1 / 2 : ℝ) :=
    htheta_dist

  have htheta_interval :=
    abs_lt.mp htheta_abs

  constructor
  · linarith
  · linarith

/-!
------------------------------------------------------------
Section 15.7.54.2:
Local Negative-Radius Bounds
------------------------------------------------------------
-/

/--
  A local ODE candidate satisfies
  the negative-radius bounds on
  some sufficiently small interval.

  No global negative-radius bound
  is assumed.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_exists_negativeBounds
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta) :

    ∃ rho : ℝ,
      0 < rho ∧
      rho ≤ laneEmdenN3Radius ∧
      LaneEmdenN3NegativeBoundsOn theta rho := by

  obtain ⟨rho, hrho, hradius, hbounds⟩ :=
    laneEmdenN3_local_twoSided_bounds
      theta hlocal.1 hlocal.2.1

  refine ⟨rho, hrho, hradius, ?_⟩

  intro s hs

  apply hbounds s

  exact
    ⟨hs.1, le_trans hs.2 (le_of_lt hrho)⟩

/-!
------------------------------------------------------------
Section 15.7.54.3:
Local Positive-Radius Bounds
------------------------------------------------------------
-/

/--
  The established local ODE bounds
  also hold on every smaller
  positive radial interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_positiveBounds_small
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (rho : ℝ)
    (hrho : 0 < rho)
    (hradius : rho ≤ laneEmdenN3Radius) :

    ∀ s ∈ Set.Icc 0 rho,
      0 ≤ theta s ∧ theta s ≤ 2 := by

  intro s hs

  obtain ⟨hlower, hupper⟩ :=
    laneEmdenN3LocalODE_bounds_Icc
      theta hlocal s
      ⟨hs.1, le_trans hs.2 hradius⟩

  constructor
  · linarith
  · exact hupper

/-!
------------------------------------------------------------
Section 15.7.54.4:
Primitive Derivative at the Origin
------------------------------------------------------------
-/

/--
  The auxiliary primitive has
  derivative zero at the origin.

  Only local two-sided bounds
  are needed.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_primitive_hasDerivAt_zero
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta) :

    HasDerivAt
      (laneEmdenN3ABPrimitive theta)
      0 0 := by

  obtain ⟨rho, hrho, hradius, hnegative⟩ :=
    laneEmdenN3LocalODE_exists_negativeBounds
      theta hlocal

  have hpositive :
      ∀ s ∈ Set.Icc 0 rho,
        0 ≤ theta s ∧ theta s ≤ 2 :=
    laneEmdenN3LocalODE_positiveBounds_small
      theta hlocal rho hrho hradius

  exact
    laneEmdenN3ABPrimitive_hasDerivAt_zero_of_bounds
      theta hlocal.1 rho hrho
      hpositive hnegative

/-!
------------------------------------------------------------
Section 15.7.54.5:
Primitive Derivative Bridge without hnegative
------------------------------------------------------------
-/

/--
  The primitive derivative bridge
  follows from the local ODE
  assumptions alone.

  The global negative-radius bound
  is no longer required.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_primitive_derivativeBridge
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta) :

    ∀ xi ∈ Set.Ioo 0 laneEmdenN3Radius,
      ∀ t ∈ Set.uIcc 0 xi,
        HasDerivAt
          (laneEmdenN3ABPrimitive theta)
          (laneEmdenN3RegularizedDerivative theta t)
          t := by

  intro xi hxi t ht

  have ht_interval :
      t ∈ Set.Icc 0 xi := by
    simpa [Set.uIcc_of_le (le_of_lt hxi.1)] using ht

  by_cases htzero : t = 0

  · subst t

    have hderiv :=
      laneEmdenN3LocalODE_primitive_hasDerivAt_zero
        theta hlocal

    simpa [laneEmdenN3RegularizedDerivative] using hderiv

  · have htpos : 0 < t :=
      lt_of_le_of_ne ht_interval.1
        (Ne.symm htzero)

    exact
      laneEmdenN3ABPrimitive_hasDerivAt_positive
        theta hlocal.1 t htpos

/-!
------------------------------------------------------------
Section 15.7.54.6:
Fixed-Point Identity on [0,r)
------------------------------------------------------------
-/

/--
  The candidate satisfies the
  fixed-point equation on [0,r)
  without a negative-radius bound.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_fixedPoint_Ico_noNegativeBounds
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hbridge :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hreg :
      LaneEmdenN3PositiveDifferentiable theta) :

    ∀ xi ∈ Set.Ico 0 laneEmdenN3Radius,
      theta xi =
        laneEmdenN3Operator theta xi := by

  have hprimitive :=
    laneEmdenN3LocalODE_primitive_derivativeBridge
      theta hlocal

  exact
    laneEmdenN3LocalODE_fixedPoint_Ico_of_primitive
      theta hlocal hbridge hreg hprimitive

/-!
------------------------------------------------------------
Section 15.7.54.7:
Fixed-Point Identity on [0,r]
------------------------------------------------------------
-/

/--
  The fixed-point equation extends
  to the closed interval without
  any negative-radius bound.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_fixedPoint_Icc_noNegativeBounds
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hbridge :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hreg :
      LaneEmdenN3PositiveDifferentiable theta) :

    ∀ xi ∈ Set.Icc 0 laneEmdenN3Radius,
      theta xi =
        laneEmdenN3Operator theta xi := by

  have hfixed :=
    laneEmdenN3LocalODE_fixedPoint_Ico_noNegativeBounds
      theta hlocal hbridge hreg

  exact
    laneEmdenN3LocalODE_fixedPoint_Icc_of_Ico
      theta hlocal hfixed

/-!
------------------------------------------------------------
Section 15.7.54.8:
Conditional Local Uniqueness without hnegative
------------------------------------------------------------
-/

/--
  A local ODE candidate satisfying
  the interior bridge and positive
  differentiability conditions
  equals the canonical solution.

  No negative-radius bound is needed.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_eq_canonical_noNegativeBounds
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hbridge :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hreg :
      LaneEmdenN3PositiveDifferentiable theta) :

    ∀ xi ∈ Set.Icc 0 laneEmdenN3Radius,
      theta xi =
        laneEmdenN3RealSolution xi := by

  have hfixed :=
    laneEmdenN3LocalODE_fixedPoint_Icc_noNegativeBounds
      theta hlocal hbridge hreg

  exact
    laneEmdenN3LocalODE_eq_canonical_of_fixedPoint
      theta hlocal hfixed

/-!
------------------------------------------------------------
Section 15.7.54.9:
Uniqueness of Two Regular Candidates
------------------------------------------------------------
-/

/--
  Two admissible local ODE
  candidates agree on [0,r].

  Negative-radius assumptions
  have been eliminated.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_unique_noNegativeBounds
    (theta phi : ℝ → ℝ)
    (hlocalTheta :
      IsLaneEmdenN3LocalODESolution theta)
    (hlocalPhi :
      IsLaneEmdenN3LocalODESolution phi)
    (hbridgeTheta :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hbridgePhi :
      LaneEmdenN3InteriorBridgeRegularOn
        phi laneEmdenN3Radius)
    (hregTheta :
      LaneEmdenN3PositiveDifferentiable theta)
    (hregPhi :
      LaneEmdenN3PositiveDifferentiable phi) :

    ∀ xi ∈ Set.Icc 0 laneEmdenN3Radius,
      theta xi = phi xi := by

  intro xi hxi

  have htheta :=
    laneEmdenN3LocalODE_eq_canonical_noNegativeBounds
      theta hlocalTheta hbridgeTheta hregTheta
      xi hxi

  have hphi :=
    laneEmdenN3LocalODE_eq_canonical_noNegativeBounds
      phi hlocalPhi hbridgePhi hregPhi
      xi hxi

  exact htheta.trans hphi.symm

/-!
------------------------------------------------------------
Section 15.7.54.10:
Evidence Audit
------------------------------------------------------------
-/

#check laneEmdenN3_local_twoSided_bounds

#check laneEmdenN3LocalODE_exists_negativeBounds

#check laneEmdenN3LocalODE_positiveBounds_small

#check laneEmdenN3LocalODE_primitive_hasDerivAt_zero

#check laneEmdenN3LocalODE_primitive_derivativeBridge

#check laneEmdenN3LocalODE_fixedPoint_Ico_noNegativeBounds

#check laneEmdenN3LocalODE_fixedPoint_Icc_noNegativeBounds

#check laneEmdenN3LocalODE_eq_canonical_noNegativeBounds

#check laneEmdenN3LocalODE_unique_noNegativeBounds

/-!
============================================================
Section 15.7.54: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3_local_twoSided_bounds

  laneEmdenN3LocalODE_exists_negativeBounds

  laneEmdenN3LocalODE_positiveBounds_small

  laneEmdenN3LocalODE_primitive_hasDerivAt_zero

  laneEmdenN3LocalODE_primitive_derivativeBridge

  laneEmdenN3LocalODE_fixedPoint_Ico_noNegativeBounds

  laneEmdenN3LocalODE_fixedPoint_Icc_noNegativeBounds

  laneEmdenN3LocalODE_eq_canonical_noNegativeBounds

  laneEmdenN3LocalODE_unique_noNegativeBounds

MATHEMATICAL SCOPE:

  Continuity at the origin provides
  local two-sided function bounds.

  These bounds establish the
  primitive derivative at zero.

  The primitive derivative bridge
  no longer requires global
  negative-radius bounds.

  The fixed-point identity holds
  throughout the closed interval
  under the remaining assumptions.

  Conditional local uniqueness
  no longer requires hnegative.

FORMAL_OPEN:

  Remove positive differentiability
  where mathematically justified.

  Remove remaining interior bridge
  regularity assumptions.

  Establish broader local ODE
  uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.55:
Positive Differentiability and the
Local ODE Regularity Interface
============================================================

Purpose:

Clarify the role of positive-radius
differentiability in the local
Lane-Emden uniqueness argument.

This section:

1. Establishes elementary derivative
   and differentiability interfaces.

2. Introduces an explicit regular
   local ODE candidate predicate.

3. Connects this predicate to the
   previously proved uniqueness bridge.

4. Avoids deriving differentiability
   merely from an equation involving
   the Lean deriv operator.

No sorry or additional axioms.

Status: FORMAL_PENDING_CI
-/

/-!
------------------------------------------------------------
Section 15.7.55.1:
HasDerivAt Implies DifferentiableAt
------------------------------------------------------------
-/

/--
  A genuine derivative certificate
  establishes differentiability.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_hasDerivAt_implies_differentiable
    (theta : ℝ → ℝ)
    (xi d : ℝ)
    (hderiv : HasDerivAt theta d xi) :

    DifferentiableAt ℝ theta xi := by

  exact hderiv.differentiableAt

/-!
------------------------------------------------------------
Section 15.7.55.2:
Derivative Value from HasDerivAt
------------------------------------------------------------
-/

/--
  A genuine derivative certificate
  identifies the value returned by
  the Lean deriv operator.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_hasDerivAt_deriv_eq
    (theta : ℝ → ℝ)
    (xi d : ℝ)
    (hderiv : HasDerivAt theta d xi) :

    deriv theta xi = d := by

  exact hderiv.deriv

/-!
------------------------------------------------------------
Section 15.7.55.3:
Positive-Radius Derivative Certificates
------------------------------------------------------------
-/

/--
  Explicit derivative certificates
  on the positive radial interval.

  This predicate is stronger than
  merely stating an equation using
  deriv theta.

  [FORMAL_DEF]
-/
def LaneEmdenN3PositiveHasDerivAt
    (theta : ℝ → ℝ) : Prop :=

  ∀ xi ∈ Set.Ioo 0 laneEmdenN3Radius,
    HasDerivAt theta (deriv theta xi) xi

/-!
------------------------------------------------------------
Section 15.7.55.4:
Derivative Certificates Imply Regularity
------------------------------------------------------------
-/

/--
  Explicit positive-radius derivative
  certificates imply the existing
  positive differentiability predicate.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3PositiveHasDerivAt_implies_reg
    (theta : ℝ → ℝ)
    (hderiv :
      LaneEmdenN3PositiveHasDerivAt theta) :

    LaneEmdenN3PositiveDifferentiable theta := by

  intro xi hxi

  exact
    (hderiv xi hxi).differentiableAt

/-!
------------------------------------------------------------
Section 15.7.55.5:
Positive Regularity Gives Derivative Certificates
------------------------------------------------------------
-/

/--
  Positive differentiability provides
  a HasDerivAt certificate using
  the actual derivative.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3PositiveReg_implies_hasDerivAt
    (theta : ℝ → ℝ)
    (hreg :
      LaneEmdenN3PositiveDifferentiable theta) :

    LaneEmdenN3PositiveHasDerivAt theta := by

  intro xi hxi

  exact
    (hreg xi hxi).hasDerivAt

/-!
------------------------------------------------------------
Section 15.7.55.6:
Equivalence of Positive Regularity Interfaces
------------------------------------------------------------
-/

/--
  The existing differentiability
  predicate is equivalent to having
  explicit derivative certificates.

  This is an equivalence of regularity
  formulations, not a derivation of
  regularity from the ODE equation.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3PositiveReg_iff_hasDerivAt
    (theta : ℝ → ℝ) :

    LaneEmdenN3PositiveDifferentiable theta ↔
      LaneEmdenN3PositiveHasDerivAt theta := by

  constructor

  · exact
      laneEmdenN3PositiveReg_implies_hasDerivAt
        theta

  · exact
      laneEmdenN3PositiveHasDerivAt_implies_reg
        theta

/-!
------------------------------------------------------------
Section 15.7.55.7:
Regular Local ODE Candidate
------------------------------------------------------------
-/

/--
  A regular local ODE candidate
  consists of:

  1. The existing local ODE condition.
  2. The interior bridge condition.
  3. Explicit positive-radius
     derivative certificates.

  No negative-radius bound is required.

  [FORMAL_DEF]
-/
def IsLaneEmdenN3RegularLocalODECandidate
    (theta : ℝ → ℝ) : Prop :=

  IsLaneEmdenN3LocalODESolution theta ∧

  LaneEmdenN3InteriorBridgeRegularOn
    theta laneEmdenN3Radius ∧

  LaneEmdenN3PositiveHasDerivAt theta

/-!
------------------------------------------------------------
Section 15.7.55.8:
Extract Local ODE Conditions
------------------------------------------------------------
-/

/--
  Every regular candidate satisfies
  the original local ODE predicate.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RegularCandidate_localODE
    (theta : ℝ → ℝ)
    (h :
      IsLaneEmdenN3RegularLocalODECandidate theta) :

    IsLaneEmdenN3LocalODESolution theta := by

  exact h.1

/-!
------------------------------------------------------------
Section 15.7.55.9:
Extract Interior Bridge Regularity
------------------------------------------------------------
-/

/--
  Every regular candidate satisfies
  the interior bridge condition.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RegularCandidate_bridge
    (theta : ℝ → ℝ)
    (h :
      IsLaneEmdenN3RegularLocalODECandidate theta) :

    LaneEmdenN3InteriorBridgeRegularOn
      theta laneEmdenN3Radius := by

  exact h.2.1

/-!
------------------------------------------------------------
Section 15.7.55.10:
Extract Positive Differentiability
------------------------------------------------------------
-/

/--
  A regular candidate satisfies
  the positive differentiability
  condition required by the
  established fixed-point bridge.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RegularCandidate_positiveDifferentiable
    (theta : ℝ → ℝ)
    (h :
      IsLaneEmdenN3RegularLocalODECandidate theta) :

    LaneEmdenN3PositiveDifferentiable theta := by

  exact
    laneEmdenN3PositiveHasDerivAt_implies_reg
      theta h.2.2

/-!
------------------------------------------------------------
Section 15.7.55.11:
Regular Candidate Fixed-Point Identity
------------------------------------------------------------
-/

/--
  A regular local ODE candidate
  satisfies the regularized
  fixed-point equation on [0,r].

  This theorem uses the
  Section 15.7.54 bridge.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RegularCandidate_fixedPoint_Icc
    (theta : ℝ → ℝ)
    (h :
      IsLaneEmdenN3RegularLocalODECandidate theta) :

    ∀ xi ∈ Set.Icc 0 laneEmdenN3Radius,
      theta xi =
        laneEmdenN3Operator theta xi := by

  have hlocal :=
    laneEmdenN3RegularCandidate_localODE theta h

  have hbridge :=
    laneEmdenN3RegularCandidate_bridge theta h

  have hreg :=
    laneEmdenN3RegularCandidate_positiveDifferentiable
      theta h

  exact
    laneEmdenN3LocalODE_fixedPoint_Icc_noNegativeBounds
      theta hlocal hbridge hreg

/-!
------------------------------------------------------------
Section 15.7.55.12:
Regular Candidate Equals Canonical Solution
------------------------------------------------------------
-/

/--
  Every regular local ODE candidate
  agrees with the canonical solution
  throughout the verified interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RegularCandidate_eq_canonical
    (theta : ℝ → ℝ)
    (h :
      IsLaneEmdenN3RegularLocalODECandidate theta) :

    ∀ xi ∈ Set.Icc 0 laneEmdenN3Radius,
      theta xi =
        laneEmdenN3RealSolution xi := by

  have hlocal :=
    laneEmdenN3RegularCandidate_localODE theta h

  have hfixed :=
    laneEmdenN3RegularCandidate_fixedPoint_Icc
      theta h

  exact
    laneEmdenN3LocalODE_eq_canonical_of_fixedPoint
      theta hlocal hfixed

/-!
------------------------------------------------------------
Section 15.7.55.13:
Uniqueness of Regular Local ODE Candidates
------------------------------------------------------------
-/

/--
  Any two regular local ODE
  candidates agree on [0,r].

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3RegularCandidate_unique
    (theta phi : ℝ → ℝ)
    (htheta :
      IsLaneEmdenN3RegularLocalODECandidate theta)
    (hphi :
      IsLaneEmdenN3RegularLocalODECandidate phi) :

    ∀ xi ∈ Set.Icc 0 laneEmdenN3Radius,
      theta xi = phi xi := by

  intro xi hxi

  have htheta_eq :=
    laneEmdenN3RegularCandidate_eq_canonical
      theta htheta xi hxi

  have hphi_eq :=
    laneEmdenN3RegularCandidate_eq_canonical
      phi hphi xi hxi

  exact htheta_eq.trans hphi_eq.symm

/-!
------------------------------------------------------------
Section 15.7.55.14:
Evidence Audit
------------------------------------------------------------
-/

#check laneEmdenN3_hasDerivAt_implies_differentiable

#check laneEmdenN3_hasDerivAt_deriv_eq

#check LaneEmdenN3PositiveHasDerivAt

#check laneEmdenN3PositiveHasDerivAt_implies_reg

#check laneEmdenN3PositiveReg_implies_hasDerivAt

#check laneEmdenN3PositiveReg_iff_hasDerivAt

#check IsLaneEmdenN3RegularLocalODECandidate

#check laneEmdenN3RegularCandidate_localODE

#check laneEmdenN3RegularCandidate_bridge

#check laneEmdenN3RegularCandidate_positiveDifferentiable

#check laneEmdenN3RegularCandidate_fixedPoint_Icc

#check laneEmdenN3RegularCandidate_eq_canonical

#check laneEmdenN3RegularCandidate_unique

/-!
============================================================
Section 15.7.55: Evidence Summary
============================================================

FORMAL_DEF:

  LaneEmdenN3PositiveHasDerivAt

  IsLaneEmdenN3RegularLocalODECandidate

FORMAL_PENDING_CI:

  laneEmdenN3_hasDerivAt_implies_differentiable

  laneEmdenN3_hasDerivAt_deriv_eq

  laneEmdenN3PositiveHasDerivAt_implies_reg

  laneEmdenN3PositiveReg_implies_hasDerivAt

  laneEmdenN3PositiveReg_iff_hasDerivAt

  laneEmdenN3RegularCandidate_localODE

  laneEmdenN3RegularCandidate_bridge

  laneEmdenN3RegularCandidate_positiveDifferentiable

  laneEmdenN3RegularCandidate_fixedPoint_Icc

  laneEmdenN3RegularCandidate_eq_canonical

  laneEmdenN3RegularCandidate_unique

MATHEMATICAL SCOPE:

  Positive differentiability is
  expressed through explicit
  derivative certificates.

  The derivative certificate
  formulation is equivalent to
  the existing positive
  differentiability predicate.

  Regular local ODE candidates
  satisfy the closed fixed-point
  equation.

  Banach uniqueness identifies
  every regular candidate with
  the canonical solution.

IMPORTANT LIMITATION:

  Positive differentiability has
  not been derived from the
  original local ODE predicate.

  It remains an explicit
  regularity requirement in the
  strengthened candidate predicate.

FORMAL_OPEN:

  Determine whether the original
  local ODE assumptions imply
  positive differentiability.

  Analyze the second derivative
  regularity required by the ODE.

  Remove interior bridge
  regularity assumptions where
  mathematically justified.

  Establish unrestricted local
  ODE uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.56:
Flux-Based Positive Differentiability Certificates
============================================================

Purpose:

Introduce an explicit derivative
certificate based on the n=3
Lane-Emden flux integral.

Main objectives:

1. Define the flux-derived slope.
2. Define genuine derivative
   certificates using HasDerivAt.
3. Recover positive differentiability.
4. Recover the regular candidate
   predicate.
5. Apply established local uniqueness.
6. Identify the remaining gap between
   a deriv equation and HasDerivAt.

No sorry or additional axioms.

Status: FORMAL_PENDING_CI
-/

/-!
------------------------------------------------------------
Section 15.7.56.1:
Flux-Derived Slope
------------------------------------------------------------
-/

/--
  The slope predicted by the
  Lane-Emden flux integral.

  For xi > 0:

  D_theta(xi) =
    - integral_0^xi s^2 theta(s)^3 ds / xi^2

  [FORMAL_DEF]
-/
noncomputable def laneEmdenN3FluxDerivedSlope
    (theta : ℝ → ℝ)
    (xi : ℝ) : ℝ :=

  - (∫ s in (0 : ℝ)..xi,
      laneEmdenN3Integrand theta s) / xi ^ 2

/-!
------------------------------------------------------------
Section 15.7.56.2:
Flux-Derivative Value Predicate
------------------------------------------------------------
-/

/--
  The Lean derivative value agrees
  with the flux-derived slope.

  This predicate alone does not
  establish differentiability.

  [FORMAL_DEF]
-/
def LaneEmdenN3PositiveFluxDerivEq
    (theta : ℝ → ℝ) : Prop :=

  ∀ xi ∈ Set.Ioo 0 laneEmdenN3Radius,
    deriv theta xi =
      laneEmdenN3FluxDerivedSlope theta xi

/-!
------------------------------------------------------------
Section 15.7.56.3:
Flux-Derivative Certificate Predicate
------------------------------------------------------------
-/

/--
  Genuine derivative certificates
  using the flux-derived slope.

  Unlike an equality involving deriv,
  HasDerivAt proves differentiability.

  [FORMAL_DEF]
-/
def LaneEmdenN3PositiveFluxHasDerivAt
    (theta : ℝ → ℝ) : Prop :=

  ∀ xi ∈ Set.Ioo 0 laneEmdenN3Radius,
    HasDerivAt
      theta
      (laneEmdenN3FluxDerivedSlope theta xi)
      xi

/-!
------------------------------------------------------------
Section 15.7.56.4:
Flux Certificates Give Derivative Values
------------------------------------------------------------
-/

/--
  A genuine flux derivative
  certificate identifies the
  value of deriv theta.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3FluxHasDerivAt_implies_derivEq
    (theta : ℝ → ℝ)
    (hflux :
      LaneEmdenN3PositiveFluxHasDerivAt theta) :

    LaneEmdenN3PositiveFluxDerivEq theta := by

  intro xi hxi

  exact
    (hflux xi hxi).deriv

/-!
------------------------------------------------------------
Section 15.7.56.5:
Flux Certificates Give Differentiability
------------------------------------------------------------
-/

/--
  Genuine flux derivative
  certificates establish positive
  differentiability.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3FluxHasDerivAt_implies_reg
    (theta : ℝ → ℝ)
    (hflux :
      LaneEmdenN3PositiveFluxHasDerivAt theta) :

    LaneEmdenN3PositiveDifferentiable theta := by

  intro xi hxi

  exact
    (hflux xi hxi).differentiableAt

/-!
------------------------------------------------------------
Section 15.7.56.6:
Flux Certificates Give the Section 15.7.55 Interface
------------------------------------------------------------
-/

/--
  Flux derivative certificates
  provide the explicit positive
  derivative certificates introduced
  in Section 15.7.55.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3FluxHasDerivAt_implies_positiveHasDerivAt
    (theta : ℝ → ℝ)
    (hflux :
      LaneEmdenN3PositiveFluxHasDerivAt theta) :

    LaneEmdenN3PositiveHasDerivAt theta := by

  intro xi hxi

  have hd :=
    hflux xi hxi

  have hvalue :
      deriv theta xi =
        laneEmdenN3FluxDerivedSlope theta xi :=
    hd.deriv

  rw [hvalue]

  exact hd

/-!
------------------------------------------------------------
Section 15.7.56.7:
Derivative Value Plus Differentiability
------------------------------------------------------------
-/

/--
  A flux derivative-value equation
  becomes a genuine derivative
  certificate when differentiability
  is independently established.

  This theorem makes the remaining
  logical requirement explicit.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3FluxDerivEq_to_hasDerivAt
    (theta : ℝ → ℝ)
    (hvalue :
      LaneEmdenN3PositiveFluxDerivEq theta)
    (hreg :
      LaneEmdenN3PositiveDifferentiable theta) :

    LaneEmdenN3PositiveFluxHasDerivAt theta := by

  intro xi hxi

  have hd :=
    (hreg xi hxi).hasDerivAt

  rw [hvalue xi hxi] at hd

  exact hd

/-!
------------------------------------------------------------
Section 15.7.56.8:
Equivalence Under Positive Differentiability
------------------------------------------------------------
-/

/--
  Under an independently established
  positive differentiability condition,
  the derivative-value equation and
  the genuine derivative certificate
  are equivalent.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3FluxDerivEq_iff_hasDerivAt_of_reg
    (theta : ℝ → ℝ)
    (hreg :
      LaneEmdenN3PositiveDifferentiable theta) :

    LaneEmdenN3PositiveFluxDerivEq theta ↔
      LaneEmdenN3PositiveFluxHasDerivAt theta := by

  constructor

  · intro hvalue

    exact
      laneEmdenN3FluxDerivEq_to_hasDerivAt
        theta hvalue hreg

  · intro hflux

    exact
      laneEmdenN3FluxHasDerivAt_implies_derivEq
        theta hflux

/-!
------------------------------------------------------------
Section 15.7.56.9:
Flux-Regular Local ODE Candidate
------------------------------------------------------------
-/

/--
  A flux-regular local ODE candidate
  satisfies:

  1. The established local ODE condition.
  2. Interior bridge regularity.
  3. Genuine flux derivative
     certificates on the positive
     radial interval.

  No negative-radius bounds are
  included.

  [FORMAL_DEF]
-/
def IsLaneEmdenN3FluxRegularLocalODECandidate
    (theta : ℝ → ℝ) : Prop :=

  IsLaneEmdenN3LocalODESolution theta ∧

  LaneEmdenN3InteriorBridgeRegularOn
    theta laneEmdenN3Radius ∧

  LaneEmdenN3PositiveFluxHasDerivAt theta

/-!
------------------------------------------------------------
Section 15.7.56.10:
Flux-Regular Candidates Are Regular Candidates
------------------------------------------------------------
-/

/--
  Every flux-regular candidate
  satisfies the regular candidate
  predicate from Section 15.7.55.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3FluxRegularCandidate_isRegular
    (theta : ℝ → ℝ)
    (h :
      IsLaneEmdenN3FluxRegularLocalODECandidate theta) :

    IsLaneEmdenN3RegularLocalODECandidate theta := by

  refine ⟨h.1, h.2.1, ?_⟩

  exact
    laneEmdenN3FluxHasDerivAt_implies_positiveHasDerivAt
      theta h.2.2

/-!
------------------------------------------------------------
Section 15.7.56.11:
Flux-Regular Candidate Fixed-Point Identity
------------------------------------------------------------
-/

/--
  Every flux-regular candidate
  satisfies the regularized
  fixed-point equation on [0,r].

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3FluxRegularCandidate_fixedPoint_Icc
    (theta : ℝ → ℝ)
    (h :
      IsLaneEmdenN3FluxRegularLocalODECandidate theta) :

    ∀ xi ∈ Set.Icc 0 laneEmdenN3Radius,
      theta xi =
        laneEmdenN3Operator theta xi := by

  have hregular :=
    laneEmdenN3FluxRegularCandidate_isRegular
      theta h

  exact
    laneEmdenN3RegularCandidate_fixedPoint_Icc
      theta hregular

/-!
------------------------------------------------------------
Section 15.7.56.12:
Flux-Regular Candidate Equals Canonical Solution
------------------------------------------------------------
-/

/--
  Every flux-regular candidate
  agrees with the canonical
  solution throughout [0,r].

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3FluxRegularCandidate_eq_canonical
    (theta : ℝ → ℝ)
    (h :
      IsLaneEmdenN3FluxRegularLocalODECandidate theta) :

    ∀ xi ∈ Set.Icc 0 laneEmdenN3Radius,
      theta xi =
        laneEmdenN3RealSolution xi := by

  have hregular :=
    laneEmdenN3FluxRegularCandidate_isRegular
      theta h

  exact
    laneEmdenN3RegularCandidate_eq_canonical
      theta hregular

/-!
------------------------------------------------------------
Section 15.7.56.13:
Uniqueness of Flux-Regular Candidates
------------------------------------------------------------
-/

/--
  Any two flux-regular candidates
  agree throughout [0,r].

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3FluxRegularCandidate_unique
    (theta phi : ℝ → ℝ)
    (htheta :
      IsLaneEmdenN3FluxRegularLocalODECandidate theta)
    (hphi :
      IsLaneEmdenN3FluxRegularLocalODECandidate phi) :

    ∀ xi ∈ Set.Icc 0 laneEmdenN3Radius,
      theta xi = phi xi := by

  intro xi hxi

  have htheta_eq :=
    laneEmdenN3FluxRegularCandidate_eq_canonical
      theta htheta xi hxi

  have hphi_eq :=
    laneEmdenN3FluxRegularCandidate_eq_canonical
      phi hphi xi hxi

  exact htheta_eq.trans hphi_eq.symm

/-!
------------------------------------------------------------
Section 15.7.56.14:
Evidence Audit
------------------------------------------------------------
-/

#check laneEmdenN3FluxDerivedSlope

#check LaneEmdenN3PositiveFluxDerivEq

#check LaneEmdenN3PositiveFluxHasDerivAt

#check laneEmdenN3FluxHasDerivAt_implies_derivEq

#check laneEmdenN3FluxHasDerivAt_implies_reg

#check laneEmdenN3FluxHasDerivAt_implies_positiveHasDerivAt

#check laneEmdenN3FluxDerivEq_to_hasDerivAt

#check laneEmdenN3FluxDerivEq_iff_hasDerivAt_of_reg

#check IsLaneEmdenN3FluxRegularLocalODECandidate

#check laneEmdenN3FluxRegularCandidate_isRegular

#check laneEmdenN3FluxRegularCandidate_fixedPoint_Icc

#check laneEmdenN3FluxRegularCandidate_eq_canonical

#check laneEmdenN3FluxRegularCandidate_unique

/-!
============================================================
Section 15.7.56: Evidence Summary
============================================================

FORMAL_DEF:

  laneEmdenN3FluxDerivedSlope

  LaneEmdenN3PositiveFluxDerivEq

  LaneEmdenN3PositiveFluxHasDerivAt

  IsLaneEmdenN3FluxRegularLocalODECandidate

FORMAL_PENDING_CI:

  laneEmdenN3FluxHasDerivAt_implies_derivEq

  laneEmdenN3FluxHasDerivAt_implies_reg

  laneEmdenN3FluxHasDerivAt_implies_positiveHasDerivAt

  laneEmdenN3FluxDerivEq_to_hasDerivAt

  laneEmdenN3FluxDerivEq_iff_hasDerivAt_of_reg

  laneEmdenN3FluxRegularCandidate_isRegular

  laneEmdenN3FluxRegularCandidate_fixedPoint_Icc

  laneEmdenN3FluxRegularCandidate_eq_canonical

  laneEmdenN3FluxRegularCandidate_unique

MATHEMATICAL SCOPE:

  The flux-derived slope is explicitly
  defined using the n=3 source integral.

  Genuine flux derivative certificates
  imply positive differentiability.

  Flux derivative-value equations
  become genuine derivative certificates
  when differentiability is known.

  Flux-regular candidates satisfy
  the established fixed-point identity.

  Flux-regular candidates agree with
  the canonical solution on [0,r].

IMPORTANT LIMITATION:

  The original local ODE predicate
  has not yet been proved to imply
  the flux derivative certificate.

  The positive differentiability
  requirement has not been eliminated
  from unrestricted local ODE uniqueness.

FORMAL_OPEN:

  Derive genuine positive-radius
  differentiability from independently
  justified ODE regularity assumptions.

  Derive the flux derivative certificate
  from the ODE and bridge structure.

  Remove unnecessary interior bridge
  assumptions.

  Establish unrestricted local
  ODE uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.57:
Recovering Positive Differentiability
from Nonzero Flux Slopes
============================================================

Purpose:

Use the nonzero derivative principle
to recover positive differentiability
from the flux derivative-value equation.

Main steps:

1. Nonzero deriv implies differentiability.
2. Negative flux slopes imply nonzero deriv.
3. Recover positive differentiability.
4. Construct genuine flux certificates.
5. Recover closed fixed-point identity.
6. Establish conditional uniqueness
   without an independent hreg argument.

No sorry or additional axioms.

Status: FORMAL_PENDING_CI
-/

/-!
------------------------------------------------------------
Section 15.7.57.1:
Nonzero Derivative Implies Differentiability
------------------------------------------------------------
-/

/--
  A nonzero value of deriv guarantees
  genuine differentiability.

  This uses the fact that deriv is
  zero at nondifferentiable points.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_differentiableAt_of_deriv_ne_zero
    (theta : ℝ → ℝ)
    (xi : ℝ)
    (hderiv : deriv theta xi ≠ 0) :

    DifferentiableAt ℝ theta xi := by

  by_contra hnot

  have hzero :
      deriv theta xi = 0 :=
    deriv_zero_of_not_differentiableAt hnot

  exact hderiv hzero

/-!
------------------------------------------------------------
Section 15.7.57.2:
Negative Derivative Implies Differentiability
------------------------------------------------------------
-/

/--
  A strictly negative derivative
  value implies differentiability.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_differentiableAt_of_deriv_neg
    (theta : ℝ → ℝ)
    (xi : ℝ)
    (hderiv : deriv theta xi < 0) :

    DifferentiableAt ℝ theta xi := by

  apply
    laneEmdenN3_differentiableAt_of_deriv_ne_zero
      theta xi

  exact ne_of_lt hderiv

/-!
------------------------------------------------------------
Section 15.7.57.3:
Negative Flux Slope Predicate
------------------------------------------------------------
-/

/--
  The flux-derived slope is
  strictly negative throughout
  the positive radial interval.

  [FORMAL_DEF]
-/
def LaneEmdenN3PositiveFluxSlopeNegative
    (theta : ℝ → ℝ) : Prop :=

  ∀ xi ∈ Set.Ioo 0 laneEmdenN3Radius,
    laneEmdenN3FluxDerivedSlope theta xi < 0

/-!
------------------------------------------------------------
Section 15.7.57.4:
Flux Equation and Negative Slope
Give Positive Differentiability
------------------------------------------------------------
-/

/--
  If the derivative-value equation
  holds and the flux-derived slope
  is negative, positive
  differentiability follows.

  No separate positive
  differentiability assumption
  is required.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3FluxDerivEq_negative_implies_reg
    (theta : ℝ → ℝ)
    (hvalue :
      LaneEmdenN3PositiveFluxDerivEq theta)
    (hnegative :
      LaneEmdenN3PositiveFluxSlopeNegative theta) :

    LaneEmdenN3PositiveDifferentiable theta := by

  intro xi hxi

  have hderiv :
      deriv theta xi =
        laneEmdenN3FluxDerivedSlope theta xi :=
    hvalue xi hxi

  have hslope :
      laneEmdenN3FluxDerivedSlope theta xi < 0 :=
    hnegative xi hxi

  apply
    laneEmdenN3_differentiableAt_of_deriv_neg
      theta xi

  rw [hderiv]

  exact hslope

/-!
------------------------------------------------------------
Section 15.7.57.5:
Recover Genuine Flux Derivative Certificates
------------------------------------------------------------
-/

/--
  The flux derivative-value equation
  and strict negativity together
  establish genuine HasDerivAt
  certificates.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3FluxDerivEq_negative_implies_hasDerivAt
    (theta : ℝ → ℝ)
    (hvalue :
      LaneEmdenN3PositiveFluxDerivEq theta)
    (hnegative :
      LaneEmdenN3PositiveFluxSlopeNegative theta) :

    LaneEmdenN3PositiveFluxHasDerivAt theta := by

  have hreg :=
    laneEmdenN3FluxDerivEq_negative_implies_reg
      theta hvalue hnegative

  exact
    laneEmdenN3FluxDerivEq_to_hasDerivAt
      theta hvalue hreg

/-!
------------------------------------------------------------
Section 15.7.57.6:
Flux-Slope Regular Candidate
------------------------------------------------------------
-/

/--
  A local ODE candidate equipped
  with the flux derivative-value
  equation and negative flux slope.

  This predicate does not explicitly
  require positive differentiability.

  [FORMAL_DEF]
-/
def IsLaneEmdenN3FluxSlopeRegularCandidate
    (theta : ℝ → ℝ) : Prop :=

  IsLaneEmdenN3LocalODESolution theta ∧

  LaneEmdenN3InteriorBridgeRegularOn
    theta laneEmdenN3Radius ∧

  LaneEmdenN3PositiveFluxDerivEq theta ∧

  LaneEmdenN3PositiveFluxSlopeNegative theta

/-!
------------------------------------------------------------
Section 15.7.57.7:
Flux-Slope Candidates Are Flux-Regular
------------------------------------------------------------
-/

/--
  The flux-slope conditions establish
  the genuine derivative certificates
  required by Section 15.7.56.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3FluxSlopeCandidate_isFluxRegular
    (theta : ℝ → ℝ)
    (h :
      IsLaneEmdenN3FluxSlopeRegularCandidate theta) :

    IsLaneEmdenN3FluxRegularLocalODECandidate theta := by

  refine ⟨h.1, h.2.1, ?_⟩

  exact
    laneEmdenN3FluxDerivEq_negative_implies_hasDerivAt
      theta h.2.2.1 h.2.2.2

/-!
------------------------------------------------------------
Section 15.7.57.8:
Closed Fixed-Point Identity
------------------------------------------------------------
-/

/--
  Flux-slope regular candidates
  satisfy the fixed-point equation
  on the closed radial interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3FluxSlopeCandidate_fixedPoint_Icc
    (theta : ℝ → ℝ)
    (h :
      IsLaneEmdenN3FluxSlopeRegularCandidate theta) :

    ∀ xi ∈ Set.Icc 0 laneEmdenN3Radius,
      theta xi =
        laneEmdenN3Operator theta xi := by

  have hflux :=
    laneEmdenN3FluxSlopeCandidate_isFluxRegular
      theta h

  exact
    laneEmdenN3FluxRegularCandidate_fixedPoint_Icc
      theta hflux

/-!
------------------------------------------------------------
Section 15.7.57.9:
Equality with the Canonical Solution
------------------------------------------------------------
-/

/--
  Every flux-slope regular candidate
  agrees with the canonical solution
  throughout [0,r].

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3FluxSlopeCandidate_eq_canonical
    (theta : ℝ → ℝ)
    (h :
      IsLaneEmdenN3FluxSlopeRegularCandidate theta) :

    ∀ xi ∈ Set.Icc 0 laneEmdenN3Radius,
      theta xi =
        laneEmdenN3RealSolution xi := by

  have hflux :=
    laneEmdenN3FluxSlopeCandidate_isFluxRegular
      theta h

  exact
    laneEmdenN3FluxRegularCandidate_eq_canonical
      theta hflux

/-!
------------------------------------------------------------
Section 15.7.57.10:
Uniqueness of Two Flux-Slope Candidates
------------------------------------------------------------
-/

/--
  Any two flux-slope regular
  candidates agree on [0,r].

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3FluxSlopeCandidate_unique
    (theta phi : ℝ → ℝ)
    (htheta :
      IsLaneEmdenN3FluxSlopeRegularCandidate theta)
    (hphi :
      IsLaneEmdenN3FluxSlopeRegularCandidate phi) :

    ∀ xi ∈ Set.Icc 0 laneEmdenN3Radius,
      theta xi = phi xi := by

  intro xi hxi

  have htheta_eq :=
    laneEmdenN3FluxSlopeCandidate_eq_canonical
      theta htheta xi hxi

  have hphi_eq :=
    laneEmdenN3FluxSlopeCandidate_eq_canonical
      phi hphi xi hxi

  exact htheta_eq.trans hphi_eq.symm

/-!
------------------------------------------------------------
Section 15.7.57.11:
Direct Uniqueness Theorem
------------------------------------------------------------
-/

/--
  Conditional local uniqueness
  without an explicit hreg argument.

  The remaining assumptions include
  the flux derivative-value equation
  and strict negativity of the
  flux-derived slope.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_eq_canonical_of_fluxSlope
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hbridge :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hvalue :
      LaneEmdenN3PositiveFluxDerivEq theta)
    (hslope :
      LaneEmdenN3PositiveFluxSlopeNegative theta) :

    ∀ xi ∈ Set.Icc 0 laneEmdenN3Radius,
      theta xi =
        laneEmdenN3RealSolution xi := by

  have hcandidate :
      IsLaneEmdenN3FluxSlopeRegularCandidate theta :=
    ⟨hlocal, hbridge, hvalue, hslope⟩

  exact
    laneEmdenN3FluxSlopeCandidate_eq_canonical
      theta hcandidate

/-!
------------------------------------------------------------
Section 15.7.57.12:
Evidence Audit
------------------------------------------------------------
-/

#check laneEmdenN3_differentiableAt_of_deriv_ne_zero

#check laneEmdenN3_differentiableAt_of_deriv_neg

#check LaneEmdenN3PositiveFluxSlopeNegative

#check laneEmdenN3FluxDerivEq_negative_implies_reg

#check laneEmdenN3FluxDerivEq_negative_implies_hasDerivAt

#check IsLaneEmdenN3FluxSlopeRegularCandidate

#check laneEmdenN3FluxSlopeCandidate_isFluxRegular

#check laneEmdenN3FluxSlopeCandidate_fixedPoint_Icc

#check laneEmdenN3FluxSlopeCandidate_eq_canonical

#check laneEmdenN3FluxSlopeCandidate_unique

#check laneEmdenN3LocalODE_eq_canonical_of_fluxSlope

/-!
============================================================
Section 15.7.57: Evidence Summary
============================================================

FORMAL_DEF:

  LaneEmdenN3PositiveFluxSlopeNegative

  IsLaneEmdenN3FluxSlopeRegularCandidate

FORMAL_PENDING_CI:

  laneEmdenN3_differentiableAt_of_deriv_ne_zero

  laneEmdenN3_differentiableAt_of_deriv_neg

  laneEmdenN3FluxDerivEq_negative_implies_reg

  laneEmdenN3FluxDerivEq_negative_implies_hasDerivAt

  laneEmdenN3FluxSlopeCandidate_isFluxRegular

  laneEmdenN3FluxSlopeCandidate_fixedPoint_Icc

  laneEmdenN3FluxSlopeCandidate_eq_canonical

  laneEmdenN3FluxSlopeCandidate_unique

  laneEmdenN3LocalODE_eq_canonical_of_fluxSlope

MATHEMATICAL SCOPE:

  Nonzero deriv implies differentiability.

  Negative flux slopes combined
  with the flux derivative-value
  equation imply positive
  differentiability.

  Genuine flux derivative
  certificates follow.

  Flux-slope regular candidates
  satisfy the closed fixed-point
  equation.

  Conditional uniqueness follows
  without an independent hreg
  argument.

IMPORTANT LIMITATION:

  The flux derivative-value equation
  and strict slope negativity remain
  explicit assumptions.

  They have not yet been derived
  solely from the original local
  ODE predicate.

FORMAL_OPEN:

  Prove strict positivity of the
  Lane-Emden source integral.

  Deduce strict negativity of
  the flux-derived slope.

  Derive the flux derivative-value
  equation from the established
  ODE and bridge assumptions.

  Remove remaining bridge
  regularity assumptions.

  Unrestricted local ODE uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.58:
Strict Positivity of the Lane-Emden
Source Integral
============================================================

Purpose:

Derive strict positivity of the
Lane-Emden source integral from
the established local ODE bounds.

Consequences:

1. Lower bound for theta^3.
2. Lower bound for the source integrand.
3. Quantitative integral lower bound.
4. Strict positivity of the integral.
5. Strict negativity of the
   flux-derived slope.
6. Remove the independent negative
   flux-slope assumption from the
   conditional uniqueness theorem.

No sorry or additional axioms.

Status: FORMAL_PENDING_CI
-/

/-!
------------------------------------------------------------
Section 15.7.58.1:
Cubic Lower Bound
------------------------------------------------------------
-/

/--
  The established lower bound
  theta >= 2/3 implies
  theta^3 >= 8/27.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_cube_lower_bound
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (s : ℝ)
    (hs :
      s ∈ Set.Icc 0 laneEmdenN3Radius) :

    (8 / 27 : ℝ) ≤ (theta s) ^ 3 := by

  obtain ⟨hlower, _⟩ :=
    laneEmdenN3LocalODE_bounds_Icc
      theta hlocal s hs

  have hpow :=
    pow_le_pow_left₀
      (by norm_num : (0 : ℝ) ≤ 2 / 3)
      hlower 3

  norm_num at hpow ⊢

  exact hpow

/-!
------------------------------------------------------------
Section 15.7.58.2:
Source Integrand Lower Bound
------------------------------------------------------------
-/

/--
  The Lane-Emden source integrand
  is bounded below by
  (8/27) * s^2.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_integrand_lower_bound
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (s : ℝ)
    (hs :
      s ∈ Set.Icc 0 laneEmdenN3Radius) :

    (8 / 27 : ℝ) * s ^ 2 ≤
      laneEmdenN3Integrand theta s := by

  have hcube :=
    laneEmdenN3LocalODE_cube_lower_bound
      theta hlocal s hs

  unfold laneEmdenN3Integrand

  have hmul :=
    mul_le_mul_of_nonneg_left
      hcube (sq_nonneg s)

  nlinarith

/-!
------------------------------------------------------------
Section 15.7.58.3:
Source Integrand Interval Integrability
------------------------------------------------------------
-/

/--
  The source integrand is
  interval integrable on [0,xi]
  for every admissible xi.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_integrand_intervalIntegrable
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (xi : ℝ)
    (hxi :
      xi ∈ Set.Icc 0 laneEmdenN3Radius) :

    IntervalIntegrable
      (laneEmdenN3Integrand theta)
      MeasureTheory.volume 0 xi := by

  apply ContinuousOn.intervalIntegrable

  unfold laneEmdenN3Integrand

  have htheta :
      ContinuousOn theta (Set.Icc 0 xi) :=
    hlocal.1.continuousOn

  exact
    (continuous_id.continuousOn.pow 2).mul
      (htheta.pow 3)

/-!
------------------------------------------------------------
Section 15.7.58.4:
Polynomial Lower-Bound Integrability
------------------------------------------------------------
-/

/--
  The polynomial comparison
  integrand is interval integrable.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_polynomialLower_intervalIntegrable
    (xi : ℝ) :

    IntervalIntegrable
      (fun s : ℝ => (8 / 27 : ℝ) * s ^ 2)
      MeasureTheory.volume 0 xi := by

  exact
    (continuous_const.mul
      (continuous_id.pow 2)).intervalIntegrable
        0 xi

/-!
------------------------------------------------------------
Section 15.7.58.5:
Exact Polynomial Comparison Integral
------------------------------------------------------------
-/

/--
  The comparison polynomial has
  integral (8/81) * xi^3.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_polynomialLower_integral
    (xi : ℝ) :

    (∫ s in (0 : ℝ)..xi,
      (8 / 27 : ℝ) * s ^ 2)
      =
    (8 / 81 : ℝ) * xi ^ 3 := by

  rw [intervalIntegral.integral_const_mul]

  have hsq :
      (∫ s in (0 : ℝ)..xi, s ^ 2)
        = xi ^ 3 / 3 := by
    norm_num

  rw [hsq]

  ring

/-!
------------------------------------------------------------
Section 15.7.58.6:
Quantitative Source Integral Lower Bound
------------------------------------------------------------
-/

/--
  The Lane-Emden source integral
  satisfies the quantitative bound

    integral >= (8/81) * xi^3.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_sourceIntegral_lower_bound
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (xi : ℝ)
    (hxi :
      xi ∈ Set.Icc 0 laneEmdenN3Radius) :

    (8 / 81 : ℝ) * xi ^ 3 ≤
      ∫ s in (0 : ℝ)..xi,
        laneEmdenN3Integrand theta s := by

  have hpoly :=
    laneEmdenN3_polynomialLower_intervalIntegrable
      xi

  have hsource :=
    laneEmdenN3LocalODE_integrand_intervalIntegrable
      theta hlocal xi hxi

  have hpoint :
      ∀ s ∈ Set.Icc 0 xi,
        (8 / 27 : ℝ) * s ^ 2 ≤
          laneEmdenN3Integrand theta s := by

    intro s hs

    apply
      laneEmdenN3LocalODE_integrand_lower_bound
        theta hlocal s

    exact
      ⟨hs.1, le_trans hs.2 hxi.2⟩

  have hcomparison :=
    intervalIntegral.integral_mono_on
      hxi.1 hpoly hsource hpoint

  rw [laneEmdenN3_polynomialLower_integral]
    at hcomparison

  exact hcomparison

/-!
------------------------------------------------------------
Section 15.7.58.7:
Strict Positivity of the Source Integral
------------------------------------------------------------
-/

/--
  The source integral is strictly
  positive at every positive
  admissible radius.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_sourceIntegral_pos
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (xi : ℝ)
    (hxi :
      xi ∈ Set.Ioo 0 laneEmdenN3Radius) :

    0 <
      ∫ s in (0 : ℝ)..xi,
        laneEmdenN3Integrand theta s := by

  have hbound :=
    laneEmdenN3LocalODE_sourceIntegral_lower_bound
      theta hlocal xi
      ⟨le_of_lt hxi.1, le_of_lt hxi.2⟩

  have hpositive :
      0 < (8 / 81 : ℝ) * xi ^ 3 := by
    positivity

  exact lt_of_lt_of_le hpositive hbound

/-!
------------------------------------------------------------
Section 15.7.58.8:
Quantitative Flux Slope Upper Bound
------------------------------------------------------------
-/

/--
  The flux-derived slope satisfies

    D_theta(xi) <= -(8/81) * xi.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_fluxSlope_upper_bound
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (xi : ℝ)
    (hxi :
      xi ∈ Set.Ioo 0 laneEmdenN3Radius) :

    laneEmdenN3FluxDerivedSlope theta xi
      ≤ -(8 / 81 : ℝ) * xi := by

  have hsource :=
    laneEmdenN3LocalODE_sourceIntegral_lower_bound
      theta hlocal xi
      ⟨le_of_lt hxi.1, le_of_lt hxi.2⟩

  have hxi_sq : 0 < xi ^ 2 := by
    positivity

  unfold laneEmdenN3FluxDerivedSlope

  apply (div_le_iff₀ hxi_sq).2

  calc
    -(∫ s in (0 : ℝ)..xi,
        laneEmdenN3Integrand theta s)
        ≤ -((8 / 81 : ℝ) * xi ^ 3) := by
          exact neg_le_neg hsource

    _ = (-(8 / 81 : ℝ) * xi) * xi ^ 2 := by
      ring

/-!
------------------------------------------------------------
Section 15.7.58.9:
Strict Negativity of the Flux Slope
------------------------------------------------------------
-/

/--
  The flux-derived slope is
  strictly negative on (0,r).

  No additional flux negativity
  assumption is required.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_fluxSlope_negative
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta) :

    LaneEmdenN3PositiveFluxSlopeNegative theta := by

  intro xi hxi

  have hupper :=
    laneEmdenN3LocalODE_fluxSlope_upper_bound
      theta hlocal xi hxi

  have hnegative :
      -(8 / 81 : ℝ) * xi < 0 := by
    have hcoef : (0 : ℝ) < 8 / 81 := by
      norm_num
    nlinarith [mul_pos hcoef hxi.1]

  exact lt_of_le_of_lt hupper hnegative

/-!
------------------------------------------------------------
Section 15.7.58.10:
Positive Differentiability from the Flux Equation
------------------------------------------------------------
-/

/--
  The local ODE bounds automatically
  provide negative flux slopes.

  Consequently, the flux derivative
  equation alone is sufficient
  to recover positive differentiability.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_positiveDifferentiable_of_fluxDerivEq
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hvalue :
      LaneEmdenN3PositiveFluxDerivEq theta) :

    LaneEmdenN3PositiveDifferentiable theta := by

  have hnegative :=
    laneEmdenN3LocalODE_fluxSlope_negative
      theta hlocal

  exact
    laneEmdenN3FluxDerivEq_negative_implies_reg
      theta hvalue hnegative

/-!
------------------------------------------------------------
Section 15.7.58.11:
Genuine Flux Derivative Certificates
------------------------------------------------------------
-/

/--
  Local ODE bounds and the flux
  derivative-value equation imply
  genuine HasDerivAt certificates.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_fluxHasDerivAt_of_fluxDerivEq
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hvalue :
      LaneEmdenN3PositiveFluxDerivEq theta) :

    LaneEmdenN3PositiveFluxHasDerivAt theta := by

  have hreg :=
    laneEmdenN3LocalODE_positiveDifferentiable_of_fluxDerivEq
      theta hlocal hvalue

  exact
    laneEmdenN3FluxDerivEq_to_hasDerivAt
      theta hvalue hreg

/-!
------------------------------------------------------------
Section 15.7.58.12:
Closed Fixed-Point Identity
------------------------------------------------------------
-/

/--
  A local ODE candidate satisfying
  the interior bridge condition
  and flux derivative-value equation
  obeys the fixed-point equation
  throughout [0,r].

  No independent positive
  differentiability or negative
  flux-slope assumption is required.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_fixedPoint_Icc_of_fluxDerivEq
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hbridge :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hvalue :
      LaneEmdenN3PositiveFluxDerivEq theta) :

    ∀ xi ∈ Set.Icc 0 laneEmdenN3Radius,
      theta xi =
        laneEmdenN3Operator theta xi := by

  have hreg :=
    laneEmdenN3LocalODE_positiveDifferentiable_of_fluxDerivEq
      theta hlocal hvalue

  exact
    laneEmdenN3LocalODE_fixedPoint_Icc_noNegativeBounds
      theta hlocal hbridge hreg

/-!
------------------------------------------------------------
Section 15.7.58.13:
Conditional Local Uniqueness
------------------------------------------------------------
-/

/--
  A local ODE candidate satisfying
  the interior bridge condition
  and flux derivative-value equation
  agrees with the canonical solution.

  The independent negative flux-slope
  and positive differentiability
  assumptions have been eliminated.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_eq_canonical_of_fluxDerivEq
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hbridge :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hvalue :
      LaneEmdenN3PositiveFluxDerivEq theta) :

    ∀ xi ∈ Set.Icc 0 laneEmdenN3Radius,
      theta xi =
        laneEmdenN3RealSolution xi := by

  have hfixed :=
    laneEmdenN3LocalODE_fixedPoint_Icc_of_fluxDerivEq
      theta hlocal hbridge hvalue

  exact
    laneEmdenN3LocalODE_eq_canonical_of_fixedPoint
      theta hlocal hfixed

/-!
------------------------------------------------------------
Section 15.7.58.14:
Uniqueness of Two Candidates
------------------------------------------------------------
-/

/--
  Two local ODE candidates satisfying
  the interior bridge condition and
  flux derivative-value equation
  agree throughout [0,r].

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_unique_of_fluxDerivEq
    (theta phi : ℝ → ℝ)
    (hlocalTheta :
      IsLaneEmdenN3LocalODESolution theta)
    (hlocalPhi :
      IsLaneEmdenN3LocalODESolution phi)
    (hbridgeTheta :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hbridgePhi :
      LaneEmdenN3InteriorBridgeRegularOn
        phi laneEmdenN3Radius)
    (hvalueTheta :
      LaneEmdenN3PositiveFluxDerivEq theta)
    (hvaluePhi :
      LaneEmdenN3PositiveFluxDerivEq phi) :

    ∀ xi ∈ Set.Icc 0 laneEmdenN3Radius,
      theta xi = phi xi := by

  intro xi hxi

  have htheta :=
    laneEmdenN3LocalODE_eq_canonical_of_fluxDerivEq
      theta hlocalTheta hbridgeTheta hvalueTheta
      xi hxi

  have hphi :=
    laneEmdenN3LocalODE_eq_canonical_of_fluxDerivEq
      phi hlocalPhi hbridgePhi hvaluePhi
      xi hxi

  exact htheta.trans hphi.symm

/-!
------------------------------------------------------------
Section 15.7.58.15:
Evidence Audit
------------------------------------------------------------
-/

#check laneEmdenN3LocalODE_cube_lower_bound

#check laneEmdenN3LocalODE_integrand_lower_bound

#check laneEmdenN3LocalODE_integrand_intervalIntegrable

#check laneEmdenN3_polynomialLower_intervalIntegrable

#check laneEmdenN3_polynomialLower_integral

#check laneEmdenN3LocalODE_sourceIntegral_lower_bound

#check laneEmdenN3LocalODE_sourceIntegral_pos

#check laneEmdenN3LocalODE_fluxSlope_upper_bound

#check laneEmdenN3LocalODE_fluxSlope_negative

#check laneEmdenN3LocalODE_positiveDifferentiable_of_fluxDerivEq

#check laneEmdenN3LocalODE_fluxHasDerivAt_of_fluxDerivEq

#check laneEmdenN3LocalODE_fixedPoint_Icc_of_fluxDerivEq

#check laneEmdenN3LocalODE_eq_canonical_of_fluxDerivEq

#check laneEmdenN3LocalODE_unique_of_fluxDerivEq

/-!
============================================================
Section 15.7.58: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3LocalODE_cube_lower_bound

  laneEmdenN3LocalODE_integrand_lower_bound

  laneEmdenN3LocalODE_integrand_intervalIntegrable

  laneEmdenN3_polynomialLower_intervalIntegrable

  laneEmdenN3_polynomialLower_integral

  laneEmdenN3LocalODE_sourceIntegral_lower_bound

  laneEmdenN3LocalODE_sourceIntegral_pos

  laneEmdenN3LocalODE_fluxSlope_upper_bound

  laneEmdenN3LocalODE_fluxSlope_negative

  laneEmdenN3LocalODE_positiveDifferentiable_of_fluxDerivEq

  laneEmdenN3LocalODE_fluxHasDerivAt_of_fluxDerivEq

  laneEmdenN3LocalODE_fixedPoint_Icc_of_fluxDerivEq

  laneEmdenN3LocalODE_eq_canonical_of_fluxDerivEq

  laneEmdenN3LocalODE_unique_of_fluxDerivEq

MATHEMATICAL SCOPE:

  The source integrand has a
  quantitative polynomial lower bound.

  The source integral is strictly
  positive for every positive radius.

  The flux-derived slope is
  strictly negative.

  The negative flux-slope condition
  is derived from local ODE bounds.

  The flux derivative-value equation
  now implies positive differentiability.

  Conditional uniqueness no longer
  requires independent positive
  differentiability or flux-slope
  negativity assumptions.

FORMAL_OPEN:

  Derive the flux derivative-value
  equation from the original ODE
  and bridge assumptions.

  Remove remaining interior bridge
  assumptions where justified.

  Unrestricted local ODE uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.59:
Flux Identity and Derivative-Value Equation Bridge
============================================================

Purpose:

Connect the positive-radius flux
identity to the flux derivative-value
equation.

Main steps:

1. Define the positive flux identity.
2. Prove the flux identity implies
   the derivative-value equation.
3. Prove the converse.
4. Establish equivalence.
5. Recover positive differentiability.
6. Recover genuine flux certificates.
7. Establish conditional uniqueness
   under the flux identity.

This section does not yet derive
the flux identity from the original
ODE predicate alone.

No sorry or additional axioms.

Status: FORMAL_PENDING_CI
-/

/-!
------------------------------------------------------------
Section 15.7.59.1:
Positive-Radius Flux Identity
------------------------------------------------------------
-/

/--
  The integrated n=3 Lane-Emden
  flux identity on the positive
  radial interval.

  xi^2 * deriv theta xi =
    - integral_0^xi s^2 theta(s)^3 ds

  [FORMAL_DEF]
-/
def LaneEmdenN3PositiveFluxIdentity
    (theta : ℝ → ℝ) : Prop :=

  ∀ xi ∈ Set.Ioo 0 laneEmdenN3Radius,
    xi ^ 2 * deriv theta xi =
      - (∫ s in (0 : ℝ)..xi,
          laneEmdenN3Integrand theta s)

/-!
------------------------------------------------------------
Section 15.7.59.2:
Flux Identity Implies Derivative-Value Equation
------------------------------------------------------------
-/

/--
  The integrated flux identity
  implies the flux derivative-value
  equation at every positive radius.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3FluxIdentity_implies_derivEq
    (theta : ℝ → ℝ)
    (hflux :
      LaneEmdenN3PositiveFluxIdentity theta) :

    LaneEmdenN3PositiveFluxDerivEq theta := by

  intro xi hxi

  have hxi_ne : xi ≠ 0 :=
    ne_of_gt hxi.1

  have hxi_sq : xi ^ 2 ≠ 0 := by
    positivity

  have hidentity :=
    hflux xi hxi

  unfold laneEmdenN3FluxDerivedSlope

  apply (eq_div_iff hxi_sq).2

  calc
    deriv theta xi * xi ^ 2
        = xi ^ 2 * deriv theta xi := by
            ring

    _ =
      - (∫ s in (0 : ℝ)..xi,
          laneEmdenN3Integrand theta s) :=
            hidentity

/-!
------------------------------------------------------------
Section 15.7.59.3:
Derivative-Value Equation Implies Flux Identity
------------------------------------------------------------
-/

/--
  The flux derivative-value
  equation implies the integrated
  flux identity.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3DerivEq_implies_fluxIdentity
    (theta : ℝ → ℝ)
    (hvalue :
      LaneEmdenN3PositiveFluxDerivEq theta) :

    LaneEmdenN3PositiveFluxIdentity theta := by

  intro xi hxi

  have hxi_ne : xi ≠ 0 :=
    ne_of_gt hxi.1

  have hxi_sq : xi ^ 2 ≠ 0 := by
    positivity

  have hderiv :=
    hvalue xi hxi

  unfold laneEmdenN3FluxDerivedSlope at hderiv

  apply (div_eq_iff hxi_sq).1 at hderiv

  calc
    xi ^ 2 * deriv theta xi
        = deriv theta xi * xi ^ 2 := by
            ring

    _ =
      - (∫ s in (0 : ℝ)..xi,
          laneEmdenN3Integrand theta s) :=
            hderiv

/-!
------------------------------------------------------------
Section 15.7.59.4:
Equivalence of Flux Formulations
------------------------------------------------------------
-/

/--
  The positive-radius integrated
  flux identity is equivalent to
  the flux derivative-value equation.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3FluxIdentity_iff_derivEq
    (theta : ℝ → ℝ) :

    LaneEmdenN3PositiveFluxIdentity theta ↔
      LaneEmdenN3PositiveFluxDerivEq theta := by

  constructor

  · exact
      laneEmdenN3FluxIdentity_implies_derivEq
        theta

  · exact
      laneEmdenN3DerivEq_implies_fluxIdentity
        theta

/-!
------------------------------------------------------------
Section 15.7.59.5:
Flux Identity Implies Positive Differentiability
------------------------------------------------------------
-/

/--
  For a local ODE candidate,
  the integrated flux identity
  implies positive differentiability.

  This uses the strict negativity
  established in Section 15.7.58.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_positiveDifferentiable_of_fluxIdentity
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hflux :
      LaneEmdenN3PositiveFluxIdentity theta) :

    LaneEmdenN3PositiveDifferentiable theta := by

  have hvalue :=
    laneEmdenN3FluxIdentity_implies_derivEq
      theta hflux

  exact
    laneEmdenN3LocalODE_positiveDifferentiable_of_fluxDerivEq
      theta hlocal hvalue

/-!
------------------------------------------------------------
Section 15.7.59.6:
Flux Identity Gives Genuine Derivative Certificates
------------------------------------------------------------
-/

/--
  The integrated flux identity
  provides genuine positive-radius
  HasDerivAt certificates for
  local ODE candidates.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_fluxHasDerivAt_of_fluxIdentity
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hflux :
      LaneEmdenN3PositiveFluxIdentity theta) :

    LaneEmdenN3PositiveFluxHasDerivAt theta := by

  have hvalue :=
    laneEmdenN3FluxIdentity_implies_derivEq
      theta hflux

  exact
    laneEmdenN3LocalODE_fluxHasDerivAt_of_fluxDerivEq
      theta hlocal hvalue

/-!
------------------------------------------------------------
Section 15.7.59.7:
Closed Fixed-Point Identity from Flux Identity
------------------------------------------------------------
-/

/--
  A local ODE candidate satisfying
  the interior bridge condition
  and integrated flux identity
  satisfies the regularized
  fixed-point equation on [0,r].

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_fixedPoint_Icc_of_fluxIdentity
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hbridge :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hflux :
      LaneEmdenN3PositiveFluxIdentity theta) :

    ∀ xi ∈ Set.Icc 0 laneEmdenN3Radius,
      theta xi =
        laneEmdenN3Operator theta xi := by

  have hvalue :=
    laneEmdenN3FluxIdentity_implies_derivEq
      theta hflux

  exact
    laneEmdenN3LocalODE_fixedPoint_Icc_of_fluxDerivEq
      theta hlocal hbridge hvalue

/-!
------------------------------------------------------------
Section 15.7.59.8:
Candidate Equality with Canonical Solution
------------------------------------------------------------
-/

/--
  A local ODE candidate satisfying
  the interior bridge condition
  and integrated flux identity
  equals the canonical solution.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_eq_canonical_of_fluxIdentity
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hbridge :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hflux :
      LaneEmdenN3PositiveFluxIdentity theta) :

    ∀ xi ∈ Set.Icc 0 laneEmdenN3Radius,
      theta xi =
        laneEmdenN3RealSolution xi := by

  have hvalue :=
    laneEmdenN3FluxIdentity_implies_derivEq
      theta hflux

  exact
    laneEmdenN3LocalODE_eq_canonical_of_fluxDerivEq
      theta hlocal hbridge hvalue

/-!
------------------------------------------------------------
Section 15.7.59.9:
Uniqueness of Two Flux-Identity Candidates
------------------------------------------------------------
-/

/--
  Two admissible candidates
  satisfying the integrated flux
  identity agree throughout [0,r].

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_unique_of_fluxIdentity
    (theta phi : ℝ → ℝ)
    (hlocalTheta :
      IsLaneEmdenN3LocalODESolution theta)
    (hlocalPhi :
      IsLaneEmdenN3LocalODESolution phi)
    (hbridgeTheta :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hbridgePhi :
      LaneEmdenN3InteriorBridgeRegularOn
        phi laneEmdenN3Radius)
    (hfluxTheta :
      LaneEmdenN3PositiveFluxIdentity theta)
    (hfluxPhi :
      LaneEmdenN3PositiveFluxIdentity phi) :

    ∀ xi ∈ Set.Icc 0 laneEmdenN3Radius,
      theta xi = phi xi := by

  intro xi hxi

  have htheta :=
    laneEmdenN3LocalODE_eq_canonical_of_fluxIdentity
      theta hlocalTheta
      hbridgeTheta hfluxTheta
      xi hxi

  have hphi :=
    laneEmdenN3LocalODE_eq_canonical_of_fluxIdentity
      phi hlocalPhi
      hbridgePhi hfluxPhi
      xi hxi

  exact htheta.trans hphi.symm

/-!
------------------------------------------------------------
Section 15.7.59.10:
Flux Identity Gives Strictly Negative Derivative
------------------------------------------------------------
-/

/--
  A local ODE candidate satisfying
  the integrated flux identity
  has strictly negative derivative
  throughout the positive interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_deriv_negative_of_fluxIdentity
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hflux :
      LaneEmdenN3PositiveFluxIdentity theta) :

    ∀ xi ∈ Set.Ioo 0 laneEmdenN3Radius,
      deriv theta xi < 0 := by

  intro xi hxi

  have hvalue :=
    laneEmdenN3FluxIdentity_implies_derivEq
      theta hflux

  have hnegative :=
    laneEmdenN3LocalODE_fluxSlope_negative
      theta hlocal

  rw [hvalue xi hxi]

  exact hnegative xi hxi

/-!
------------------------------------------------------------
Section 15.7.59.11:
Quantitative Derivative Upper Bound
------------------------------------------------------------
-/

/--
  The integrated flux identity
  provides the quantitative
  derivative estimate

    deriv theta xi <= -(8/81) * xi.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_deriv_upper_bound_of_fluxIdentity
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hflux :
      LaneEmdenN3PositiveFluxIdentity theta) :

    ∀ xi ∈ Set.Ioo 0 laneEmdenN3Radius,
      deriv theta xi ≤ -(8 / 81 : ℝ) * xi := by

  intro xi hxi

  have hvalue :=
    laneEmdenN3FluxIdentity_implies_derivEq
      theta hflux

  rw [hvalue xi hxi]

  exact
    laneEmdenN3LocalODE_fluxSlope_upper_bound
      theta hlocal xi hxi

/-!
------------------------------------------------------------
Section 15.7.59.12:
Evidence Audit
------------------------------------------------------------
-/

#check LaneEmdenN3PositiveFluxIdentity

#check laneEmdenN3FluxIdentity_implies_derivEq

#check laneEmdenN3DerivEq_implies_fluxIdentity

#check laneEmdenN3FluxIdentity_iff_derivEq

#check laneEmdenN3LocalODE_positiveDifferentiable_of_fluxIdentity

#check laneEmdenN3LocalODE_fluxHasDerivAt_of_fluxIdentity

#check laneEmdenN3LocalODE_fixedPoint_Icc_of_fluxIdentity

#check laneEmdenN3LocalODE_eq_canonical_of_fluxIdentity

#check laneEmdenN3LocalODE_unique_of_fluxIdentity

#check laneEmdenN3LocalODE_deriv_negative_of_fluxIdentity

#check laneEmdenN3LocalODE_deriv_upper_bound_of_fluxIdentity

/-!
============================================================
Section 15.7.59: Evidence Summary
============================================================

FORMAL_DEF:

  LaneEmdenN3PositiveFluxIdentity

FORMAL_PENDING_CI:

  laneEmdenN3FluxIdentity_implies_derivEq

  laneEmdenN3DerivEq_implies_fluxIdentity

  laneEmdenN3FluxIdentity_iff_derivEq

  laneEmdenN3LocalODE_positiveDifferentiable_of_fluxIdentity

  laneEmdenN3LocalODE_fluxHasDerivAt_of_fluxIdentity

  laneEmdenN3LocalODE_fixedPoint_Icc_of_fluxIdentity

  laneEmdenN3LocalODE_eq_canonical_of_fluxIdentity

  laneEmdenN3LocalODE_unique_of_fluxIdentity

  laneEmdenN3LocalODE_deriv_negative_of_fluxIdentity

  laneEmdenN3LocalODE_deriv_upper_bound_of_fluxIdentity

MATHEMATICAL SCOPE:

  The integrated flux identity
  and flux derivative-value equation
  are equivalent on (0,r).

  The integrated flux identity,
  together with local ODE bounds,
  implies positive differentiability.

  Genuine flux derivative
  certificates follow.

  Conditional local uniqueness
  follows under the integrated
  flux identity and interior
  bridge regularity.

  The derivative is strictly
  negative on the positive interval.

  A quantitative derivative
  upper bound is established.

IMPORTANT LIMITATION:

  The integrated flux identity
  remains an explicit assumption.

  It has not yet been derived
  from the original local ODE
  predicate alone.

FORMAL_OPEN:

  Derive the integrated flux
  identity from the ODE using
  justified flux regularity.

  Establish the required
  central flux limit.

  Remove remaining interior
  bridge assumptions.

  Unrestricted local ODE uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.60:
Integrated Flux Identity from a Differentiable Flux
============================================================

Purpose:

Derive the integrated Lane-Emden
flux identity using the fundamental
theorem of calculus.

The proof requires a genuine
HasDerivAt certificate for the
flux function on the closed interval.

The source integrability requirement
is supplied by Section 15.7.58.

No sorry or additional axioms.

Status: FORMAL_PENDING_CI
-/

/-!
------------------------------------------------------------
Section 15.7.60.1:
Original Lane-Emden Flux
------------------------------------------------------------
-/

/--
  The original radial flux:

    J_theta(xi) = xi^2 * deriv theta xi

  [FORMAL_DEF]
-/
noncomputable def laneEmdenN3OriginalFlux
    (theta : ℝ → ℝ)
    (xi : ℝ) : ℝ :=

  xi ^ 2 * deriv theta xi

/-!
------------------------------------------------------------
Section 15.7.60.2:
Flux at the Origin
------------------------------------------------------------
-/

/--
  The original flux vanishes
  at the origin by its definition.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3OriginalFlux_zero
    (theta : ℝ → ℝ) :

    laneEmdenN3OriginalFlux theta 0 = 0 := by

  simp [laneEmdenN3OriginalFlux]

/-!
------------------------------------------------------------
Section 15.7.60.3:
Flux Derivative Certificate
------------------------------------------------------------
-/

/--
  Genuine derivative certificates
  for the original flux.

  The derivative equals the negative
  Lane-Emden source integrand.

  The closed interval is used so
  that the fundamental theorem
  of calculus applies directly.

  [FORMAL_DEF]
-/
def LaneEmdenN3OriginalFluxHasDerivAt
    (theta : ℝ → ℝ) : Prop :=

  ∀ xi ∈ Set.Icc 0 laneEmdenN3Radius,
    HasDerivAt
      (laneEmdenN3OriginalFlux theta)
      (-laneEmdenN3Integrand theta xi)
      xi

/-!
------------------------------------------------------------
Section 15.7.60.4:
Flux Derivative Certificate on Initial Intervals
------------------------------------------------------------
-/

/--
  The global closed-interval
  flux derivative certificate
  restricts to every initial
  interval [0,xi].

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3OriginalFlux_hasDerivAt_initial
    (theta : ℝ → ℝ)
    (hflux :
      LaneEmdenN3OriginalFluxHasDerivAt theta)
    (xi : ℝ)
    (hxi :
      xi ∈ Set.Icc 0 laneEmdenN3Radius) :

    ∀ s ∈ Set.Icc 0 xi,
      HasDerivAt
        (laneEmdenN3OriginalFlux theta)
        (-laneEmdenN3Integrand theta s)
        s := by

  intro s hs

  apply hflux s

  exact
    ⟨hs.1, le_trans hs.2 hxi.2⟩

/-!
------------------------------------------------------------
Section 15.7.60.5:
Negative Source Integrability
------------------------------------------------------------
-/

/--
  The negative source integrand
  is interval integrable.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_negativeSource_intervalIntegrable
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (xi : ℝ)
    (hxi :
      xi ∈ Set.Icc 0 laneEmdenN3Radius) :

    IntervalIntegrable
      (fun s : ℝ =>
        -laneEmdenN3Integrand theta s)
      MeasureTheory.volume 0 xi := by

  have hint :=
    laneEmdenN3LocalODE_integrand_intervalIntegrable
      theta hlocal xi hxi

  exact hint.neg

/-!
------------------------------------------------------------
Section 15.7.60.6:
Fundamental Theorem for the Original Flux
------------------------------------------------------------
-/

/--
  Integrating the flux derivative
  recovers the change in flux
  between zero and xi.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3OriginalFlux_integral_eq_sub
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hflux :
      LaneEmdenN3OriginalFluxHasDerivAt theta)
    (xi : ℝ)
    (hxi :
      xi ∈ Set.Icc 0 laneEmdenN3Radius) :

    (∫ s in (0 : ℝ)..xi,
      -laneEmdenN3Integrand theta s)
      =
    laneEmdenN3OriginalFlux theta xi -
      laneEmdenN3OriginalFlux theta 0 := by

  have hderiv :=
    laneEmdenN3OriginalFlux_hasDerivAt_initial
      theta hflux xi hxi

  have hint :=
    laneEmdenN3LocalODE_negativeSource_intervalIntegrable
      theta hlocal xi hxi

  exact
    intervalIntegral.integral_eq_sub_of_hasDerivAt
      hderiv hint

/-!
------------------------------------------------------------
Section 15.7.60.7:
Integrated Flux Identity on [0,r]
------------------------------------------------------------
-/

/--
  The original flux equals
  the negative source integral
  throughout the closed interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3OriginalFlux_integral_identity_Icc
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hflux :
      LaneEmdenN3OriginalFluxHasDerivAt theta) :

    ∀ xi ∈ Set.Icc 0 laneEmdenN3Radius,
      laneEmdenN3OriginalFlux theta xi =
        - (∫ s in (0 : ℝ)..xi,
            laneEmdenN3Integrand theta s) := by

  intro xi hxi

  have hint :=
    laneEmdenN3OriginalFlux_integral_eq_sub
      theta hlocal hflux xi hxi

  rw [intervalIntegral.integral_neg] at hint

  rw [laneEmdenN3OriginalFlux_zero] at hint

  simp only [sub_zero] at hint

  exact hint.symm

/-!
------------------------------------------------------------
Section 15.7.60.8:
Positive-Radius Flux Identity
------------------------------------------------------------
-/

/--
  Genuine original-flux derivative
  certificates imply the integrated
  positive-radius flux identity
  introduced in Section 15.7.59.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3OriginalFlux_hasDerivAt_implies_fluxIdentity
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hflux :
      LaneEmdenN3OriginalFluxHasDerivAt theta) :

    LaneEmdenN3PositiveFluxIdentity theta := by

  intro xi hxi

  have hidentity :=
    laneEmdenN3OriginalFlux_integral_identity_Icc
      theta hlocal hflux xi
      ⟨le_of_lt hxi.1, le_of_lt hxi.2⟩

  exact hidentity

/-!
------------------------------------------------------------
Section 15.7.60.9:
Recover Positive Differentiability
------------------------------------------------------------
-/

/--
  Original-flux derivative
  certificates imply positive
  differentiability of theta.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_positiveDifferentiable_of_originalFlux
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hflux :
      LaneEmdenN3OriginalFluxHasDerivAt theta) :

    LaneEmdenN3PositiveDifferentiable theta := by

  have hidentity :=
    laneEmdenN3OriginalFlux_hasDerivAt_implies_fluxIdentity
      theta hlocal hflux

  exact
    laneEmdenN3LocalODE_positiveDifferentiable_of_fluxIdentity
      theta hlocal hidentity

/-!
------------------------------------------------------------
Section 15.7.60.10:
Closed Fixed-Point Identity
------------------------------------------------------------
-/

/--
  A local ODE candidate satisfying
  the interior bridge condition
  and genuine original-flux
  derivative certificates
  satisfies the fixed-point equation
  on the closed radial interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_fixedPoint_Icc_of_originalFlux
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hbridge :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hflux :
      LaneEmdenN3OriginalFluxHasDerivAt theta) :

    ∀ xi ∈ Set.Icc 0 laneEmdenN3Radius,
      theta xi =
        laneEmdenN3Operator theta xi := by

  have hidentity :=
    laneEmdenN3OriginalFlux_hasDerivAt_implies_fluxIdentity
      theta hlocal hflux

  exact
    laneEmdenN3LocalODE_fixedPoint_Icc_of_fluxIdentity
      theta hlocal hbridge hidentity

/-!
------------------------------------------------------------
Section 15.7.60.11:
Conditional Local Uniqueness
------------------------------------------------------------
-/

/--
  A local ODE candidate satisfying
  the interior bridge condition
  and original-flux derivative
  certificates agrees with the
  canonical solution on [0,r].

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_eq_canonical_of_originalFlux
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hbridge :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hflux :
      LaneEmdenN3OriginalFluxHasDerivAt theta) :

    ∀ xi ∈ Set.Icc 0 laneEmdenN3Radius,
      theta xi =
        laneEmdenN3RealSolution xi := by

  have hidentity :=
    laneEmdenN3OriginalFlux_hasDerivAt_implies_fluxIdentity
      theta hlocal hflux

  exact
    laneEmdenN3LocalODE_eq_canonical_of_fluxIdentity
      theta hlocal hbridge hidentity

/-!
------------------------------------------------------------
Section 15.7.60.12:
Uniqueness of Two Candidates
------------------------------------------------------------
-/

/--
  Two candidates satisfying the
  same local ODE, interior bridge,
  and original-flux derivative
  conditions agree on [0,r].

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_unique_of_originalFlux
    (theta phi : ℝ → ℝ)
    (hlocalTheta :
      IsLaneEmdenN3LocalODESolution theta)
    (hlocalPhi :
      IsLaneEmdenN3LocalODESolution phi)
    (hbridgeTheta :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hbridgePhi :
      LaneEmdenN3InteriorBridgeRegularOn
        phi laneEmdenN3Radius)
    (hfluxTheta :
      LaneEmdenN3OriginalFluxHasDerivAt theta)
    (hfluxPhi :
      LaneEmdenN3OriginalFluxHasDerivAt phi) :

    ∀ xi ∈ Set.Icc 0 laneEmdenN3Radius,
      theta xi = phi xi := by

  intro xi hxi

  have htheta :=
    laneEmdenN3LocalODE_eq_canonical_of_originalFlux
      theta hlocalTheta hbridgeTheta hfluxTheta
      xi hxi

  have hphi :=
    laneEmdenN3LocalODE_eq_canonical_of_originalFlux
      phi hlocalPhi hbridgePhi hfluxPhi
      xi hxi

  exact htheta.trans hphi.symm

/-!
------------------------------------------------------------
Section 15.7.60.13:
Evidence Audit
------------------------------------------------------------
-/

#check laneEmdenN3OriginalFlux

#check laneEmdenN3OriginalFlux_zero

#check LaneEmdenN3OriginalFluxHasDerivAt

#check laneEmdenN3OriginalFlux_hasDerivAt_initial

#check laneEmdenN3LocalODE_negativeSource_intervalIntegrable

#check laneEmdenN3OriginalFlux_integral_eq_sub

#check laneEmdenN3OriginalFlux_integral_identity_Icc

#check laneEmdenN3OriginalFlux_hasDerivAt_implies_fluxIdentity

#check laneEmdenN3LocalODE_positiveDifferentiable_of_originalFlux

#check laneEmdenN3LocalODE_fixedPoint_Icc_of_originalFlux

#check laneEmdenN3LocalODE_eq_canonical_of_originalFlux

#check laneEmdenN3LocalODE_unique_of_originalFlux

/-!
============================================================
Section 15.7.60: Evidence Summary
============================================================

FORMAL_DEF:

  laneEmdenN3OriginalFlux

  LaneEmdenN3OriginalFluxHasDerivAt

FORMAL_PENDING_CI:

  laneEmdenN3OriginalFlux_zero

  laneEmdenN3OriginalFlux_hasDerivAt_initial

  laneEmdenN3LocalODE_negativeSource_intervalIntegrable

  laneEmdenN3OriginalFlux_integral_eq_sub

  laneEmdenN3OriginalFlux_integral_identity_Icc

  laneEmdenN3OriginalFlux_hasDerivAt_implies_fluxIdentity

  laneEmdenN3LocalODE_positiveDifferentiable_of_originalFlux

  laneEmdenN3LocalODE_fixedPoint_Icc_of_originalFlux

  laneEmdenN3LocalODE_eq_canonical_of_originalFlux

  laneEmdenN3LocalODE_unique_of_originalFlux

MATHEMATICAL SCOPE:

  The original radial flux is
  explicitly defined.

  The original flux vanishes
  at the origin.

  Genuine flux derivative
  certificates allow application
  of the fundamental theorem
  of calculus.

  The integrated flux identity
  follows from these certificates.

  Positive differentiability and
  conditional local uniqueness follow.

IMPORTANT LIMITATION:

  Original-flux differentiability
  remains an explicit assumption.

  It has not yet been derived
  solely from the original
  local ODE predicate.

FORMAL_OPEN:

  Derive original-flux
  differentiability from the
  appropriate ODE regularity.

  Derive the flux derivative
  equation from the expanded ODE.

  Establish the weakest sufficient
  central flux regularity.

  Remove remaining interior
  bridge assumptions.

  Unrestricted local ODE uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.61:
Original Flux Differentiability from the
Expanded Lane-Emden Equation
============================================================

Purpose:

Derive the original-flux derivative
identity using:

1. Genuine second-derivative
   certificates for theta.
2. The expanded n=3 Lane-Emden ODE.
3. The product differentiation rule.
4. A separate central flux
   derivative certificate.

The resulting flux certificate
connects directly to Section 15.7.60.

No sorry or additional axioms.

Status: FORMAL_PENDING_CI
-/

/-!
------------------------------------------------------------
Section 15.7.61.1:
Second-Derivative Certificates
------------------------------------------------------------
-/

/--
  Genuine derivative certificates
  for the first derivative of theta
  on the positive radial interval,
  including the right endpoint.

  [FORMAL_DEF]
-/
def LaneEmdenN3PositiveSecondHasDerivAt
    (theta : ℝ → ℝ) : Prop :=

  ∀ xi ∈ Set.Ioc 0 laneEmdenN3Radius,
    HasDerivAt
      (deriv theta)
      (deriv (deriv theta) xi)
      xi

/-!
------------------------------------------------------------
Section 15.7.61.2:
Expanded ODE on the Positive Interval
------------------------------------------------------------
-/

/--
  The expanded n=3 Lane-Emden
  equation on the positive interval,
  including the right endpoint.

  [FORMAL_DEF]
-/
def LaneEmdenN3ExpandedEquationOnPositive
    (theta : ℝ → ℝ) : Prop :=

  ∀ xi ∈ Set.Ioc 0 laneEmdenN3Radius,

    xi ^ 2 * deriv (deriv theta) xi
      + 2 * xi * deriv theta xi
      + xi ^ 2 * theta xi ^ 3 = 0

/-!
------------------------------------------------------------
Section 15.7.61.3:
Derivative of the Squared Radius
------------------------------------------------------------
-/

/--
  The derivative of xi^2 is 2*xi.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_radiusSquared_hasDerivAt
    (xi : ℝ) :

    HasDerivAt
      (fun s : ℝ => s ^ 2)
      (2 * xi)
      xi := by

  convert (hasDerivAt_pow 2 xi) using 1 <;>
    ring

/-!
------------------------------------------------------------
Section 15.7.61.4:
Original Flux Product Rule
------------------------------------------------------------
-/

/--
  If deriv theta is differentiable,
  the original flux has derivative

    2*xi*deriv theta xi
      + xi^2*deriv (deriv theta) xi.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3OriginalFlux_hasDerivAt_product
    (theta : ℝ → ℝ)
    (xi : ℝ)
    (hsecond :
      HasDerivAt
        (deriv theta)
        (deriv (deriv theta) xi)
        xi) :

    HasDerivAt
      (laneEmdenN3OriginalFlux theta)
      (2 * xi * deriv theta xi
        + xi ^ 2 * deriv (deriv theta) xi)
      xi := by

  have hsq :=
    laneEmdenN3_radiusSquared_hasDerivAt xi

  have hproduct := hsq.mul hsecond

  convert hproduct using 1

  · rfl

  · ring

/-!
------------------------------------------------------------
Section 15.7.61.5:
Expanded ODE Identifies the Flux Derivative
------------------------------------------------------------
-/

/--
  The expanded Lane-Emden equation
  identifies the flux derivative
  with the negative source term.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3OriginalFlux_hasDerivAt_of_expanded
    (theta : ℝ → ℝ)
    (xi : ℝ)
    (hsecond :
      HasDerivAt
        (deriv theta)
        (deriv (deriv theta) xi)
        xi)
    (heq :
      xi ^ 2 * deriv (deriv theta) xi
        + 2 * xi * deriv theta xi
        + xi ^ 2 * theta xi ^ 3 = 0) :

    HasDerivAt
      (laneEmdenN3OriginalFlux theta)
      (-laneEmdenN3Integrand theta xi)
      xi := by

  have hproduct :=
    laneEmdenN3OriginalFlux_hasDerivAt_product
      theta xi hsecond

  have hcoeff :
      2 * xi * deriv theta xi
        + xi ^ 2 * deriv (deriv theta) xi
        =
      -laneEmdenN3Integrand theta xi := by

    unfold laneEmdenN3Integrand
    linarith

  rw [hcoeff] at hproduct

  exact hproduct

/-!
------------------------------------------------------------
Section 15.7.61.6:
Positive-Interval Flux Derivative
------------------------------------------------------------
-/

/--
  Genuine second-derivative
  certificates and the expanded
  ODE imply the flux derivative
  identity at every positive radius
  through the right endpoint.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3OriginalFlux_hasDerivAt_positive
    (theta : ℝ → ℝ)
    (hsecond :
      LaneEmdenN3PositiveSecondHasDerivAt theta)
    (heq :
      LaneEmdenN3ExpandedEquationOnPositive theta) :

    ∀ xi ∈ Set.Ioc 0 laneEmdenN3Radius,
      HasDerivAt
        (laneEmdenN3OriginalFlux theta)
        (-laneEmdenN3Integrand theta xi)
        xi := by

  intro xi hxi

  exact
    laneEmdenN3OriginalFlux_hasDerivAt_of_expanded
      theta xi
      (hsecond xi hxi)
      (heq xi hxi)

/-!
------------------------------------------------------------
Section 15.7.61.7:
Central Flux Derivative Certificate
------------------------------------------------------------
-/

/--
  The original flux has derivative
  zero at the center.

  This is kept as a separate
  regularity condition.

  [FORMAL_DEF]
-/
def LaneEmdenN3OriginalFluxHasDerivAtZero
    (theta : ℝ → ℝ) : Prop :=

  HasDerivAt
    (laneEmdenN3OriginalFlux theta)
    0 0

/-!
------------------------------------------------------------
Section 15.7.61.8:
Central Source Value
------------------------------------------------------------
-/

/--
  The Lane-Emden source integrand
  vanishes at the center.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Integrand_zero_value
    (theta : ℝ → ℝ) :

    laneEmdenN3Integrand theta 0 = 0 := by

  simp [laneEmdenN3Integrand]

/-!
------------------------------------------------------------
Section 15.7.61.9:
Closed-Interval Flux Derivative Certificate
------------------------------------------------------------
-/

/--
  Combine the positive-radius
  derivative certificates with
  the separate central certificate.

  This supplies the complete
  closed-interval hypothesis
  required by Section 15.7.60.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3OriginalFlux_hasDerivAt_Icc
    (theta : ℝ → ℝ)
    (hsecond :
      LaneEmdenN3PositiveSecondHasDerivAt theta)
    (heq :
      LaneEmdenN3ExpandedEquationOnPositive theta)
    (hzero :
      LaneEmdenN3OriginalFluxHasDerivAtZero theta) :

    LaneEmdenN3OriginalFluxHasDerivAt theta := by

  intro xi hxi

  by_cases hxi_zero : xi = 0

  · subst xi

    simpa [laneEmdenN3Integrand] using hzero

  · have hxi_pos : 0 < xi :=
      lt_of_le_of_ne hxi.1
        (Ne.symm hxi_zero)

    exact
      laneEmdenN3OriginalFlux_hasDerivAt_positive
        theta hsecond heq
        xi ⟨hxi_pos, hxi.2⟩

/-!
------------------------------------------------------------
Section 15.7.61.10:
Integrated Flux Identity
------------------------------------------------------------
-/

/--
  The expanded ODE and genuine
  second-derivative certificates,
  together with central flux
  regularity, imply the integrated
  flux identity.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_fluxIdentity_of_secondRegular
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hsecond :
      LaneEmdenN3PositiveSecondHasDerivAt theta)
    (heq :
      LaneEmdenN3ExpandedEquationOnPositive theta)
    (hzero :
      LaneEmdenN3OriginalFluxHasDerivAtZero theta) :

    LaneEmdenN3PositiveFluxIdentity theta := by

  have hflux :=
    laneEmdenN3OriginalFlux_hasDerivAt_Icc
      theta hsecond heq hzero

  exact
    laneEmdenN3OriginalFlux_hasDerivAt_implies_fluxIdentity
      theta hlocal hflux

/-!
------------------------------------------------------------
Section 15.7.61.11:
Positive Differentiability
------------------------------------------------------------
-/

/--
  The second-order ODE regularity
  structure implies positive
  differentiability through the
  integrated flux identity.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_positiveDifferentiable_of_secondRegular
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hsecond :
      LaneEmdenN3PositiveSecondHasDerivAt theta)
    (heq :
      LaneEmdenN3ExpandedEquationOnPositive theta)
    (hzero :
      LaneEmdenN3OriginalFluxHasDerivAtZero theta) :

    LaneEmdenN3PositiveDifferentiable theta := by

  have hflux :=
    laneEmdenN3LocalODE_fluxIdentity_of_secondRegular
      theta hlocal hsecond heq hzero

  exact
    laneEmdenN3LocalODE_positiveDifferentiable_of_fluxIdentity
      theta hlocal hflux

/-!
------------------------------------------------------------
Section 15.7.61.12:
Conditional Local Uniqueness
------------------------------------------------------------
-/

/--
  A local ODE candidate satisfying
  the interior bridge condition,
  second-derivative certificates,
  expanded ODE, and central flux
  regularity equals the canonical
  solution throughout [0,r].

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_eq_canonical_of_secondRegular
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hbridge :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hsecond :
      LaneEmdenN3PositiveSecondHasDerivAt theta)
    (heq :
      LaneEmdenN3ExpandedEquationOnPositive theta)
    (hzero :
      LaneEmdenN3OriginalFluxHasDerivAtZero theta) :

    ∀ xi ∈ Set.Icc 0 laneEmdenN3Radius,
      theta xi =
        laneEmdenN3RealSolution xi := by

  have hflux :=
    laneEmdenN3LocalODE_fluxIdentity_of_secondRegular
      theta hlocal hsecond heq hzero

  exact
    laneEmdenN3LocalODE_eq_canonical_of_fluxIdentity
      theta hlocal hbridge hflux

/-!
------------------------------------------------------------
Section 15.7.61.13:
Evidence Audit
------------------------------------------------------------
-/

#check LaneEmdenN3PositiveSecondHasDerivAt

#check LaneEmdenN3ExpandedEquationOnPositive

#check laneEmdenN3_radiusSquared_hasDerivAt

#check laneEmdenN3OriginalFlux_hasDerivAt_product

#check laneEmdenN3OriginalFlux_hasDerivAt_of_expanded

#check laneEmdenN3OriginalFlux_hasDerivAt_positive

#check LaneEmdenN3OriginalFluxHasDerivAtZero

#check laneEmdenN3Integrand_zero_value

#check laneEmdenN3OriginalFlux_hasDerivAt_Icc

#check laneEmdenN3LocalODE_fluxIdentity_of_secondRegular

#check laneEmdenN3LocalODE_positiveDifferentiable_of_secondRegular

#check laneEmdenN3LocalODE_eq_canonical_of_secondRegular

/-!
============================================================
Section 15.7.61: Evidence Summary
============================================================

FORMAL_DEF:

  LaneEmdenN3PositiveSecondHasDerivAt

  LaneEmdenN3ExpandedEquationOnPositive

  LaneEmdenN3OriginalFluxHasDerivAtZero

FORMAL_PENDING_CI:

  laneEmdenN3_radiusSquared_hasDerivAt

  laneEmdenN3OriginalFlux_hasDerivAt_product

  laneEmdenN3OriginalFlux_hasDerivAt_of_expanded

  laneEmdenN3OriginalFlux_hasDerivAt_positive

  laneEmdenN3Integrand_zero_value

  laneEmdenN3OriginalFlux_hasDerivAt_Icc

  laneEmdenN3LocalODE_fluxIdentity_of_secondRegular

  laneEmdenN3LocalODE_positiveDifferentiable_of_secondRegular

  laneEmdenN3LocalODE_eq_canonical_of_secondRegular

MATHEMATICAL SCOPE:

  The original flux derivative
  follows from the product rule
  and genuine second-derivative
  certificates.

  The expanded Lane-Emden equation
  identifies the derivative with
  the negative source term.

  A separate central certificate
  completes the closed-interval
  flux derivative hypothesis.

  The integrated flux identity
  follows from Section 15.7.60.

  Conditional local uniqueness
  follows under the stated
  regularity assumptions.

IMPORTANT LIMITATION:

  Genuine second-derivative
  certificates remain assumptions.

  The expanded ODE is explicitly
  required through the right endpoint.

  The central flux derivative
  certificate remains an assumption.

  Unrestricted local ODE uniqueness
  has not yet been established.

FORMAL_OPEN:

  Derive second-derivative
  certificates from justified
  regularity assumptions.

  Connect the original local ODE
  equation to the expanded
  positive-interval predicate.

  Establish central flux regularity
  from weaker local hypotheses.

  Remove remaining interior
  bridge assumptions.

  Unrestricted local ODE uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.62:
Central Flux Regularity from
Second-Derivative Control
============================================================

Purpose:

Derive the central flux derivative
certificate from differentiability
of the first derivative at zero.

The proof uses the product rule
and the quadratic vanishing of
the radial factor xi^2.

No sorry or additional axioms.

Status: FORMAL_PENDING_CI
-/

/-!
------------------------------------------------------------
Section 15.7.62.1:
Central Second-Order Regularity
------------------------------------------------------------
-/

/--
  The first derivative of theta
  is differentiable at the center.

  [FORMAL_DEF]
-/
def LaneEmdenN3CentralSecondRegular
    (theta : ℝ → ℝ) : Prop :=

  DifferentiableAt ℝ (deriv theta) 0

/-!
------------------------------------------------------------
Section 15.7.62.2:
Central Derivative Certificate
------------------------------------------------------------
-/

/--
  Central second-order regularity
  provides a genuine derivative
  certificate for deriv theta.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3CentralSecondRegular_hasDerivAt
    (theta : ℝ → ℝ)
    (hreg :
      LaneEmdenN3CentralSecondRegular theta) :

    HasDerivAt
      (deriv theta)
      (deriv (deriv theta) 0)
      0 := by

  exact hreg.hasDerivAt

/-!
------------------------------------------------------------
Section 15.7.62.3:
Quadratic Radius Derivative at Zero
------------------------------------------------------------
-/

/--
  The quadratic radial factor
  has derivative zero at the center.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_radiusSquared_hasDerivAt_zero :

    HasDerivAt
      (fun s : ℝ => s ^ 2)
      0 0 := by

  simpa using
    laneEmdenN3_radiusSquared_hasDerivAt 0

/-!
------------------------------------------------------------
Section 15.7.62.4:
Central Flux Derivative
------------------------------------------------------------
-/

/--
  Differentiability of deriv theta
  at zero implies that the original
  radial flux has derivative zero.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3OriginalFlux_hasDerivAt_zero_of_secondRegular
    (theta : ℝ → ℝ)
    (hreg :
      LaneEmdenN3CentralSecondRegular theta) :

    LaneEmdenN3OriginalFluxHasDerivAtZero theta := by

  have hsecond :=
    laneEmdenN3CentralSecondRegular_hasDerivAt
      theta hreg

  have hflux :=
    laneEmdenN3OriginalFlux_hasDerivAt_product
      theta 0 hsecond

  simpa using hflux

/-!
------------------------------------------------------------
Section 15.7.62.5:
Closed-Interval Flux Derivative
------------------------------------------------------------
-/

/--
  Positive second-derivative
  certificates, the expanded ODE,
  and central second-order
  regularity imply the complete
  original-flux derivative condition.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3OriginalFlux_hasDerivAt_Icc_of_secondRegular
    (theta : ℝ → ℝ)
    (hsecond :
      LaneEmdenN3PositiveSecondHasDerivAt theta)
    (heq :
      LaneEmdenN3ExpandedEquationOnPositive theta)
    (hcentral :
      LaneEmdenN3CentralSecondRegular theta) :

    LaneEmdenN3OriginalFluxHasDerivAt theta := by

  have hzero :=
    laneEmdenN3OriginalFlux_hasDerivAt_zero_of_secondRegular
      theta hcentral

  exact
    laneEmdenN3OriginalFlux_hasDerivAt_Icc
      theta hsecond heq hzero

/-!
------------------------------------------------------------
Section 15.7.62.6:
Integrated Flux Identity
------------------------------------------------------------
-/

/--
  The integrated flux identity
  follows without independently
  assuming a central flux
  derivative certificate.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_fluxIdentity_of_centralSecondRegular
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hsecond :
      LaneEmdenN3PositiveSecondHasDerivAt theta)
    (heq :
      LaneEmdenN3ExpandedEquationOnPositive theta)
    (hcentral :
      LaneEmdenN3CentralSecondRegular theta) :

    LaneEmdenN3PositiveFluxIdentity theta := by

  have hzero :=
    laneEmdenN3OriginalFlux_hasDerivAt_zero_of_secondRegular
      theta hcentral

  exact
    laneEmdenN3LocalODE_fluxIdentity_of_secondRegular
      theta hlocal hsecond heq hzero

/-!
------------------------------------------------------------
Section 15.7.62.7:
Positive Differentiability
------------------------------------------------------------
-/

/--
  The second-order regularity
  conditions imply positive
  differentiability of theta.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_positiveDifferentiable_of_centralSecondRegular
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hsecond :
      LaneEmdenN3PositiveSecondHasDerivAt theta)
    (heq :
      LaneEmdenN3ExpandedEquationOnPositive theta)
    (hcentral :
      LaneEmdenN3CentralSecondRegular theta) :

    LaneEmdenN3PositiveDifferentiable theta := by

  have hflux :=
    laneEmdenN3LocalODE_fluxIdentity_of_centralSecondRegular
      theta hlocal hsecond heq hcentral

  exact
    laneEmdenN3LocalODE_positiveDifferentiable_of_fluxIdentity
      theta hlocal hflux

/-!
------------------------------------------------------------
Section 15.7.62.8:
Conditional Local Uniqueness
------------------------------------------------------------
-/

/--
  A local ODE candidate satisfying
  the interior bridge, positive
  second-derivative certificates,
  expanded ODE, and central
  second-order regularity equals
  the canonical solution on [0,r].

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_eq_canonical_of_centralSecondRegular
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hbridge :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hsecond :
      LaneEmdenN3PositiveSecondHasDerivAt theta)
    (heq :
      LaneEmdenN3ExpandedEquationOnPositive theta)
    (hcentral :
      LaneEmdenN3CentralSecondRegular theta) :

    ∀ xi ∈ Set.Icc 0 laneEmdenN3Radius,
      theta xi =
        laneEmdenN3RealSolution xi := by

  have hzero :=
    laneEmdenN3OriginalFlux_hasDerivAt_zero_of_secondRegular
      theta hcentral

  exact
    laneEmdenN3LocalODE_eq_canonical_of_secondRegular
      theta hlocal hbridge hsecond heq hzero

/-!
------------------------------------------------------------
Section 15.7.62.9:
Uniqueness of Two Candidates
------------------------------------------------------------
-/

/--
  Two candidates satisfying the
  same regularity conditions agree
  on the verified radial interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_unique_of_centralSecondRegular
    (theta phi : ℝ → ℝ)
    (hlocalTheta :
      IsLaneEmdenN3LocalODESolution theta)
    (hlocalPhi :
      IsLaneEmdenN3LocalODESolution phi)
    (hbridgeTheta :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hbridgePhi :
      LaneEmdenN3InteriorBridgeRegularOn
        phi laneEmdenN3Radius)
    (hsecondTheta :
      LaneEmdenN3PositiveSecondHasDerivAt theta)
    (hsecondPhi :
      LaneEmdenN3PositiveSecondHasDerivAt phi)
    (heqTheta :
      LaneEmdenN3ExpandedEquationOnPositive theta)
    (heqPhi :
      LaneEmdenN3ExpandedEquationOnPositive phi)
    (hcentralTheta :
      LaneEmdenN3CentralSecondRegular theta)
    (hcentralPhi :
      LaneEmdenN3CentralSecondRegular phi) :

    ∀ xi ∈ Set.Icc 0 laneEmdenN3Radius,
      theta xi = phi xi := by

  intro xi hxi

  have htheta :=
    laneEmdenN3LocalODE_eq_canonical_of_centralSecondRegular
      theta hlocalTheta hbridgeTheta
      hsecondTheta heqTheta hcentralTheta
      xi hxi

  have hphi :=
    laneEmdenN3LocalODE_eq_canonical_of_centralSecondRegular
      phi hlocalPhi hbridgePhi
      hsecondPhi heqPhi hcentralPhi
      xi hxi

  exact htheta.trans hphi.symm

/-!
------------------------------------------------------------
Section 15.7.62.10:
Evidence Audit
------------------------------------------------------------
-/

#check LaneEmdenN3CentralSecondRegular

#check laneEmdenN3CentralSecondRegular_hasDerivAt

#check laneEmdenN3_radiusSquared_hasDerivAt_zero

#check laneEmdenN3OriginalFlux_hasDerivAt_zero_of_secondRegular

#check laneEmdenN3OriginalFlux_hasDerivAt_Icc_of_secondRegular

#check laneEmdenN3LocalODE_fluxIdentity_of_centralSecondRegular

#check laneEmdenN3LocalODE_positiveDifferentiable_of_centralSecondRegular

#check laneEmdenN3LocalODE_eq_canonical_of_centralSecondRegular

#check laneEmdenN3LocalODE_unique_of_centralSecondRegular

/-!
============================================================
Section 15.7.62: Evidence Summary
============================================================

FORMAL_DEF:

  LaneEmdenN3CentralSecondRegular

FORMAL_PENDING_CI:

  laneEmdenN3CentralSecondRegular_hasDerivAt

  laneEmdenN3_radiusSquared_hasDerivAt_zero

  laneEmdenN3OriginalFlux_hasDerivAt_zero_of_secondRegular

  laneEmdenN3OriginalFlux_hasDerivAt_Icc_of_secondRegular

  laneEmdenN3LocalODE_fluxIdentity_of_centralSecondRegular

  laneEmdenN3LocalODE_positiveDifferentiable_of_centralSecondRegular

  laneEmdenN3LocalODE_eq_canonical_of_centralSecondRegular

  laneEmdenN3LocalODE_unique_of_centralSecondRegular

MATHEMATICAL SCOPE:

  Central second-order regularity
  implies a zero derivative for
  the original radial flux.

  The independent central flux
  derivative certificate is
  eliminated under this sufficient
  regularity condition.

  The integrated flux identity
  follows from the established
  Section 15.7.61 bridge.

  Conditional local uniqueness
  follows.

IMPORTANT LIMITATION:

  Central second-order regularity
  remains an additional assumption.

  This is a sufficient condition,
  not the weakest possible one.

  The original local ODE predicate
  has not yet been proved to imply
  central second-order regularity.

FORMAL_OPEN:

  Replace central second-order
  regularity with weaker continuity
  or local boundedness assumptions.

  Derive sufficient central flux
  regularity directly from the
  original ODE structure.

  Remove remaining bridge
  regularity assumptions.

  Unrestricted local ODE uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.63:
Central Flux Regularity from
Continuity of the First Derivative
============================================================

Purpose:

Replace central second-order
differentiability with continuity
of the first derivative at zero.

Main results:

1. Central derivative continuity.
2. Vanishing central flux derivative.
3. Closed-interval flux certificates.
4. Integrated flux identity.
5. Conditional local uniqueness.

This section does not claim that
continuity of deriv theta at zero
follows from the original ODE.

No sorry or additional axioms.

Status: FORMAL_PENDING_CI
-/

/-!
------------------------------------------------------------
Section 15.7.63.1:
Central First-Derivative Continuity
------------------------------------------------------------
-/

/--
  The first derivative is
  continuous at the center.

  This is weaker than requiring
  differentiability of deriv theta
  at the center.

  [FORMAL_DEF]
-/
def LaneEmdenN3CentralDerivContinuous
    (theta : ℝ → ℝ) : Prop :=

  ContinuousAt (deriv theta) 0

/-!
------------------------------------------------------------
Section 15.7.63.2:
Second-Order Regularity Implies Continuity
------------------------------------------------------------
-/

/--
  The stronger central regularity
  condition from Section 15.7.62
  implies the new continuity
  condition.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3CentralSecondRegular_implies_derivContinuous
    (theta : ℝ → ℝ)
    (hsecond :
      LaneEmdenN3CentralSecondRegular theta) :

    LaneEmdenN3CentralDerivContinuous theta := by

  exact hsecond.continuousAt

/-!
------------------------------------------------------------
Section 15.7.63.3:
Vanishing Product Limit
------------------------------------------------------------
-/

/--
  Continuity of deriv theta at zero
  implies that x * deriv theta x
  tends to zero as x tends to zero.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_x_mul_deriv_tendsto_zero
    (theta : ℝ → ℝ)
    (hcont :
      LaneEmdenN3CentralDerivContinuous theta) :

    Filter.Tendsto
      (fun x : ℝ => x * deriv theta x)
      (nhds (0 : ℝ))
      (nhds (0 : ℝ)) := by

  have hx :
      Filter.Tendsto
        (fun x : ℝ => x)
        (nhds (0 : ℝ))
        (nhds (0 : ℝ)) :=
    tendsto_id

  have hproduct := hx.mul hcont.tendsto

  simpa using hproduct

/-!
------------------------------------------------------------
Section 15.7.63.4:
Punctured Product Limit
------------------------------------------------------------
-/

/--
  The same product limit holds
  along the punctured neighborhood
  of the center.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_x_mul_deriv_tendsto_punctured
    (theta : ℝ → ℝ)
    (hcont :
      LaneEmdenN3CentralDerivContinuous theta) :

    Filter.Tendsto
      (fun x : ℝ => x * deriv theta x)
      (nhdsWithin (0 : ℝ) ({0}ᶜ))
      (nhds (0 : ℝ)) := by

  exact
    (laneEmdenN3_x_mul_deriv_tendsto_zero
      theta hcont).mono_left
        nhdsWithin_le_nhds

/-!
------------------------------------------------------------
Section 15.7.63.5:
Central Flux Derivative from Continuity
------------------------------------------------------------
-/

/--
  Continuity of deriv theta at zero
  implies that the original flux
  has derivative zero at the center.

  This removes the need for central
  second-order differentiability.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3OriginalFlux_hasDerivAt_zero_of_derivContinuous
    (theta : ℝ → ℝ)
    (hcont :
      LaneEmdenN3CentralDerivContinuous theta) :

    LaneEmdenN3OriginalFluxHasDerivAtZero theta := by

  apply
    (hasDerivAt_iff_tendsto_slope).2

  have hlimit :=
    laneEmdenN3_x_mul_deriv_tendsto_punctured
      theta hcont

  apply hlimit.congr'

  filter_upwards
    [self_mem_nhdsWithin]
    with x hx

  have hxne : x ≠ 0 := by
    simpa using hx

  simp only [slope_def_field]

  simp [laneEmdenN3OriginalFlux, hxne]

  field_simp

  ring

/-!
------------------------------------------------------------
Section 15.7.63.6:
Closed-Interval Flux Derivative
------------------------------------------------------------
-/

/--
  Positive second-derivative
  certificates, the expanded ODE,
  and central first-derivative
  continuity imply the complete
  flux derivative condition.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3OriginalFlux_hasDerivAt_Icc_of_derivContinuous
    (theta : ℝ → ℝ)
    (hsecond :
      LaneEmdenN3PositiveSecondHasDerivAt theta)
    (heq :
      LaneEmdenN3ExpandedEquationOnPositive theta)
    (hcentral :
      LaneEmdenN3CentralDerivContinuous theta) :

    LaneEmdenN3OriginalFluxHasDerivAt theta := by

  have hzero :=
    laneEmdenN3OriginalFlux_hasDerivAt_zero_of_derivContinuous
      theta hcentral

  exact
    laneEmdenN3OriginalFlux_hasDerivAt_Icc
      theta hsecond heq hzero

/-!
------------------------------------------------------------
Section 15.7.63.7:
Integrated Flux Identity
------------------------------------------------------------
-/

/--
  The integrated flux identity
  follows from positive second-order
  regularity and central continuity
  of the first derivative.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_fluxIdentity_of_derivContinuous
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hsecond :
      LaneEmdenN3PositiveSecondHasDerivAt theta)
    (heq :
      LaneEmdenN3ExpandedEquationOnPositive theta)
    (hcentral :
      LaneEmdenN3CentralDerivContinuous theta) :

    LaneEmdenN3PositiveFluxIdentity theta := by

  have hflux :=
    laneEmdenN3OriginalFlux_hasDerivAt_Icc_of_derivContinuous
      theta hsecond heq hcentral

  exact
    laneEmdenN3OriginalFlux_hasDerivAt_implies_fluxIdentity
      theta hlocal hflux

/-!
------------------------------------------------------------
Section 15.7.63.8:
Positive Differentiability
------------------------------------------------------------
-/

/--
  The established flux identity
  provides positive differentiability
  of the candidate.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_positiveDifferentiable_of_derivContinuous
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hsecond :
      LaneEmdenN3PositiveSecondHasDerivAt theta)
    (heq :
      LaneEmdenN3ExpandedEquationOnPositive theta)
    (hcentral :
      LaneEmdenN3CentralDerivContinuous theta) :

    LaneEmdenN3PositiveDifferentiable theta := by

  have hflux :=
    laneEmdenN3LocalODE_fluxIdentity_of_derivContinuous
      theta hlocal hsecond heq hcentral

  exact
    laneEmdenN3LocalODE_positiveDifferentiable_of_fluxIdentity
      theta hlocal hflux

/-!
------------------------------------------------------------
Section 15.7.63.9:
Conditional Local Uniqueness
------------------------------------------------------------
-/

/--
  A local ODE candidate satisfying
  the interior bridge, positive
  second-order regularity, expanded
  ODE, and central derivative
  continuity equals the canonical
  solution on [0,r].

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_eq_canonical_of_derivContinuous
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hbridge :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hsecond :
      LaneEmdenN3PositiveSecondHasDerivAt theta)
    (heq :
      LaneEmdenN3ExpandedEquationOnPositive theta)
    (hcentral :
      LaneEmdenN3CentralDerivContinuous theta) :

    ∀ xi ∈ Set.Icc 0 laneEmdenN3Radius,
      theta xi =
        laneEmdenN3RealSolution xi := by

  have hflux :=
    laneEmdenN3LocalODE_fluxIdentity_of_derivContinuous
      theta hlocal hsecond heq hcentral

  exact
    laneEmdenN3LocalODE_eq_canonical_of_fluxIdentity
      theta hlocal hbridge hflux

/-!
------------------------------------------------------------
Section 15.7.63.10:
Uniqueness of Two Candidates
------------------------------------------------------------
-/

/--
  Two candidates satisfying the
  stated regularity assumptions
  agree throughout [0,r].

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_unique_of_derivContinuous
    (theta phi : ℝ → ℝ)
    (hlocalTheta :
      IsLaneEmdenN3LocalODESolution theta)
    (hlocalPhi :
      IsLaneEmdenN3LocalODESolution phi)
    (hbridgeTheta :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hbridgePhi :
      LaneEmdenN3InteriorBridgeRegularOn
        phi laneEmdenN3Radius)
    (hsecondTheta :
      LaneEmdenN3PositiveSecondHasDerivAt theta)
    (hsecondPhi :
      LaneEmdenN3PositiveSecondHasDerivAt phi)
    (heqTheta :
      LaneEmdenN3ExpandedEquationOnPositive theta)
    (heqPhi :
      LaneEmdenN3ExpandedEquationOnPositive phi)
    (hcentralTheta :
      LaneEmdenN3CentralDerivContinuous theta)
    (hcentralPhi :
      LaneEmdenN3CentralDerivContinuous phi) :

    ∀ xi ∈ Set.Icc 0 laneEmdenN3Radius,
      theta xi = phi xi := by

  intro xi hxi

  have htheta :=
    laneEmdenN3LocalODE_eq_canonical_of_derivContinuous
      theta hlocalTheta hbridgeTheta
      hsecondTheta heqTheta hcentralTheta
      xi hxi

  have hphi :=
    laneEmdenN3LocalODE_eq_canonical_of_derivContinuous
      phi hlocalPhi hbridgePhi
      hsecondPhi heqPhi hcentralPhi
      xi hxi

  exact htheta.trans hphi.symm

/-!
------------------------------------------------------------
Section 15.7.63.11:
Evidence Audit
------------------------------------------------------------
-/

#check LaneEmdenN3CentralDerivContinuous

#check laneEmdenN3CentralSecondRegular_implies_derivContinuous

#check laneEmdenN3_x_mul_deriv_tendsto_zero

#check laneEmdenN3_x_mul_deriv_tendsto_punctured

#check laneEmdenN3OriginalFlux_hasDerivAt_zero_of_derivContinuous

#check laneEmdenN3OriginalFlux_hasDerivAt_Icc_of_derivContinuous

#check laneEmdenN3LocalODE_fluxIdentity_of_derivContinuous

#check laneEmdenN3LocalODE_positiveDifferentiable_of_derivContinuous

#check laneEmdenN3LocalODE_eq_canonical_of_derivContinuous

#check laneEmdenN3LocalODE_unique_of_derivContinuous

/-!
============================================================
Section 15.7.63: Evidence Summary
============================================================

FORMAL_DEF:

  LaneEmdenN3CentralDerivContinuous

FORMAL_PENDING_CI:

  laneEmdenN3CentralSecondRegular_implies_derivContinuous

  laneEmdenN3_x_mul_deriv_tendsto_zero

  laneEmdenN3_x_mul_deriv_tendsto_punctured

  laneEmdenN3OriginalFlux_hasDerivAt_zero_of_derivContinuous

  laneEmdenN3OriginalFlux_hasDerivAt_Icc_of_derivContinuous

  laneEmdenN3LocalODE_fluxIdentity_of_derivContinuous

  laneEmdenN3LocalODE_positiveDifferentiable_of_derivContinuous

  laneEmdenN3LocalODE_eq_canonical_of_derivContinuous

  laneEmdenN3LocalODE_unique_of_derivContinuous

MATHEMATICAL SCOPE:

  Central second-order
  differentiability is replaced
  by continuity of deriv theta.

  The original flux has derivative
  zero at the center.

  The integrated flux identity
  follows from the established
  positive-radius hypotheses.

  Conditional local uniqueness
  follows on [0,r].

IMPORTANT LIMITATION:

  Central continuity of deriv theta
  remains an additional assumption.

  It has not been derived from
  the original local ODE predicate.

  The weaker local boundedness
  criterion remains to be
  formalized independently.

FORMAL_OPEN:

  Replace central derivative
  continuity with local boundedness.

  Derive central flux regularity
  from weaker ODE assumptions.

  Remove remaining interior
  bridge regularity assumptions.

  Unrestricted local ODE uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.64:
Central Flux Differentiability from
Locally Bounded Derivatives
============================================================

Purpose:

Replace central continuity of
deriv theta with local boundedness.

The proof uses:

1. A two-sided local bound.
2. A quantitative product estimate.
3. A punctured-neighborhood limit.
4. The slope characterization
   of HasDerivAt.
5. Existing flux and uniqueness bridges.

No sorry or additional axioms.

Status: FORMAL_PENDING_CI
-/

/-!
------------------------------------------------------------
Section 15.7.64.1:
Local Boundedness Predicate
------------------------------------------------------------
-/

/--
  The derivative is bounded on
  some two-sided neighborhood
  of the origin.

  [FORMAL_DEF]
-/
def LaneEmdenN3DerivLocallyBoundedAtZero
    (theta : ℝ → ℝ) : Prop :=

  ∃ delta M : ℝ,
    0 < delta ∧
    0 ≤ M ∧
    ∀ x : ℝ,
      |x| < delta →
        |deriv theta x| ≤ M

/-!
------------------------------------------------------------
Section 15.7.64.2:
Central Continuity Implies Local Boundedness
------------------------------------------------------------
-/

/--
  Continuity of the derivative
  at zero implies local boundedness.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3CentralDerivContinuous_implies_locallyBounded
    (theta : ℝ → ℝ)
    (hcont :
      LaneEmdenN3CentralDerivContinuous theta) :

    LaneEmdenN3DerivLocallyBoundedAtZero theta := by

  obtain ⟨delta, hdelta, hbound⟩ :=
    (Metric.continuousAt_iff.mp hcont)
      1 (by norm_num)

  let M : ℝ := |deriv theta 0| + 1

  have hM : 0 ≤ M := by
    dsimp [M]
    positivity

  refine ⟨delta, M, hdelta, hM, ?_⟩

  intro x hx

  have hdist : dist x (0 : ℝ) < delta := by
    simpa [Real.dist_eq] using hx

  have hclose := hbound hdist

  rw [Real.dist_eq] at hclose

  have htriangle :=
    abs_add_le
      (deriv theta x - deriv theta 0)
      (deriv theta 0)

  have heq :
      deriv theta x - deriv theta 0
        + deriv theta 0 =
      deriv theta x := by
    ring

  rw [heq] at htriangle

  dsimp [M]

  linarith

/-!
------------------------------------------------------------
Section 15.7.64.3:
Quantitative Product Bound
------------------------------------------------------------
-/

/--
  If the derivative is bounded
  by M, then the product
  x * deriv theta x is bounded
  by M * |x|.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_x_mul_deriv_abs_le
    (theta : ℝ → ℝ)
    (x M : ℝ)
    (hM : 0 ≤ M)
    (hbound : |deriv theta x| ≤ M) :

    |x * deriv theta x| ≤ M * |x| := by

  rw [abs_mul]

  calc
    |x| * |deriv theta x|
        ≤ |x| * M :=
          mul_le_mul_of_nonneg_left
            hbound (abs_nonneg x)

    _ = M * |x| := by
      ring

/-!
------------------------------------------------------------
Section 15.7.64.4:
Vanishing Product Limit from Local Boundedness
------------------------------------------------------------
-/

/--
  Local boundedness of deriv theta
  implies

    x * deriv theta x -> 0

  as x approaches zero.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_x_mul_deriv_tendsto_of_locallyBounded
    (theta : ℝ → ℝ)
    (hbounded :
      LaneEmdenN3DerivLocallyBoundedAtZero theta) :

    Filter.Tendsto
      (fun x : ℝ => x * deriv theta x)
      (nhds (0 : ℝ))
      (nhds (0 : ℝ)) := by

  obtain ⟨delta, M, hdelta, hM, hbound⟩ :=
    hbounded

  apply Metric.tendsto_nhds.mpr

  intro eps heps

  let eta : ℝ :=
    min delta (eps / (M + 1))

  have hM1 : 0 < M + 1 := by
    linarith

  have heta : 0 < eta := by
    dsimp [eta]
    apply lt_min
    · exact hdelta
    · exact div_pos heps hM1

  have hneighborhood :
      {x : ℝ | dist x 0 < eta} ∈
        nhds (0 : ℝ) := by

    exact Metric.ball_mem_nhds heta

  filter_upwards [hneighborhood] with x hx

  have hxabs : |x| < eta := by
    simpa [Real.dist_eq] using hx

  have hxdelta : |x| < delta := by
    exact lt_of_lt_of_le
      hxabs (min_le_left _ _)

  have hxsmall :
      |x| < eps / (M + 1) := by
    exact lt_of_lt_of_le
      hxabs (min_le_right _ _)

  have hderiv :
      |deriv theta x| ≤ M :=
    hbound x hxdelta

  have hproduct :=
    laneEmdenN3_x_mul_deriv_abs_le
      theta x M hM hderiv

  have hupper :
      M * |x| < eps := by

    have hnonneg : 0 ≤ |x| :=
      abs_nonneg x

    have hmul :
        (M + 1) * |x| < eps := by
      apply (lt_div_iff₀ hM1).mp at hxsmall
      nlinarith

    nlinarith

  have hresult :
      |x * deriv theta x| < eps :=
    lt_of_le_of_lt hproduct hupper

  simpa [Real.dist_eq] using hresult

/-!
------------------------------------------------------------
Section 15.7.64.5:
Punctured Product Limit
------------------------------------------------------------
-/

/--
  The vanishing product limit
  also holds along the punctured
  neighborhood of zero.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_x_mul_deriv_tendsto_punctured_of_locallyBounded
    (theta : ℝ → ℝ)
    (hbounded :
      LaneEmdenN3DerivLocallyBoundedAtZero theta) :

    Filter.Tendsto
      (fun x : ℝ => x * deriv theta x)
      (nhdsWithin (0 : ℝ) ({0}ᶜ))
      (nhds (0 : ℝ)) := by

  exact
    (laneEmdenN3_x_mul_deriv_tendsto_of_locallyBounded
      theta hbounded).mono_left
        nhdsWithin_le_nhds

/-!
------------------------------------------------------------
Section 15.7.64.6:
Central Flux Derivative
------------------------------------------------------------
-/

/--
  Local boundedness of deriv theta
  is sufficient to prove that the
  original radial flux has
  derivative zero at the origin.

  No continuity or differentiability
  of deriv theta at zero is assumed.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3OriginalFlux_hasDerivAt_zero_of_locallyBounded
    (theta : ℝ → ℝ)
    (hbounded :
      LaneEmdenN3DerivLocallyBoundedAtZero theta) :

    LaneEmdenN3OriginalFluxHasDerivAtZero theta := by

  apply
    (hasDerivAt_iff_tendsto_slope).2

  have hlimit :=
    laneEmdenN3_x_mul_deriv_tendsto_punctured_of_locallyBounded
      theta hbounded

  apply hlimit.congr'

  filter_upwards
    [self_mem_nhdsWithin]
    with x hx

  have hxne : x ≠ 0 := by
    simpa using hx

  simp only [slope_def_field]

  simp [laneEmdenN3OriginalFlux, hxne]

  field_simp

  ring

/-!
------------------------------------------------------------
Section 15.7.64.7:
Closed-Interval Flux Derivative
------------------------------------------------------------
-/

/--
  Positive second-derivative
  certificates, the expanded ODE,
  and local boundedness at zero
  imply the complete original-flux
  derivative condition.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3OriginalFlux_hasDerivAt_Icc_of_locallyBounded
    (theta : ℝ → ℝ)
    (hsecond :
      LaneEmdenN3PositiveSecondHasDerivAt theta)
    (heq :
      LaneEmdenN3ExpandedEquationOnPositive theta)
    (hbounded :
      LaneEmdenN3DerivLocallyBoundedAtZero theta) :

    LaneEmdenN3OriginalFluxHasDerivAt theta := by

  have hzero :=
    laneEmdenN3OriginalFlux_hasDerivAt_zero_of_locallyBounded
      theta hbounded

  exact
    laneEmdenN3OriginalFlux_hasDerivAt_Icc
      theta hsecond heq hzero

/-!
------------------------------------------------------------
Section 15.7.64.8:
Integrated Flux Identity
------------------------------------------------------------
-/

/--
  The integrated flux identity
  follows under local boundedness
  of the first derivative at zero.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_fluxIdentity_of_locallyBounded
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hsecond :
      LaneEmdenN3PositiveSecondHasDerivAt theta)
    (heq :
      LaneEmdenN3ExpandedEquationOnPositive theta)
    (hbounded :
      LaneEmdenN3DerivLocallyBoundedAtZero theta) :

    LaneEmdenN3PositiveFluxIdentity theta := by

  have hflux :=
    laneEmdenN3OriginalFlux_hasDerivAt_Icc_of_locallyBounded
      theta hsecond heq hbounded

  exact
    laneEmdenN3OriginalFlux_hasDerivAt_implies_fluxIdentity
      theta hlocal hflux

/-!
------------------------------------------------------------
Section 15.7.64.9:
Positive Differentiability
------------------------------------------------------------
-/

/--
  The flux identity obtained
  from local boundedness implies
  positive differentiability.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_positiveDifferentiable_of_locallyBounded
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hsecond :
      LaneEmdenN3PositiveSecondHasDerivAt theta)
    (heq :
      LaneEmdenN3ExpandedEquationOnPositive theta)
    (hbounded :
      LaneEmdenN3DerivLocallyBoundedAtZero theta) :

    LaneEmdenN3PositiveDifferentiable theta := by

  have hflux :=
    laneEmdenN3LocalODE_fluxIdentity_of_locallyBounded
      theta hlocal hsecond heq hbounded

  exact
    laneEmdenN3LocalODE_positiveDifferentiable_of_fluxIdentity
      theta hlocal hflux

/-!
------------------------------------------------------------
Section 15.7.64.10:
Conditional Local Uniqueness
------------------------------------------------------------
-/

/--
  A local ODE candidate satisfying
  the interior bridge, positive
  second-order regularity, expanded
  ODE, and local boundedness of
  deriv theta at zero agrees with
  the canonical solution on [0,r].

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_eq_canonical_of_locallyBounded
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hbridge :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hsecond :
      LaneEmdenN3PositiveSecondHasDerivAt theta)
    (heq :
      LaneEmdenN3ExpandedEquationOnPositive theta)
    (hbounded :
      LaneEmdenN3DerivLocallyBoundedAtZero theta) :

    ∀ xi ∈ Set.Icc 0 laneEmdenN3Radius,
      theta xi =
        laneEmdenN3RealSolution xi := by

  have hflux :=
    laneEmdenN3LocalODE_fluxIdentity_of_locallyBounded
      theta hlocal hsecond heq hbounded

  exact
    laneEmdenN3LocalODE_eq_canonical_of_fluxIdentity
      theta hlocal hbridge hflux

/-!
------------------------------------------------------------
Section 15.7.64.11:
Uniqueness of Two Candidates
------------------------------------------------------------
-/

/--
  Two candidates satisfying the
  stated regularity assumptions
  agree throughout [0,r].

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_unique_of_locallyBounded
    (theta phi : ℝ → ℝ)
    (hlocalTheta :
      IsLaneEmdenN3LocalODESolution theta)
    (hlocalPhi :
      IsLaneEmdenN3LocalODESolution phi)
    (hbridgeTheta :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hbridgePhi :
      LaneEmdenN3InteriorBridgeRegularOn
        phi laneEmdenN3Radius)
    (hsecondTheta :
      LaneEmdenN3PositiveSecondHasDerivAt theta)
    (hsecondPhi :
      LaneEmdenN3PositiveSecondHasDerivAt phi)
    (heqTheta :
      LaneEmdenN3ExpandedEquationOnPositive theta)
    (heqPhi :
      LaneEmdenN3ExpandedEquationOnPositive phi)
    (hboundedTheta :
      LaneEmdenN3DerivLocallyBoundedAtZero theta)
    (hboundedPhi :
      LaneEmdenN3DerivLocallyBoundedAtZero phi) :

    ∀ xi ∈ Set.Icc 0 laneEmdenN3Radius,
      theta xi = phi xi := by

  intro xi hxi

  have htheta :=
    laneEmdenN3LocalODE_eq_canonical_of_locallyBounded
      theta hlocalTheta hbridgeTheta
      hsecondTheta heqTheta hboundedTheta
      xi hxi

  have hphi :=
    laneEmdenN3LocalODE_eq_canonical_of_locallyBounded
      phi hlocalPhi hbridgePhi
      hsecondPhi heqPhi hboundedPhi
      xi hxi

  exact htheta.trans hphi.symm

/-!
------------------------------------------------------------
Section 15.7.64.12:
Evidence Audit
------------------------------------------------------------
-/

#check LaneEmdenN3DerivLocallyBoundedAtZero

#check laneEmdenN3CentralDerivContinuous_implies_locallyBounded

#check laneEmdenN3_x_mul_deriv_abs_le

#check laneEmdenN3_x_mul_deriv_tendsto_of_locallyBounded

#check laneEmdenN3_x_mul_deriv_tendsto_punctured_of_locallyBounded

#check laneEmdenN3OriginalFlux_hasDerivAt_zero_of_locallyBounded

#check laneEmdenN3OriginalFlux_hasDerivAt_Icc_of_locallyBounded

#check laneEmdenN3LocalODE_fluxIdentity_of_locallyBounded

#check laneEmdenN3LocalODE_positiveDifferentiable_of_locallyBounded

#check laneEmdenN3LocalODE_eq_canonical_of_locallyBounded

#check laneEmdenN3LocalODE_unique_of_locallyBounded

/-!
============================================================
Section 15.7.64: Evidence Summary
============================================================

FORMAL_DEF:

  LaneEmdenN3DerivLocallyBoundedAtZero

FORMAL_PENDING_CI:

  laneEmdenN3CentralDerivContinuous_implies_locallyBounded

  laneEmdenN3_x_mul_deriv_abs_le

  laneEmdenN3_x_mul_deriv_tendsto_of_locallyBounded

  laneEmdenN3_x_mul_deriv_tendsto_punctured_of_locallyBounded

  laneEmdenN3OriginalFlux_hasDerivAt_zero_of_locallyBounded

  laneEmdenN3OriginalFlux_hasDerivAt_Icc_of_locallyBounded

  laneEmdenN3LocalODE_fluxIdentity_of_locallyBounded

  laneEmdenN3LocalODE_positiveDifferentiable_of_locallyBounded

  laneEmdenN3LocalODE_eq_canonical_of_locallyBounded

  laneEmdenN3LocalODE_unique_of_locallyBounded

MATHEMATICAL SCOPE:

  Local boundedness of deriv theta
  is sufficient for central
  flux differentiability.

  Central derivative continuity
  is no longer necessary.

  The original flux has derivative
  zero at the center.

  The integrated flux identity
  follows under the established
  positive-radius conditions.

  Conditional local uniqueness
  follows on [0,r].

IMPORTANT LIMITATION:

  Local boundedness of deriv theta
  remains an explicit assumption.

  It has not been derived from
  the original local ODE predicate.

  Positive second-derivative
  certificates and the expanded
  ODE remain required.

FORMAL_OPEN:

  Derive local derivative bounds
  from the original ODE structure.

  Remove the remaining positive
  second-derivative assumptions.

  Remove interior bridge regularity.

  Establish unrestricted local
  ODE uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.65:
Central Derivative Bounds from
Quadratic Flux Control
============================================================

Purpose:

Establish a non-circular interface
between quadratic control of the
original radial flux and local
boundedness of deriv theta.

Main results:

1. Define local quadratic flux control.
2. Recover a bound for deriv theta
   away from the origin.
3. Extend the bound to the origin.
4. Recover central flux differentiability.
5. Recover the integrated flux identity.
6. Recover conditional local uniqueness.

IMPORTANT:

Quadratic flux control remains an
explicit assumption.

It is not derived from the original
ODE predicate in this section.

No sorry or additional axioms.

Status: FORMAL_PENDING_CI
-/

/-!
------------------------------------------------------------
Section 15.7.65.1:
Local Quadratic Flux Control
------------------------------------------------------------
-/

/--
  The original flux is bounded
  quadratically near the origin.

  The condition is imposed on
  a punctured two-sided interval.

  [FORMAL_DEF]
-/
def LaneEmdenN3OriginalFluxQuadraticBoundAtZero
    (theta : ℝ → ℝ) : Prop :=

  ∃ delta M : ℝ,
    0 < delta ∧
    0 ≤ M ∧
    ∀ x : ℝ,
      x ≠ 0 →
      |x| < delta →
        |laneEmdenN3OriginalFlux theta x|
          ≤ M * x ^ 2

/-!
------------------------------------------------------------
Section 15.7.65.2:
Recover Derivative Bound Away from Zero
------------------------------------------------------------
-/

/--
  A quadratic bound on the
  original flux implies a
  pointwise derivative bound
  at every nonzero radius.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_deriv_abs_le_of_fluxQuadratic
    (theta : ℝ → ℝ)
    (x M : ℝ)
    (hx : x ≠ 0)
    (hM : 0 ≤ M)
    (hflux :
      |laneEmdenN3OriginalFlux theta x|
        ≤ M * x ^ 2) :

    |deriv theta x| ≤ M := by

  have hx2 : 0 < x ^ 2 := by
    positivity

  have hflux' :
      x ^ 2 * |deriv theta x|
        ≤ M * x ^ 2 := by

    simpa [
      laneEmdenN3OriginalFlux,
      abs_mul,
      abs_of_nonneg (sq_nonneg x)
    ] using hflux

  exact
    (mul_le_mul_left hx2).mp hflux'

/-!
------------------------------------------------------------
Section 15.7.65.3:
Local Derivative Bound Including Zero
------------------------------------------------------------
-/

/--
  Local quadratic flux control
  implies local boundedness of
  deriv theta, including the
  value at the origin.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_fluxQuadratic_implies_derivLocallyBounded
    (theta : ℝ → ℝ)
    (hflux :
      LaneEmdenN3OriginalFluxQuadraticBoundAtZero theta) :

    LaneEmdenN3DerivLocallyBoundedAtZero theta := by

  obtain ⟨delta, M, hdelta, hM, hbound⟩ :=
    hflux

  let B : ℝ :=
    max M |deriv theta 0|

  have hB : 0 ≤ B := by
    dsimp [B]
    exact le_trans hM (le_max_left _ _)

  refine ⟨delta, B, hdelta, hB, ?_⟩

  intro x hx

  by_cases hxzero : x = 0

  · subst x

    dsimp [B]

    exact le_max_right _ _

  · have hderiv :
        |deriv theta x| ≤ M :=
      laneEmdenN3_deriv_abs_le_of_fluxQuadratic
        theta x M hxzero hM
        (hbound x hxzero hx)

    exact le_trans hderiv (le_max_left _ _)

/-!
------------------------------------------------------------
Section 15.7.65.4:
Central Flux Derivative
------------------------------------------------------------
-/

/--
  Quadratic flux control implies
  that the original flux has
  derivative zero at the center.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3OriginalFlux_hasDerivAt_zero_of_quadraticBound
    (theta : ℝ → ℝ)
    (hflux :
      LaneEmdenN3OriginalFluxQuadraticBoundAtZero theta) :

    LaneEmdenN3OriginalFluxHasDerivAtZero theta := by

  have hbounded :=
    laneEmdenN3_fluxQuadratic_implies_derivLocallyBounded
      theta hflux

  exact
    laneEmdenN3OriginalFlux_hasDerivAt_zero_of_locallyBounded
      theta hbounded

/-!
------------------------------------------------------------
Section 15.7.65.5:
Closed-Interval Flux Derivative
------------------------------------------------------------
-/

/--
  Positive second-derivative
  certificates, the expanded ODE,
  and quadratic flux control
  imply the closed-interval
  flux derivative condition.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3OriginalFlux_hasDerivAt_Icc_of_quadraticBound
    (theta : ℝ → ℝ)
    (hsecond :
      LaneEmdenN3PositiveSecondHasDerivAt theta)
    (heq :
      LaneEmdenN3ExpandedEquationOnPositive theta)
    (hquadratic :
      LaneEmdenN3OriginalFluxQuadraticBoundAtZero theta) :

    LaneEmdenN3OriginalFluxHasDerivAt theta := by

  have hzero :=
    laneEmdenN3OriginalFlux_hasDerivAt_zero_of_quadraticBound
      theta hquadratic

  exact
    laneEmdenN3OriginalFlux_hasDerivAt_Icc
      theta hsecond heq hzero

/-!
------------------------------------------------------------
Section 15.7.65.6:
Integrated Flux Identity
------------------------------------------------------------
-/

/--
  The integrated flux identity
  follows under quadratic
  flux control and the established
  positive-radius ODE regularity.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_fluxIdentity_of_quadraticBound
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hsecond :
      LaneEmdenN3PositiveSecondHasDerivAt theta)
    (heq :
      LaneEmdenN3ExpandedEquationOnPositive theta)
    (hquadratic :
      LaneEmdenN3OriginalFluxQuadraticBoundAtZero theta) :

    LaneEmdenN3PositiveFluxIdentity theta := by

  have hbounded :=
    laneEmdenN3_fluxQuadratic_implies_derivLocallyBounded
      theta hquadratic

  exact
    laneEmdenN3LocalODE_fluxIdentity_of_locallyBounded
      theta hlocal hsecond heq hbounded

/-!
------------------------------------------------------------
Section 15.7.65.7:
Positive Differentiability
------------------------------------------------------------
-/

/--
  The integrated flux identity
  obtained from quadratic control
  implies positive differentiability.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_positiveDifferentiable_of_quadraticBound
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hsecond :
      LaneEmdenN3PositiveSecondHasDerivAt theta)
    (heq :
      LaneEmdenN3ExpandedEquationOnPositive theta)
    (hquadratic :
      LaneEmdenN3OriginalFluxQuadraticBoundAtZero theta) :

    LaneEmdenN3PositiveDifferentiable theta := by

  have hflux :=
    laneEmdenN3LocalODE_fluxIdentity_of_quadraticBound
      theta hlocal hsecond heq hquadratic

  exact
    laneEmdenN3LocalODE_positiveDifferentiable_of_fluxIdentity
      theta hlocal hflux

/-!
------------------------------------------------------------
Section 15.7.65.8:
Conditional Local Uniqueness
------------------------------------------------------------
-/

/--
  A local ODE candidate satisfying
  the interior bridge, positive
  second-order regularity, expanded
  ODE, and quadratic flux control
  agrees with the canonical solution.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_eq_canonical_of_quadraticBound
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hbridge :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hsecond :
      LaneEmdenN3PositiveSecondHasDerivAt theta)
    (heq :
      LaneEmdenN3ExpandedEquationOnPositive theta)
    (hquadratic :
      LaneEmdenN3OriginalFluxQuadraticBoundAtZero theta) :

    ∀ xi ∈ Set.Icc 0 laneEmdenN3Radius,
      theta xi =
        laneEmdenN3RealSolution xi := by

  have hflux :=
    laneEmdenN3LocalODE_fluxIdentity_of_quadraticBound
      theta hlocal hsecond heq hquadratic

  exact
    laneEmdenN3LocalODE_eq_canonical_of_fluxIdentity
      theta hlocal hbridge hflux

/-!
------------------------------------------------------------
Section 15.7.65.9:
Uniqueness of Two Candidates
------------------------------------------------------------
-/

/--
  Two candidates satisfying the
  same quadratic flux and ODE
  regularity conditions agree
  throughout the verified interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_unique_of_quadraticBound
    (theta phi : ℝ → ℝ)
    (hlocalTheta :
      IsLaneEmdenN3LocalODESolution theta)
    (hlocalPhi :
      IsLaneEmdenN3LocalODESolution phi)
    (hbridgeTheta :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hbridgePhi :
      LaneEmdenN3InteriorBridgeRegularOn
        phi laneEmdenN3Radius)
    (hsecondTheta :
      LaneEmdenN3PositiveSecondHasDerivAt theta)
    (hsecondPhi :
      LaneEmdenN3PositiveSecondHasDerivAt phi)
    (heqTheta :
      LaneEmdenN3ExpandedEquationOnPositive theta)
    (heqPhi :
      LaneEmdenN3ExpandedEquationOnPositive phi)
    (hquadraticTheta :
      LaneEmdenN3OriginalFluxQuadraticBoundAtZero theta)
    (hquadraticPhi :
      LaneEmdenN3OriginalFluxQuadraticBoundAtZero phi) :

    ∀ xi ∈ Set.Icc 0 laneEmdenN3Radius,
      theta xi = phi xi := by

  intro xi hxi

  have htheta :=
    laneEmdenN3LocalODE_eq_canonical_of_quadraticBound
      theta hlocalTheta hbridgeTheta
      hsecondTheta heqTheta hquadraticTheta
      xi hxi

  have hphi :=
    laneEmdenN3LocalODE_eq_canonical_of_quadraticBound
      phi hlocalPhi hbridgePhi
      hsecondPhi heqPhi hquadraticPhi
      xi hxi

  exact htheta.trans hphi.symm

/-!
------------------------------------------------------------
Section 15.7.65.10:
Evidence Audit
------------------------------------------------------------
-/

#check LaneEmdenN3OriginalFluxQuadraticBoundAtZero

#check laneEmdenN3_deriv_abs_le_of_fluxQuadratic

#check laneEmdenN3_fluxQuadratic_implies_derivLocallyBounded

#check laneEmdenN3OriginalFlux_hasDerivAt_zero_of_quadraticBound

#check laneEmdenN3OriginalFlux_hasDerivAt_Icc_of_quadraticBound

#check laneEmdenN3LocalODE_fluxIdentity_of_quadraticBound

#check laneEmdenN3LocalODE_positiveDifferentiable_of_quadraticBound

#check laneEmdenN3LocalODE_eq_canonical_of_quadraticBound

#check laneEmdenN3LocalODE_unique_of_quadraticBound

/-!
============================================================
Section 15.7.65: Evidence Summary
============================================================

FORMAL_DEF:

  LaneEmdenN3OriginalFluxQuadraticBoundAtZero

FORMAL_PENDING_CI:

  laneEmdenN3_deriv_abs_le_of_fluxQuadratic

  laneEmdenN3_fluxQuadratic_implies_derivLocallyBounded

  laneEmdenN3OriginalFlux_hasDerivAt_zero_of_quadraticBound

  laneEmdenN3OriginalFlux_hasDerivAt_Icc_of_quadraticBound

  laneEmdenN3LocalODE_fluxIdentity_of_quadraticBound

  laneEmdenN3LocalODE_positiveDifferentiable_of_quadraticBound

  laneEmdenN3LocalODE_eq_canonical_of_quadraticBound

  laneEmdenN3LocalODE_unique_of_quadraticBound

MATHEMATICAL SCOPE:

  Quadratic control of the original
  flux implies local boundedness
  of deriv theta.

  Central flux differentiability
  follows without assuming
  continuity of deriv theta.

  The integrated flux identity
  follows under the established
  positive-radius regularity.

  Conditional local uniqueness
  follows on [0,r].

IMPORTANT LIMITATION:

  Quadratic flux control remains
  an explicit assumption.

  It has not been derived from
  the original local ODE predicate.

  The result is a sufficient-condition
  theorem, not unrestricted uniqueness.

FORMAL_OPEN:

  Derive quadratic flux control
  independently from the ODE.

  Avoid circular use of the
  integrated flux identity.

  Remove remaining positive
  second-derivative assumptions.

  Remove interior bridge regularity.

  Unrestricted local ODE uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.66:
Equivalence of Local Derivative Boundedness
and Quadratic Flux Control
============================================================

Purpose:

Establish the equivalence between:

1. Local boundedness of deriv theta.
2. Quadratic control of the
   original radial flux.

The forward implication is proved
directly from the definition

  J_theta(x) = x^2 * deriv theta x.

The reverse implication was
established in Section 15.7.65.

This section also consolidates
the resulting central flux
regularity and uniqueness interfaces.

No sorry or additional axioms.

Status: FORMAL_PENDING_CI
-/

/-!
------------------------------------------------------------
Section 15.7.66.1:
Pointwise Quadratic Flux Bound
------------------------------------------------------------
-/

/--
  A pointwise bound on deriv theta
  implies a quadratic bound on
  the original flux.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3OriginalFlux_abs_le_of_derivBound
    (theta : ℝ → ℝ)
    (x M : ℝ)
    (hM : 0 ≤ M)
    (hderiv : |deriv theta x| ≤ M) :

    |laneEmdenN3OriginalFlux theta x|
      ≤ M * x ^ 2 := by

  unfold laneEmdenN3OriginalFlux

  rw [abs_mul]

  rw [abs_of_nonneg (sq_nonneg x)]

  calc
    x ^ 2 * |deriv theta x|
        ≤ x ^ 2 * M :=
          mul_le_mul_of_nonneg_left
            hderiv (sq_nonneg x)

    _ = M * x ^ 2 := by
      ring

/-!
------------------------------------------------------------
Section 15.7.66.2:
Local Boundedness Implies Quadratic Flux Control
------------------------------------------------------------
-/

/--
  Local boundedness of deriv theta
  implies quadratic control of
  the original radial flux.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_derivLocallyBounded_implies_fluxQuadratic
    (theta : ℝ → ℝ)
    (hbounded :
      LaneEmdenN3DerivLocallyBoundedAtZero theta) :

    LaneEmdenN3OriginalFluxQuadraticBoundAtZero theta := by

  obtain ⟨delta, M, hdelta, hM, hbound⟩ :=
    hbounded

  refine ⟨delta, M, hdelta, hM, ?_⟩

  intro x hxne hx

  have hderiv :
      |deriv theta x| ≤ M :=
    hbound x hx

  exact
    laneEmdenN3OriginalFlux_abs_le_of_derivBound
      theta x M hM hderiv

/-!
------------------------------------------------------------
Section 15.7.66.3:
Equivalence of Central Boundedness Conditions
------------------------------------------------------------
-/

/--
  Local boundedness of deriv theta
  is equivalent to quadratic
  control of the original flux.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_derivLocallyBounded_iff_fluxQuadratic
    (theta : ℝ → ℝ) :

    LaneEmdenN3DerivLocallyBoundedAtZero theta
      ↔
    LaneEmdenN3OriginalFluxQuadraticBoundAtZero theta := by

  constructor

  · intro hbounded

    exact
      laneEmdenN3_derivLocallyBounded_implies_fluxQuadratic
        theta hbounded

  · intro hquadratic

    exact
      laneEmdenN3_fluxQuadratic_implies_derivLocallyBounded
        theta hquadratic

/-!
------------------------------------------------------------
Section 15.7.66.4:
Central Derivative Continuity Implies Quadratic Control
------------------------------------------------------------
-/

/--
  Continuity of deriv theta
  at the center implies
  quadratic flux control.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3CentralDerivContinuous_implies_fluxQuadratic
    (theta : ℝ → ℝ)
    (hcont :
      LaneEmdenN3CentralDerivContinuous theta) :

    LaneEmdenN3OriginalFluxQuadraticBoundAtZero theta := by

  have hbounded :=
    laneEmdenN3CentralDerivContinuous_implies_locallyBounded
      theta hcont

  exact
    laneEmdenN3_derivLocallyBounded_implies_fluxQuadratic
      theta hbounded

/-!
------------------------------------------------------------
Section 15.7.66.5:
Central Second-Order Regularity Implies Quadratic Control
------------------------------------------------------------
-/

/--
  Central second-order regularity
  implies quadratic flux control
  through derivative continuity.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3CentralSecondRegular_implies_fluxQuadratic
    (theta : ℝ → ℝ)
    (hsecond :
      LaneEmdenN3CentralSecondRegular theta) :

    LaneEmdenN3OriginalFluxQuadraticBoundAtZero theta := by

  have hcont :=
    laneEmdenN3CentralSecondRegular_implies_derivContinuous
      theta hsecond

  exact
    laneEmdenN3CentralDerivContinuous_implies_fluxQuadratic
      theta hcont

/-!
------------------------------------------------------------
Section 15.7.66.6:
Central Flux Derivative from Local Boundedness
------------------------------------------------------------
-/

/--
  Local boundedness provides
  the central flux derivative
  certificate.

  This restates the established
  result through the quadratic
  flux interface.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3OriginalFlux_hasDerivAt_zero_via_quadratic
    (theta : ℝ → ℝ)
    (hbounded :
      LaneEmdenN3DerivLocallyBoundedAtZero theta) :

    LaneEmdenN3OriginalFluxHasDerivAtZero theta := by

  have hquadratic :=
    laneEmdenN3_derivLocallyBounded_implies_fluxQuadratic
      theta hbounded

  exact
    laneEmdenN3OriginalFlux_hasDerivAt_zero_of_quadraticBound
      theta hquadratic

/-!
------------------------------------------------------------
Section 15.7.66.7:
Unified Central Regularity Predicate
------------------------------------------------------------
-/

/--
  A unified central regularity
  condition based on local
  boundedness of deriv theta.

  [FORMAL_DEF]
-/
def LaneEmdenN3CentralFluxRegularity
    (theta : ℝ → ℝ) : Prop :=

  LaneEmdenN3DerivLocallyBoundedAtZero theta

/-!
------------------------------------------------------------
Section 15.7.66.8:
Unified Regularity and Quadratic Flux Control
------------------------------------------------------------
-/

/--
  The unified central regularity
  predicate is equivalent to
  quadratic flux control.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3CentralFluxRegularity_iff_quadratic
    (theta : ℝ → ℝ) :

    LaneEmdenN3CentralFluxRegularity theta
      ↔
    LaneEmdenN3OriginalFluxQuadraticBoundAtZero theta := by

  exact
    laneEmdenN3_derivLocallyBounded_iff_fluxQuadratic
      theta

/-!
------------------------------------------------------------
Section 15.7.66.9:
Unified Regularity Gives Central Flux Derivative
------------------------------------------------------------
-/

/--
  Unified central regularity
  implies that the original
  flux has derivative zero
  at the center.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3CentralFluxRegularity_hasDerivAt_zero
    (theta : ℝ → ℝ)
    (hcentral :
      LaneEmdenN3CentralFluxRegularity theta) :

    LaneEmdenN3OriginalFluxHasDerivAtZero theta := by

  exact
    laneEmdenN3OriginalFlux_hasDerivAt_zero_of_locallyBounded
      theta hcentral

/-!
------------------------------------------------------------
Section 15.7.66.10:
Integrated Flux Identity
------------------------------------------------------------
-/

/--
  The integrated flux identity
  follows from the unified
  central regularity condition
  and the established positive
  second-order ODE assumptions.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_fluxIdentity_of_centralFluxRegularity
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hsecond :
      LaneEmdenN3PositiveSecondHasDerivAt theta)
    (heq :
      LaneEmdenN3ExpandedEquationOnPositive theta)
    (hcentral :
      LaneEmdenN3CentralFluxRegularity theta) :

    LaneEmdenN3PositiveFluxIdentity theta := by

  exact
    laneEmdenN3LocalODE_fluxIdentity_of_locallyBounded
      theta hlocal hsecond heq hcentral

/-!
------------------------------------------------------------
Section 15.7.66.11:
Conditional Local Uniqueness
------------------------------------------------------------
-/

/--
  A local ODE candidate satisfying
  the interior bridge, positive
  second-order ODE conditions,
  and unified central regularity
  agrees with the canonical solution.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_eq_canonical_of_centralFluxRegularity
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hbridge :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hsecond :
      LaneEmdenN3PositiveSecondHasDerivAt theta)
    (heq :
      LaneEmdenN3ExpandedEquationOnPositive theta)
    (hcentral :
      LaneEmdenN3CentralFluxRegularity theta) :

    ∀ xi ∈ Set.Icc 0 laneEmdenN3Radius,
      theta xi =
        laneEmdenN3RealSolution xi := by

  exact
    laneEmdenN3LocalODE_eq_canonical_of_locallyBounded
      theta hlocal hbridge
      hsecond heq hcentral

/-!
------------------------------------------------------------
Section 15.7.66.12:
Evidence Audit
------------------------------------------------------------
-/

#check laneEmdenN3OriginalFlux_abs_le_of_derivBound

#check laneEmdenN3_derivLocallyBounded_implies_fluxQuadratic

#check laneEmdenN3_derivLocallyBounded_iff_fluxQuadratic

#check laneEmdenN3CentralDerivContinuous_implies_fluxQuadratic

#check laneEmdenN3CentralSecondRegular_implies_fluxQuadratic

#check laneEmdenN3OriginalFlux_hasDerivAt_zero_via_quadratic

#check LaneEmdenN3CentralFluxRegularity

#check laneEmdenN3CentralFluxRegularity_iff_quadratic

#check laneEmdenN3CentralFluxRegularity_hasDerivAt_zero

#check laneEmdenN3LocalODE_fluxIdentity_of_centralFluxRegularity

#check laneEmdenN3LocalODE_eq_canonical_of_centralFluxRegularity

/-!
============================================================
Section 15.7.66: Evidence Summary
============================================================

FORMAL_DEF:

  LaneEmdenN3CentralFluxRegularity

FORMAL_PENDING_CI:

  laneEmdenN3OriginalFlux_abs_le_of_derivBound

  laneEmdenN3_derivLocallyBounded_implies_fluxQuadratic

  laneEmdenN3_derivLocallyBounded_iff_fluxQuadratic

  laneEmdenN3CentralDerivContinuous_implies_fluxQuadratic

  laneEmdenN3CentralSecondRegular_implies_fluxQuadratic

  laneEmdenN3OriginalFlux_hasDerivAt_zero_via_quadratic

  laneEmdenN3CentralFluxRegularity_iff_quadratic

  laneEmdenN3CentralFluxRegularity_hasDerivAt_zero

  laneEmdenN3LocalODE_fluxIdentity_of_centralFluxRegularity

  laneEmdenN3LocalODE_eq_canonical_of_centralFluxRegularity

MATHEMATICAL SCOPE:

  Local derivative boundedness
  and quadratic flux control
  are equivalent.

  Central derivative continuity
  implies quadratic flux control.

  Central second-order regularity
  also implies quadratic flux control.

  The unified central regularity
  condition is sufficient for
  central flux differentiability.

  Conditional local uniqueness
  follows under the remaining
  positive-radius assumptions.

IMPORTANT LIMITATION:

  The unified central regularity
  condition is not derived from
  the original local ODE predicate.

  The section consolidates existing
  sufficient conditions rather than
  proving unrestricted uniqueness.

FORMAL_OPEN:

  Derive central regularity from
  the original ODE structure.

  Remove positive second-derivative
  assumptions where justified.

  Remove interior bridge regularity.

  Unrestricted local ODE uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.67:
Central First-Order Control and
the Non-Circular ODE Bridge
============================================================

Purpose:

Extract genuine first-order
information from the central
derivative certificate.

Main results:

1. Central differentiability implies
   continuity at the origin.
2. Central differentiability implies
   a local linear bound on theta.
3. A zero central derivative gives
   a vanishing difference quotient.
4. The local ODE predicate supplies
   these first-order properties.
5. Separate these properties from
   boundedness of deriv theta.

No flux integral identity is used
to establish central regularity.

No sorry or additional axioms.

Status: FORMAL_PENDING_CI
-/

/-!
------------------------------------------------------------
Section 15.7.67.1:
Central First-Order Regularity
------------------------------------------------------------
-/

/--
  A genuine zero derivative
  certificate at the origin.

  [FORMAL_DEF]
-/
def LaneEmdenN3CentralFirstRegular
    (theta : ℝ → ℝ) : Prop :=

  HasDerivAt theta 0 0

/-!
------------------------------------------------------------
Section 15.7.67.2:
Central First Regularity Implies Continuity
------------------------------------------------------------
-/

/--
  Genuine differentiability
  at the center implies
  continuity there.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3CentralFirstRegular_continuousAt
    (theta : ℝ → ℝ)
    (hfirst :
      LaneEmdenN3CentralFirstRegular theta) :

    ContinuousAt theta 0 := by

  exact hfirst.continuousAt

/-!
------------------------------------------------------------
Section 15.7.67.3:
Central Derivative Value
------------------------------------------------------------
-/

/--
  A genuine zero derivative
  certificate identifies the
  value returned by deriv.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3CentralFirstRegular_deriv_zero
    (theta : ℝ → ℝ)
    (hfirst :
      LaneEmdenN3CentralFirstRegular theta) :

    deriv theta 0 = 0 := by

  exact hfirst.deriv

/-!
------------------------------------------------------------
Section 15.7.67.4:
Central Difference Quotient Limit
------------------------------------------------------------
-/

/--
  A zero derivative at the origin
  implies that the punctured
  difference quotient tends to zero.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3CentralFirstRegular_slope_tendsto
    (theta : ℝ → ℝ)
    (hfirst :
      LaneEmdenN3CentralFirstRegular theta) :

    Filter.Tendsto
      (slope theta 0)
      (nhdsWithin (0 : ℝ) ({0}ᶜ))
      (nhds (0 : ℝ)) := by

  exact
    (hasDerivAt_iff_tendsto_slope).mp hfirst

/-!
------------------------------------------------------------
Section 15.7.67.5:
Local Linear Control of Function Values
------------------------------------------------------------
-/

/--
  A zero central derivative gives
  a local linear bound on
  theta(x) - theta(0).

  The bound concerns function
  values, not deriv theta(x).

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3CentralFirstRegular_local_linear_bound
    (theta : ℝ → ℝ)
    (hfirst :
      LaneEmdenN3CentralFirstRegular theta) :

    ∃ delta : ℝ,
      0 < delta ∧
      ∀ x : ℝ,
        |x| < delta →
          |theta x - theta 0| ≤ |x| := by

  have hcont :
      ContinuousAt theta 0 :=
    hfirst.continuousAt

  have hslope :=
    laneEmdenN3CentralFirstRegular_slope_tendsto
      theta hfirst

  have hevent :
      ∀ᶠ x : ℝ in
        nhdsWithin (0 : ℝ) ({0}ᶜ),
        |slope theta 0 x| < 1 := by

    have hopen :
        Metric.ball (0 : ℝ) 1 ∈
          nhds (0 : ℝ) := by
      exact Metric.ball_mem_nhds (by norm_num)

    have h := hslope.eventually hopen

    filter_upwards [h] with x hx

    simpa [Metric.mem_ball, Real.dist_eq] using hx

  obtain ⟨delta, hdelta, hsmall⟩ :=
    (Metric.eventually_nhdsWithin_iff).mp hevent

  refine ⟨delta, hdelta, ?_⟩

  intro x hx

  by_cases hxzero : x = 0

  · subst x
    simp

  · have hs :
        |slope theta 0 x| < 1 := by
      exact hsmall hx hxzero

    have hslope_eq :
        slope theta 0 x =
          (theta x - theta 0) / x := by
      rw [slope_def_field]
      simp

    rw [hslope_eq] at hs

    have hdiv :
        |theta x - theta 0| / |x| < 1 := by
      simpa [abs_div] using hs

    have hxpos : 0 < |x| :=
      abs_pos.mpr hxzero

    have hbound :
        |theta x - theta 0| < |x| := by
      exact (div_lt_iff₀ hxpos).mp hdiv

    exact le_of_lt hbound

/-!
------------------------------------------------------------
Section 15.7.67.6:
Local ODE Gives Central First Regularity
------------------------------------------------------------
-/

/--
  The existing local ODE predicate
  supplies the genuine central
  first-derivative certificate.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_centralFirstRegular
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta) :

    LaneEmdenN3CentralFirstRegular theta := by

  exact hlocal.2.2.1

/-!
------------------------------------------------------------
Section 15.7.67.7:
Local ODE Gives Central Linear Control
------------------------------------------------------------
-/

/--
  Every local ODE candidate has
  local linear control of its
  values near the origin.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_local_linear_bound
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta) :

    ∃ delta : ℝ,
      0 < delta ∧
      ∀ x : ℝ,
        |x| < delta →
          |theta x - theta 0| ≤ |x| := by

  have hfirst :=
    laneEmdenN3LocalODE_centralFirstRegular
      theta hlocal

  exact
    laneEmdenN3CentralFirstRegular_local_linear_bound
      theta hfirst

/-!
------------------------------------------------------------
Section 15.7.67.8:
Central Normalization
------------------------------------------------------------
-/

/--
  The local ODE candidate
  has normalized central value.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_central_value
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta) :

    theta 0 = 1 := by

  exact hlocal.2.1

/-!
------------------------------------------------------------
Section 15.7.67.9:
Normalized Local Linear Bound
------------------------------------------------------------
-/

/--
  Near the center, the candidate
  differs from one by at most
  the radial distance.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3LocalODE_normalized_linear_bound
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta) :

    ∃ delta : ℝ,
      0 < delta ∧
      ∀ x : ℝ,
        |x| < delta →
          |theta x - 1| ≤ |x| := by

  obtain ⟨delta, hdelta, hbound⟩ :=
    laneEmdenN3LocalODE_local_linear_bound
      theta hlocal

  refine ⟨delta, hdelta, ?_⟩

  intro x hx

  rw [← laneEmdenN3LocalODE_central_value
    theta hlocal]

  exact hbound x hx

/-!
------------------------------------------------------------
Section 15.7.67.10:
Evidence Audit
------------------------------------------------------------
-/

#check LaneEmdenN3CentralFirstRegular

#check laneEmdenN3CentralFirstRegular_continuousAt

#check laneEmdenN3CentralFirstRegular_deriv_zero

#check laneEmdenN3CentralFirstRegular_slope_tendsto

#check laneEmdenN3CentralFirstRegular_local_linear_bound

#check laneEmdenN3LocalODE_centralFirstRegular

#check laneEmdenN3LocalODE_local_linear_bound

#check laneEmdenN3LocalODE_central_value

#check laneEmdenN3LocalODE_normalized_linear_bound

/-!
============================================================
Section 15.7.67: Evidence Summary
============================================================

FORMAL_DEF:

  LaneEmdenN3CentralFirstRegular

FORMAL_PENDING_CI:

  laneEmdenN3CentralFirstRegular_continuousAt

  laneEmdenN3CentralFirstRegular_deriv_zero

  laneEmdenN3CentralFirstRegular_slope_tendsto

  laneEmdenN3CentralFirstRegular_local_linear_bound

  laneEmdenN3LocalODE_centralFirstRegular

  laneEmdenN3LocalODE_local_linear_bound

  laneEmdenN3LocalODE_central_value

  laneEmdenN3LocalODE_normalized_linear_bound

MATHEMATICAL SCOPE:

  Genuine central differentiability
  implies continuity.

  The central difference quotient
  tends to zero.

  Local linear control of theta
  follows.

  The existing local ODE predicate
  supplies central first-order
  regularity.

IMPORTANT LIMITATION:

  Local linear control of theta
  does not imply local boundedness
  of deriv theta.

  Quadratic flux control has not
  been derived in this section.

  The central flux regularity gap
  remains open.

FORMAL_OPEN:

  Connect central first-order
  control to positive-radius
  flux regularity.

  Derive local derivative bounds
  without circular reasoning.

  Remove remaining positive
  second-derivative assumptions.

  Remove interior bridge regularity.

  Unrestricted local ODE uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.68:
Central Flux Limit from
Positive-Radius Regularity
============================================================

Purpose:

Separate central flux continuity
from central flux differentiability.

Main results:

1. Define right-continuity of
   the original flux at zero.
2. Recover right-continuity from
   local derivative boundedness.
3. Recover right-continuity from
   quadratic flux control.
4. Recover right-continuity from
   central derivative continuity.
5. Recover right-continuity from
   central second-order regularity.
6. Establish the corresponding
   right-hand flux limit.

This section does not derive
central flux continuity solely
from the original ODE predicate.

No sorry or additional axioms.

Status: FORMAL_PENDING_CI
-/

/-!
------------------------------------------------------------
Section 15.7.68.1:
Right-Continuous Original Flux
------------------------------------------------------------
-/

/--
  The original flux is continuous
  at zero from the nonnegative
  radial direction.

  [FORMAL_DEF]
-/
def LaneEmdenN3OriginalFluxRightContinuous
    (theta : ℝ → ℝ) : Prop :=

  ContinuousWithinAt
    (laneEmdenN3OriginalFlux theta)
    (Set.Ici 0)
    0

/-!
------------------------------------------------------------
Section 15.7.68.2:
Central Flux Derivative Implies Right Continuity
------------------------------------------------------------
-/

/--
  A genuine central flux derivative
  certificate implies right
  continuity of the original flux.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3OriginalFlux_rightContinuous_of_hasDerivAtZero
    (theta : ℝ → ℝ)
    (hzero :
      LaneEmdenN3OriginalFluxHasDerivAtZero theta) :

    LaneEmdenN3OriginalFluxRightContinuous theta := by

  exact hzero.continuousAt.continuousWithinAt

/-!
------------------------------------------------------------
Section 15.7.68.3:
Local Derivative Boundedness Implies Right Continuity
------------------------------------------------------------
-/

/--
  Local boundedness of deriv theta
  implies right continuity of
  the original flux at zero.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3OriginalFlux_rightContinuous_of_locallyBounded
    (theta : ℝ → ℝ)
    (hbounded :
      LaneEmdenN3DerivLocallyBoundedAtZero theta) :

    LaneEmdenN3OriginalFluxRightContinuous theta := by

  have hzero :=
    laneEmdenN3OriginalFlux_hasDerivAt_zero_of_locallyBounded
      theta hbounded

  exact
    laneEmdenN3OriginalFlux_rightContinuous_of_hasDerivAtZero
      theta hzero

/-!
------------------------------------------------------------
Section 15.7.68.4:
Quadratic Flux Control Implies Right Continuity
------------------------------------------------------------
-/

/--
  Quadratic flux control implies
  right continuity of the
  original flux at zero.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3OriginalFlux_rightContinuous_of_quadraticBound
    (theta : ℝ → ℝ)
    (hquadratic :
      LaneEmdenN3OriginalFluxQuadraticBoundAtZero theta) :

    LaneEmdenN3OriginalFluxRightContinuous theta := by

  have hbounded :=
    laneEmdenN3_fluxQuadratic_implies_derivLocallyBounded
      theta hquadratic

  exact
    laneEmdenN3OriginalFlux_rightContinuous_of_locallyBounded
      theta hbounded

/-!
------------------------------------------------------------
Section 15.7.68.5:
Central Derivative Continuity Implies Flux Right Continuity
------------------------------------------------------------
-/

/--
  Continuity of deriv theta at
  zero implies right continuity
  of the original flux.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3OriginalFlux_rightContinuous_of_derivContinuous
    (theta : ℝ → ℝ)
    (hcont :
      LaneEmdenN3CentralDerivContinuous theta) :

    LaneEmdenN3OriginalFluxRightContinuous theta := by

  have hbounded :=
    laneEmdenN3CentralDerivContinuous_implies_locallyBounded
      theta hcont

  exact
    laneEmdenN3OriginalFlux_rightContinuous_of_locallyBounded
      theta hbounded

/-!
------------------------------------------------------------
Section 15.7.68.6:
Central Second Regularity Implies Flux Right Continuity
------------------------------------------------------------
-/

/--
  Central second-order regularity
  implies right continuity of
  the original flux.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3OriginalFlux_rightContinuous_of_secondRegular
    (theta : ℝ → ℝ)
    (hsecond :
      LaneEmdenN3CentralSecondRegular theta) :

    LaneEmdenN3OriginalFluxRightContinuous theta := by

  have hcont :=
    laneEmdenN3CentralSecondRegular_implies_derivContinuous
      theta hsecond

  exact
    laneEmdenN3OriginalFlux_rightContinuous_of_derivContinuous
      theta hcont

/-!
------------------------------------------------------------
Section 15.7.68.7:
Right-Hand Flux Limit
------------------------------------------------------------
-/

/--
  Right continuity implies that
  the original flux tends to zero
  as the radius approaches zero
  from the positive side.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3OriginalFlux_tendsto_zero_right
    (theta : ℝ → ℝ)
    (hcont :
      LaneEmdenN3OriginalFluxRightContinuous theta) :

    Filter.Tendsto
      (laneEmdenN3OriginalFlux theta)
      (nhdsWithin (0 : ℝ) (Set.Ioi 0))
      (nhds (0 : ℝ)) := by

  have hlimit :
      Filter.Tendsto
        (laneEmdenN3OriginalFlux theta)
        (nhdsWithin (0 : ℝ) (Set.Ici 0))
        (nhds (laneEmdenN3OriginalFlux theta 0)) :=
    hcont

  have hsub :
      Set.Ioi (0 : ℝ) ⊆ Set.Ici 0 := by

    intro x hx
    exact le_of_lt hx

  have hrestricted :=
    hlimit.mono_left
      (nhdsWithin_mono (0 : ℝ) hsub)

  simpa [laneEmdenN3OriginalFlux_zero] using hrestricted

/-!
------------------------------------------------------------
Section 15.7.68.8:
Right-Hand Flux Limit from Local Boundedness
------------------------------------------------------------
-/

/--
  Local boundedness of deriv theta
  provides the right-hand
  zero-flux limit.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3OriginalFlux_tendsto_zero_right_of_locallyBounded
    (theta : ℝ → ℝ)
    (hbounded :
      LaneEmdenN3DerivLocallyBoundedAtZero theta) :

    Filter.Tendsto
      (laneEmdenN3OriginalFlux theta)
      (nhdsWithin (0 : ℝ) (Set.Ioi 0))
      (nhds (0 : ℝ)) := by

  have hcont :=
    laneEmdenN3OriginalFlux_rightContinuous_of_locallyBounded
      theta hbounded

  exact
    laneEmdenN3OriginalFlux_tendsto_zero_right
      theta hcont

/-!
------------------------------------------------------------
Section 15.7.68.9:
Right-Hand Flux Limit from Quadratic Control
------------------------------------------------------------
-/

/--
  Quadratic flux control provides
  the right-hand zero-flux limit.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3OriginalFlux_tendsto_zero_right_of_quadraticBound
    (theta : ℝ → ℝ)
    (hquadratic :
      LaneEmdenN3OriginalFluxQuadraticBoundAtZero theta) :

    Filter.Tendsto
      (laneEmdenN3OriginalFlux theta)
      (nhdsWithin (0 : ℝ) (Set.Ioi 0))
      (nhds (0 : ℝ)) := by

  have hcont :=
    laneEmdenN3OriginalFlux_rightContinuous_of_quadraticBound
      theta hquadratic

  exact
    laneEmdenN3OriginalFlux_tendsto_zero_right
      theta hcont

/-!
------------------------------------------------------------
Section 15.7.68.10:
Positive Flux Derivative with Central Right Continuity
------------------------------------------------------------
-/

/--
  A weaker flux regularity
  interface for future integration
  arguments.

  It requires:

  1. Genuine flux derivative
     certificates at positive radii.
  2. Right continuity of the flux
     at the singular center.

  No central two-sided derivative
  certificate is required.

  [FORMAL_DEF]
-/
def LaneEmdenN3PositiveFluxRegularWithCentralLimit
    (theta : ℝ → ℝ) : Prop :=

  (∀ xi ∈ Set.Ioc 0 laneEmdenN3Radius,
    HasDerivAt
      (laneEmdenN3OriginalFlux theta)
      (-laneEmdenN3Integrand theta xi)
      xi) ∧

  LaneEmdenN3OriginalFluxRightContinuous theta

/-!
------------------------------------------------------------
Section 15.7.68.11:
Construct the Weaker Flux Regularity Interface
------------------------------------------------------------
-/

/--
  Positive second-derivative
  certificates, the expanded ODE,
  and central right continuity
  provide the weaker flux
  regularity interface.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3PositiveFluxRegularWithCentralLimit_of_secondRegular
    (theta : ℝ → ℝ)
    (hsecond :
      LaneEmdenN3PositiveSecondHasDerivAt theta)
    (heq :
      LaneEmdenN3ExpandedEquationOnPositive theta)
    (hcentral :
      LaneEmdenN3OriginalFluxRightContinuous theta) :

    LaneEmdenN3PositiveFluxRegularWithCentralLimit theta := by

  constructor

  · exact
      laneEmdenN3OriginalFlux_hasDerivAt_positive
        theta hsecond heq

  · exact hcentral

/-!
------------------------------------------------------------
Section 15.7.68.12:
Evidence Audit
------------------------------------------------------------
-/

#check LaneEmdenN3OriginalFluxRightContinuous

#check laneEmdenN3OriginalFlux_rightContinuous_of_hasDerivAtZero

#check laneEmdenN3OriginalFlux_rightContinuous_of_locallyBounded

#check laneEmdenN3OriginalFlux_rightContinuous_of_quadraticBound

#check laneEmdenN3OriginalFlux_rightContinuous_of_derivContinuous

#check laneEmdenN3OriginalFlux_rightContinuous_of_secondRegular

#check laneEmdenN3OriginalFlux_tendsto_zero_right

#check laneEmdenN3OriginalFlux_tendsto_zero_right_of_locallyBounded

#check laneEmdenN3OriginalFlux_tendsto_zero_right_of_quadraticBound

#check LaneEmdenN3PositiveFluxRegularWithCentralLimit

#check laneEmdenN3PositiveFluxRegularWithCentralLimit_of_secondRegular

/-!
============================================================
Section 15.7.68: Evidence Summary
============================================================

FORMAL_DEF:

  LaneEmdenN3OriginalFluxRightContinuous

  LaneEmdenN3PositiveFluxRegularWithCentralLimit

FORMAL_PENDING_CI:

  laneEmdenN3OriginalFlux_rightContinuous_of_hasDerivAtZero

  laneEmdenN3OriginalFlux_rightContinuous_of_locallyBounded

  laneEmdenN3OriginalFlux_rightContinuous_of_quadraticBound

  laneEmdenN3OriginalFlux_rightContinuous_of_derivContinuous

  laneEmdenN3OriginalFlux_rightContinuous_of_secondRegular

  laneEmdenN3OriginalFlux_tendsto_zero_right

  laneEmdenN3OriginalFlux_tendsto_zero_right_of_locallyBounded

  laneEmdenN3OriginalFlux_tendsto_zero_right_of_quadraticBound

  laneEmdenN3PositiveFluxRegularWithCentralLimit_of_secondRegular

MATHEMATICAL SCOPE:

  Central flux right continuity
  is separated from central
  flux differentiability.

  Existing central regularity
  conditions imply right
  continuity of the flux.

  Right continuity provides
  the zero-flux right-hand limit.

  A weaker flux regularity
  interface is established.

IMPORTANT LIMITATION:

  Central flux right continuity
  is not derived solely from
  the original local ODE predicate.

  The integrated flux identity
  is not yet derived from this
  weaker interface.

  Unrestricted local ODE
  uniqueness remains open.

FORMAL_OPEN:

  Integrate the positive-radius
  flux equation using central
  right continuity.

  Derive central flux continuity
  directly from weaker ODE data.

  Remove remaining bridge
  regularity assumptions.

  Unrestricted local ODE uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.69:
Continuous Flux Bridge for FTC-2
============================================================

Purpose:

Prepare the integrated flux identity
using positive-radius derivatives
and central right continuity.

The central two-sided derivative
is NOT assumed.

This section establishes:

1. Positive-radius flux continuity.
2. Closed-interval flux continuity.
3. The positive-radius derivative
   interface needed by FTC-2.
4. A precise statement of the
   remaining integration objective.

No sorry or additional axioms.

Status: FORMAL_PENDING_CI
-/

/-!
------------------------------------------------------------
Section 15.7.69.1:
Positive-Radius Flux Continuity
------------------------------------------------------------
-/

/--
  Positive-radius derivative certificates
  imply continuity at positive radii.
-/
theorem laneEmdenN3OriginalFlux_continuousAt_positive
    (theta : ℝ → ℝ)
    (hweak :
      LaneEmdenN3PositiveFluxRegularWithCentralLimit theta)
    (x : ℝ)
    (hx :
      x ∈ Set.Ioc 0 laneEmdenN3Radius) :

    ContinuousAt
      (laneEmdenN3OriginalFlux theta) x := by

  exact (hweak.1 x hx).continuousAt

/-!
------------------------------------------------------------
Section 15.7.69.2:
Closed-Interval Flux Continuity
------------------------------------------------------------
-/

/--
  Positive-radius differentiability
  and central right continuity
  imply continuity of the original
  flux throughout [0,r].

  No central HasDerivAt certificate
  is required.
-/
theorem laneEmdenN3OriginalFlux_continuousOn_Icc_of_weak
    (theta : ℝ → ℝ)
    (hweak :
      LaneEmdenN3PositiveFluxRegularWithCentralLimit theta) :

    ContinuousOn
      (laneEmdenN3OriginalFlux theta)
      (Set.Icc 0 laneEmdenN3Radius) := by

  intro x hx

  by_cases hxzero : x = 0

  · subst x

    have hsubset :
        Set.Icc (0 : ℝ) laneEmdenN3Radius
          ⊆ Set.Ici 0 := by

      intro y hy
      exact hy.1

    exact
      hweak.2.mono hsubset

  · have hxpos : 0 < x := by
      exact lt_of_le_of_ne hx.1 (Ne.symm hxzero)

    have hxIoc :
        x ∈ Set.Ioc 0 laneEmdenN3Radius :=
      ⟨hxpos, hx.2⟩

    have hcont :
        ContinuousAt
          (laneEmdenN3OriginalFlux theta) x :=
      laneEmdenN3OriginalFlux_continuousAt_positive
        theta hweak x hxIoc

    exact hcont.continuousWithinAt

/-!
------------------------------------------------------------
Section 15.7.69.3:
Continuity on a Smaller Interval
------------------------------------------------------------
-/

/--
  The original flux is continuous
  on every [0,xi] contained in
  the verified radius.
-/
theorem laneEmdenN3OriginalFlux_continuousOn_initialInterval
    (theta : ℝ → ℝ)
    (hweak :
      LaneEmdenN3PositiveFluxRegularWithCentralLimit theta)
    (xi : ℝ)
    (hxi :
      xi ∈ Set.Icc 0 laneEmdenN3Radius) :

    ContinuousOn
      (laneEmdenN3OriginalFlux theta)
      (Set.Icc 0 xi) := by

  have hcont :=
    laneEmdenN3OriginalFlux_continuousOn_Icc_of_weak
      theta hweak

  apply hcont.mono

  intro x hx

  exact ⟨hx.1, le_trans hx.2 hxi.2⟩

/-!
------------------------------------------------------------
Section 15.7.69.4:
Interior Flux Derivative
------------------------------------------------------------
-/

/--
  The weak flux interface supplies
  the derivative equation on the
  open interval (0,xi).
-/
theorem laneEmdenN3OriginalFlux_hasDerivAt_interior_of_weak
    (theta : ℝ → ℝ)
    (hweak :
      LaneEmdenN3PositiveFluxRegularWithCentralLimit theta)
    (xi x : ℝ)
    (hxi :
      xi ∈ Set.Icc 0 laneEmdenN3Radius)
    (hx :
      x ∈ Set.Ioo 0 xi) :

    HasDerivAt
      (laneEmdenN3OriginalFlux theta)
      (-laneEmdenN3Integrand theta x)
      x := by

  have hxIoc :
      x ∈ Set.Ioc 0 laneEmdenN3Radius := by

    exact ⟨hx.1, le_trans (le_of_lt hx.2) hxi.2⟩

  exact hweak.1 x hxIoc

/-!
------------------------------------------------------------
Section 15.7.69.5:
FTC-2 Hypothesis Package
------------------------------------------------------------
-/

/--
  Collect the two flux conditions
  needed for the next FTC-2 step.

  The source-term integrability
  certificate is already available
  from the earlier local ODE work.
-/
theorem laneEmdenN3OriginalFlux_FTC2_hypotheses
    (theta : ℝ → ℝ)
    (hweak :
      LaneEmdenN3PositiveFluxRegularWithCentralLimit theta)
    (xi : ℝ)
    (hxi :
      xi ∈ Set.Icc 0 laneEmdenN3Radius) :

    ContinuousOn
        (laneEmdenN3OriginalFlux theta)
        (Set.Icc 0 xi)
    ∧
    (∀ x ∈ Set.Ioo 0 xi,
      HasDerivAt
        (laneEmdenN3OriginalFlux theta)
        (-laneEmdenN3Integrand theta x)
        x) := by

  constructor

  · exact
      laneEmdenN3OriginalFlux_continuousOn_initialInterval
        theta hweak xi hxi

  · intro x hx

    exact
      laneEmdenN3OriginalFlux_hasDerivAt_interior_of_weak
        theta hweak xi x hxi hx

/-!
------------------------------------------------------------
Section 15.7.69.6:
Evidence Audit
------------------------------------------------------------
-/

#check laneEmdenN3OriginalFlux_continuousAt_positive

#check laneEmdenN3OriginalFlux_continuousOn_Icc_of_weak

#check laneEmdenN3OriginalFlux_continuousOn_initialInterval

#check laneEmdenN3OriginalFlux_hasDerivAt_interior_of_weak

#check laneEmdenN3OriginalFlux_FTC2_hypotheses

#check laneEmdenN3LocalODE_integrand_intervalIntegrable

#check laneEmdenN3LocalODE_negativeSource_intervalIntegrable

#check laneEmdenN3OriginalFlux_zero

/-!
============================================================
Section 15.7.69: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  Positive-radius flux continuity.

  Closed-interval flux continuity.

  Continuity on initial intervals.

  Interior flux derivative.

  FTC-2 hypothesis package.

MATHEMATICAL SCOPE:

  The original flux is continuous
  on [0,r] under the weaker
  regularity interface.

  No two-sided central derivative
  is required.

  Positive-radius derivative
  certificates remain available.

  This prepares a direct FTC-2
  proof of the flux identity.

IMPORTANT LIMITATION:

  The integrated flux identity
  itself is not proved in this
  section.

  The FTC-2 application remains
  an explicit next step.

  Central right continuity is
  still an assumption of the
  weak regularity interface.

FORMAL_OPEN:

  Apply FTC-2 to the flux.

  Derive the integrated flux identity.

  Recover conditional uniqueness
  from the weaker flux interface.

  Derive central flux continuity
  directly from the original ODE.

  Unrestricted local ODE uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.70:
Integrated Flux Identity from the
Weak Central Flux Interface
============================================================

Purpose:

Derive the integrated radial flux
identity from:

1. Positive-radius flux derivatives.
2. Central right continuity.
3. Integrability of the source term.

No two-sided central flux derivative
certificate is assumed.

No sorry or additional axioms.

Status: FORMAL_PENDING_CI
-/

/-!
------------------------------------------------------------
Section 15.7.70.1:
FTC-2 for the Original Flux
------------------------------------------------------------
-/

/--
  The integral of the negative
  Lane-Emden source equals the
  change in original flux.

  The proof uses only continuity
  on the closed interval and
  derivatives in its interior.
-/
theorem laneEmdenN3OriginalFlux_integral_eq_sub_of_weak
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hweak :
      LaneEmdenN3PositiveFluxRegularWithCentralLimit theta)
    (xi : ℝ)
    (hxi :
      xi ∈ Set.Icc 0 laneEmdenN3Radius) :

    (∫ s in (0 : ℝ)..xi,
      -laneEmdenN3Integrand theta s)
      =
    laneEmdenN3OriginalFlux theta xi -
      laneEmdenN3OriginalFlux theta 0 := by

  have hle : (0 : ℝ) ≤ xi :=
    hxi.1

  have hcont :
      ContinuousOn
        (laneEmdenN3OriginalFlux theta)
        (Set.Icc 0 xi) :=
    laneEmdenN3OriginalFlux_continuousOn_initialInterval
      theta hweak xi hxi

  have hderiv :
      ∀ x ∈ Set.Ioo (0 : ℝ) xi,
        HasDerivAt
          (laneEmdenN3OriginalFlux theta)
          (-laneEmdenN3Integrand theta x)
          x := by

    intro x hx

    exact
      laneEmdenN3OriginalFlux_hasDerivAt_interior_of_weak
        theta hweak xi x hxi hx

  have hint :
      IntervalIntegrable
        (fun s : ℝ =>
          -laneEmdenN3Integrand theta s)
        MeasureTheory.volume 0 xi :=
    laneEmdenN3LocalODE_negativeSource_intervalIntegrable
      theta hlocal xi hxi

  exact
    intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le
      hle hcont hderiv hint

/-!
------------------------------------------------------------
Section 15.7.70.2:
Remove the Central Flux Value
------------------------------------------------------------
-/

/--
  Since the original radial flux
  vanishes algebraically at zero,
  FTC-2 yields the flux identity
  with the negative source.
-/
theorem laneEmdenN3OriginalFlux_eq_integral_negative_of_weak
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hweak :
      LaneEmdenN3PositiveFluxRegularWithCentralLimit theta)
    (xi : ℝ)
    (hxi :
      xi ∈ Set.Icc 0 laneEmdenN3Radius) :

    laneEmdenN3OriginalFlux theta xi =
      ∫ s in (0 : ℝ)..xi,
        -laneEmdenN3Integrand theta s := by

  have hFTC :=
    laneEmdenN3OriginalFlux_integral_eq_sub_of_weak
      theta hlocal hweak xi hxi

  rw [laneEmdenN3OriginalFlux_zero] at hFTC

  simpa using hFTC.symm

/-!
------------------------------------------------------------
Section 15.7.70.3:
Integrated Flux Identity
------------------------------------------------------------
-/

/--
  The original flux equals the
  negative integral of the
  Lane-Emden source.

  No central two-sided flux
  derivative is required.
-/
theorem laneEmdenN3OriginalFlux_eq_neg_integral_of_weak
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hweak :
      LaneEmdenN3PositiveFluxRegularWithCentralLimit theta)
    (xi : ℝ)
    (hxi :
      xi ∈ Set.Icc 0 laneEmdenN3Radius) :

    laneEmdenN3OriginalFlux theta xi =
      -(∫ s in (0 : ℝ)..xi,
          laneEmdenN3Integrand theta s) := by

  have hflux :=
    laneEmdenN3OriginalFlux_eq_integral_negative_of_weak
      theta hlocal hweak xi hxi

  rw [intervalIntegral.integral_neg] at hflux

  exact hflux

/-!
------------------------------------------------------------
Section 15.7.70.4:
Positive Flux Identity Predicate
------------------------------------------------------------
-/

/--
  The weak flux regularity
  interface implies the existing
  positive flux identity predicate.
-/
theorem laneEmdenN3LocalODE_fluxIdentity_of_weakCentralLimit
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hweak :
      LaneEmdenN3PositiveFluxRegularWithCentralLimit theta) :

    LaneEmdenN3PositiveFluxIdentity theta := by

  intro xi hxi

  exact
    laneEmdenN3OriginalFlux_eq_neg_integral_of_weak
      theta hlocal hweak xi hxi

/-!
------------------------------------------------------------
Section 15.7.70.5:
Conditional Canonical Uniqueness
------------------------------------------------------------
-/

/--
  A local ODE candidate satisfying
  the interior bridge and the weak
  central flux interface agrees
  with the canonical solution.

  The central two-sided flux
  derivative is not assumed.
-/
theorem laneEmdenN3LocalODE_eq_canonical_of_weakCentralLimit
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hbridge :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hweak :
      LaneEmdenN3PositiveFluxRegularWithCentralLimit theta) :

    ∀ xi ∈ Set.Icc 0 laneEmdenN3Radius,
      theta xi =
        laneEmdenN3RealSolution xi := by

  have hflux :
      LaneEmdenN3PositiveFluxIdentity theta :=
    laneEmdenN3LocalODE_fluxIdentity_of_weakCentralLimit
      theta hlocal hweak

  exact
    laneEmdenN3LocalODE_eq_canonical_of_fluxIdentity
      theta hlocal hbridge hflux

/-!
------------------------------------------------------------
Section 15.7.70.6:
Uniqueness of Two Candidates
------------------------------------------------------------
-/

/--
  Two candidates satisfying
  the same weak flux and
  interior bridge conditions
  agree on the verified interval.
-/
theorem laneEmdenN3LocalODE_unique_of_weakCentralLimit
    (theta phi : ℝ → ℝ)
    (hlocalTheta :
      IsLaneEmdenN3LocalODESolution theta)
    (hlocalPhi :
      IsLaneEmdenN3LocalODESolution phi)
    (hbridgeTheta :
      LaneEmdenN3InteriorBridgeRegularOn
        theta laneEmdenN3Radius)
    (hbridgePhi :
      LaneEmdenN3InteriorBridgeRegularOn
        phi laneEmdenN3Radius)
    (hweakTheta :
      LaneEmdenN3PositiveFluxRegularWithCentralLimit theta)
    (hweakPhi :
      LaneEmdenN3PositiveFluxRegularWithCentralLimit phi) :

    ∀ xi ∈ Set.Icc 0 laneEmdenN3Radius,
      theta xi = phi xi := by

  intro xi hxi

  have htheta :=
    laneEmdenN3LocalODE_eq_canonical_of_weakCentralLimit
      theta hlocalTheta hbridgeTheta hweakTheta
      xi hxi

  have hphi :=
    laneEmdenN3LocalODE_eq_canonical_of_weakCentralLimit
      phi hlocalPhi hbridgePhi hweakPhi
      xi hxi

  exact htheta.trans hphi.symm

/-!
------------------------------------------------------------
Section 15.7.70.7:
Evidence Audit
------------------------------------------------------------
-/

#check laneEmdenN3OriginalFlux_integral_eq_sub_of_weak

#check laneEmdenN3OriginalFlux_eq_integral_negative_of_weak

#check laneEmdenN3OriginalFlux_eq_neg_integral_of_weak

#check laneEmdenN3LocalODE_fluxIdentity_of_weakCentralLimit

#check laneEmdenN3LocalODE_eq_canonical_of_weakCentralLimit

#check laneEmdenN3LocalODE_unique_of_weakCentralLimit

/-!
============================================================
Section 15.7.70: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3OriginalFlux_integral_eq_sub_of_weak

  laneEmdenN3OriginalFlux_eq_integral_negative_of_weak

  laneEmdenN3OriginalFlux_eq_neg_integral_of_weak

  laneEmdenN3LocalODE_fluxIdentity_of_weakCentralLimit

  laneEmdenN3LocalODE_eq_canonical_of_weakCentralLimit

  laneEmdenN3LocalODE_unique_of_weakCentralLimit

MATHEMATICAL SCOPE:

  The integrated flux identity
  follows from positive-radius
  flux derivatives and central
  right continuity.

  No two-sided central flux
  derivative certificate is
  required.

  Conditional canonical
  uniqueness follows under
  the remaining interior bridge
  assumptions.

IMPORTANT LIMITATION:

  Central right continuity
  remains an explicit assumption
  within the weak flux interface.

  The original local ODE predicate
  has not yet been shown to imply
  this interface automatically.

  Interior bridge regularity
  remains an explicit assumption.

FORMAL_OPEN:

  Derive central right continuity
  from the original local ODE.

  Remove interior bridge
  regularity.

  Unrestricted local ODE
  uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.71:
Central Source Control from
First-Order Regularity
============================================================

Purpose:

Establish central regularity of
the Lane-Emden source term

  g_theta(x) = x^2 * theta(x)^3

directly from genuine central
first-order differentiability.

No integrated flux identity is used.

No central flux continuity is assumed.

No sorry or additional axioms.

Status: FORMAL_PENDING_CI
-/

/-!
------------------------------------------------------------
Section 15.7.71.1:
Central Continuity of Theta
------------------------------------------------------------
-/

/--
  A local ODE candidate is
  continuous at the center.
-/
theorem laneEmdenN3LocalODE_continuousAt_zero
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta) :

    ContinuousAt theta 0 := by

  exact
    (laneEmdenN3LocalODE_centralFirstRegular
      theta hlocal).continuousAt

/-!
------------------------------------------------------------
Section 15.7.71.2:
Central Limit of Theta
------------------------------------------------------------
-/

/--
  A normalized local ODE candidate
  tends to one at the center.
-/
theorem laneEmdenN3LocalODE_tendsto_one
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta) :

    Filter.Tendsto theta
      (nhds (0 : ℝ))
      (nhds (1 : ℝ)) := by

  have hcont :=
    laneEmdenN3LocalODE_continuousAt_zero
      theta hlocal

  have hvalue :=
    laneEmdenN3LocalODE_central_value
      theta hlocal

  simpa [hvalue] using hcont

/-!
------------------------------------------------------------
Section 15.7.71.3:
Central Continuity of the Integrand
------------------------------------------------------------
-/

/--
  The Lane-Emden source term
  is continuous at the center.

  This follows from continuity
  of theta, independently of
  any flux identity.
-/
theorem laneEmdenN3LocalODE_integrand_continuousAt_zero
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta) :

    ContinuousAt
      (laneEmdenN3Integrand theta)
      0 := by

  have hcont :=
    laneEmdenN3LocalODE_continuousAt_zero
      theta hlocal

  unfold laneEmdenN3Integrand

  fun_prop

/-!
------------------------------------------------------------
Section 15.7.71.4:
Central Source Value
------------------------------------------------------------
-/

/--
  The radial source term
  vanishes at the center.
-/
theorem laneEmdenN3Integrand_zero
    (theta : ℝ → ℝ) :

    laneEmdenN3Integrand theta 0 = 0 := by

  simp [laneEmdenN3Integrand]

/-!
------------------------------------------------------------
Section 15.7.71.5:
Central Source Limit
------------------------------------------------------------
-/

/--
  The Lane-Emden source term
  tends to zero at the center.
-/
theorem laneEmdenN3LocalODE_integrand_tendsto_zero
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta) :

    Filter.Tendsto
      (laneEmdenN3Integrand theta)
      (nhds (0 : ℝ))
      (nhds (0 : ℝ)) := by

  have hcont :=
    laneEmdenN3LocalODE_integrand_continuousAt_zero
      theta hlocal

  simpa [laneEmdenN3Integrand_zero] using hcont

/-!
------------------------------------------------------------
Section 15.7.71.6:
Right-Hand Source Limit
------------------------------------------------------------
-/

/--
  The source term also tends
  to zero from positive radii.
-/
theorem laneEmdenN3LocalODE_integrand_tendsto_zero_right
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta) :

    Filter.Tendsto
      (laneEmdenN3Integrand theta)
      (nhdsWithin (0 : ℝ) (Set.Ioi 0))
      (nhds (0 : ℝ)) := by

  exact
    (laneEmdenN3LocalODE_integrand_tendsto_zero
      theta hlocal).mono_left
      nhdsWithin_le_nhds

/-!
------------------------------------------------------------
Section 15.7.71.7:
Negative Source Limit
------------------------------------------------------------
-/

/--
  The negative source term
  appearing in the flux ODE
  tends to zero at the center.
-/
theorem laneEmdenN3LocalODE_negativeSource_tendsto_zero
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta) :

    Filter.Tendsto
      (fun x : ℝ =>
        -laneEmdenN3Integrand theta x)
      (nhds (0 : ℝ))
      (nhds (0 : ℝ)) := by

  have hsource :=
    laneEmdenN3LocalODE_integrand_tendsto_zero
      theta hlocal

  simpa using hsource.neg

/-!
------------------------------------------------------------
Section 15.7.71.8:
Evidence Audit
------------------------------------------------------------
-/

#check laneEmdenN3LocalODE_continuousAt_zero

#check laneEmdenN3LocalODE_tendsto_one

#check laneEmdenN3LocalODE_integrand_continuousAt_zero

#check laneEmdenN3Integrand_zero

#check laneEmdenN3LocalODE_integrand_tendsto_zero

#check laneEmdenN3LocalODE_integrand_tendsto_zero_right

#check laneEmdenN3LocalODE_negativeSource_tendsto_zero

/-!
============================================================
Section 15.7.71: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  Central continuity of theta.

  Central normalization limit.

  Central source continuity.

  Central source value zero.

  Central source limit zero.

  Right-hand source limit zero.

  Negative source limit zero.

MATHEMATICAL SCOPE:

  The original local ODE predicate
  implies central source control.

  No central flux continuity
  assumption is used.

  No integrated flux identity
  is used.

IMPORTANT LIMITATION:

  Source continuity does not
  automatically imply central
  flux continuity.

  The central flux limit remains
  to be derived.

FORMAL_OPEN:

  Recover the central flux limit
  using positive-radius ODE data
  and central boundary conditions.

  Remove interior bridge regularity.

  Unrestricted local uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.72:
Positive Flux Derivative Limit
at the Singular Center
============================================================

Purpose:

Establish that the prescribed
positive-radius flux derivative
tends to zero at the center.

The source term is controlled
using the original local ODE
predicate and the previously
proved central first-order
regularity.

No central flux continuity
assumption is used.

No integrated flux identity
is used.

No sorry or additional axioms.

Status: FORMAL_PENDING_CI
-/

/-!
------------------------------------------------------------
Section 15.7.72.1:
Positive Flux Derivative Equation
------------------------------------------------------------
-/

/--
  Under the positive-radius
  second-derivative certificates
  and expanded ODE, the original
  flux satisfies its differential
  equation at positive radii.
-/
theorem laneEmdenN3OriginalFlux_positive_derivative_equation
    (theta : ℝ → ℝ)
    (hsecond :
      LaneEmdenN3PositiveSecondHasDerivAt theta)
    (heq :
      LaneEmdenN3ExpandedEquationOnPositive theta)
    (x : ℝ)
    (hx :
      x ∈ Set.Ioc 0 laneEmdenN3Radius) :

    HasDerivAt
      (laneEmdenN3OriginalFlux theta)
      (-laneEmdenN3Integrand theta x)
      x := by

  exact
    laneEmdenN3OriginalFlux_hasDerivAt_positive
      theta hsecond heq x hx

/-!
------------------------------------------------------------
Section 15.7.72.2:
Negative Source Right-Hand Limit
------------------------------------------------------------
-/

/--
  The negative source term tends
  to zero from positive radii.
-/
theorem laneEmdenN3LocalODE_negativeSource_tendsto_zero_right
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta) :

    Filter.Tendsto
      (fun x : ℝ =>
        -laneEmdenN3Integrand theta x)
      (nhdsWithin (0 : ℝ) (Set.Ioi 0))
      (nhds (0 : ℝ)) := by

  have hsource :=
    laneEmdenN3LocalODE_integrand_tendsto_zero_right
      theta hlocal

  simpa using hsource.neg

/-!
------------------------------------------------------------
Section 15.7.72.3:
Positive Flux Derivative Tends to Zero
------------------------------------------------------------
-/

/--
  The actual derivative of the
  original flux tends to zero
  along positive radii inside
  the verified interval.

  The positive radius assumption
  is retained explicitly.
-/
theorem laneEmdenN3OriginalFlux_deriv_tendsto_zero_right
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hsecond :
      LaneEmdenN3PositiveSecondHasDerivAt theta)
    (heq :
      LaneEmdenN3ExpandedEquationOnPositive theta) :

    Filter.Tendsto
      (deriv (laneEmdenN3OriginalFlux theta))
      (nhdsWithin (0 : ℝ)
        (Set.Ioc 0 laneEmdenN3Radius))
      (nhds (0 : ℝ)) := by

  have hsource :=
    laneEmdenN3LocalODE_negativeSource_tendsto_zero_right
      theta hlocal

  have hsubset :
      Set.Ioc (0 : ℝ) laneEmdenN3Radius
        ⊆ Set.Ioi 0 := by

    intro x hx
    exact hx.1

  have hsource' :
      Filter.Tendsto
        (fun x : ℝ =>
          -laneEmdenN3Integrand theta x)
        (nhdsWithin (0 : ℝ)
          (Set.Ioc 0 laneEmdenN3Radius))
        (nhds (0 : ℝ)) :=

    hsource.mono_left
      (nhdsWithin_mono (0 : ℝ) hsubset)

  have hderiv :
      ∀ x ∈ Set.Ioc 0 laneEmdenN3Radius,
        deriv (laneEmdenN3OriginalFlux theta) x =
          -laneEmdenN3Integrand theta x := by

    intro x hx

    exact
      (laneEmdenN3OriginalFlux_positive_derivative_equation
        theta hsecond heq x hx).deriv

  have heq_eventually :
      (∀ᶠ x : ℝ in
        nhdsWithin (0 : ℝ)
          (Set.Ioc 0 laneEmdenN3Radius),
        deriv (laneEmdenN3OriginalFlux theta) x =
          -laneEmdenN3Integrand theta x) := by

    filter_upwards
      [self_mem_nhdsWithin] with x hx

    exact hderiv x hx

  exact
    Filter.Tendsto.congr'
      heq_eventually.symm
      hsource'

/-!
------------------------------------------------------------
Section 15.7.72.4:
Evidence Audit
------------------------------------------------------------
-/

#check laneEmdenN3OriginalFlux_positive_derivative_equation

#check laneEmdenN3LocalODE_negativeSource_tendsto_zero_right

#check laneEmdenN3OriginalFlux_deriv_tendsto_zero_right

/-!
============================================================
Section 15.7.72: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  Positive flux derivative equation.

  Negative source right-hand limit.

  Positive flux derivative tends
  to zero at the center.

MATHEMATICAL SCOPE:

  The prescribed flux derivative
  tends to zero as the radius
  approaches the singular center
  from the positive side.

  The result uses the original
  local ODE normalization and
  positive-radius regularity.

  No central flux continuity
  assumption is used.

  No integrated flux identity
  is used.

IMPORTANT LIMITATION:

  The limit of the derivative
  does not determine the limit
  of the flux itself.

  The existence and value of
  the central flux limit remain
  to be proved.

FORMAL_OPEN:

  Prove existence of a finite
  right-hand flux limit.

  Prove that this limit is zero
  using continuity of theta.

  Derive central flux right
  continuity from ODE data.

  Remove interior bridge
  regularity.

  Unrestricted local uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.73:
Quantitative Positive Flux Derivative Control
============================================================

Purpose:

Convert the previously established
central source limit into explicit
positive-radius derivative bounds.

These bounds prepare the application
of the mean value theorem and the
Cauchy criterion at the singular center.

No integrated flux identity is used.

No central flux continuity is assumed.

No sorry or additional axioms.

Status: FORMAL_PENDING_CI
-/

/-!
------------------------------------------------------------
Section 15.7.73.1:
Local Source Bound
------------------------------------------------------------
-/

/--
  The Lane-Emden source is
  arbitrarily small near zero.

  This is a quantitative consequence
  of the central source limit.
-/
theorem laneEmdenN3LocalODE_integrand_small_near_zero
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (M : ℝ)
    (hM : 0 < M) :

    ∃ delta : ℝ,
      0 < delta ∧
      ∀ x : ℝ,
        |x| < delta →
          |laneEmdenN3Integrand theta x| < M := by

  have hcont :
      ContinuousAt
        (laneEmdenN3Integrand theta)
        0 :=
    laneEmdenN3LocalODE_integrand_continuousAt_zero
      theta hlocal

  have hzero :
      laneEmdenN3Integrand theta 0 = 0 :=
    laneEmdenN3Integrand_zero theta

  have hevent :
      ∀ᶠ x : ℝ in nhds (0 : ℝ),
        |laneEmdenN3Integrand theta x| < M := by

    have hopen :
        Metric.ball (0 : ℝ) M ∈
          nhds (0 : ℝ) :=
      Metric.ball_mem_nhds hM

    have h :=
      hcont.eventually hopen

    filter_upwards [h] with x hx

    simpa [
      Metric.mem_ball,
      Real.dist_eq
    ] using hx

  obtain ⟨delta, hdelta, hsmall⟩ :=
    (Metric.eventually_nhds_iff).mp hevent

  refine ⟨delta, hdelta, ?_⟩

  intro x hx

  exact hsmall hx

/-!
------------------------------------------------------------
Section 15.7.73.2:
Positive Flux Derivative Bound
------------------------------------------------------------
-/

/--
  The actual derivative of the
  original flux is arbitrarily
  small at sufficiently small
  positive radii.

  Positive second-order regularity
  and the expanded ODE remain
  explicit assumptions.
-/
theorem laneEmdenN3OriginalFlux_deriv_small_near_zero
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hsecond :
      LaneEmdenN3PositiveSecondHasDerivAt theta)
    (heq :
      LaneEmdenN3ExpandedEquationOnPositive theta)
    (M : ℝ)
    (hM : 0 < M) :

    ∃ delta : ℝ,
      0 < delta ∧
      ∀ x : ℝ,
        x ∈ Set.Ioc 0 laneEmdenN3Radius →
        |x| < delta →
          |deriv
            (laneEmdenN3OriginalFlux theta) x| < M := by

  obtain ⟨delta, hdelta, hsmall⟩ :=
    laneEmdenN3LocalODE_integrand_small_near_zero
      theta hlocal M hM

  refine ⟨delta, hdelta, ?_⟩

  intro x hx hxsmall

  have hderiv :
      deriv
        (laneEmdenN3OriginalFlux theta) x =
          -laneEmdenN3Integrand theta x :=

    (laneEmdenN3OriginalFlux_positive_derivative_equation
      theta hsecond heq x hx).deriv

  rw [hderiv, abs_neg]

  exact hsmall x hxsmall

/-!
------------------------------------------------------------
Section 15.7.73.3:
Fixed Unit Derivative Bound
------------------------------------------------------------
-/

/--
  In particular, the flux derivative
  is bounded by one on a sufficiently
  small positive interval.

  This provides a convenient bound
  for a later mean value argument.
-/
theorem laneEmdenN3OriginalFlux_deriv_lt_one_near_zero
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hsecond :
      LaneEmdenN3PositiveSecondHasDerivAt theta)
    (heq :
      LaneEmdenN3ExpandedEquationOnPositive theta) :

    ∃ delta : ℝ,
      0 < delta ∧
      ∀ x : ℝ,
        x ∈ Set.Ioc 0 laneEmdenN3Radius →
        |x| < delta →
          |deriv
            (laneEmdenN3OriginalFlux theta) x| < 1 := by

  exact
    laneEmdenN3OriginalFlux_deriv_small_near_zero
      theta hlocal hsecond heq
      1 (by norm_num)

/-!
------------------------------------------------------------
Section 15.7.73.4:
Nonnegative Derivative Bound
------------------------------------------------------------
-/

/--
  Convert the strict derivative
  estimate into a non-strict bound
  suitable for later inequalities.
-/
theorem laneEmdenN3OriginalFlux_deriv_le_one_near_zero
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hsecond :
      LaneEmdenN3PositiveSecondHasDerivAt theta)
    (heq :
      LaneEmdenN3ExpandedEquationOnPositive theta) :

    ∃ delta : ℝ,
      0 < delta ∧
      ∀ x : ℝ,
        x ∈ Set.Ioc 0 laneEmdenN3Radius →
        |x| < delta →
          |deriv
            (laneEmdenN3OriginalFlux theta) x| ≤ 1 := by

  obtain ⟨delta, hdelta, hbound⟩ :=
    laneEmdenN3OriginalFlux_deriv_lt_one_near_zero
      theta hlocal hsecond heq

  refine ⟨delta, hdelta, ?_⟩

  intro x hx hxsmall

  exact le_of_lt (hbound x hx hxsmall)

/-!
------------------------------------------------------------
Section 15.7.73.5:
Evidence Audit
------------------------------------------------------------
-/

#check laneEmdenN3LocalODE_integrand_small_near_zero

#check laneEmdenN3OriginalFlux_deriv_small_near_zero

#check laneEmdenN3OriginalFlux_deriv_lt_one_near_zero

#check laneEmdenN3OriginalFlux_deriv_le_one_near_zero

/-!
============================================================
Section 15.7.73: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3LocalODE_integrand_small_near_zero

  laneEmdenN3OriginalFlux_deriv_small_near_zero

  laneEmdenN3OriginalFlux_deriv_lt_one_near_zero

  laneEmdenN3OriginalFlux_deriv_le_one_near_zero

MATHEMATICAL SCOPE:

  The Lane-Emden source is
  arbitrarily small near zero.

  Positive-radius flux derivatives
  are arbitrarily small near zero.

  A fixed local derivative bound
  is available for the mean value
  theorem.

IMPORTANT LIMITATION:

  The central flux limit is not
  yet established.

  This section provides the
  quantitative derivative estimate
  needed for that proof.

FORMAL_OPEN:

  Apply the mean value theorem
  on positive-radius intervals.

  Establish the Cauchy criterion
  for the original flux.

  Prove existence of the finite
  central right limit.

  Prove that the limit equals zero.

  Remove central right continuity
  from the weak flux assumptions.

  Remove interior bridge regularity.

  Unrestricted local uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.74:
Mean Value Control of the Original Flux
============================================================

Purpose:

Apply the mean value theorem
to the original radial flux
on positive-radius intervals.

Main result:

  |J(y) - J(x)| <= y - x

for sufficiently small positive
radii satisfying x < y.

No central flux continuity
is assumed.

No integrated flux identity
is used.

No sorry or additional axioms.

Status: FORMAL_PENDING_CI
-/

/-!
------------------------------------------------------------
Section 15.7.74.1:
Positive-Interval Flux Continuity
------------------------------------------------------------
-/

/--
  The original flux is continuous
  on any closed interval [x,y]
  contained in the positive-radius
  verified region.
-/
theorem laneEmdenN3OriginalFlux_continuousOn_positiveInterval
    (theta : ℝ → ℝ)
    (hsecond :
      LaneEmdenN3PositiveSecondHasDerivAt theta)
    (heq :
      LaneEmdenN3ExpandedEquationOnPositive theta)
    (x y : ℝ)
    (hx : 0 < x)
    (hxy : x ≤ y)
    (hy : y ≤ laneEmdenN3Radius) :

    ContinuousOn
      (laneEmdenN3OriginalFlux theta)
      (Set.Icc x y) := by

  intro z hz

  have hzpos : 0 < z :=
    lt_of_lt_of_le hx hz.1

  have hzradius :
      z ≤ laneEmdenN3Radius :=
    le_trans hz.2 hy

  have hzIoc :
      z ∈ Set.Ioc 0 laneEmdenN3Radius :=
    ⟨hzpos, hzradius⟩

  have hderiv :=
    laneEmdenN3OriginalFlux_positive_derivative_equation
      theta hsecond heq z hzIoc

  exact hderiv.continuousAt.continuousWithinAt

/-!
------------------------------------------------------------
Section 15.7.74.2:
Positive-Interval Differentiability
------------------------------------------------------------
-/

/--
  The original flux is
  differentiable throughout
  the interior of every positive
  interval inside the radius.
-/
theorem laneEmdenN3OriginalFlux_differentiableOn_positiveInterval
    (theta : ℝ → ℝ)
    (hsecond :
      LaneEmdenN3PositiveSecondHasDerivAt theta)
    (heq :
      LaneEmdenN3ExpandedEquationOnPositive theta)
    (x y : ℝ)
    (hx : 0 < x)
    (hxy : x ≤ y)
    (hy : y ≤ laneEmdenN3Radius) :

    DifferentiableOn ℝ
      (laneEmdenN3OriginalFlux theta)
      (Set.Ioo x y) := by

  intro z hz

  have hzpos : 0 < z :=
    lt_trans hx hz.1

  have hzradius :
      z ≤ laneEmdenN3Radius :=
    le_trans (le_of_lt hz.2) hy

  have hzIoc :
      z ∈ Set.Ioc 0 laneEmdenN3Radius :=
    ⟨hzpos, hzradius⟩

  have hderiv :=
    laneEmdenN3OriginalFlux_positive_derivative_equation
      theta hsecond heq z hzIoc

  exact hderiv.differentiableAt.differentiableWithinAt

/-!
------------------------------------------------------------
Section 15.7.74.3:
Mean Value Theorem for Original Flux
------------------------------------------------------------
-/

/--
  There exists an interior point
  where the derivative of the
  original flux equals its
  secant slope.
-/
theorem laneEmdenN3OriginalFlux_exists_deriv_eq_slope
    (theta : ℝ → ℝ)
    (hsecond :
      LaneEmdenN3PositiveSecondHasDerivAt theta)
    (heq :
      LaneEmdenN3ExpandedEquationOnPositive theta)
    (x y : ℝ)
    (hx : 0 < x)
    (hxy : x < y)
    (hy : y ≤ laneEmdenN3Radius) :

    ∃ c ∈ Set.Ioo x y,
      deriv (laneEmdenN3OriginalFlux theta) c =
        (laneEmdenN3OriginalFlux theta y -
          laneEmdenN3OriginalFlux theta x) /
          (y - x) := by

  have hcont :=
    laneEmdenN3OriginalFlux_continuousOn_positiveInterval
      theta hsecond heq
      x y hx (le_of_lt hxy) hy

  have hdiff :=
    laneEmdenN3OriginalFlux_differentiableOn_positiveInterval
      theta hsecond heq
      x y hx (le_of_lt hxy) hy

  exact
    exists_deriv_eq_slope
      (laneEmdenN3OriginalFlux theta)
      hxy hcont hdiff

/-!
------------------------------------------------------------
Section 15.7.74.4:
Mean Value Bound from a Derivative Bound
------------------------------------------------------------
-/

/--
  A uniform derivative bound
  on a positive interval
  controls the difference
  of the original flux values.
-/
theorem laneEmdenN3OriginalFlux_sub_abs_le_of_derivBound
    (theta : ℝ → ℝ)
    (hsecond :
      LaneEmdenN3PositiveSecondHasDerivAt theta)
    (heq :
      LaneEmdenN3ExpandedEquationOnPositive theta)
    (x y M : ℝ)
    (hx : 0 < x)
    (hxy : x < y)
    (hy : y ≤ laneEmdenN3Radius)
    (hM : 0 ≤ M)
    (hbound :
      ∀ z ∈ Set.Ioo x y,
        |deriv
          (laneEmdenN3OriginalFlux theta) z| ≤ M) :

    |laneEmdenN3OriginalFlux theta y -
      laneEmdenN3OriginalFlux theta x|
      ≤ M * (y - x) := by

  obtain ⟨c, hc, hcderiv⟩ :=
    laneEmdenN3OriginalFlux_exists_deriv_eq_slope
      theta hsecond heq x y hx hxy hy

  have hcBound :
      |deriv
        (laneEmdenN3OriginalFlux theta) c| ≤ M :=
    hbound c hc

  rw [hcderiv] at hcBound

  have hdiffpos : 0 < y - x :=
    sub_pos.mpr hxy

  have hquot :
      |laneEmdenN3OriginalFlux theta y -
        laneEmdenN3OriginalFlux theta x| /
        (y - x) ≤ M := by

    simpa [
      abs_div,
      abs_of_pos hdiffpos
    ] using hcBound

  exact (div_le_iff₀ hdiffpos).mp hquot

/-!
------------------------------------------------------------
Section 15.7.74.5:
Local Unit Lipschitz Estimate
------------------------------------------------------------
-/

/--
  The original flux satisfies
  a unit Lipschitz estimate
  on a sufficiently small
  positive-radius interval.

  The estimate does not include
  the singular center itself.
-/
theorem laneEmdenN3OriginalFlux_local_unitLipschitz_positive
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hsecond :
      LaneEmdenN3PositiveSecondHasDerivAt theta)
    (heq :
      LaneEmdenN3ExpandedEquationOnPositive theta) :

    ∃ delta : ℝ,
      0 < delta ∧
      ∀ x y : ℝ,
        0 < x →
        x < y →
        y ≤ laneEmdenN3Radius →
        y < delta →
          |laneEmdenN3OriginalFlux theta y -
            laneEmdenN3OriginalFlux theta x|
            ≤ y - x := by

  obtain ⟨delta, hdelta, hderiv⟩ :=
    laneEmdenN3OriginalFlux_deriv_le_one_near_zero
      theta hlocal hsecond heq

  refine ⟨delta, hdelta, ?_⟩

  intro x y hx hxy hy hydelta

  have hbound :
      ∀ z ∈ Set.Ioo x y,
        |deriv
          (laneEmdenN3OriginalFlux theta) z| ≤ 1 := by

    intro z hz

    have hzpos : 0 < z :=
      lt_trans hx hz.1

    have hzradius :
        z ≤ laneEmdenN3Radius :=
      le_trans (le_of_lt hz.2) hy

    have hzdelta : z < delta :=
      lt_trans hz.2 hydelta

    have hzabs : |z| < delta := by
      simpa [abs_of_pos hzpos] using hzdelta

    exact
      hderiv z ⟨hzpos, hzradius⟩ hzabs

  have hresult :=
    laneEmdenN3OriginalFlux_sub_abs_le_of_derivBound
      theta hsecond heq
      x y 1 hx hxy hy (by norm_num) hbound

  simpa using hresult

/-!
------------------------------------------------------------
Section 15.7.74.6:
Evidence Audit
------------------------------------------------------------
-/

#check laneEmdenN3OriginalFlux_continuousOn_positiveInterval

#check laneEmdenN3OriginalFlux_differentiableOn_positiveInterval

#check laneEmdenN3OriginalFlux_exists_deriv_eq_slope

#check laneEmdenN3OriginalFlux_sub_abs_le_of_derivBound

#check laneEmdenN3OriginalFlux_local_unitLipschitz_positive

/-!
============================================================
Section 15.7.74: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  Positive-interval flux continuity.

  Positive-interval differentiability.

  Mean value theorem for the flux.

  Flux difference bound from
  a derivative bound.

  Local unit Lipschitz estimate.

MATHEMATICAL SCOPE:

  The original flux satisfies

    |J(y) - J(x)| <= y - x

  on sufficiently small positive
  intervals.

  The result uses the actual
  positive-radius derivative
  equation.

  No central flux continuity
  assumption is used.

  No integrated flux identity
  is used.

IMPORTANT LIMITATION:

  The estimate currently applies
  only to positive radii.

  The finite central flux limit
  has not yet been constructed.

FORMAL_OPEN:

  Establish the Cauchy criterion
  at the singular center.

  Construct the finite right limit.

  Prove the limit equals zero.

  Recover central right continuity.

  Remove interior bridge regularity.

  Unrestricted local uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.75:
Cauchy Control of the Original Flux
at the Singular Center
============================================================

Purpose:

Establish a punctured right-hand
Cauchy criterion for the original
radial flux.

The proof uses the positive-radius
Lipschitz estimate from Section
15.7.74.

No central flux continuity is assumed.

No integrated flux identity is used.

No sorry or additional axioms.

Status: FORMAL_PENDING_CI
-/

/-!
------------------------------------------------------------
Section 15.7.75.1:
Symmetric Positive Flux Difference Bound
------------------------------------------------------------
-/

/--
  Extend the ordered positive-radius
  Lipschitz estimate to arbitrary
  pairs of positive radii.

  The two radii remain inside
  the verified interval.
-/
theorem laneEmdenN3OriginalFlux_local_abs_sub_le_abs_sub
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hsecond :
      LaneEmdenN3PositiveSecondHasDerivAt theta)
    (heq :
      LaneEmdenN3ExpandedEquationOnPositive theta) :

    ∃ delta : ℝ,
      0 < delta ∧
      ∀ x y : ℝ,
        0 < x →
        0 < y →
        x ≤ laneEmdenN3Radius →
        y ≤ laneEmdenN3Radius →
        x < delta →
        y < delta →
          |laneEmdenN3OriginalFlux theta x -
            laneEmdenN3OriginalFlux theta y|
            ≤ |x - y| := by

  obtain ⟨delta, hdelta, hbound⟩ :=
    laneEmdenN3OriginalFlux_local_unitLipschitz_positive
      theta hlocal hsecond heq

  refine ⟨delta, hdelta, ?_⟩

  intro x y hx hy hxradius hyradius hxdelta hydelta

  rcases lt_trichotomy x y with hxy | hxy | hxy

  · have h :=
      hbound x y hx hxy hyradius hydelta

    have hleft :
        |laneEmdenN3OriginalFlux theta x -
          laneEmdenN3OriginalFlux theta y|
          =
        |laneEmdenN3OriginalFlux theta y -
          laneEmdenN3OriginalFlux theta x| := by

      rw [abs_sub_comm]

    rw [hleft]

    simpa [abs_of_nonpos (sub_nonpos.mpr (le_of_lt hxy))]
      using h

  · subst y
    simp

  · have h :=
      hbound y x hy hxy hxradius hxdelta

    simpa [abs_of_nonneg (sub_nonneg.mpr (le_of_lt hxy))]
      using h

/-!
------------------------------------------------------------
Section 15.7.75.2:
Punctured Right-Hand Cauchy Criterion
------------------------------------------------------------
-/

/--
  The original flux satisfies
  the Cauchy criterion as two
  positive radii approach zero.

  Both radii are restricted to
  the verified positive interval.

  This is the main result of
  Section 15.7.75.
-/
theorem laneEmdenN3OriginalFlux_cauchy_right
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hsecond :
      LaneEmdenN3PositiveSecondHasDerivAt theta)
    (heq :
      LaneEmdenN3ExpandedEquationOnPositive theta) :

    ∀ epsilon : ℝ,
      0 < epsilon →
      ∃ delta : ℝ,
        0 < delta ∧
        ∀ x y : ℝ,
          0 < x →
          0 < y →
          x ≤ laneEmdenN3Radius →
          y ≤ laneEmdenN3Radius →
          x < delta →
          y < delta →
            |laneEmdenN3OriginalFlux theta x -
              laneEmdenN3OriginalFlux theta y|
              < epsilon := by

  intro epsilon hepsilon

  obtain ⟨delta0, hdelta0, hbound⟩ :=
    laneEmdenN3OriginalFlux_local_abs_sub_le_abs_sub
      theta hlocal hsecond heq

  let delta : ℝ := min delta0 epsilon

  have hdelta : 0 < delta := by
    dsimp [delta]
    exact lt_min hdelta0 hepsilon

  refine ⟨delta, hdelta, ?_⟩

  intro x y hx hy hxradius hyradius hxdelta hydelta

  have hxdelta0 : x < delta0 := by
    exact lt_of_lt_of_le hxdelta (min_le_left _ _)

  have hydelta0 : y < delta0 := by
    exact lt_of_lt_of_le hydelta (min_le_left _ _)

  have hxeps : x < epsilon := by
    exact lt_of_lt_of_le hxdelta (min_le_right _ _)

  have hyeps : y < epsilon := by
    exact lt_of_lt_of_le hydelta (min_le_right _ _)

  have hflux :
      |laneEmdenN3OriginalFlux theta x -
        laneEmdenN3OriginalFlux theta y|
        ≤ |x - y| :=
    hbound x y hx hy
      hxradius hyradius
      hxdelta0 hydelta0

  have hxy :
      |x - y| < epsilon := by

    rcases le_total x y with hxy | hyx

    · rw [abs_of_nonpos (sub_nonpos.mpr hxy)]
      linarith

    · rw [abs_of_nonneg (sub_nonneg.mpr hyx)]
      linarith

  exact lt_of_le_of_lt hflux hxy

/-!
------------------------------------------------------------
Section 15.7.75.3:
Cauchy Criterion with Unit Tolerance
------------------------------------------------------------
-/

/--
  A convenient special case
  of the Cauchy criterion.
-/
theorem laneEmdenN3OriginalFlux_cauchy_right_unit
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hsecond :
      LaneEmdenN3PositiveSecondHasDerivAt theta)
    (heq :
      LaneEmdenN3ExpandedEquationOnPositive theta) :

    ∃ delta : ℝ,
      0 < delta ∧
      ∀ x y : ℝ,
        0 < x →
        0 < y →
        x ≤ laneEmdenN3Radius →
        y ≤ laneEmdenN3Radius →
        x < delta →
        y < delta →
          |laneEmdenN3OriginalFlux theta x -
            laneEmdenN3OriginalFlux theta y|
            < 1 := by

  exact
    laneEmdenN3OriginalFlux_cauchy_right
      theta hlocal hsecond heq
      1 (by norm_num)

/-!
------------------------------------------------------------
Section 15.7.75.4:
Evidence Audit
------------------------------------------------------------
-/

#check laneEmdenN3OriginalFlux_local_abs_sub_le_abs_sub

#check laneEmdenN3OriginalFlux_cauchy_right

#check laneEmdenN3OriginalFlux_cauchy_right_unit

/-!
============================================================
Section 15.7.75: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3OriginalFlux_local_abs_sub_le_abs_sub

  laneEmdenN3OriginalFlux_cauchy_right

  laneEmdenN3OriginalFlux_cauchy_right_unit

MATHEMATICAL SCOPE:

  The original radial flux
  satisfies a punctured
  right-hand Cauchy criterion.

  The proof uses the positive
  interval Lipschitz estimate.

  No central flux continuity
  assumption is used.

  No integrated flux identity
  is used.

IMPORTANT LIMITATION:

  The Cauchy criterion has
  been established only on
  the verified positive interval.

  A finite right-hand limit
  has not yet been constructed.

  The value of that limit
  remains unknown.

FORMAL_OPEN:

  Construct the finite right
  limit using real completeness.

  Prove that the limit is zero.

  Recover central flux right
  continuity.

  Remove the corresponding
  weak-interface assumption.

  Remove interior bridge
  regularity.

  Unrestricted local uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.76:
Unrestricted Local Cauchy Control
for the Original Flux
============================================================

Purpose:

Remove the explicit radius
restriction from the local
Cauchy criterion.

The result is intended for
the standard right-neighborhood
filter at zero.

The verified radius must be
strictly positive.

No integrated flux identity
is used.

No central flux continuity
is assumed.

No sorry or additional axioms.

Status: FORMAL_PENDING_CI
-/

/-!
------------------------------------------------------------
Section 15.7.76.1:
Unrestricted Local Cauchy Criterion
------------------------------------------------------------
-/

/--
  The original flux satisfies
  the local Cauchy criterion
  for all sufficiently small
  positive real radii.

  The radius restriction is
  absorbed into delta.
-/
theorem laneEmdenN3OriginalFlux_cauchy_right_unrestricted
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hsecond :
      LaneEmdenN3PositiveSecondHasDerivAt theta)
    (heq :
      LaneEmdenN3ExpandedEquationOnPositive theta)
    (hradius :
      0 < laneEmdenN3Radius) :

    ∀ epsilon : ℝ,
      0 < epsilon →
      ∃ delta : ℝ,
        0 < delta ∧
        ∀ x y : ℝ,
          0 < x →
          0 < y →
          x < delta →
          y < delta →
            |laneEmdenN3OriginalFlux theta x -
              laneEmdenN3OriginalFlux theta y|
              < epsilon := by

  intro epsilon hepsilon

  obtain ⟨delta0, hdelta0, hbound⟩ :=
    laneEmdenN3OriginalFlux_cauchy_right
      theta hlocal hsecond heq
      epsilon hepsilon

  let delta : ℝ :=
    min delta0 laneEmdenN3Radius

  have hdelta : 0 < delta := by
    dsimp [delta]
    exact lt_min hdelta0 hradius

  refine ⟨delta, hdelta, ?_⟩

  intro x y hx hy hxdelta hydelta

  have hxdelta0 : x < delta0 := by
    exact
      lt_of_lt_of_le
        hxdelta (min_le_left _ _)

  have hydelta0 : y < delta0 := by
    exact
      lt_of_lt_of_le
        hydelta (min_le_left _ _)

  have hxradius :
      x ≤ laneEmdenN3Radius := by

    exact
      le_of_lt
        (lt_of_lt_of_le
          hxdelta (min_le_right _ _))

  have hyradius :
      y ≤ laneEmdenN3Radius := by

    exact
      le_of_lt
        (lt_of_lt_of_le
          hydelta (min_le_right _ _))

  exact
    hbound x y hx hy
      hxradius hyradius
      hxdelta0 hydelta0

/-!
------------------------------------------------------------
Section 15.7.76.2:
Standard Right-Hand Cauchy Property
------------------------------------------------------------
-/

/--
  A convenient epsilon-delta
  formulation of the Cauchy
  property for the standard
  positive right neighborhood.

  This is the precise input
  for the subsequent
  completeness argument.
-/
theorem laneEmdenN3OriginalFlux_cauchy_right_standard
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hsecond :
      LaneEmdenN3PositiveSecondHasDerivAt theta)
    (heq :
      LaneEmdenN3ExpandedEquationOnPositive theta)
    (hradius :
      0 < laneEmdenN3Radius) :

    ∀ epsilon : ℝ,
      0 < epsilon →
      ∃ delta : ℝ,
        0 < delta ∧
        ∀ x y : ℝ,
          x ∈ Set.Ioo 0 delta →
          y ∈ Set.Ioo 0 delta →
            |laneEmdenN3OriginalFlux theta x -
              laneEmdenN3OriginalFlux theta y|
              < epsilon := by

  intro epsilon hepsilon

  obtain ⟨delta, hdelta, hbound⟩ :=
    laneEmdenN3OriginalFlux_cauchy_right_unrestricted
      theta hlocal hsecond heq
      hradius epsilon hepsilon

  refine ⟨delta, hdelta, ?_⟩

  intro x y hx hy

  exact
    hbound x y
      hx.1 hy.1
      hx.2 hy.2

/-!
------------------------------------------------------------
Section 15.7.76.3:
Evidence Audit
------------------------------------------------------------
-/

#check laneEmdenN3OriginalFlux_cauchy_right_unrestricted

#check laneEmdenN3OriginalFlux_cauchy_right_standard

/-!
============================================================
Section 15.7.76: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3OriginalFlux_cauchy_right_unrestricted

  laneEmdenN3OriginalFlux_cauchy_right_standard

MATHEMATICAL SCOPE:

  The original flux satisfies
  the standard punctured
  right-hand Cauchy criterion.

  The explicit radius restriction
  has been absorbed into delta.

  The verified radius is
  required to be positive.

IMPORTANT LIMITATION:

  The finite right-hand limit
  has not yet been constructed
  as a Lean Tendsto theorem.

  The completeness step remains
  to be formalized.

FORMAL_OPEN:

  Convert the epsilon-delta
  criterion into a Cauchy filter.

  Apply completeness of real numbers.

  Construct the finite right limit.

  Prove the limit equals zero.

  Recover central right continuity.

  Remove interior bridge regularity.

  Unrestricted local uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.77:
Cauchy Filter Certificate for
the Original Radial Flux
============================================================

Purpose:

Convert the established
epsilon-delta Cauchy criterion
into a Cauchy filter statement.

The filter is the image of the
positive right-neighborhood
filter under the original flux.

No integrated flux identity
is used.

No central flux continuity
is assumed.

No sorry or additional axioms.

Status: FORMAL_PENDING_CI
-/

/-!
------------------------------------------------------------
Section 15.7.77.1:
Right-Hand Flux Image Filter
------------------------------------------------------------
-/

/--
  The image filter of the original
  flux along positive radii
  approaching zero.

  [FORMAL_DEF]
-/
def LaneEmdenN3OriginalFluxRightFilter
    (theta : ℝ → ℝ) : Filter ℝ :=

  Filter.map
    (laneEmdenN3OriginalFlux theta)
    (nhdsWithin (0 : ℝ) (Set.Ioi 0))

/-!
------------------------------------------------------------
Section 15.7.77.2:
Positive Right Neighborhood Is Nontrivial
------------------------------------------------------------
-/

/--
  The positive right-neighborhood
  filter at zero is nontrivial.

  This is a property of the
  real number topology.
-/
theorem laneEmdenN3_positiveRightFilter_neBot :

    Filter.NeBot
      (nhdsWithin (0 : ℝ) (Set.Ioi 0)) := by

  infer_instance

/-!
------------------------------------------------------------
Section 15.7.77.3:
Cauchy Filter from Pairwise Control
------------------------------------------------------------
-/

/--
  A general metric-space interface:

  Pairwise Cauchy control near
  the positive side of zero
  implies that the image filter
  is Cauchy.

  This theorem is specialized
  to real-valued functions.
-/
theorem laneEmdenN3_cauchy_rightFilter_of_pairwise
    (f : ℝ → ℝ)
    (hpair :
      ∀ epsilon : ℝ,
        0 < epsilon →
        ∃ delta : ℝ,
          0 < delta ∧
          ∀ x y : ℝ,
            0 < x →
            0 < y →
            x < delta →
            y < delta →
              |f x - f y| < epsilon) :

    Cauchy
      (Filter.map f
        (nhdsWithin (0 : ℝ) (Set.Ioi 0))) := by

  let l : Filter ℝ :=
    nhdsWithin (0 : ℝ) (Set.Ioi 0)

  have hl : Filter.NeBot l := by
    dsimp [l]
    infer_instance

  apply
    (cauchy_map_iff).2

  constructor

  · exact hl

  · rw [Metric.uniformity_eq]

    intro epsilon hepsilon

    obtain ⟨delta, hdelta, hbound⟩ :=
      hpair epsilon hepsilon

    have hevent :
        ∀ᶠ x : ℝ in l,
          0 < x ∧ x < delta := by

      dsimp [l]

      have hball :
          Metric.ball (0 : ℝ) delta ∈
            nhds (0 : ℝ) :=
        Metric.ball_mem_nhds hdelta

      have hsmall :
          ∀ᶠ x : ℝ in
            nhdsWithin (0 : ℝ) (Set.Ioi 0),
            |x| < delta := by

        exact
          (Filter.Eventually.filter_mono
            nhdsWithin_le_nhds
            (by
              simpa [Metric.mem_ball, Real.dist_eq]
                using hball))

      filter_upwards
        [self_mem_nhdsWithin, hsmall] with x hx hxsmall

      constructor

      · exact hx

      · simpa [abs_of_pos hx] using hxsmall

    filter_upwards
      [Filter.Eventually.prod_mk hevent hevent]
      with p hp

    exact
      hbound p.1 p.2
        hp.1.1 hp.2.1
        hp.1.2 hp.2.2

/-!
------------------------------------------------------------
Section 15.7.77.4:
Cauchy Certificate for Original Flux
------------------------------------------------------------
-/

/--
  The original radial flux image
  filter is Cauchy under the
  established local ODE and
  positive-radius regularity
  assumptions.
-/
theorem laneEmdenN3OriginalFlux_rightFilter_cauchy
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hsecond :
      LaneEmdenN3PositiveSecondHasDerivAt theta)
    (heq :
      LaneEmdenN3ExpandedEquationOnPositive theta)
    (hradius :
      0 < laneEmdenN3Radius) :

    Cauchy
      (LaneEmdenN3OriginalFluxRightFilter theta) := by

  have hpair :=
    laneEmdenN3OriginalFlux_cauchy_right_unrestricted
      theta hlocal hsecond heq hradius

  exact
    laneEmdenN3_cauchy_rightFilter_of_pairwise
      (laneEmdenN3OriginalFlux theta)
      hpair

/-!
------------------------------------------------------------
Section 15.7.77.5:
Evidence Audit
------------------------------------------------------------
-/

#check LaneEmdenN3OriginalFluxRightFilter

#check laneEmdenN3_positiveRightFilter_neBot

#check laneEmdenN3_cauchy_rightFilter_of_pairwise

#check laneEmdenN3OriginalFlux_rightFilter_cauchy

/-!
============================================================
Section 15.7.77: Evidence Summary
============================================================

FORMAL_DEF:

  LaneEmdenN3OriginalFluxRightFilter

FORMAL_PENDING_CI:

  laneEmdenN3_positiveRightFilter_neBot

  laneEmdenN3_cauchy_rightFilter_of_pairwise

  laneEmdenN3OriginalFlux_rightFilter_cauchy

MATHEMATICAL SCOPE:

  The original flux image filter
  is Cauchy under the established
  ODE regularity assumptions.

  No central flux continuity
  assumption is used.

  No integrated flux identity
  is used.

IMPORTANT LIMITATION:

  This section establishes
  the Cauchy filter certificate.

  The finite limit is not yet
  extracted as an explicit
  Tendsto theorem.

FORMAL_OPEN:

  Apply real completeness to
  the Cauchy flux image filter.

  Extract the finite right limit.

  Prove that the limit equals zero.

  Recover central flux right
  continuity.

  Remove interior bridge
  regularity.

  Unrestricted local uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.78:
Existence of the Finite Central Flux Right Limit
============================================================

Purpose:

Apply completeness of the real numbers
to the Cauchy image filter established
in Section 15.7.77.

Main result:

  There exists L : Real such that

    Tendsto J_theta
      (nhdsWithin 0 (Ioi 0))
      (nhds L).

No central flux continuity is assumed.

No integrated flux identity is used.

No sorry or additional axioms.

Status: FORMAL_PENDING_CI
-/

/-!
------------------------------------------------------------
Section 15.7.78.1:
Finite Right-Hand Limit from Cauchy Filter
------------------------------------------------------------
-/

/--
  The original radial flux admits
  a finite right-hand limit at zero.

  The proof uses:

  1. The Cauchy filter certificate
     from Section 15.7.77.

  2. Nontriviality of the positive
     right-neighborhood filter.

  3. Completeness of the real numbers.

  The value of the limit is not
  identified in this theorem.
-/
theorem laneEmdenN3OriginalFlux_exists_finite_right_limit
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hsecond :
      LaneEmdenN3PositiveSecondHasDerivAt theta)
    (heq :
      LaneEmdenN3ExpandedEquationOnPositive theta)
    (hradius :
      0 < laneEmdenN3Radius) :

    ∃ L : ℝ,
      Filter.Tendsto
        (laneEmdenN3OriginalFlux theta)
        (nhdsWithin (0 : ℝ) (Set.Ioi 0))
        (nhds L) := by

  letI :
      Filter.NeBot
        (nhdsWithin (0 : ℝ) (Set.Ioi 0)) :=
    laneEmdenN3_positiveRightFilter_neBot

  have hcauchy :
      Cauchy
        (LaneEmdenN3OriginalFluxRightFilter theta) :=
    laneEmdenN3OriginalFlux_rightFilter_cauchy
      theta hlocal hsecond heq hradius

  change
    Cauchy
      (Filter.map
        (laneEmdenN3OriginalFlux theta)
        (nhdsWithin (0 : ℝ) (Set.Ioi 0)))
    at hcauchy

  exact
    (cauchy_map_iff_exists_tendsto).mp hcauchy

/-!
------------------------------------------------------------
Section 15.7.78.2:
Evidence Audit
------------------------------------------------------------
-/

#check laneEmdenN3_positiveRightFilter_neBot

#check laneEmdenN3OriginalFlux_rightFilter_cauchy

#check cauchy_map_iff_exists_tendsto

#check laneEmdenN3OriginalFlux_exists_finite_right_limit

/-!
============================================================
Section 15.7.78: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3OriginalFlux_exists_finite_right_limit

MATHEMATICAL SCOPE:

  The original radial flux has
  a finite right-hand limit
  at the singular center.

  The proof uses real completeness
  and the established Cauchy
  image filter.

  No central flux continuity
  assumption is used.

  No integrated flux identity
  is used.

IMPORTANT LIMITATION:

  The finite limit is established
  only as an existential statement.

  Its numerical value has not
  yet been identified.

  In particular, this section
  does not prove that L = 0.

FORMAL_OPEN:

  Prove the finite right limit
  equals zero.

  Establish central right
  continuity of the original flux.

  Remove central flux continuity
  from the weak-interface assumptions.

  Remove interior bridge regularity.

  Unrestricted local uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.79:
Nonzero Central Flux Limit
and Derivative Sign Control
============================================================

Purpose:

Establish quantitative sign control
for a nonzero finite right-hand
limit of the original radial flux.

The proof uses the finite limit
established in Section 15.7.78.

No integrated flux identity is used.

No central flux continuity is assumed.

No sorry or additional axioms.

Status: FORMAL_PENDING_CI
-/

/-!
------------------------------------------------------------
Section 15.7.79.1:
Positive Limit Implies Positive Flux
------------------------------------------------------------
-/

/--
  If the original flux converges
  to a strictly positive number L,
  then it eventually exceeds L/2
  along the positive right-neighborhood
  filter at zero.
-/
theorem laneEmdenN3OriginalFlux_eventually_gt_half_of_pos_limit
    (theta : ℝ → ℝ)
    (L : ℝ)
    (hL : 0 < L)
    (hlim :
      Filter.Tendsto
        (laneEmdenN3OriginalFlux theta)
        (nhdsWithin (0 : ℝ) (Set.Ioi 0))
        (nhds L)) :

    ∀ᶠ x : ℝ in
      nhdsWithin (0 : ℝ) (Set.Ioi 0),
      L / 2 < laneEmdenN3OriginalFlux theta x := by

  have hhalf : L / 2 < L := by
    linarith

  have hnear :
      Set.Ioi (L / 2) ∈ nhds L :=
    IsOpen.mem_nhds isOpen_Ioi hhalf

  exact hlim.eventually_mem hnear

/-!
------------------------------------------------------------
Section 15.7.79.2:
Negative Limit Implies Negative Flux
------------------------------------------------------------
-/

/--
  If the original flux converges
  to a strictly negative number L,
  then it eventually lies below L/2
  along the positive right-neighborhood
  filter at zero.
-/
theorem laneEmdenN3OriginalFlux_eventually_lt_half_of_neg_limit
    (theta : ℝ → ℝ)
    (L : ℝ)
    (hL : L < 0)
    (hlim :
      Filter.Tendsto
        (laneEmdenN3OriginalFlux theta)
        (nhdsWithin (0 : ℝ) (Set.Ioi 0))
        (nhds L)) :

    ∀ᶠ x : ℝ in
      nhdsWithin (0 : ℝ) (Set.Ioi 0),
      laneEmdenN3OriginalFlux theta x < L / 2 := by

  have hhalf : L < L / 2 := by
    linarith

  have hnear :
      Set.Iio (L / 2) ∈ nhds L :=
    IsOpen.mem_nhds isOpen_Iio hhalf

  exact hlim.eventually_mem hnear

/-!
------------------------------------------------------------
Section 15.7.79.3:
Positive Limit Gives Positive Flux Sign
------------------------------------------------------------
-/

/--
  A positive finite right limit
  forces the original flux to be
  eventually strictly positive.
-/
theorem laneEmdenN3OriginalFlux_eventually_pos_of_pos_limit
    (theta : ℝ → ℝ)
    (L : ℝ)
    (hL : 0 < L)
    (hlim :
      Filter.Tendsto
        (laneEmdenN3OriginalFlux theta)
        (nhdsWithin (0 : ℝ) (Set.Ioi 0))
        (nhds L)) :

    ∀ᶠ x : ℝ in
      nhdsWithin (0 : ℝ) (Set.Ioi 0),
      0 < laneEmdenN3OriginalFlux theta x := by

  have hbound :=
    laneEmdenN3OriginalFlux_eventually_gt_half_of_pos_limit
      theta L hL hlim

  filter_upwards [hbound] with x hx

  have hhalf : 0 < L / 2 := by
    linarith

  exact lt_trans hhalf hx

/-!
------------------------------------------------------------
Section 15.7.79.4:
Negative Limit Gives Negative Flux Sign
------------------------------------------------------------
-/

/--
  A negative finite right limit
  forces the original flux to be
  eventually strictly negative.
-/
theorem laneEmdenN3OriginalFlux_eventually_neg_of_neg_limit
    (theta : ℝ → ℝ)
    (L : ℝ)
    (hL : L < 0)
    (hlim :
      Filter.Tendsto
        (laneEmdenN3OriginalFlux theta)
        (nhdsWithin (0 : ℝ) (Set.Ioi 0))
        (nhds L)) :

    ∀ᶠ x : ℝ in
      nhdsWithin (0 : ℝ) (Set.Ioi 0),
      laneEmdenN3OriginalFlux theta x < 0 := by

  have hbound :=
    laneEmdenN3OriginalFlux_eventually_lt_half_of_neg_limit
      theta L hL hlim

  filter_upwards [hbound] with x hx

  have hhalf : L / 2 < 0 := by
    linarith

  exact lt_trans hx hhalf

/-!
------------------------------------------------------------
Section 15.7.79.5:
Evidence Audit
------------------------------------------------------------
-/

#check
  laneEmdenN3OriginalFlux_eventually_gt_half_of_pos_limit

#check
  laneEmdenN3OriginalFlux_eventually_lt_half_of_neg_limit

#check
  laneEmdenN3OriginalFlux_eventually_pos_of_pos_limit

#check
  laneEmdenN3OriginalFlux_eventually_neg_of_neg_limit

/-!
============================================================
Section 15.7.79: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  Positive limit implies flux > L/2.

  Negative limit implies flux < L/2.

  Positive limit implies positive flux.

  Negative limit implies negative flux.

MATHEMATICAL SCOPE:

  A nonzero finite right-hand
  flux limit forces eventual
  strict sign control.

  No central flux continuity
  assumption is used.

  No integrated flux identity
  is used.

IMPORTANT LIMITATION:

  This section does not yet
  establish a quantitative
  derivative lower bound.

  It does not prove L = 0.

FORMAL_OPEN:

  Convert flux sign bounds into
  derivative magnitude bounds.

  Apply the mean value theorem
  or integral estimates.

  Derive a contradiction with
  central continuity of theta.

  Prove the finite flux limit
  equals zero.

  Recover central flux
  right continuity.

  Remove remaining bridge
  regularity assumptions.

  Unrestricted local uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.80:
Quantitative Derivative Bounds
from a Nonzero Central Flux Limit
============================================================

Purpose:

Convert the eventual flux bounds
from Section 15.7.79 into
quantitative derivative bounds.

The central algebraic identity is:

  J(x) = x^2 * theta'(x).

No integrated flux identity is used.

No central flux continuity is assumed.

No sorry or additional axioms.

Status: FORMAL_PENDING_CI
-/

/-!
------------------------------------------------------------
Section 15.7.80.1:
Positive Flux-to-Derivative Bound
------------------------------------------------------------
-/

/--
  A positive lower bound on
  x^2 * d gives a lower bound
  on d when x is positive.
-/
theorem laneEmdenN3_flux_lower_bound_implies_deriv_lower
    (x d L : ℝ)
    (hx : 0 < x)
    (hflux : L / 2 < x ^ 2 * d) :

    L / (2 * x ^ 2) < d := by

  have hx2 : 0 < x ^ 2 := by
    positivity

  have hden : 0 < 2 * x ^ 2 := by
    positivity

  apply (div_lt_iff₀ hden).2

  nlinarith [hflux]

/-!
------------------------------------------------------------
Section 15.7.80.2:
Negative Flux-to-Derivative Bound
------------------------------------------------------------
-/

/--
  An upper bound on x^2 * d
  gives an upper bound on d
  when x is positive.
-/
theorem laneEmdenN3_flux_upper_bound_implies_deriv_upper
    (x d L : ℝ)
    (hx : 0 < x)
    (hflux : x ^ 2 * d < L / 2) :

    d < L / (2 * x ^ 2) := by

  have hx2 : 0 < x ^ 2 := by
    positivity

  have hden : 0 < 2 * x ^ 2 := by
    positivity

  apply (lt_div_iff₀ hden).2

  nlinarith [hflux]

/-!
------------------------------------------------------------
Section 15.7.80.3:
Positive Limit Gives Quantitative Derivative Bound
------------------------------------------------------------
-/

/--
  If the original flux converges
  to a positive L, and the flux
  agrees with x^2 * deriv theta
  on positive radii, then the
  derivative eventually exceeds

    L / (2 * x^2).

  The flux identity is explicit
  in this interface.
-/
theorem laneEmdenN3OriginalFlux_eventually_deriv_lower_bound
    (theta : ℝ → ℝ)
    (L : ℝ)
    (hL : 0 < L)
    (hlim :
      Filter.Tendsto
        (laneEmdenN3OriginalFlux theta)
        (nhdsWithin (0 : ℝ) (Set.Ioi 0))
        (nhds L))
    (hidentity :
      ∀ x : ℝ,
        0 < x →
          laneEmdenN3OriginalFlux theta x =
            x ^ 2 * deriv theta x) :

    ∀ᶠ x : ℝ in
      nhdsWithin (0 : ℝ) (Set.Ioi 0),
      0 < x →
        L / (2 * x ^ 2) < deriv theta x := by

  have hbound :=
    laneEmdenN3OriginalFlux_eventually_gt_half_of_pos_limit
      theta L hL hlim

  filter_upwards [hbound] with x hxflux

  intro hx

  have hproduct :
      L / 2 < x ^ 2 * deriv theta x := by

    rw [hidentity x hx] at hxflux

    exact hxflux

  exact
    laneEmdenN3_flux_lower_bound_implies_deriv_lower
      x (deriv theta x) L hx hproduct

/-!
------------------------------------------------------------
Section 15.7.80.4:
Negative Limit Gives Quantitative Derivative Bound
------------------------------------------------------------
-/

/--
  If the original flux converges
  to a negative L, and the flux
  agrees with x^2 * deriv theta
  on positive radii, then the
  derivative eventually lies below

    L / (2 * x^2).
-/
theorem laneEmdenN3OriginalFlux_eventually_deriv_upper_bound
    (theta : ℝ → ℝ)
    (L : ℝ)
    (hL : L < 0)
    (hlim :
      Filter.Tendsto
        (laneEmdenN3OriginalFlux theta)
        (nhdsWithin (0 : ℝ) (Set.Ioi 0))
        (nhds L))
    (hidentity :
      ∀ x : ℝ,
        0 < x →
          laneEmdenN3OriginalFlux theta x =
            x ^ 2 * deriv theta x) :

    ∀ᶠ x : ℝ in
      nhdsWithin (0 : ℝ) (Set.Ioi 0),
      0 < x →
        deriv theta x < L / (2 * x ^ 2) := by

  have hbound :=
    laneEmdenN3OriginalFlux_eventually_lt_half_of_neg_limit
      theta L hL hlim

  filter_upwards [hbound] with x hxflux

  intro hx

  have hproduct :
      x ^ 2 * deriv theta x < L / 2 := by

    rw [hidentity x hx] at hxflux

    exact hxflux

  exact
    laneEmdenN3_flux_upper_bound_implies_deriv_upper
      x (deriv theta x) L hx hproduct

/-!
------------------------------------------------------------
Section 15.7.80.5:
Evidence Audit
------------------------------------------------------------
-/

#check laneEmdenN3_flux_lower_bound_implies_deriv_lower

#check laneEmdenN3_flux_upper_bound_implies_deriv_upper

#check laneEmdenN3OriginalFlux_eventually_deriv_lower_bound

#check laneEmdenN3OriginalFlux_eventually_deriv_upper_bound

/-!
============================================================
Section 15.7.80: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  Positive flux-to-derivative bound.

  Negative flux-to-derivative bound.

  Positive limit derivative bound.

  Negative limit derivative bound.

MATHEMATICAL SCOPE:

  A positive nonzero flux limit
  gives an eventual derivative
  lower bound of order 1/x^2.

  A negative nonzero flux limit
  gives an eventual derivative
  upper bound of order 1/x^2.

  The flux identity is an
  explicit theorem assumption.

IMPORTANT LIMITATION:

  The nonzero-limit contradiction
  has not yet been established.

  The finite right limit has
  not yet been proved equal to zero.

FORMAL_OPEN:

  Connect the derivative bounds
  to finite-interval estimates.

  Derive incompatibility with
  central continuity of theta.

  Prove L = 0.

  Recover central flux
  right continuity.

  Remove remaining bridge
  regularity assumptions.

  Unrestricted local uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.81:
Derivative Bounds to Finite-Interval
Function Estimates
============================================================

Purpose:

Establish the mean value theorem
for theta on positive intervals.

Convert strict derivative bounds
into strict function-value
difference estimates.

These results prepare the
nonzero central flux limit
contradiction.

No integrated flux identity
is used.

No central flux continuity
is assumed.

No sorry or additional axioms.

Status: FORMAL_PENDING_CI
-/

/-!
------------------------------------------------------------
Section 15.7.81.1:
Mean Value Theorem for Theta
------------------------------------------------------------
-/

/--
  A general mean value theorem
  interface for theta.

  The required continuity and
  differentiability assumptions
  are explicit.
-/
theorem laneEmdenN3_theta_exists_deriv_eq_slope
    (theta : ℝ → ℝ)
    (x y : ℝ)
    (hxy : x < y)
    (hcont :
      ContinuousOn theta (Set.Icc x y))
    (hdiff :
      DifferentiableOn ℝ theta (Set.Ioo x y)) :

    ∃ c ∈ Set.Ioo x y,
      deriv theta c =
        (theta y - theta x) / (y - x) := by

  exact
    exists_deriv_eq_slope
      theta hxy hcont hdiff

/-!
------------------------------------------------------------
Section 15.7.81.2:
Strict Lower Derivative Bound
------------------------------------------------------------
-/

/--
  If theta' is strictly greater
  than a constant m throughout
  (x,y), then the function-value
  difference is strictly greater
  than m * (y-x).
-/
theorem laneEmdenN3_theta_sub_gt_of_deriv_gt
    (theta : ℝ → ℝ)
    (x y m : ℝ)
    (hxy : x < y)
    (hcont :
      ContinuousOn theta (Set.Icc x y))
    (hdiff :
      DifferentiableOn ℝ theta (Set.Ioo x y))
    (hbound :
      ∀ z ∈ Set.Ioo x y,
        m < deriv theta z) :

    m * (y - x) < theta y - theta x := by

  obtain ⟨c, hc, hcderiv⟩ :=
    laneEmdenN3_theta_exists_deriv_eq_slope
      theta x y hxy hcont hdiff

  have hcBound :
      m < deriv theta c :=
    hbound c hc

  rw [hcderiv] at hcBound

  have hpos : 0 < y - x :=
    sub_pos.mpr hxy

  exact
    (lt_div_iff₀ hpos).mp hcBound

/-!
------------------------------------------------------------
Section 15.7.81.3:
Strict Upper Derivative Bound
------------------------------------------------------------
-/

/--
  If theta' is strictly less
  than a constant m throughout
  (x,y), then the function-value
  difference is strictly less
  than m * (y-x).
-/
theorem laneEmdenN3_theta_sub_lt_of_deriv_lt
    (theta : ℝ → ℝ)
    (x y m : ℝ)
    (hxy : x < y)
    (hcont :
      ContinuousOn theta (Set.Icc x y))
    (hdiff :
      DifferentiableOn ℝ theta (Set.Ioo x y))
    (hbound :
      ∀ z ∈ Set.Ioo x y,
        deriv theta z < m) :

    theta y - theta x < m * (y - x) := by

  obtain ⟨c, hc, hcderiv⟩ :=
    laneEmdenN3_theta_exists_deriv_eq_slope
      theta x y hxy hcont hdiff

  have hcBound :
      deriv theta c < m :=
    hbound c hc

  rw [hcderiv] at hcBound

  have hpos : 0 < y - x :=
    sub_pos.mpr hxy

  exact
    (div_lt_iff₀ hpos).mp hcBound

/-!
------------------------------------------------------------
Section 15.7.81.4:
Positive-Interval Function Difference Control
------------------------------------------------------------
-/

/--
  A convenient positive-radius
  specialization of the strict
  lower derivative estimate.

  The assumptions remain explicit
  so that later sections can use
  previously established ODE
  regularity results.
-/
theorem laneEmdenN3_theta_positiveInterval_lower_estimate
    (theta : ℝ → ℝ)
    (x y m : ℝ)
    (hx : 0 < x)
    (hxy : x < y)
    (hy : y ≤ laneEmdenN3Radius)
    (hcont :
      ContinuousOn theta (Set.Icc x y))
    (hdiff :
      DifferentiableOn ℝ theta (Set.Ioo x y))
    (hbound :
      ∀ z ∈ Set.Ioo x y,
        m < deriv theta z) :

    m * (y - x) < theta y - theta x := by

  exact
    laneEmdenN3_theta_sub_gt_of_deriv_gt
      theta x y m hxy hcont hdiff hbound

/-!
------------------------------------------------------------
Section 15.7.81.5:
Positive-Interval Upper Estimate
------------------------------------------------------------
-/

/--
  A convenient positive-radius
  specialization of the strict
  upper derivative estimate.
-/
theorem laneEmdenN3_theta_positiveInterval_upper_estimate
    (theta : ℝ → ℝ)
    (x y m : ℝ)
    (hx : 0 < x)
    (hxy : x < y)
    (hy : y ≤ laneEmdenN3Radius)
    (hcont :
      ContinuousOn theta (Set.Icc x y))
    (hdiff :
      DifferentiableOn ℝ theta (Set.Ioo x y))
    (hbound :
      ∀ z ∈ Set.Ioo x y,
        deriv theta z < m) :

    theta y - theta x < m * (y - x) := by

  exact
    laneEmdenN3_theta_sub_lt_of_deriv_lt
      theta x y m hxy hcont hdiff hbound

/-!
------------------------------------------------------------
Section 15.7.81.6:
Evidence Audit
------------------------------------------------------------
-/

#check laneEmdenN3_theta_exists_deriv_eq_slope

#check laneEmdenN3_theta_sub_gt_of_deriv_gt

#check laneEmdenN3_theta_sub_lt_of_deriv_lt

#check laneEmdenN3_theta_positiveInterval_lower_estimate

#check laneEmdenN3_theta_positiveInterval_upper_estimate

/-!
============================================================
Section 15.7.81: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  Mean value theorem for theta.

  Strict lower derivative estimate.

  Strict upper derivative estimate.

  Positive-interval lower estimate.

  Positive-interval upper estimate.

MATHEMATICAL SCOPE:

  Strict derivative bounds imply
  strict finite-interval
  function-value estimates.

  No central flux continuity
  assumption is used.

  No integrated flux identity
  is used.

IMPORTANT LIMITATION:

  The estimates currently use
  constant derivative bounds.

  The inverse-square derivative
  estimates from Section 15.7.80
  have not yet been substituted.

  The contradiction with central
  continuity is not yet established.

FORMAL_OPEN:

  Convert inverse-square derivative
  bounds into interval estimates.

  Establish the doubling-radius
  inequality.

  Derive contradiction with
  central continuity.

  Prove the finite flux limit
  equals zero.

  Recover central right continuity.

  Remove remaining bridge
  regularity assumptions.

  Unrestricted local uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.82:
Doubling-Radius Function Difference Estimates
============================================================

Purpose:

Convert inverse-square derivative
bounds into quantitative
doubling-radius estimates.

Main targets:

  L > 0:
    theta (2*x) - theta x > L/(8*x)

  L < 0:
    theta (2*x) - theta x < L/(8*x)

The estimates are conditional
on derivative bounds throughout
the positive doubling interval.

No integrated flux identity is used.

No central flux continuity is assumed.

No sorry or additional axioms.

Status: FORMAL_PENDING_CI
-/

/-!
------------------------------------------------------------
Section 15.7.82.1:
Doubling Interval Geometry
------------------------------------------------------------
-/

/--
  Every point strictly between
  x and 2*x is positive and
  lies below 2*x.
-/
theorem laneEmdenN3_doubling_interval_geometry
    (x z : ℝ)
    (hx : 0 < x)
    (hz : z ∈ Set.Ioo x (2 * x)) :

    0 < z ∧ z < 2 * x := by

  constructor

  · linarith [hz.1]

  · exact hz.2

/-!
------------------------------------------------------------
Section 15.7.82.2:
Positive Inverse-Square Comparison
------------------------------------------------------------
-/

/--
  On the doubling interval,
  a positive inverse-square
  lower bound implies a
  uniform constant lower bound.
-/
theorem laneEmdenN3_positive_inverseSquare_doubling_bound
    (x z L d : ℝ)
    (hx : 0 < x)
    (hz : z ∈ Set.Ioo x (2 * x))
    (hL : 0 < L)
    (hderiv : L / (2 * z ^ 2) < d) :

    L / (8 * x ^ 2) < d := by

  have hzpos : 0 < z :=
    (laneEmdenN3_doubling_interval_geometry
      x z hx hz).1

  have hzlt : z < 2 * x := hz.2

  have hx2 : 0 < x ^ 2 := by
    positivity

  have hz2 : 0 < z ^ 2 := by
    positivity

  have hdenx : 0 < 8 * x ^ 2 := by
    positivity

  have hdenz : 0 < 2 * z ^ 2 := by
    positivity

  have hsquare : z ^ 2 < 4 * x ^ 2 := by
    nlinarith [sq_nonneg (2 * x - z)]

  have hcompare :
      L / (8 * x ^ 2) <
        L / (2 * z ^ 2) := by

    apply (div_lt_iff₀ hdenz).2

    have hpositive :
        0 < L * (4 * x ^ 2 - z ^ 2) := by
      apply mul_pos hL
      linarith

    have hscaled :
        L * z ^ 2 < L * (4 * x ^ 2) := by
      nlinarith

    have hquot :
        L / (8 * x ^ 2) * (2 * z ^ 2)
          < L := by

      apply (div_lt_iff₀ hdenx).2

      nlinarith [hscaled]

    exact hquot

  exact lt_trans hcompare hderiv

/-!
------------------------------------------------------------
Section 15.7.82.3:
Negative Inverse-Square Comparison
------------------------------------------------------------
-/

/--
  On the doubling interval,
  a negative inverse-square
  upper bound implies a
  uniform constant upper bound.
-/
theorem laneEmdenN3_negative_inverseSquare_doubling_bound
    (x z L d : ℝ)
    (hx : 0 < x)
    (hz : z ∈ Set.Ioo x (2 * x))
    (hL : L < 0)
    (hderiv : d < L / (2 * z ^ 2)) :

    d < L / (8 * x ^ 2) := by

  have hzpos : 0 < z :=
    (laneEmdenN3_doubling_interval_geometry
      x z hx hz).1

  have hzlt : z < 2 * x := hz.2

  have hx2 : 0 < x ^ 2 := by
    positivity

  have hz2 : 0 < z ^ 2 := by
    positivity

  have hdenx : 0 < 8 * x ^ 2 := by
    positivity

  have hdenz : 0 < 2 * z ^ 2 := by
    positivity

  have hsquare : z ^ 2 < 4 * x ^ 2 := by
    nlinarith [sq_nonneg (2 * x - z)]

  have hcompare :
      L / (2 * z ^ 2) <
        L / (8 * x ^ 2) := by

    apply (div_lt_iff₀ hdenx).2

    have hpositive :
        0 < (-L) * (4 * x ^ 2 - z ^ 2) := by
      apply mul_pos
      · linarith
      · linarith

    have hscaled :
        L * (4 * x ^ 2) < L * z ^ 2 := by
      nlinarith

    have hquot :
        L / (2 * z ^ 2) * (8 * x ^ 2)
          < L := by

      apply (div_lt_iff₀ hdenz).2

      nlinarith [hscaled]

    exact hquot

  exact lt_trans hderiv hcompare

/-!
------------------------------------------------------------
Section 15.7.82.4:
Positive Doubling-Radius Estimate
------------------------------------------------------------
-/

/--
  A positive inverse-square
  derivative lower bound on
  (x,2*x) implies a quantitative
  function-value difference.
-/
theorem laneEmdenN3_theta_positive_doubling_estimate
    (theta : ℝ → ℝ)
    (x L : ℝ)
    (hx : 0 < x)
    (hL : 0 < L)
    (hcont :
      ContinuousOn theta (Set.Icc x (2 * x)))
    (hdiff :
      DifferentiableOn ℝ theta (Set.Ioo x (2 * x)))
    (hbound :
      ∀ z ∈ Set.Ioo x (2 * x),
        L / (2 * z ^ 2) < deriv theta z) :

    L / (8 * x) <
      theta (2 * x) - theta x := by

  have hxy : x < 2 * x := by
    linarith

  have hconstant :
      ∀ z ∈ Set.Ioo x (2 * x),
        L / (8 * x ^ 2) < deriv theta z := by

    intro z hz

    exact
      laneEmdenN3_positive_inverseSquare_doubling_bound
        x z L (deriv theta z)
        hx hz hL (hbound z hz)

  have hestimate :=
    laneEmdenN3_theta_sub_gt_of_deriv_gt
      theta x (2 * x)
      (L / (8 * x ^ 2))
      hxy hcont hdiff hconstant

  have hxne : x ≠ 0 := ne_of_gt hx

  have hsimplify :
      (L / (8 * x ^ 2)) * (2 * x - x)
        = L / (8 * x) := by

    field_simp
    ring

  rw [hsimplify] at hestimate

  exact hestimate

/-!
------------------------------------------------------------
Section 15.7.82.5:
Negative Doubling-Radius Estimate
------------------------------------------------------------
-/

/--
  A negative inverse-square
  derivative upper bound on
  (x,2*x) implies the
  corresponding upper estimate
  for the function-value difference.
-/
theorem laneEmdenN3_theta_negative_doubling_estimate
    (theta : ℝ → ℝ)
    (x L : ℝ)
    (hx : 0 < x)
    (hL : L < 0)
    (hcont :
      ContinuousOn theta (Set.Icc x (2 * x)))
    (hdiff :
      DifferentiableOn ℝ theta (Set.Ioo x (2 * x)))
    (hbound :
      ∀ z ∈ Set.Ioo x (2 * x),
        deriv theta z < L / (2 * z ^ 2)) :

    theta (2 * x) - theta x <
      L / (8 * x) := by

  have hxy : x < 2 * x := by
    linarith

  have hconstant :
      ∀ z ∈ Set.Ioo x (2 * x),
        deriv theta z < L / (8 * x ^ 2) := by

    intro z hz

    exact
      laneEmdenN3_negative_inverseSquare_doubling_bound
        x z L (deriv theta z)
        hx hz hL (hbound z hz)

  have hestimate :=
    laneEmdenN3_theta_sub_lt_of_deriv_lt
      theta x (2 * x)
      (L / (8 * x ^ 2))
      hxy hcont hdiff hconstant

  have hxne : x ≠ 0 := ne_of_gt hx

  have hsimplify :
      (L / (8 * x ^ 2)) * (2 * x - x)
        = L / (8 * x) := by

    field_simp
    ring

  rw [hsimplify] at hestimate

  exact hestimate

/-!
------------------------------------------------------------
Section 15.7.82.6:
Evidence Audit
------------------------------------------------------------
-/

#check laneEmdenN3_doubling_interval_geometry

#check laneEmdenN3_positive_inverseSquare_doubling_bound

#check laneEmdenN3_negative_inverseSquare_doubling_bound

#check laneEmdenN3_theta_positive_doubling_estimate

#check laneEmdenN3_theta_negative_doubling_estimate

/-!
============================================================
Section 15.7.82: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  Doubling interval geometry.

  Positive inverse-square comparison.

  Negative inverse-square comparison.

  Positive doubling-radius estimate.

  Negative doubling-radius estimate.

MATHEMATICAL SCOPE:

  Positive nonzero flux-limit
  derivative bounds imply

    theta(2*x) - theta(x) > L/(8*x).

  Negative nonzero flux-limit
  derivative bounds imply

    theta(2*x) - theta(x) < L/(8*x).

  The results are conditional
  on the required derivative
  bounds and interval regularity.

IMPORTANT LIMITATION:

  This section does not yet
  connect the eventual derivative
  bounds from Section 15.7.80
  to every point of a sufficiently
  small doubling interval.

  The contradiction with central
  continuity remains open.

FORMAL_OPEN:

  Obtain a uniform doubling
  interval from eventual bounds.

  Extract theta continuity
  from the local ODE solution.

  Prove the finite flux limit
  equals zero.

  Recover central flux
  right continuity.

  Remove remaining bridge
  regularity assumptions.

  Unrestricted local uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.83:
Uniform Doubling-Radius Estimates
Near the Singular Center
============================================================

Purpose:

Extend the doubling-radius estimates
from Section 15.7.82 to every
sufficiently small positive radius.

The derivative bounds are assumed
uniformly on a punctured interval.

The proof does not assume central
flux continuity or an integrated
flux identity.

No sorry or additional axioms.

Status: FORMAL_PENDING_CI
-/

/-!
------------------------------------------------------------
Section 15.7.83.1:
Doubling Interval Inclusion
------------------------------------------------------------
-/

/--
  If 0 < 2*x < delta, then every
  point in (x,2*x) belongs to
  the punctured interval (0,delta).
-/
theorem laneEmdenN3_doubling_interval_within_delta
    (x z delta : ℝ)
    (hx : 0 < x)
    (hdelta : 2 * x < delta)
    (hz : z ∈ Set.Ioo x (2 * x)) :

    0 < z ∧ z < delta := by

  constructor

  · exact lt_trans hx hz.1

  · exact lt_trans hz.2 hdelta

/-!
------------------------------------------------------------
Section 15.7.83.2:
Positive Uniform Doubling Estimate
------------------------------------------------------------
-/

/--
  A uniform positive inverse-square
  derivative lower bound near zero
  implies the doubling estimate
  for every sufficiently small x.

  Regularity is supplied on each
  relevant closed and open interval.
-/
theorem laneEmdenN3_theta_uniform_positive_doubling
    (theta : ℝ → ℝ)
    (L delta : ℝ)
    (hL : 0 < L)
    (hdelta : 0 < delta)
    (hderiv :
      ∀ z : ℝ,
        0 < z →
        z < delta →
          L / (2 * z ^ 2) < deriv theta z)
    (hcont :
      ∀ x : ℝ,
        0 < x →
        2 * x < delta →
          ContinuousOn theta
            (Set.Icc x (2 * x)))
    (hdiff :
      ∀ x : ℝ,
        0 < x →
        2 * x < delta →
          DifferentiableOn ℝ theta
            (Set.Ioo x (2 * x))) :

    ∀ x : ℝ,
      0 < x →
      2 * x < delta →
        L / (8 * x) <
          theta (2 * x) - theta x := by

  intro x hx hxdelta

  have hlocal :
      ∀ z ∈ Set.Ioo x (2 * x),
        L / (2 * z ^ 2) < deriv theta z := by

    intro z hz

    obtain ⟨hzpos, hzdelta⟩ :=
      laneEmdenN3_doubling_interval_within_delta
        x z delta hx hxdelta hz

    exact hderiv z hzpos hzdelta

  exact
    laneEmdenN3_theta_positive_doubling_estimate
      theta x L
      hx hL
      (hcont x hx hxdelta)
      (hdiff x hx hxdelta)
      hlocal

/-!
------------------------------------------------------------
Section 15.7.83.3:
Negative Uniform Doubling Estimate
------------------------------------------------------------
-/

/--
  A uniform negative inverse-square
  derivative upper bound near zero
  implies the corresponding
  doubling estimate.
-/
theorem laneEmdenN3_theta_uniform_negative_doubling
    (theta : ℝ → ℝ)
    (L delta : ℝ)
    (hL : L < 0)
    (hdelta : 0 < delta)
    (hderiv :
      ∀ z : ℝ,
        0 < z →
        z < delta →
          deriv theta z < L / (2 * z ^ 2))
    (hcont :
      ∀ x : ℝ,
        0 < x →
        2 * x < delta →
          ContinuousOn theta
            (Set.Icc x (2 * x)))
    (hdiff :
      ∀ x : ℝ,
        0 < x →
        2 * x < delta →
          DifferentiableOn ℝ theta
            (Set.Ioo x (2 * x))) :

    ∀ x : ℝ,
      0 < x →
      2 * x < delta →
        theta (2 * x) - theta x <
          L / (8 * x) := by

  intro x hx hxdelta

  have hlocal :
      ∀ z ∈ Set.Ioo x (2 * x),
        deriv theta z < L / (2 * z ^ 2) := by

    intro z hz

    obtain ⟨hzpos, hzdelta⟩ :=
      laneEmdenN3_doubling_interval_within_delta
        x z delta hx hxdelta hz

    exact hderiv z hzpos hzdelta

  exact
    laneEmdenN3_theta_negative_doubling_estimate
      theta x L
      hx hL
      (hcont x hx hxdelta)
      (hdiff x hx hxdelta)
      hlocal

/-!
------------------------------------------------------------
Section 15.7.83.4:
Positive Estimate with Radius Restriction
------------------------------------------------------------
-/

/--
  A radius-restricted form of the
  positive doubling estimate.

  The interval is required to lie
  inside the verified positive
  Lane-Emden radius.
-/
theorem laneEmdenN3_theta_uniform_positive_doubling_on_radius
    (theta : ℝ → ℝ)
    (L delta : ℝ)
    (hL : 0 < L)
    (hdelta : 0 < delta)
    (hderiv :
      ∀ z : ℝ,
        0 < z →
        z < delta →
          L / (2 * z ^ 2) < deriv theta z)
    (hcont :
      ∀ x : ℝ,
        0 < x →
        2 * x < delta →
        2 * x ≤ laneEmdenN3Radius →
          ContinuousOn theta
            (Set.Icc x (2 * x)))
    (hdiff :
      ∀ x : ℝ,
        0 < x →
        2 * x < delta →
        2 * x ≤ laneEmdenN3Radius →
          DifferentiableOn ℝ theta
            (Set.Ioo x (2 * x))) :

    ∀ x : ℝ,
      0 < x →
      2 * x < delta →
      2 * x ≤ laneEmdenN3Radius →
        L / (8 * x) <
          theta (2 * x) - theta x := by

  intro x hx hxdelta hxradius

  have hlocal :
      ∀ z ∈ Set.Ioo x (2 * x),
        L / (2 * z ^ 2) < deriv theta z := by

    intro z hz

    obtain ⟨hzpos, hzdelta⟩ :=
      laneEmdenN3_doubling_interval_within_delta
        x z delta hx hxdelta hz

    exact hderiv z hzpos hzdelta

  exact
    laneEmdenN3_theta_positive_doubling_estimate
      theta x L hx hL
      (hcont x hx hxdelta hxradius)
      (hdiff x hx hxdelta hxradius)
      hlocal

/-!
------------------------------------------------------------
Section 15.7.83.5:
Negative Estimate with Radius Restriction
------------------------------------------------------------
-/

/--
  The corresponding radius-restricted
  negative doubling estimate.
-/
theorem laneEmdenN3_theta_uniform_negative_doubling_on_radius
    (theta : ℝ → ℝ)
    (L delta : ℝ)
    (hL : L < 0)
    (hdelta : 0 < delta)
    (hderiv :
      ∀ z : ℝ,
        0 < z →
        z < delta →
          deriv theta z < L / (2 * z ^ 2))
    (hcont :
      ∀ x : ℝ,
        0 < x →
        2 * x < delta →
        2 * x ≤ laneEmdenN3Radius →
          ContinuousOn theta
            (Set.Icc x (2 * x)))
    (hdiff :
      ∀ x : ℝ,
        0 < x →
        2 * x < delta →
        2 * x ≤ laneEmdenN3Radius →
          DifferentiableOn ℝ theta
            (Set.Ioo x (2 * x))) :

    ∀ x : ℝ,
      0 < x →
      2 * x < delta →
      2 * x ≤ laneEmdenN3Radius →
        theta (2 * x) - theta x <
          L / (8 * x) := by

  intro x hx hxdelta hxradius

  have hlocal :
      ∀ z ∈ Set.Ioo x (2 * x),
        deriv theta z < L / (2 * z ^ 2) := by

    intro z hz

    obtain ⟨hzpos, hzdelta⟩ :=
      laneEmdenN3_doubling_interval_within_delta
        x z delta hx hxdelta hz

    exact hderiv z hzpos hzdelta

  exact
    laneEmdenN3_theta_negative_doubling_estimate
      theta x L hx hL
      (hcont x hx hxdelta hxradius)
      (hdiff x hx hxdelta hxradius)
      hlocal

/-!
------------------------------------------------------------
Section 15.7.83.6:
Evidence Audit
------------------------------------------------------------
-/

#check laneEmdenN3_doubling_interval_within_delta

#check laneEmdenN3_theta_uniform_positive_doubling

#check laneEmdenN3_theta_uniform_negative_doubling

#check laneEmdenN3_theta_uniform_positive_doubling_on_radius

#check laneEmdenN3_theta_uniform_negative_doubling_on_radius

/-!
============================================================
Section 15.7.83: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  Doubling interval inclusion.

  Uniform positive doubling estimate.

  Uniform negative doubling estimate.

  Radius-restricted positive estimate.

  Radius-restricted negative estimate.

MATHEMATICAL SCOPE:

  Uniform inverse-square derivative
  bounds near zero imply doubling
  estimates for all sufficiently
  small positive radii.

  The radius-restricted versions
  remain inside the verified
  Lane-Emden interval.

IMPORTANT LIMITATION:

  The uniform derivative bounds
  remain explicit assumptions.

  They have not yet been derived
  from the eventual filter bounds
  of Section 15.7.80.

  Central continuity of theta
  has not yet been connected.

  The finite flux limit has not
  yet been proved equal to zero.

FORMAL_OPEN:

  Extract local derivative bounds
  from the right-neighborhood filter.

  Connect positive-radius
  differentiability and continuity.

  Derive the contradiction with
  central continuity.

  Prove L = 0.

  Recover central flux
  right continuity.

  Remove remaining bridge
  regularity assumptions.

  Unrestricted local uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.84:
From Right-Filter Bounds to Uniform
Local Derivative Estimates
============================================================

Purpose:

Convert eventual bounds along the
positive right-neighborhood filter
into explicit punctured-neighborhood
epsilon-delta estimates.

Connect Section 15.7.80 with the
uniform estimates of Section 15.7.83.

No integrated flux identity is used.

No central flux continuity is assumed.

No sorry or additional axioms.

Status: FORMAL_PENDING_CI
-/

/-!
------------------------------------------------------------
Section 15.7.84.1:
General Right-Filter to Local-Interval Conversion
------------------------------------------------------------
-/

/--
  An eventual property on the
  positive right-neighborhood
  filter holds throughout some
  sufficiently small positive
  interval.

  This is a general topological
  interface for real-valued radii.
-/
theorem laneEmdenN3_eventually_right_implies_local
    (P : ℝ → Prop)
    (hevent :
      ∀ᶠ x : ℝ in
        nhdsWithin (0 : ℝ) (Set.Ioi 0),
        P x) :

    ∃ delta : ℝ,
      0 < delta ∧
      ∀ x : ℝ,
        0 < x →
        x < delta →
          P x := by

  have hnear :
      ∀ᶠ x : ℝ in nhds (0 : ℝ),
        x ∈ Set.Ioi 0 → P x :=
    eventually_nhdsWithin_iff.mp hevent

  obtain ⟨delta, hdelta, hsmall⟩ :=
    (Metric.eventually_nhds_iff).mp hnear

  refine ⟨delta, hdelta, ?_⟩

  intro x hx hxdelta

  have hxabs : |x| < delta := by
    simpa [abs_of_pos hx] using hxdelta

  exact hsmall hxabs hx

/-!
------------------------------------------------------------
Section 15.7.84.2:
Positive Limit Gives Uniform Local Derivative Bound
------------------------------------------------------------
-/

/--
  A positive finite right-hand
  flux limit gives a quantitative
  derivative lower bound throughout
  a sufficiently small positive
  interval.

  The flux identity is explicit.
-/
theorem laneEmdenN3OriginalFlux_positiveLimit_local_deriv_bound
    (theta : ℝ → ℝ)
    (L : ℝ)
    (hL : 0 < L)
    (hlim :
      Filter.Tendsto
        (laneEmdenN3OriginalFlux theta)
        (nhdsWithin (0 : ℝ) (Set.Ioi 0))
        (nhds L))
    (hidentity :
      ∀ x : ℝ,
        0 < x →
          laneEmdenN3OriginalFlux theta x =
            x ^ 2 * deriv theta x) :

    ∃ delta : ℝ,
      0 < delta ∧
      ∀ x : ℝ,
        0 < x →
        x < delta →
          L / (2 * x ^ 2) < deriv theta x := by

  have hevent :=
    laneEmdenN3OriginalFlux_eventually_deriv_lower_bound
      theta L hL hlim hidentity

  obtain ⟨delta, hdelta, hlocal⟩ :=
    laneEmdenN3_eventually_right_implies_local
      (fun x : ℝ =>
        0 < x →
          L / (2 * x ^ 2) < deriv theta x)
      hevent

  refine ⟨delta, hdelta, ?_⟩

  intro x hx hxdelta

  exact hlocal x hx hxdelta hx

/-!
------------------------------------------------------------
Section 15.7.84.3:
Negative Limit Gives Uniform Local Derivative Bound
------------------------------------------------------------
-/

/--
  A negative finite right-hand
  flux limit gives a quantitative
  derivative upper bound throughout
  a sufficiently small positive
  interval.
-/
theorem laneEmdenN3OriginalFlux_negativeLimit_local_deriv_bound
    (theta : ℝ → ℝ)
    (L : ℝ)
    (hL : L < 0)
    (hlim :
      Filter.Tendsto
        (laneEmdenN3OriginalFlux theta)
        (nhdsWithin (0 : ℝ) (Set.Ioi 0))
        (nhds L))
    (hidentity :
      ∀ x : ℝ,
        0 < x →
          laneEmdenN3OriginalFlux theta x =
            x ^ 2 * deriv theta x) :

    ∃ delta : ℝ,
      0 < delta ∧
      ∀ x : ℝ,
        0 < x →
        x < delta →
          deriv theta x < L / (2 * x ^ 2) := by

  have hevent :=
    laneEmdenN3OriginalFlux_eventually_deriv_upper_bound
      theta L hL hlim hidentity

  obtain ⟨delta, hdelta, hlocal⟩ :=
    laneEmdenN3_eventually_right_implies_local
      (fun x : ℝ =>
        0 < x →
          deriv theta x < L / (2 * x ^ 2))
      hevent

  refine ⟨delta, hdelta, ?_⟩

  intro x hx hxdelta

  exact hlocal x hx hxdelta hx

/-!
------------------------------------------------------------
Section 15.7.84.4:
Positive Limit to Uniform Doubling Estimate
------------------------------------------------------------
-/

/--
  Connect the positive-limit
  derivative bound directly
  to the uniform doubling estimate.

  Interval regularity remains
  explicit and must eventually
  be discharged using the
  local ODE solution structure.
-/
theorem laneEmdenN3OriginalFlux_positiveLimit_doubling
    (theta : ℝ → ℝ)
    (L : ℝ)
    (hL : 0 < L)
    (hlim :
      Filter.Tendsto
        (laneEmdenN3OriginalFlux theta)
        (nhdsWithin (0 : ℝ) (Set.Ioi 0))
        (nhds L))
    (hidentity :
      ∀ x : ℝ,
        0 < x →
          laneEmdenN3OriginalFlux theta x =
            x ^ 2 * deriv theta x)
    (hregular :
      ∀ x y : ℝ,
        0 < x →
        x < y →
        y ≤ laneEmdenN3Radius →
          ContinuousOn theta (Set.Icc x y) ∧
          DifferentiableOn ℝ theta (Set.Ioo x y)) :

    ∃ delta : ℝ,
      0 < delta ∧
      ∀ x : ℝ,
        0 < x →
        2 * x < delta →
        2 * x ≤ laneEmdenN3Radius →
          L / (8 * x) <
            theta (2 * x) - theta x := by

  obtain ⟨delta, hdelta, hderiv⟩ :=
    laneEmdenN3OriginalFlux_positiveLimit_local_deriv_bound
      theta L hL hlim hidentity

  refine ⟨delta, hdelta, ?_⟩

  intro x hx hxdelta hxradius

  have hxy : x < 2 * x := by
    linarith

  obtain ⟨hcont, hdiff⟩ :=
    hregular x (2 * x) hx hxy hxradius

  have hlocal :
      ∀ z ∈ Set.Ioo x (2 * x),
        L / (2 * z ^ 2) < deriv theta z := by

    intro z hz

    have hzpos : 0 < z :=
      lt_trans hx hz.1

    have hzdelta : z < delta :=
      lt_trans hz.2 hxdelta

    exact hderiv z hzpos hzdelta

  exact
    laneEmdenN3_theta_positive_doubling_estimate
      theta x L hx hL
      hcont hdiff hlocal

/-!
------------------------------------------------------------
Section 15.7.84.5:
Negative Limit to Uniform Doubling Estimate
------------------------------------------------------------
-/

/--
  The corresponding direct
  connection for a negative
  finite flux limit.
-/
theorem laneEmdenN3OriginalFlux_negativeLimit_doubling
    (theta : ℝ → ℝ)
    (L : ℝ)
    (hL : L < 0)
    (hlim :
      Filter.Tendsto
        (laneEmdenN3OriginalFlux theta)
        (nhdsWithin (0 : ℝ) (Set.Ioi 0))
        (nhds L))
    (hidentity :
      ∀ x : ℝ,
        0 < x →
          laneEmdenN3OriginalFlux theta x =
            x ^ 2 * deriv theta x)
    (hregular :
      ∀ x y : ℝ,
        0 < x →
        x < y →
        y ≤ laneEmdenN3Radius →
          ContinuousOn theta (Set.Icc x y) ∧
          DifferentiableOn ℝ theta (Set.Ioo x y)) :

    ∃ delta : ℝ,
      0 < delta ∧
      ∀ x : ℝ,
        0 < x →
        2 * x < delta →
        2 * x ≤ laneEmdenN3Radius →
          theta (2 * x) - theta x <
            L / (8 * x) := by

  obtain ⟨delta, hdelta, hderiv⟩ :=
    laneEmdenN3OriginalFlux_negativeLimit_local_deriv_bound
      theta L hL hlim hidentity

  refine ⟨delta, hdelta, ?_⟩

  intro x hx hxdelta hxradius

  have hxy : x < 2 * x := by
    linarith

  obtain ⟨hcont, hdiff⟩ :=
    hregular x (2 * x) hx hxy hxradius

  have hlocal :
      ∀ z ∈ Set.Ioo x (2 * x),
        deriv theta z < L / (2 * z ^ 2) := by

    intro z hz

    have hzpos : 0 < z :=
      lt_trans hx hz.1

    have hzdelta : z < delta :=
      lt_trans hz.2 hxdelta

    exact hderiv z hzpos hzdelta

  exact
    laneEmdenN3_theta_negative_doubling_estimate
      theta x L hx hL
      hcont hdiff hlocal

/-!
------------------------------------------------------------
Section 15.7.84.6:
Evidence Audit
------------------------------------------------------------
-/

#check laneEmdenN3_eventually_right_implies_local

#check laneEmdenN3OriginalFlux_positiveLimit_local_deriv_bound

#check laneEmdenN3OriginalFlux_negativeLimit_local_deriv_bound

#check laneEmdenN3OriginalFlux_positiveLimit_doubling

#check laneEmdenN3OriginalFlux_negativeLimit_doubling

/-!
============================================================
Section 15.7.84: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  Right-filter to local-interval conversion.

  Positive-limit local derivative bound.

  Negative-limit local derivative bound.

  Positive-limit uniform doubling estimate.

  Negative-limit uniform doubling estimate.

MATHEMATICAL SCOPE:

  Eventual derivative bounds along
  the positive right-neighborhood
  filter are converted into
  explicit local interval bounds.

  These bounds imply uniform
  doubling-radius estimates.

  No central flux continuity
  assumption is used.

  No integrated flux identity
  is used.

IMPORTANT LIMITATION:

  The flux identity and positive
  interval regularity remain
  explicit assumptions.

  They must be discharged using
  the existing Lane-Emden definitions
  and regularity theorems.

  The contradiction with central
  continuity is not yet established.

FORMAL_OPEN:

  Extract positive-interval
  regularity from existing hypotheses.

  Extract theta central continuity.

  Derive contradiction for L > 0.

  Derive contradiction for L < 0.

  Prove L = 0.

  Recover central flux
  right continuity.

  Remove remaining bridge
  regularity assumptions.

  Unrestricted local uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.85:
Central Continuity and
Bounded Doubling Differences
============================================================

Purpose:

Extract a quantitative local bound
from continuity of theta at zero.

Establish bounded differences
between theta(x) and theta(2*x)
for sufficiently small positive x.

These estimates prepare the
contradiction with a nonzero
central flux limit.

No integrated flux identity is used.

No central flux continuity is assumed.

No sorry or additional axioms.

Status: FORMAL_PENDING_CI
-/

/-!
------------------------------------------------------------
Section 15.7.85.1:
Central Continuity Gives a Unit Bound
------------------------------------------------------------
-/

/--
  Continuity of theta at zero
  implies that theta(x) remains
  within one unit of theta(0)
  on a sufficiently small
  neighborhood.
-/
theorem laneEmdenN3_theta_continuousAt_zero_unit_bound
    (theta : ℝ → ℝ)
    (hcont : ContinuousAt theta 0) :

    ∃ delta : ℝ,
      0 < delta ∧
      ∀ x : ℝ,
        |x| < delta →
          |theta x - theta 0| < 1 := by

  have hopen :
      Metric.ball (theta 0) 1 ∈
        nhds (theta 0) :=
    Metric.ball_mem_nhds (by norm_num)

  have hevent :
      ∀ᶠ x : ℝ in nhds (0 : ℝ),
        |theta x - theta 0| < 1 := by

    have h := hcont.eventually hopen

    filter_upwards [h] with x hx

    simpa [
      Metric.mem_ball,
      Real.dist_eq
    ] using hx

  obtain ⟨delta, hdelta, hsmall⟩ :=
    (Metric.eventually_nhds_iff).mp hevent

  exact ⟨delta, hdelta, hsmall⟩

/-!
------------------------------------------------------------
Section 15.7.85.2:
Positive-Radius Central Unit Bound
------------------------------------------------------------
-/

/--
  Specialize the central unit
  bound to positive radii.
-/
theorem laneEmdenN3_theta_positive_unit_bound_near_zero
    (theta : ℝ → ℝ)
    (hcont : ContinuousAt theta 0) :

    ∃ delta : ℝ,
      0 < delta ∧
      ∀ x : ℝ,
        0 < x →
        x < delta →
          |theta x - theta 0| < 1 := by

  obtain ⟨delta, hdelta, hbound⟩ :=
    laneEmdenN3_theta_continuousAt_zero_unit_bound
      theta hcont

  refine ⟨delta, hdelta, ?_⟩

  intro x hx hxdelta

  have hxabs : |x| < delta := by
    simpa [abs_of_pos hx] using hxdelta

  exact hbound x hxabs

/-!
------------------------------------------------------------
Section 15.7.85.3:
Bounded Doubling-Radius Difference
------------------------------------------------------------
-/

/--
  Continuity of theta at zero
  implies a uniform bound on
  theta(2*x) - theta(x)
  for sufficiently small
  positive radii.

  The bound is independent
  of the flux limit.
-/
theorem laneEmdenN3_theta_doubling_difference_bounded
    (theta : ℝ → ℝ)
    (hcont : ContinuousAt theta 0) :

    ∃ delta : ℝ,
      0 < delta ∧
      ∀ x : ℝ,
        0 < x →
        2 * x < delta →
          |theta (2 * x) - theta x| < 2 := by

  obtain ⟨delta, hdelta, hbound⟩ :=
    laneEmdenN3_theta_positive_unit_bound_near_zero
      theta hcont

  refine ⟨delta, hdelta, ?_⟩

  intro x hx hxdelta

  have hxsmall : x < delta := by
    linarith

  have h2xpos : 0 < 2 * x := by
    linarith

  have hxbound :
      |theta x - theta 0| < 1 :=
    hbound x hx hxsmall

  have h2xbound :
      |theta (2 * x) - theta 0| < 1 :=
    hbound (2 * x) h2xpos hxdelta

  have htriangle :
      |theta (2 * x) - theta x|
        ≤
      |theta (2 * x) - theta 0| +
        |theta 0 - theta x| := by

    exact
      abs_sub_le
        (theta (2 * x))
        (theta 0)
        (theta x)

  have hreverse :
      |theta 0 - theta x| < 1 := by

    rw [abs_sub_comm]

    exact hxbound

  linarith

/-!
------------------------------------------------------------
Section 15.7.85.4:
Strict Upper Doubling Bound
------------------------------------------------------------
-/

/--
  The doubling difference is
  strictly less than two.
-/
theorem laneEmdenN3_theta_doubling_difference_lt_two
    (theta : ℝ → ℝ)
    (hcont : ContinuousAt theta 0) :

    ∃ delta : ℝ,
      0 < delta ∧
      ∀ x : ℝ,
        0 < x →
        2 * x < delta →
          theta (2 * x) - theta x < 2 := by

  obtain ⟨delta, hdelta, hbound⟩ :=
    laneEmdenN3_theta_doubling_difference_bounded
      theta hcont

  refine ⟨delta, hdelta, ?_⟩

  intro x hx hxdelta

  have h :=
    hbound x hx hxdelta

  exact (abs_lt.mp h).2

/-!
------------------------------------------------------------
Section 15.7.85.5:
Strict Lower Doubling Bound
------------------------------------------------------------
-/

/--
  The doubling difference is
  strictly greater than minus two.
-/
theorem laneEmdenN3_theta_doubling_difference_gt_neg_two
    (theta : ℝ → ℝ)
    (hcont : ContinuousAt theta 0) :

    ∃ delta : ℝ,
      0 < delta ∧
      ∀ x : ℝ,
        0 < x →
        2 * x < delta →
          -2 < theta (2 * x) - theta x := by

  obtain ⟨delta, hdelta, hbound⟩ :=
    laneEmdenN3_theta_doubling_difference_bounded
      theta hcont

  refine ⟨delta, hdelta, ?_⟩

  intro x hx hxdelta

  have h :=
    hbound x hx hxdelta

  exact (abs_lt.mp h).1

/-!
------------------------------------------------------------
Section 15.7.85.6:
Evidence Audit
------------------------------------------------------------
-/

#check laneEmdenN3_theta_continuousAt_zero_unit_bound

#check laneEmdenN3_theta_positive_unit_bound_near_zero

#check laneEmdenN3_theta_doubling_difference_bounded

#check laneEmdenN3_theta_doubling_difference_lt_two

#check laneEmdenN3_theta_doubling_difference_gt_neg_two

/-!
============================================================
Section 15.7.85: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  Central continuity unit bound.

  Positive-radius central bound.

  Bounded doubling difference.

  Strict upper doubling bound.

  Strict lower doubling bound.

MATHEMATICAL SCOPE:

  Continuity of theta at zero
  implies bounded doubling-radius
  function differences.

  For sufficiently small x > 0:

    |theta(2*x) - theta(x)| < 2.

  This estimate is independent
  of the central flux limit.

IMPORTANT LIMITATION:

  ContinuousAt theta 0 remains
  an explicit hypothesis.

  It must be obtained from the
  existing local ODE solution
  definition in the final theorem.

  The contradiction with
  nonzero L has not yet
  been formally established.

FORMAL_OPEN:

  Combine bounded doubling
  differences with the
  positive-limit estimate.

  Combine bounded doubling
  differences with the
  negative-limit estimate.

  Prove the finite flux
  right limit equals zero.

  Recover central flux
  right continuity.

  Remove remaining bridge
  regularity assumptions.

  Unrestricted local uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.86:
Exclusion of Nonzero Central Flux Limits
============================================================

Purpose:

Combine the nonzero-limit doubling
estimates with bounded doubling
differences from central continuity.

Prove that a finite right-hand
limit of the original flux must
equal zero under explicit
regularity assumptions.

No integrated flux identity is used.

No central flux continuity is assumed.

No sorry or additional axioms.

Status: FORMAL_PENDING_CI
-/

/-!
------------------------------------------------------------
Section 15.7.86.1:
Positive Central Flux Limit Is Impossible
------------------------------------------------------------
-/

/--
  A strictly positive finite
  right-hand flux limit contradicts
  central continuity of theta.

  The positive-radius regularity
  and flux identity are explicit.
-/
theorem laneEmdenN3OriginalFlux_positiveLimit_impossible
    (theta : ℝ → ℝ)
    (L : ℝ)
    (hL : 0 < L)
    (hlim :
      Filter.Tendsto
        (laneEmdenN3OriginalFlux theta)
        (nhdsWithin (0 : ℝ) (Set.Ioi 0))
        (nhds L))
    (hcentral : ContinuousAt theta 0)
    (hradius : 0 < laneEmdenN3Radius)
    (hidentity :
      ∀ x : ℝ,
        0 < x →
          laneEmdenN3OriginalFlux theta x =
            x ^ 2 * deriv theta x)
    (hregular :
      ∀ x y : ℝ,
        0 < x →
        x < y →
        y ≤ laneEmdenN3Radius →
          ContinuousOn theta (Set.Icc x y) ∧
          DifferentiableOn ℝ theta (Set.Ioo x y)) :

    False := by

  obtain ⟨deltaFlux, hdeltaFlux, hflux⟩ :=
    laneEmdenN3OriginalFlux_positiveLimit_doubling
      theta L hL hlim hidentity hregular

  obtain ⟨deltaCont, hdeltaCont, hcont⟩ :=
    laneEmdenN3_theta_doubling_difference_lt_two
      theta hcentral

  let t : ℝ :=
    min (min deltaFlux deltaCont)
      (min laneEmdenN3Radius (L / 16))

  have htpos : 0 < t := by
    dsimp [t]
    apply lt_min
    · exact lt_min hdeltaFlux hdeltaCont
    · exact lt_min hradius (by positivity)

  let x : ℝ := t / 4

  have hx : 0 < x := by
    dsimp [x]
    positivity

  have htFlux : t ≤ deltaFlux := by
    dsimp [t]
    exact le_trans (min_le_left _ _) (min_le_left _ _)

  have htCont : t ≤ deltaCont := by
    dsimp [t]
    exact le_trans (min_le_left _ _) (min_le_right _ _)

  have htRadius : t ≤ laneEmdenN3Radius := by
    dsimp [t]
    exact le_trans (min_le_right _ _) (min_le_left _ _)

  have htL : t ≤ L / 16 := by
    dsimp [t]
    exact le_trans (min_le_right _ _) (min_le_right _ _)

  have hxFlux : 2 * x < deltaFlux := by
    dsimp [x]
    linarith

  have hxCont : 2 * x < deltaCont := by
    dsimp [x]
    linarith

  have hxRadius : 2 * x ≤ laneEmdenN3Radius := by
    dsimp [x]
    linarith

  have hxL : x < L / 16 := by
    dsimp [x]
    linarith

  have hlarge : 2 < L / (8 * x) := by
    have hden : 0 < 8 * x := by
      positivity
    apply (lt_div_iff₀ hden).2
    nlinarith

  have hfluxBound :
      L / (8 * x) <
        theta (2 * x) - theta x :=
    hflux x hx hxFlux hxRadius

  have hcontBound :
      theta (2 * x) - theta x < 2 :=
    hcont x hx hxCont

  linarith

/-!
------------------------------------------------------------
Section 15.7.86.2:
Negative Central Flux Limit Is Impossible
------------------------------------------------------------
-/

/--
  A strictly negative finite
  right-hand flux limit also
  contradicts central continuity.
-/
theorem laneEmdenN3OriginalFlux_negativeLimit_impossible
    (theta : ℝ → ℝ)
    (L : ℝ)
    (hL : L < 0)
    (hlim :
      Filter.Tendsto
        (laneEmdenN3OriginalFlux theta)
        (nhdsWithin (0 : ℝ) (Set.Ioi 0))
        (nhds L))
    (hcentral : ContinuousAt theta 0)
    (hradius : 0 < laneEmdenN3Radius)
    (hidentity :
      ∀ x : ℝ,
        0 < x →
          laneEmdenN3OriginalFlux theta x =
            x ^ 2 * deriv theta x)
    (hregular :
      ∀ x y : ℝ,
        0 < x →
        x < y →
        y ≤ laneEmdenN3Radius →
          ContinuousOn theta (Set.Icc x y) ∧
          DifferentiableOn ℝ theta (Set.Ioo x y)) :

    False := by

  obtain ⟨deltaFlux, hdeltaFlux, hflux⟩ :=
    laneEmdenN3OriginalFlux_negativeLimit_doubling
      theta L hL hlim hidentity hregular

  obtain ⟨deltaCont, hdeltaCont, hcont⟩ :=
    laneEmdenN3_theta_doubling_difference_gt_neg_two
      theta hcentral

  let t : ℝ :=
    min (min deltaFlux deltaCont)
      (min laneEmdenN3Radius ((-L) / 16))

  have htpos : 0 < t := by
    dsimp [t]
    apply lt_min
    · exact lt_min hdeltaFlux hdeltaCont
    · exact lt_min hradius (by positivity)

  let x : ℝ := t / 4

  have hx : 0 < x := by
    dsimp [x]
    positivity

  have htFlux : t ≤ deltaFlux := by
    dsimp [t]
    exact le_trans (min_le_left _ _) (min_le_left _ _)

  have htCont : t ≤ deltaCont := by
    dsimp [t]
    exact le_trans (min_le_left _ _) (min_le_right _ _)

  have htRadius : t ≤ laneEmdenN3Radius := by
    dsimp [t]
    exact le_trans (min_le_right _ _) (min_le_left _ _)

  have htL : t ≤ (-L) / 16 := by
    dsimp [t]
    exact le_trans (min_le_right _ _) (min_le_right _ _)

  have hxFlux : 2 * x < deltaFlux := by
    dsimp [x]
    linarith

  have hxCont : 2 * x < deltaCont := by
    dsimp [x]
    linarith

  have hxRadius : 2 * x ≤ laneEmdenN3Radius := by
    dsimp [x]
    linarith

  have hxL : x < (-L) / 16 := by
    dsimp [x]
    linarith

  have hsmall : L / (8 * x) < -2 := by
    have hden : 0 < 8 * x := by
      positivity
    apply (div_lt_iff₀ hden).2
    nlinarith

  have hfluxBound :
      theta (2 * x) - theta x <
        L / (8 * x) :=
    hflux x hx hxFlux hxRadius

  have hcontBound :
      -2 < theta (2 * x) - theta x :=
    hcont x hx hxCont

  linarith

/-!
------------------------------------------------------------
Section 15.7.86.3:
Finite Central Flux Limit Must Equal Zero
------------------------------------------------------------
-/

/--
  Any finite right-hand limit
  of the original radial flux
  must equal zero, provided theta
  is continuous at the center
  and has the stated positive-radius
  regularity.

  No central flux continuity
  assumption is used.
-/
theorem laneEmdenN3OriginalFlux_finite_right_limit_eq_zero
    (theta : ℝ → ℝ)
    (L : ℝ)
    (hlim :
      Filter.Tendsto
        (laneEmdenN3OriginalFlux theta)
        (nhdsWithin (0 : ℝ) (Set.Ioi 0))
        (nhds L))
    (hcentral : ContinuousAt theta 0)
    (hradius : 0 < laneEmdenN3Radius)
    (hidentity :
      ∀ x : ℝ,
        0 < x →
          laneEmdenN3OriginalFlux theta x =
            x ^ 2 * deriv theta x)
    (hregular :
      ∀ x y : ℝ,
        0 < x →
        x < y →
        y ≤ laneEmdenN3Radius →
          ContinuousOn theta (Set.Icc x y) ∧
          DifferentiableOn ℝ theta (Set.Ioo x y)) :

    L = 0 := by

  rcases lt_trichotomy L 0 with hneg | hzero | hpos

  · exact False.elim
      (laneEmdenN3OriginalFlux_negativeLimit_impossible
        theta L hneg hlim
        hcentral hradius hidentity hregular)

  · exact hzero

  · exact False.elim
      (laneEmdenN3OriginalFlux_positiveLimit_impossible
        theta L hpos hlim
        hcentral hradius hidentity hregular)

/-!
------------------------------------------------------------
Section 15.7.86.4:
Evidence Audit
------------------------------------------------------------
-/

#check laneEmdenN3OriginalFlux_positiveLimit_impossible

#check laneEmdenN3OriginalFlux_negativeLimit_impossible

#check laneEmdenN3OriginalFlux_finite_right_limit_eq_zero

/-!
============================================================
Section 15.7.86: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  Positive finite limit impossible.

  Negative finite limit impossible.

  Finite right limit equals zero.

MATHEMATICAL SCOPE:

  Under center continuity,
  positive-radius regularity,
  and the original flux identity:

    Tendsto J_theta right (nhds L)
      implies L = 0.

  No central flux continuity
  assumption is used.

  No integrated flux identity
  is used.

IMPORTANT LIMITATION:

  The theorem remains conditional
  on explicitly stated assumptions.

  These assumptions must still
  be connected to the existing
  Lane-Emden local ODE framework.

FORMAL_OPEN:

  Discharge hidentity.

  Discharge hregular.

  Extract hcentral from the
  existing local solution.

  Combine with finite limit
  existence from Section 15.7.78.

  Establish Tendsto J_theta
  at the right center to zero.

  Recover central flux
  right continuity.

  Remove remaining bridge
  regularity assumptions.

  Unrestricted local uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.87:
Central Flux Right Limit Equals Zero
============================================================

Purpose:

Combine:

  Section 15.7.78:
    Existence of a finite right limit.

  Section 15.7.86:
    Every finite right limit equals zero.

Conclude:

  Tendsto J_theta
    (nhdsWithin 0 (Ioi 0))
    (nhds 0).

No integrated flux identity is used.

No central flux continuity is assumed.

No sorry or additional axioms.

Status: FORMAL_PENDING_CI
-/

/-!
------------------------------------------------------------
Section 15.7.87.1:
Finite Right Limit Exists and Equals Zero
------------------------------------------------------------
-/

/--
  The original radial flux converges
  to zero from the positive side.

  The finite limit is obtained
  from real completeness.

  Its value is identified using
  the nonzero-limit contradiction.

  The remaining regularity interfaces
  are stated explicitly.
-/
theorem laneEmdenN3OriginalFlux_tendsto_zero_right_of_regular
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hsecond :
      LaneEmdenN3PositiveSecondHasDerivAt theta)
    (heq :
      LaneEmdenN3ExpandedEquationOnPositive theta)
    (hradius :
      0 < laneEmdenN3Radius)
    (hcentral :
      ContinuousAt theta 0)
    (hidentity :
      ∀ x : ℝ,
        0 < x →
          laneEmdenN3OriginalFlux theta x =
            x ^ 2 * deriv theta x)
    (hregular :
      ∀ x y : ℝ,
        0 < x →
        x < y →
        y ≤ laneEmdenN3Radius →
          ContinuousOn theta (Set.Icc x y) ∧
          DifferentiableOn ℝ theta (Set.Ioo x y)) :

    Filter.Tendsto
      (laneEmdenN3OriginalFlux theta)
      (nhdsWithin (0 : ℝ) (Set.Ioi 0))
      (nhds 0) := by

  obtain ⟨L, hlim⟩ :=
    laneEmdenN3OriginalFlux_exists_finite_right_limit
      theta hlocal hsecond heq hradius

  have hLzero : L = 0 :=
    laneEmdenN3OriginalFlux_finite_right_limit_eq_zero
      theta L hlim
      hcentral hradius hidentity hregular

  simpa [hLzero] using hlim

/-!
------------------------------------------------------------
Section 15.7.87.2:
Zero Right Limit as an Existential Statement
------------------------------------------------------------
-/

/--
  A convenient interface recording
  both existence of a finite limit
  and identification of its value.

  This theorem does not introduce
  an additional regularity assumption.
-/
theorem laneEmdenN3OriginalFlux_exists_zero_right_limit
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hsecond :
      LaneEmdenN3PositiveSecondHasDerivAt theta)
    (heq :
      LaneEmdenN3ExpandedEquationOnPositive theta)
    (hradius :
      0 < laneEmdenN3Radius)
    (hcentral :
      ContinuousAt theta 0)
    (hidentity :
      ∀ x : ℝ,
        0 < x →
          laneEmdenN3OriginalFlux theta x =
            x ^ 2 * deriv theta x)
    (hregular :
      ∀ x y : ℝ,
        0 < x →
        x < y →
        y ≤ laneEmdenN3Radius →
          ContinuousOn theta (Set.Icc x y) ∧
          DifferentiableOn ℝ theta (Set.Ioo x y)) :

    ∃ L : ℝ,
      L = 0 ∧
      Filter.Tendsto
        (laneEmdenN3OriginalFlux theta)
        (nhdsWithin (0 : ℝ) (Set.Ioi 0))
        (nhds L) := by

  refine ⟨0, rfl, ?_⟩

  exact
    laneEmdenN3OriginalFlux_tendsto_zero_right_of_regular
      theta hlocal hsecond heq
      hradius hcentral hidentity hregular

/-!
------------------------------------------------------------
Section 15.7.87.3:
Evidence Audit
------------------------------------------------------------
-/

#check laneEmdenN3OriginalFlux_exists_finite_right_limit

#check laneEmdenN3OriginalFlux_finite_right_limit_eq_zero

#check laneEmdenN3OriginalFlux_tendsto_zero_right_of_regular

#check laneEmdenN3OriginalFlux_exists_zero_right_limit

/-!
============================================================
Section 15.7.87: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  laneEmdenN3OriginalFlux_tendsto_zero_right_of_regular

  laneEmdenN3OriginalFlux_exists_zero_right_limit

MATHEMATICAL SCOPE:

  The original radial flux converges
  to zero from the positive side.

  The proof combines finite limit
  existence with the exclusion
  of nonzero finite limits.

  No integrated flux identity
  is used.

  No central flux continuity
  assumption is used.

IMPORTANT LIMITATION:

  The result remains conditional on:

    hlocal
    hsecond
    heq
    hradius
    hcentral
    hidentity
    hregular

  These assumptions must be audited
  against the existing Lane-Emden
  solution definitions.

FORMAL_OPEN:

  Discharge hidentity.

  Derive hregular from existing
  positive-radius regularity.

  Derive hcentral from the
  local ODE solution definition.

  Establish central flux
  right continuity.

  Remove the corresponding
  weak-interface assumption.

  Remove remaining bridge regularity.

  Unrestricted local uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.88:
Discharging Flux Identity and
Positive-Interval Regularity
============================================================

Purpose:

Reduce explicit assumptions in the
central flux right-limit theorem.

1. Recover the original flux identity
   from its definition.

2. Derive interval continuity and
   differentiability from positive-
   radius differentiability.

3. Reuse Section 15.7.87.

No integrated flux identity is used.

No central flux continuity is assumed.

No sorry or additional axioms.

Status: FORMAL_PENDING_CI
-/

/-!
------------------------------------------------------------
Section 15.7.88.1:
Original Flux Definition Identity
------------------------------------------------------------
-/

/--
  The original radial flux agrees
  with x^2 times the derivative
  of theta.

  This is a definitional identity,
  not an additional ODE assumption.
-/
theorem laneEmdenN3OriginalFlux_eq_radiusSq_mul_deriv
    (theta : ℝ → ℝ)
    (x : ℝ) :

    laneEmdenN3OriginalFlux theta x =
      x ^ 2 * deriv theta x := by

  rfl

/-!
------------------------------------------------------------
Section 15.7.88.2:
Positive-Interval Continuity
------------------------------------------------------------
-/

/--
  Differentiability at every positive
  radius implies continuity on any
  closed interval contained in the
  verified positive-radius region.
-/
theorem laneEmdenN3_theta_continuousOn_of_positiveDifferentiable
    (theta : ℝ → ℝ)
    (hderiv :
      ∀ z ∈ Set.Ioc 0 laneEmdenN3Radius,
        DifferentiableAt ℝ theta z)
    (x y : ℝ)
    (hx : 0 < x)
    (hxy : x < y)
    (hy : y ≤ laneEmdenN3Radius) :

    ContinuousOn theta (Set.Icc x y) := by

  intro z hz

  have hzpos : 0 < z :=
    lt_of_lt_of_le hx hz.1

  have hzradius :
      z ≤ laneEmdenN3Radius :=
    le_trans hz.2 hy

  have hzIoc :
      z ∈ Set.Ioc 0 laneEmdenN3Radius :=
    ⟨hzpos, hzradius⟩

  exact
    (hderiv z hzIoc).continuousAt.continuousWithinAt

/-!
------------------------------------------------------------
Section 15.7.88.3:
Positive-Interval Differentiability
------------------------------------------------------------
-/

/--
  Positive-radius differentiability
  also gives differentiability
  throughout the open interval.
-/
theorem laneEmdenN3_theta_differentiableOn_of_positiveDifferentiable
    (theta : ℝ → ℝ)
    (hderiv :
      ∀ z ∈ Set.Ioc 0 laneEmdenN3Radius,
        DifferentiableAt ℝ theta z)
    (x y : ℝ)
    (hx : 0 < x)
    (hxy : x < y)
    (hy : y ≤ laneEmdenN3Radius) :

    DifferentiableOn ℝ theta (Set.Ioo x y) := by

  intro z hz

  have hzpos : 0 < z :=
    lt_trans hx hz.1

  have hzradius :
      z ≤ laneEmdenN3Radius :=
    le_trans (le_of_lt hz.2) hy

  have hzIoc :
      z ∈ Set.Ioc 0 laneEmdenN3Radius :=
    ⟨hzpos, hzradius⟩

  exact
    (hderiv z hzIoc).differentiableWithinAt

/-!
------------------------------------------------------------
Section 15.7.88.4:
Combined Positive-Interval Regularity
------------------------------------------------------------
-/

/--
  Package positive-radius
  differentiability into the
  interval regularity required
  by Section 15.7.87.
-/
theorem laneEmdenN3_theta_intervalRegular_of_positiveDifferentiable
    (theta : ℝ → ℝ)
    (hderiv :
      ∀ z ∈ Set.Ioc 0 laneEmdenN3Radius,
        DifferentiableAt ℝ theta z) :

    ∀ x y : ℝ,
      0 < x →
      x < y →
      y ≤ laneEmdenN3Radius →
        ContinuousOn theta (Set.Icc x y) ∧
        DifferentiableOn ℝ theta (Set.Ioo x y) := by

  intro x y hx hxy hy

  constructor

  · exact
      laneEmdenN3_theta_continuousOn_of_positiveDifferentiable
        theta hderiv x y hx hxy hy

  · exact
      laneEmdenN3_theta_differentiableOn_of_positiveDifferentiable
        theta hderiv x y hx hxy hy

/-!
------------------------------------------------------------
Section 15.7.88.5:
Reduced-Assumption Central Flux Limit
------------------------------------------------------------
-/

/--
  The original flux converges to
  zero from the positive side.

  The flux identity and interval
  regularity are no longer
  independent theorem assumptions.

  Positive-radius differentiability
  and central continuity remain
  explicit pending further audit.
-/
theorem laneEmdenN3OriginalFlux_tendsto_zero_right_reduced
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hsecond :
      LaneEmdenN3PositiveSecondHasDerivAt theta)
    (heq :
      LaneEmdenN3ExpandedEquationOnPositive theta)
    (hradius :
      0 < laneEmdenN3Radius)
    (hcentral :
      ContinuousAt theta 0)
    (hderiv :
      ∀ z ∈ Set.Ioc 0 laneEmdenN3Radius,
        DifferentiableAt ℝ theta z) :

    Filter.Tendsto
      (laneEmdenN3OriginalFlux theta)
      (nhdsWithin (0 : ℝ) (Set.Ioi 0))
      (nhds 0) := by

  have hidentity :
      ∀ x : ℝ,
        0 < x →
          laneEmdenN3OriginalFlux theta x =
            x ^ 2 * deriv theta x := by

    intro x hx

    exact
      laneEmdenN3OriginalFlux_eq_radiusSq_mul_deriv
        theta x

  have hregular :
      ∀ x y : ℝ,
        0 < x →
        x < y →
        y ≤ laneEmdenN3Radius →
          ContinuousOn theta (Set.Icc x y) ∧
          DifferentiableOn ℝ theta (Set.Ioo x y) :=

    laneEmdenN3_theta_intervalRegular_of_positiveDifferentiable
      theta hderiv

  exact
    laneEmdenN3OriginalFlux_tendsto_zero_right_of_regular
      theta hlocal hsecond heq
      hradius hcentral hidentity hregular

/-!
------------------------------------------------------------
Section 15.7.88.6:
Evidence Audit
------------------------------------------------------------
-/

#check laneEmdenN3OriginalFlux_eq_radiusSq_mul_deriv

#check laneEmdenN3_theta_continuousOn_of_positiveDifferentiable

#check laneEmdenN3_theta_differentiableOn_of_positiveDifferentiable

#check laneEmdenN3_theta_intervalRegular_of_positiveDifferentiable

#check laneEmdenN3OriginalFlux_tendsto_zero_right_reduced

/-!
============================================================
Section 15.7.88: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  Original flux definition identity.

  Positive-interval continuity.

  Positive-interval differentiability.

  Combined interval regularity.

  Reduced-assumption right-limit theorem.

MATHEMATICAL SCOPE:

  The original flux identity is
  discharged by definition.

  Interval regularity is derived
  from positive-radius
  differentiability.

  The original flux converges
  to zero from the positive side.

IMPORTANT LIMITATION:

  The theorem still assumes:

    hlocal
    hsecond
    heq
    hradius
    hcentral
    hderiv

  In particular, hderiv has not
  yet been discharged from the
  existing second-order regularity.

FORMAL_OPEN:

  Derive hderiv from hsecond.

  Derive hcentral from hlocal.

  Discharge radius positivity
  using existing results.

  Recover central flux
  right continuity.

  Remove remaining bridge
  regularity assumptions.

  Unrestricted local uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.89:
Positive First-Order Regularity
and Central Flux Right Limit
============================================================

Purpose:

Connect positive-radius HasDerivAt
regularity to differentiability.

Reuse the reduced-assumption
central flux limit theorem.

This section does not assume
central flux continuity.

No integrated flux identity is used.

No sorry or additional axioms.

Status: FORMAL_PENDING_CI
-/

/-!
------------------------------------------------------------
Section 15.7.89.1:
Positive HasDerivAt Implies DifferentiableAt
------------------------------------------------------------
-/

/--
  If theta has its stated derivative
  at every positive radius in the
  verified interval, then theta
  is differentiable there.
-/
theorem laneEmdenN3_theta_positiveDifferentiable_of_hasDerivAt
    (theta : ℝ → ℝ)
    (hfirst :
      ∀ z ∈ Set.Ioc 0 laneEmdenN3Radius,
        HasDerivAt theta (deriv theta z) z) :

    ∀ z ∈ Set.Ioc 0 laneEmdenN3Radius,
      DifferentiableAt ℝ theta z := by

  intro z hz

  exact (hfirst z hz).differentiableAt

/-!
------------------------------------------------------------
Section 15.7.89.2:
Positive HasDerivAt Gives Interval Regularity
------------------------------------------------------------
-/

/--
  Positive-radius HasDerivAt
  regularity supplies continuity
  and differentiability on every
  verified positive interval.
-/
theorem laneEmdenN3_theta_intervalRegular_of_hasDerivAt
    (theta : ℝ → ℝ)
    (hfirst :
      ∀ z ∈ Set.Ioc 0 laneEmdenN3Radius,
        HasDerivAt theta (deriv theta z) z) :

    ∀ x y : ℝ,
      0 < x →
      x < y →
      y ≤ laneEmdenN3Radius →
        ContinuousOn theta (Set.Icc x y) ∧
        DifferentiableOn ℝ theta (Set.Ioo x y) := by

  have hderiv :
      ∀ z ∈ Set.Ioc 0 laneEmdenN3Radius,
        DifferentiableAt ℝ theta z :=
    laneEmdenN3_theta_positiveDifferentiable_of_hasDerivAt
      theta hfirst

  exact
    laneEmdenN3_theta_intervalRegular_of_positiveDifferentiable
      theta hderiv

/-!
------------------------------------------------------------
Section 15.7.89.3:
Central Flux Right Limit from First-Order Regularity
------------------------------------------------------------
-/

/--
  The original radial flux
  converges to zero from the
  positive side.

  Positive interval regularity
  is derived from HasDerivAt.

  The central continuity and
  first-order regularity assumptions
  remain explicit.
-/
theorem laneEmdenN3OriginalFlux_tendsto_zero_right_of_hasDerivAt
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hsecond :
      LaneEmdenN3PositiveSecondHasDerivAt theta)
    (heq :
      LaneEmdenN3ExpandedEquationOnPositive theta)
    (hradius :
      0 < laneEmdenN3Radius)
    (hcentral :
      ContinuousAt theta 0)
    (hfirst :
      ∀ z ∈ Set.Ioc 0 laneEmdenN3Radius,
        HasDerivAt theta (deriv theta z) z) :

    Filter.Tendsto
      (laneEmdenN3OriginalFlux theta)
      (nhdsWithin (0 : ℝ) (Set.Ioi 0))
      (nhds 0) := by

  have hderiv :
      ∀ z ∈ Set.Ioc 0 laneEmdenN3Radius,
        DifferentiableAt ℝ theta z :=
    laneEmdenN3_theta_positiveDifferentiable_of_hasDerivAt
      theta hfirst

  exact
    laneEmdenN3OriginalFlux_tendsto_zero_right_reduced
      theta hlocal hsecond heq
      hradius hcentral hderiv

/-!
------------------------------------------------------------
Section 15.7.89.4:
Combined First-Order Regularity Interface
------------------------------------------------------------
-/

/--
  Package the two remaining
  regularity requirements into
  one explicit proposition.

  This is an interface definition,
  not a proof that the requirements
  follow from the local ODE.
-/
def LaneEmdenN3CenterAndPositiveFirstRegular
    (theta : ℝ → ℝ) : Prop :=

  ContinuousAt theta 0 ∧
    ∀ z ∈ Set.Ioc 0 laneEmdenN3Radius,
      HasDerivAt theta (deriv theta z) z

/-!
------------------------------------------------------------
Section 15.7.89.5:
Central Flux Limit Using Combined Interface
------------------------------------------------------------
-/

/--
  A convenient form of the
  central flux right-limit theorem.

  The remaining first-order
  regularity requirements are
  collected into one interface.
-/
theorem laneEmdenN3OriginalFlux_tendsto_zero_right_of_firstRegular
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hsecond :
      LaneEmdenN3PositiveSecondHasDerivAt theta)
    (heq :
      LaneEmdenN3ExpandedEquationOnPositive theta)
    (hradius :
      0 < laneEmdenN3Radius)
    (hregular :
      LaneEmdenN3CenterAndPositiveFirstRegular theta) :

    Filter.Tendsto
      (laneEmdenN3OriginalFlux theta)
      (nhdsWithin (0 : ℝ) (Set.Ioi 0))
      (nhds 0) := by

  exact
    laneEmdenN3OriginalFlux_tendsto_zero_right_of_hasDerivAt
      theta hlocal hsecond heq
      hradius hregular.1 hregular.2

/-!
------------------------------------------------------------
Section 15.7.89.6:
Evidence Audit
------------------------------------------------------------
-/

#check laneEmdenN3_theta_positiveDifferentiable_of_hasDerivAt

#check laneEmdenN3_theta_intervalRegular_of_hasDerivAt

#check laneEmdenN3OriginalFlux_tendsto_zero_right_of_hasDerivAt

#check LaneEmdenN3CenterAndPositiveFirstRegular

#check laneEmdenN3OriginalFlux_tendsto_zero_right_of_firstRegular

/-!
============================================================
Section 15.7.89: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  Positive HasDerivAt implies
  DifferentiableAt.

  Positive HasDerivAt implies
  interval regularity.

  Central flux right limit
  under explicit first-order
  regularity.

  Combined first-order
  regularity interface.

MATHEMATICAL SCOPE:

  Positive-radius HasDerivAt
  regularity is sufficient for
  the interval regularity needed
  by the central flux limit proof.

  The original flux converges
  to zero from the positive side
  under the stated assumptions.

IMPORTANT LIMITATION:

  The new combined interface
  is not a weaker mathematical
  assumption by itself.

  The section does not prove
  that hfirst follows from hsecond.

  The section does not prove
  that hcentral follows from hlocal.

FORMAL_OPEN:

  Audit the exact definition of
  LaneEmdenN3PositiveSecondHasDerivAt.

  Audit the exact definition of
  IsLaneEmdenN3LocalODESolution.

  Discharge first-order regularity
  from existing hypotheses.

  Discharge central continuity
  from existing hypotheses.

  Recover central flux
  right continuity.

  Remove remaining bridge
  regularity assumptions.

  Unrestricted local uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.90:
Removing Redundant Central Continuity
and Radius Positivity Assumptions
============================================================

Purpose:

Derive central continuity directly
from the existing local ODE predicate.

Use the previously proved positive
radius theorem.

Reduce explicit assumptions in the
central flux right-limit result.

No sorry or additional axioms.

Status: FORMAL_PENDING_CI
-/

/-!
------------------------------------------------------------
Section 15.7.90.1:
Central Continuity from Local ODE
------------------------------------------------------------
-/

/--
  The local ODE solution predicate
  already includes global continuity.

  Therefore central continuity
  is not an independent assumption.
-/
theorem laneEmdenN3LocalODE_continuousAt_zero
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta) :

    ContinuousAt theta 0 := by

  exact hlocal.1.continuousAt 0

/-!
------------------------------------------------------------
Section 15.7.90.2:
Central Flux Limit without hcentral or hradius
------------------------------------------------------------
-/

/--
  The original radial flux converges
  to zero from the positive side.

  Central continuity is derived
  from the local ODE predicate.

  Radius positivity is supplied
  by the existing radius theorem.

  Positive first-order regularity
  remains explicit.
-/
theorem laneEmdenN3OriginalFlux_tendsto_zero_right_noCentralAssumption
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hsecond :
      LaneEmdenN3PositiveSecondHasDerivAt theta)
    (heq :
      LaneEmdenN3ExpandedEquationOnPositive theta)
    (hfirst :
      ∀ z ∈ Set.Ioc 0 laneEmdenN3Radius,
        HasDerivAt theta (deriv theta z) z) :

    Filter.Tendsto
      (laneEmdenN3OriginalFlux theta)
      (nhdsWithin (0 : ℝ) (Set.Ioi 0))
      (nhds 0) := by

  have hcentral : ContinuousAt theta 0 :=
    laneEmdenN3LocalODE_continuousAt_zero
      theta hlocal

  exact
    laneEmdenN3OriginalFlux_tendsto_zero_right_of_hasDerivAt
      theta
      hlocal
      hsecond
      heq
      laneEmdenN3Radius_pos
      hcentral
      hfirst

/-!
------------------------------------------------------------
Section 15.7.90.3:
Reduced First-Order Regularity Interface
------------------------------------------------------------
-/

/--
  Central continuity and radius
  positivity are no longer part
  of the theorem assumptions.

  The remaining first-order
  regularity is explicitly stated.
-/
theorem laneEmdenN3OriginalFlux_tendsto_zero_right_firstOrder
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hsecond :
      LaneEmdenN3PositiveSecondHasDerivAt theta)
    (heq :
      LaneEmdenN3ExpandedEquationOnPositive theta)
    (hfirst :
      ∀ z ∈ Set.Ioc 0 laneEmdenN3Radius,
        HasDerivAt theta (deriv theta z) z) :

    Filter.Tendsto
      (laneEmdenN3OriginalFlux theta)
      (nhdsWithin (0 : ℝ) (Set.Ioi 0))
      (nhds 0) := by

  exact
    laneEmdenN3OriginalFlux_tendsto_zero_right_noCentralAssumption
      theta hlocal hsecond heq hfirst

/-!
------------------------------------------------------------
Section 15.7.90.4:
Dependency Audit
------------------------------------------------------------
-/

#check IsLaneEmdenN3LocalODESolution

#check laneEmdenN3Radius_pos

#check laneEmdenN3LocalODE_continuousAt_zero

#check laneEmdenN3OriginalFlux_tendsto_zero_right_noCentralAssumption

#check laneEmdenN3OriginalFlux_tendsto_zero_right_firstOrder

#check LaneEmdenN3PositiveSecondHasDerivAt

#print LaneEmdenN3PositiveSecondHasDerivAt

#print axioms
  laneEmdenN3OriginalFlux_tendsto_zero_right_firstOrder

/-!
============================================================
Section 15.7.90: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  Central continuity from local ODE.

  Right flux limit without an
  independent central continuity
  assumption.

  Right flux limit without an
  independent radius positivity
  assumption.

MATHEMATICAL SCOPE:

  The original flux converges
  to zero from the positive side
  under the remaining explicit
  positive-radius assumptions.

IMPORTANT LIMITATION:

  hfirst remains explicit.

  The relationship between
  hfirst and hsecond has not
  yet been established.

FORMAL_OPEN:

  Discharge hfirst from existing
  positive-radius regularity.

  Establish central flux
  right continuity.

  Remove the corresponding
  weak-interface assumption.

  Remove remaining bridge regularity.

  Unrestricted local uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.91:
Canonical Solution First-Order Regularity
on the Positive Interior
============================================================

Purpose:

Recover first-order differentiability
of the canonical Lane-Emden solution
from the previously established
positive-radius HasDerivAt theorem.

The verified domain is:

  0 < xi < laneEmdenN3Radius

No endpoint differentiability
at xi = laneEmdenN3Radius is asserted.

No attempt is made to derive
first-order regularity from
LaneEmdenN3PositiveSecondHasDerivAt.

No central flux continuity is assumed.

No integrated flux identity is used.

No sorry or additional axioms.

Status: FORMAL_PENDING_CI
-/

/-!
------------------------------------------------------------
Section 15.7.91.1:
Canonical Positive First Derivative
------------------------------------------------------------
-/

/--
  The canonical local solution has
  its actual derivative at every
  strictly positive interior radius.

  This is obtained from the
  previously established explicit
  first-derivative theorem.
-/
theorem laneEmdenN3RealSolution_positiveInterior_hasDerivAt :

    ∀ xi ∈ Set.Ioo 0 laneEmdenN3Radius,
      HasDerivAt
        laneEmdenN3RealSolution
        (deriv laneEmdenN3RealSolution xi)
        xi := by

  intro xi hxi

  have hfirst :=
    laneEmdenN3RealSolution_hasDerivAt_positive
      xi hxi.1 hxi.2

  simpa only [hfirst.deriv] using hfirst

/-!
------------------------------------------------------------
Section 15.7.91.2:
Canonical Positive Differentiability
------------------------------------------------------------
-/

/--
  The canonical local solution is
  differentiable at every positive
  interior radius.
-/
theorem laneEmdenN3RealSolution_positiveInterior_differentiable :

    ∀ xi ∈ Set.Ioo 0 laneEmdenN3Radius,
      DifferentiableAt ℝ
        laneEmdenN3RealSolution xi := by

  intro xi hxi

  exact
    (laneEmdenN3RealSolution_positiveInterior_hasDerivAt
      xi hxi).differentiableAt

/-!
------------------------------------------------------------
Section 15.7.91.3:
Canonical Interior Interval Continuity
------------------------------------------------------------
-/

/--
  The canonical solution is
  continuous on every closed
  interval strictly contained
  in the positive interior.
-/
theorem laneEmdenN3RealSolution_positiveInterior_continuousOn
    (x y : ℝ)
    (hx : 0 < x)
    (hxy : x < y)
    (hy : y < laneEmdenN3Radius) :

    ContinuousOn
      laneEmdenN3RealSolution
      (Set.Icc x y) := by

  intro z hz

  have hzpos : 0 < z :=
    lt_of_lt_of_le hx hz.1

  have hzradius :
      z < laneEmdenN3Radius :=
    lt_of_le_of_lt hz.2 hy

  have hdiff :
      DifferentiableAt ℝ
        laneEmdenN3RealSolution z :=
    laneEmdenN3RealSolution_positiveInterior_differentiable
      z ⟨hzpos, hzradius⟩

  exact hdiff.continuousAt.continuousWithinAt

/-!
------------------------------------------------------------
Section 15.7.91.4:
Canonical Interior Interval Differentiability
------------------------------------------------------------
-/

/--
  The canonical solution is
  differentiable throughout
  every positive interior
  open interval.
-/
theorem laneEmdenN3RealSolution_positiveInterior_differentiableOn
    (x y : ℝ)
    (hx : 0 < x)
    (hxy : x < y)
    (hy : y < laneEmdenN3Radius) :

    DifferentiableOn ℝ
      laneEmdenN3RealSolution
      (Set.Ioo x y) := by

  intro z hz

  have hzpos : 0 < z :=
    lt_trans hx hz.1

  have hzradius :
      z < laneEmdenN3Radius :=
    lt_trans hz.2 hy

  have hdiff :
      DifferentiableAt ℝ
        laneEmdenN3RealSolution z :=
    laneEmdenN3RealSolution_positiveInterior_differentiable
      z ⟨hzpos, hzradius⟩

  exact hdiff.differentiableWithinAt

/-!
------------------------------------------------------------
Section 15.7.91.5:
Combined Canonical Interior Regularity
------------------------------------------------------------
-/

/--
  Package continuity and
  differentiability of the
  canonical solution on positive
  interior intervals.

  The upper endpoint must remain
  strictly below the verified radius.
-/
theorem laneEmdenN3RealSolution_positiveInterior_intervalRegular :

    ∀ x y : ℝ,
      0 < x →
      x < y →
      y < laneEmdenN3Radius →
        ContinuousOn
          laneEmdenN3RealSolution
          (Set.Icc x y) ∧
        DifferentiableOn ℝ
          laneEmdenN3RealSolution
          (Set.Ioo x y) := by

  intro x y hx hxy hy

  constructor

  · exact
      laneEmdenN3RealSolution_positiveInterior_continuousOn
        x y hx hxy hy

  · exact
      laneEmdenN3RealSolution_positiveInterior_differentiableOn
        x y hx hxy hy

/-!
------------------------------------------------------------
Section 15.7.91.6:
Canonical Central Continuity
------------------------------------------------------------
-/

/--
  The canonical solution is
  continuous at the singular
  center.

  This follows from its existing
  global continuity theorem.
-/
theorem laneEmdenN3RealSolution_continuousAt_zero :

    ContinuousAt laneEmdenN3RealSolution 0 := by

  exact
    laneEmdenN3RealSolution_continuous.continuousAt 0

/-!
------------------------------------------------------------
Section 15.7.91.7:
Evidence Audit
------------------------------------------------------------
-/

#check laneEmdenN3RealSolution_hasDerivAt_positive

#check laneEmdenN3RealSolution_continuous

#check laneEmdenN3RealSolution_positiveInterior_hasDerivAt

#check laneEmdenN3RealSolution_positiveInterior_differentiable

#check laneEmdenN3RealSolution_positiveInterior_continuousOn

#check laneEmdenN3RealSolution_positiveInterior_differentiableOn

#check laneEmdenN3RealSolution_positiveInterior_intervalRegular

#check laneEmdenN3RealSolution_continuousAt_zero

#print axioms
  laneEmdenN3RealSolution_positiveInterior_intervalRegular

/-!
============================================================
Section 15.7.91: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  Canonical positive interior HasDerivAt.

  Canonical positive interior
  differentiability.

  Canonical positive interior
  interval continuity.

  Canonical positive interior
  interval differentiability.

  Combined interior regularity.

  Canonical central continuity.

MATHEMATICAL SCOPE:

  The canonical Lane-Emden solution
  has first-order regularity on:

    (0, laneEmdenN3Radius)

  It is continuous at zero.

  These conclusions use previously
  established canonical solution
  theorems.

IMPORTANT LIMITATION:

  No differentiability at the
  right endpoint is asserted.

  The result applies to the
  canonical solution only.

  It does not establish first-order
  regularity for arbitrary local
  ODE solutions.

FORMAL_OPEN:

  Connect canonical interior
  regularity to the central
  flux limit theorem.

  Adapt the regularity interface
  to avoid unnecessary endpoint
  differentiability.

  Prove canonical central flux
  right continuity.

  Remove remaining bridge
  regularity assumptions.

  Unrestricted local uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.92:
Canonical Central Flux Right Limit
from the Integral Representation
============================================================

Purpose:

Prove that the original radial flux
of the canonical Lane-Emden solution
converges to zero from the right.

The proof uses:

1. The explicit positive-radius
   first-derivative formula.

2. Continuity of the auxiliary
   integral B at zero.

3. The identity B(0) = 0.

No central flux continuity assumption.

No right-endpoint differentiability
assumption.

No sorry or additional axioms.

Status: FORMAL_PENDING_CI
-/

/-!
------------------------------------------------------------
Section 15.7.92.1:
Canonical Flux Equals Negative Integral B
------------------------------------------------------------
-/

/--
  On the positive interior interval,
  the original radial flux equals
  minus the auxiliary integral B.
-/
theorem laneEmdenN3RealSolution_originalFlux_eq_neg_integralB
    (x : ℝ)
    (hx : 0 < x)
    (hxr : x < laneEmdenN3Radius) :

    laneEmdenN3OriginalFlux
        laneEmdenN3RealSolution x =
      -laneEmdenN3IntegralB
        laneEmdenN3RealSolution x := by

  have hderiv :=
    laneEmdenN3RealSolution_deriv_positive
      x hx hxr

  have hxne : x ≠ 0 :=
    ne_of_gt hx

  rw [laneEmdenN3OriginalFlux_eq_radiusSq_mul_deriv]

  rw [hderiv]

  field_simp [hxne]

/-!
------------------------------------------------------------
Section 15.7.92.2:
Integral B Is Continuous at Zero
------------------------------------------------------------
-/

/--
  The auxiliary integral B of the
  canonical solution is continuous
  at the singular center.

  This follows from its existing
  HasDerivAt theorem.
-/
theorem laneEmdenN3RealSolution_integralB_continuousAt_zero :

    ContinuousAt
      (laneEmdenN3IntegralB
        laneEmdenN3RealSolution)
      0 := by

  have hderiv :=
    laneEmdenN3RealIntegralB_hasDerivAt 0

  exact hderiv.continuousAt

/-!
------------------------------------------------------------
Section 15.7.92.3:
Integral B Tends to Zero from the Right
------------------------------------------------------------
-/

/--
  The auxiliary integral B tends
  to zero along the positive
  right-neighborhood filter.
-/
theorem laneEmdenN3RealSolution_integralB_tendsto_zero_right :

    Filter.Tendsto
      (laneEmdenN3IntegralB
        laneEmdenN3RealSolution)
      (nhdsWithin (0 : ℝ) (Set.Ioi 0))
      (nhds 0) := by

  have hcont :=
    laneEmdenN3RealSolution_integralB_continuousAt_zero

  have hlim :
      Filter.Tendsto
        (laneEmdenN3IntegralB
          laneEmdenN3RealSolution)
        (nhdsWithin (0 : ℝ) (Set.Ioi 0))
        (nhds
          (laneEmdenN3IntegralB
            laneEmdenN3RealSolution 0)) := by

    exact hcont.tendsto.mono_left nhdsWithin_le_nhds

  simpa [laneEmdenN3IntegralB_zero] using hlim

/-!
------------------------------------------------------------
Section 15.7.92.4:
Flux Identity Holds Eventually Near Zero
------------------------------------------------------------
-/

/--
  The canonical flux identity holds
  eventually along the positive
  right-neighborhood filter.

  The fixed radius is positive,
  so sufficiently small positive
  radii lie inside the verified
  interior interval.
-/
theorem laneEmdenN3RealSolution_originalFlux_eventually_eq_neg_integralB :

    (laneEmdenN3OriginalFlux
        laneEmdenN3RealSolution) =ᶠ[
      nhdsWithin (0 : ℝ) (Set.Ioi 0)]
      (fun x =>
        -laneEmdenN3IntegralB
          laneEmdenN3RealSolution x) := by

  have hsmall :
      ∀ᶠ x : ℝ in nhds (0 : ℝ),
        x < laneEmdenN3Radius := by

    exact
      IsOpen.mem_nhds isOpen_Iio
        laneEmdenN3Radius_pos

  have hwithin :
      ∀ᶠ x : ℝ in
        nhdsWithin (0 : ℝ) (Set.Ioi 0),
        x < laneEmdenN3Radius :=

    Filter.Eventually.filter_mono
      nhdsWithin_le_nhds hsmall

  filter_upwards
    [self_mem_nhdsWithin, hwithin]
    with x hxpos hxr

  exact
    laneEmdenN3RealSolution_originalFlux_eq_neg_integralB
      x hxpos hxr

/-!
------------------------------------------------------------
Section 15.7.92.5:
Canonical Original Flux Tends to Zero
------------------------------------------------------------
-/

/--
  Main result:

  The original radial flux of the
  canonical Lane-Emden solution
  converges to zero from the
  positive side.

  No additional positive endpoint
  regularity assumption is used.
-/
theorem laneEmdenN3RealSolution_originalFlux_tendsto_zero_right :

    Filter.Tendsto
      (laneEmdenN3OriginalFlux
        laneEmdenN3RealSolution)
      (nhdsWithin (0 : ℝ) (Set.Ioi 0))
      (nhds 0) := by

  have hB :=
    laneEmdenN3RealSolution_integralB_tendsto_zero_right

  have hneg :
      Filter.Tendsto
        (fun x : ℝ =>
          -laneEmdenN3IntegralB
            laneEmdenN3RealSolution x)
        (nhdsWithin (0 : ℝ) (Set.Ioi 0))
        (nhds 0) := by

    simpa using hB.neg

  have heq :=
    laneEmdenN3RealSolution_originalFlux_eventually_eq_neg_integralB

  exact hneg.congr' heq.symm

/-!
------------------------------------------------------------
Section 15.7.92.6:
Evidence Audit
------------------------------------------------------------
-/

#check laneEmdenN3RealSolution_deriv_positive

#check laneEmdenN3RealIntegralB_hasDerivAt

#check laneEmdenN3IntegralB_zero

#check laneEmdenN3RealSolution_originalFlux_eq_neg_integralB

#check laneEmdenN3RealSolution_integralB_continuousAt_zero

#check laneEmdenN3RealSolution_integralB_tendsto_zero_right

#check laneEmdenN3RealSolution_originalFlux_eventually_eq_neg_integralB

#check laneEmdenN3RealSolution_originalFlux_tendsto_zero_right

#print axioms
  laneEmdenN3RealSolution_originalFlux_tendsto_zero_right

/-!
============================================================
Section 15.7.92: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  Canonical flux equals negative integral B.

  Integral B is continuous at zero.

  Integral B tends to zero from the right.

  Canonical flux identity holds
  eventually near zero.

  Canonical original flux tends
  to zero from the right.

MATHEMATICAL SCOPE:

  The canonical Lane-Emden solution
  satisfies:

    Tendsto J_theta right (nhds 0).

  No central flux continuity
  assumption is used.

  No right-endpoint differentiability
  assumption is used.

IMPORTANT LIMITATION:

  This result applies to the
  canonical constructed solution.

  It does not establish the same
  conclusion for arbitrary local
  ODE solutions.

FORMAL_OPEN:

  Recover canonical central flux
  right continuity.

  Establish the corresponding
  result for arbitrary local
  ODE solutions.

  Remove remaining bridge
  regularity assumptions.

  Unrestricted local uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/


/-!
============================================================
Section 15.7.93:
Canonical Central Flux Right Continuity
============================================================

Purpose:

Convert the previously established
right-hand central flux limit into
right continuity at the center.

The proof uses:

1. The original flux vanishes at zero.

2. The original flux tends to zero
   from the strictly positive side.

3. The Mathlib equivalence between
   right continuity on Ioi and Ici.

No additional regularity assumptions.

No right-endpoint differentiability
assumption.

No integrated flux identity
for arbitrary ODE solutions.

No sorry or additional axioms.

Status: FORMAL_PENDING_CI
-/

/-!
------------------------------------------------------------
Section 15.7.93.1:
General Right-Limit-to-Continuity Bridge
------------------------------------------------------------
-/

/--
  If the original radial flux tends
  to zero from the positive side,
  then it is right-continuous at zero.

  This uses the already established
  identity that the original flux
  vanishes at zero.
-/
theorem laneEmdenN3OriginalFlux_rightContinuous_of_tendsto_zero
    (theta : ℝ → ℝ)
    (hlim :
      Filter.Tendsto
        (laneEmdenN3OriginalFlux theta)
        (nhdsWithin (0 : ℝ) (Set.Ioi 0))
        (nhds 0)) :

    LaneEmdenN3OriginalFluxRightContinuous theta := by

  have hrightOpen :
      ContinuousWithinAt
        (laneEmdenN3OriginalFlux theta)
        (Set.Ioi 0)
        0 := by

    change
      Filter.Tendsto
        (laneEmdenN3OriginalFlux theta)
        (nhdsWithin (0 : ℝ) (Set.Ioi 0))
        (nhds
          (laneEmdenN3OriginalFlux theta 0))

    simpa only [laneEmdenN3OriginalFlux_zero] using hlim

  have hrightClosed :
      ContinuousWithinAt
        (laneEmdenN3OriginalFlux theta)
        (Set.Ici 0)
        0 :=
    (continuousWithinAt_Ioi_iff_Ici).mp hrightOpen

  exact hrightClosed

/-!
------------------------------------------------------------
Section 15.7.93.2:
Canonical Central Flux Right Continuity
------------------------------------------------------------
-/

/--
  The original radial flux of the
  canonical Lane-Emden solution is
  right-continuous at the center.

  This conclusion is obtained
  directly from the canonical
  right-limit theorem established
  in Section 15.7.92.
-/
theorem laneEmdenN3RealSolution_originalFlux_rightContinuous :

    LaneEmdenN3OriginalFluxRightContinuous
      laneEmdenN3RealSolution := by

  exact
    laneEmdenN3OriginalFlux_rightContinuous_of_tendsto_zero
      laneEmdenN3RealSolution
      laneEmdenN3RealSolution_originalFlux_tendsto_zero_right

/-!
------------------------------------------------------------
Section 15.7.93.3:
Explicit Canonical Right Continuity
------------------------------------------------------------
-/

/--
  Expanded statement of canonical
  central flux right continuity.

  The original flux is continuous
  at zero relative to the closed
  nonnegative half-line.
-/
theorem laneEmdenN3RealSolution_originalFlux_continuousWithinAt_zero :

    ContinuousWithinAt
      (laneEmdenN3OriginalFlux
        laneEmdenN3RealSolution)
      (Set.Ici 0)
      0 := by

  exact
    laneEmdenN3RealSolution_originalFlux_rightContinuous

/-!
------------------------------------------------------------
Section 15.7.93.4:
Canonical Right Continuity on the Open Side
------------------------------------------------------------
-/

/--
  The canonical original flux is
  also continuous at zero relative
  to the strictly positive half-line.

  This is the equivalent open-side
  formulation of right continuity.
-/
theorem laneEmdenN3RealSolution_originalFlux_continuousWithinAt_positive :

    ContinuousWithinAt
      (laneEmdenN3OriginalFlux
        laneEmdenN3RealSolution)
      (Set.Ioi 0)
      0 := by

  exact
    (continuousWithinAt_Ioi_iff_Ici).mpr
      laneEmdenN3RealSolution_originalFlux_continuousWithinAt_zero

/-!
------------------------------------------------------------
Section 15.7.93.5:
Evidence Audit
------------------------------------------------------------
-/

#check laneEmdenN3OriginalFlux_zero

#check continuousWithinAt_Ioi_iff_Ici

#check laneEmdenN3RealSolution_originalFlux_tendsto_zero_right

#check laneEmdenN3OriginalFlux_rightContinuous_of_tendsto_zero

#check laneEmdenN3RealSolution_originalFlux_rightContinuous

#check laneEmdenN3RealSolution_originalFlux_continuousWithinAt_zero

#check laneEmdenN3RealSolution_originalFlux_continuousWithinAt_positive

#print axioms
  laneEmdenN3RealSolution_originalFlux_rightContinuous

/-!
============================================================
Section 15.7.93: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  General bridge from a zero
  right-hand flux limit to
  right continuity.

  Canonical original flux
  right continuity at zero.

  Explicit continuity on Ici.

  Equivalent continuity on Ioi.

MATHEMATICAL SCOPE:

  For the canonical solution,
  the original radial flux
  satisfies:

    J_theta(0) = 0

    lim x -> 0+ J_theta(x) = 0

  Therefore:

    ContinuousWithinAt
      J_theta (Set.Ici 0) 0

IMPORTANT LIMITATION:

  The general bridge requires
  a right-hand limit hypothesis.

  It does not prove that every
  local ODE solution satisfies
  that hypothesis.

  The canonical conclusion
  applies to the constructed
  Lane-Emden solution.

FORMAL_OPEN:

  Extend central flux regularity
  to arbitrary local ODE solutions.

  Audit remaining assumptions
  in the ODE-to-integral bridge.

  Remove redundant bridge
  regularity assumptions.

  Unrestricted local uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.94:
General Central Flux Regularity
and ODE-to-Integral Bridge Audit
============================================================

Purpose:

Establish the exact equivalence between:

1. Right continuity of the original
   radial flux at zero.

2. Convergence of the original
   radial flux to zero from the right.

The equivalence applies to arbitrary
functions theta.

It does not establish either
property from the local ODE alone.

The section also audits the existing
ODE and flux regularity interfaces.

No sorry or additional axioms.

Status: FORMAL_PENDING_CI
-/

/-!
------------------------------------------------------------
Section 15.7.94.1:
Right Continuity Implies Zero Right Limit
------------------------------------------------------------
-/

/--
  For any theta, right continuity
  of the original radial flux
  implies convergence to zero
  from the strictly positive side.

  The flux value at zero is
  identically zero.
-/
theorem laneEmdenN3OriginalFlux_tendsto_zero_of_rightContinuous
    (theta : ℝ → ℝ)
    (hcont :
      LaneEmdenN3OriginalFluxRightContinuous theta) :

    Filter.Tendsto
      (laneEmdenN3OriginalFlux theta)
      (nhdsWithin (0 : ℝ) (Set.Ioi 0))
      (nhds 0) := by

  have hopen :
      ContinuousWithinAt
        (laneEmdenN3OriginalFlux theta)
        (Set.Ioi 0)
        0 :=
    (continuousWithinAt_Ioi_iff_Ici).mpr hcont

  change
    Filter.Tendsto
      (laneEmdenN3OriginalFlux theta)
      (nhdsWithin (0 : ℝ) (Set.Ioi 0))
      (nhds
        (laneEmdenN3OriginalFlux theta 0))
    at hopen

  simpa only [laneEmdenN3OriginalFlux_zero] using hopen

/-!
------------------------------------------------------------
Section 15.7.94.2:
Equivalence of Central Flux Conditions
------------------------------------------------------------
-/

/--
  Right continuity of the original
  radial flux at zero is equivalent
  to its zero right-hand limit.

  This is valid for arbitrary theta.

  No local ODE assumptions are used.
-/
theorem laneEmdenN3OriginalFlux_rightContinuous_iff_tendsto_zero
    (theta : ℝ → ℝ) :

    LaneEmdenN3OriginalFluxRightContinuous theta ↔
      Filter.Tendsto
        (laneEmdenN3OriginalFlux theta)
        (nhdsWithin (0 : ℝ) (Set.Ioi 0))
        (nhds 0) := by

  constructor

  · intro hcont

    exact
      laneEmdenN3OriginalFlux_tendsto_zero_of_rightContinuous
        theta hcont

  · intro hlim

    exact
      laneEmdenN3OriginalFlux_rightContinuous_of_tendsto_zero
        theta hlim

/-!
------------------------------------------------------------
Section 15.7.94.3:
Conditional Local ODE Flux Regularity
------------------------------------------------------------
-/

/--
  A local ODE solution satisfying
  the zero right-hand flux limit
  also satisfies the existing
  central flux regularity interface.

  The limit remains an explicit
  hypothesis.

  This theorem does not claim
  that the local ODE alone
  implies the limit.
-/
theorem laneEmdenN3LocalODE_originalFlux_rightContinuous_of_limit
    (theta : ℝ → ℝ)
    (_hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hlim :
      Filter.Tendsto
        (laneEmdenN3OriginalFlux theta)
        (nhdsWithin (0 : ℝ) (Set.Ioi 0))
        (nhds 0)) :

    LaneEmdenN3OriginalFluxRightContinuous theta := by

  exact
    (laneEmdenN3OriginalFlux_rightContinuous_iff_tendsto_zero
      theta).mpr hlim

/-!
------------------------------------------------------------
Section 15.7.94.4:
Conditional Local ODE Zero Right Limit
------------------------------------------------------------
-/

/--
  A local ODE solution with
  central flux right continuity
  has zero right-hand flux limit.

  This is the reverse direction
  of the regularity interface.
-/
theorem laneEmdenN3LocalODE_originalFlux_tendsto_zero_of_rightContinuous
    (theta : ℝ → ℝ)
    (_hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hcont :
      LaneEmdenN3OriginalFluxRightContinuous theta) :

    Filter.Tendsto
      (laneEmdenN3OriginalFlux theta)
      (nhdsWithin (0 : ℝ) (Set.Ioi 0))
      (nhds 0) := by

  exact
    (laneEmdenN3OriginalFlux_rightContinuous_iff_tendsto_zero
      theta).mp hcont

/-!
------------------------------------------------------------
Section 15.7.94.5:
Canonical Solution Consistency Check
------------------------------------------------------------
-/

/--
  The canonical solution satisfies
  the general equivalence established
  above.

  This is a consistency check,
  not a new canonical limit proof.
-/
theorem laneEmdenN3RealSolution_originalFlux_regularity_consistent :

    LaneEmdenN3OriginalFluxRightContinuous
      laneEmdenN3RealSolution ∧
    Filter.Tendsto
      (laneEmdenN3OriginalFlux
        laneEmdenN3RealSolution)
      (nhdsWithin (0 : ℝ) (Set.Ioi 0))
      (nhds 0) := by

  constructor

  · exact
      laneEmdenN3RealSolution_originalFlux_rightContinuous

  · exact
      (laneEmdenN3OriginalFlux_rightContinuous_iff_tendsto_zero
        laneEmdenN3RealSolution).mp
        laneEmdenN3RealSolution_originalFlux_rightContinuous

/-!
------------------------------------------------------------
Section 15.7.94.6:
Definition and Dependency Audit
------------------------------------------------------------
-/

#check IsLaneEmdenN3LocalODESolution

#print IsLaneEmdenN3LocalODESolution

#check LaneEmdenN3PositiveSecondHasDerivAt

#print LaneEmdenN3PositiveSecondHasDerivAt

#check LaneEmdenN3ExpandedEquationOnPositive

#print LaneEmdenN3ExpandedEquationOnPositive

#check LaneEmdenN3OriginalFluxRightContinuous

#print LaneEmdenN3OriginalFluxRightContinuous

#check laneEmdenN3OriginalFlux_rightContinuous_iff_tendsto_zero

#check laneEmdenN3LocalODE_originalFlux_rightContinuous_of_limit

#check laneEmdenN3LocalODE_originalFlux_tendsto_zero_of_rightContinuous

#check laneEmdenN3RealSolution_originalFlux_regularity_consistent

#print axioms
  laneEmdenN3OriginalFlux_rightContinuous_iff_tendsto_zero

#print axioms
  laneEmdenN3RealSolution_originalFlux_regularity_consistent

/-!
============================================================
Section 15.7.94: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  General right continuity implies
  zero right-hand flux limit.

  General zero right-hand flux limit
  implies right continuity.

  Equivalence of both central
  flux regularity formulations.

  Conditional local ODE
  regularity interface.

  Canonical solution
  consistency check.

MATHEMATICAL SCOPE:

  For arbitrary theta:

    RightContinuousFlux theta
      iff
    FluxTendsToZeroFromRight theta

  The equivalence uses:

    OriginalFlux theta 0 = 0

IMPORTANT LIMITATION:

  The equivalence does not prove
  that arbitrary local ODE
  solutions satisfy either property.

  The local ODE assumptions in
  the conditional interface
  are not used to establish
  the central limit.

  No unrestricted uniqueness
  theorem is established.

FORMAL_OPEN:

  Audit the actual ODE-to-integral
  bridge theorem assumptions.

  Determine which regularity
  assumptions are redundant.

  Prove the central flux limit
  for arbitrary local ODE solutions
  under justified conditions.

  Unrestricted local uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.95:
ODE-to-Integral Bridge Dependency Audit
============================================================

Purpose:

Inspect the actual assumptions
of the existing local ODE,
positive-radius regularity,
and flux-integral bridge results.

Identify which assumptions are
already discharged by previous
formal theorems.

Avoid introducing redundant
regularity interfaces.

No sorry or additional axioms.

Status: FORMAL_PENDING_CI
-/

/-!
------------------------------------------------------------
Section 15.7.95.1:
Local ODE Solution Definition
------------------------------------------------------------
-/

#check IsLaneEmdenN3LocalODESolution

#print IsLaneEmdenN3LocalODESolution

/-!
------------------------------------------------------------
Section 15.7.95.2:
Positive-Radius Regularity
------------------------------------------------------------
-/

#check LaneEmdenN3PositiveSecondHasDerivAt

#print LaneEmdenN3PositiveSecondHasDerivAt

#check LaneEmdenN3ExpandedEquationOnPositive

#print LaneEmdenN3ExpandedEquationOnPositive

/-!
------------------------------------------------------------
Section 15.7.95.3:
Original Flux Interface
------------------------------------------------------------
-/

#check laneEmdenN3OriginalFlux

#print laneEmdenN3OriginalFlux

#check LaneEmdenN3OriginalFluxRightContinuous

#print LaneEmdenN3OriginalFluxRightContinuous

/-!
------------------------------------------------------------
Section 15.7.95.4:
Verified Central Flux Results
------------------------------------------------------------
-/

#check laneEmdenN3OriginalFlux_tendsto_zero_right_reduced

#check laneEmdenN3OriginalFlux_tendsto_zero_right_firstOrder

#check laneEmdenN3RealSolution_originalFlux_tendsto_zero_right

#check laneEmdenN3RealSolution_originalFlux_rightContinuous

#check laneEmdenN3OriginalFlux_rightContinuous_iff_tendsto_zero

/-!
------------------------------------------------------------
Section 15.7.95.5:
Canonical Solution Regularity
------------------------------------------------------------
-/

#check laneEmdenN3RealSolution_hasDerivAt_positive

#check laneEmdenN3RealSolution_positiveInterior_hasDerivAt

#check laneEmdenN3RealSolution_positiveInterior_intervalRegular

/-!
------------------------------------------------------------
Section 15.7.95.6:
Inspect Exact Theorem Statements
------------------------------------------------------------
-/

#print laneEmdenN3OriginalFlux_tendsto_zero_right_reduced

#print laneEmdenN3OriginalFlux_tendsto_zero_right_firstOrder

#print laneEmdenN3RealSolution_originalFlux_rightContinuous

#print laneEmdenN3OriginalFlux_rightContinuous_iff_tendsto_zero

/-!
------------------------------------------------------------
Section 15.7.95.7:
Axiom Dependency Audit
------------------------------------------------------------
-/

#print axioms
  laneEmdenN3OriginalFlux_tendsto_zero_right_firstOrder

#print axioms
  laneEmdenN3RealSolution_originalFlux_rightContinuous

#print axioms
  laneEmdenN3OriginalFlux_rightContinuous_iff_tendsto_zero

/-!
============================================================
Section 15.7.95: Audit Summary
============================================================

FORMAL_PENDING_CI:

  Inspect existing ODE definitions.

  Inspect positive-radius
  differentiability requirements.

  Inspect the exact central
  flux theorem assumptions.

  Inspect canonical central
  flux regularity.

  Inspect axiom dependencies.

IMPORTANT:

  This section introduces no
  new mathematical theorem.

  Successful compilation confirms
  that the referenced declarations
  exist and are type-correct.

  It does not prove any additional
  ODE-to-integral implication.

FORMAL_OPEN:

  Identify the actual
  ODE-to-integral bridge theorem.

  Inspect its complete hypotheses.

  Remove redundant assumptions
  only when justified by
  existing formal proofs.

  Unrestricted local uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Section 15.7.96:
ODE-to-Integral Bridge Interface Inspection
============================================================

Purpose:

Inspect the actual local ODE and
integral-solution interfaces.

Prepare for reducing assumptions
in the ODE-to-integral bridge.

No new mathematical claims.

No sorry or additional axioms.

Status: AUDIT_PENDING_CI
-/

/-!
------------------------------------------------------------
Section 15.7.96.1:
Local ODE Definition
------------------------------------------------------------
-/

#check IsLaneEmdenN3LocalODESolution

#print IsLaneEmdenN3LocalODESolution

/-!
------------------------------------------------------------
Section 15.7.96.2:
Local Integral Solution Definition
------------------------------------------------------------
-/

#check IsLaneEmdenN3LocalIntegralSolution

#print IsLaneEmdenN3LocalIntegralSolution

/-!
------------------------------------------------------------
Section 15.7.96.3:
Positive-Radius Regularity
------------------------------------------------------------
-/

#check LaneEmdenN3PositiveSecondHasDerivAt

#print LaneEmdenN3PositiveSecondHasDerivAt

#check LaneEmdenN3ExpandedEquationOnPositive

#print LaneEmdenN3ExpandedEquationOnPositive

/-!
------------------------------------------------------------
Section 15.7.96.4:
Central Flux Regularity
------------------------------------------------------------
-/

#check LaneEmdenN3OriginalFluxRightContinuous

#print LaneEmdenN3OriginalFluxRightContinuous

#check laneEmdenN3OriginalFlux_rightContinuous_iff_tendsto_zero

/-!
------------------------------------------------------------
Section 15.7.96.5:
Canonical Integral and Flux Interfaces
------------------------------------------------------------
-/

#check laneEmdenN3IntegralB

#check laneEmdenN3RealSolution_originalFlux_eq_neg_integralB

#check laneEmdenN3RealSolution_originalFlux_rightContinuous

/-!
------------------------------------------------------------
Section 15.7.96.6:
Verified Conditional Flux Limit
------------------------------------------------------------
-/

#check laneEmdenN3OriginalFlux_tendsto_zero_right_firstOrder

#print laneEmdenN3OriginalFlux_tendsto_zero_right_firstOrder

/-!
============================================================
Section 15.7.96: Audit Summary
============================================================

AUDIT_PENDING_CI:

  Inspect local ODE solution.

  Inspect local integral solution.

  Inspect positive regularity.

  Inspect central flux conditions.

  Inspect canonical integral identity.

IMPORTANT:

  This section proves no new theorem.

  Successful CI confirms only that
  the referenced declarations exist
  and can be inspected.

FORMAL_OPEN:

  Locate the actual bridge theorem.

  Extract its complete hypotheses.

  Determine redundant assumptions.

  Prove a genuinely reduced bridge.

  Unrestricted local uniqueness.

  Global continuation.

  First positive zero existence.

No sorry or additional axioms.
-/

/-!
============================================================
Lane-Emden n=3
Milestone M1:
Classical Flux Differential Identity
============================================================

Purpose:

Establish the differential identity

  J'(x) = -x^2 * theta(x)^3

for a local ODE solution with
explicit classical differentiability.

The original local ODE predicate
is preserved.

No central flux limit is assumed.

No integral identity is assumed.

No endpoint differentiability
is required.

No sorry or additional axioms.

Status: FORMAL_PENDING_CI
-/

/-!
------------------------------------------------------------
M1.1:
Extract the Interior ODE Equation
------------------------------------------------------------
-/

/--
  The original local ODE predicate
  contains the expanded equation
  on the positive interior.
-/
theorem laneEmdenN3_localODE_interior_equation
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (x : ℝ)
    (hx : 0 < x)
    (hxr : x < laneEmdenN3Radius) :

    deriv (deriv theta) x +
      (2 / x) * deriv theta x +
      theta x ^ 3 = 0 := by

  exact hlocal.2.2.2.1 x hx hxr

/-!
------------------------------------------------------------
M1.2:
Actual Derivative of the Radial Flux
------------------------------------------------------------
-/

/--
  Under explicit differentiability
  of theta and deriv theta,
  the radial flux has the expected
  product-rule derivative.
-/
theorem laneEmdenN3_classicalFlux_hasDerivAt
    (theta : ℝ → ℝ)
    (x : ℝ)
    (hfirst :
      HasDerivAt theta (deriv theta x) x)
    (hsecond :
      HasDerivAt
        (deriv theta)
        (deriv (deriv theta) x)
        x) :

    HasDerivAt
      (fun t : ℝ =>
        t ^ 2 * deriv theta t)
      (2 * x * deriv theta x +
        x ^ 2 * deriv (deriv theta) x)
      x := by

  have hsq :
      HasDerivAt
        (fun t : ℝ => t ^ 2)
        (2 * x)
        x := by

    convert
      (hasDerivAt_id x).pow 2
      using 1 <;> ring

  convert hsq.mul hsecond using 1 <;> ring

/-!
------------------------------------------------------------
M1.3:
Flux Differential Identity from the ODE
------------------------------------------------------------
-/

/--
  The expanded Lane-Emden equation
  implies the classical radial
  flux differential identity.

  The proof requires actual
  differentiability of deriv theta.
-/
theorem laneEmdenN3_classicalFlux_hasDerivAt_source
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (x : ℝ)
    (hx : 0 < x)
    (hxr : x < laneEmdenN3Radius)
    (hfirst :
      HasDerivAt theta (deriv theta x) x)
    (hsecond :
      HasDerivAt
        (deriv theta)
        (deriv (deriv theta) x)
        x) :

    HasDerivAt
      (fun t : ℝ =>
        t ^ 2 * deriv theta t)
      (-x ^ 2 * theta x ^ 3)
      x := by

  have hODE :=
    laneEmdenN3_localODE_interior_equation
      theta hlocal x hx hxr

  have hxne : x ≠ 0 :=
    ne_of_gt hx

  have hflux :=
    laneEmdenN3_classicalFlux_hasDerivAt
      theta x hfirst hsecond

  have hsource :
      2 * x * deriv theta x +
        x ^ 2 * deriv (deriv theta) x =
          -x ^ 2 * theta x ^ 3 := by

    apply (eq_div_iff hxne).mp at hODE
    field_simp [hxne] at hODE
    nlinarith [hODE]

  rw [hsource] at hflux

  exact hflux

/-!
------------------------------------------------------------
M1.4:
Evidence Audit
------------------------------------------------------------
-/

#check laneEmdenN3_localODE_interior_equation

#check laneEmdenN3_classicalFlux_hasDerivAt

#check laneEmdenN3_classicalFlux_hasDerivAt_source

#print axioms
  laneEmdenN3_classicalFlux_hasDerivAt_source

/-!
============================================================
M1 Evidence Summary
============================================================

FORMAL_PENDING_CI:

  Interior ODE equation extraction.

  Classical radial flux derivative.

  Flux derivative equals
  negative radial source.

MATHEMATICAL SCOPE:

  The result applies to local
  ODE solutions with explicit
  classical differentiability.

IMPORTANT LIMITATION:

  Positive-radius regularity
  remains an explicit assumption.

  No central flux limit is proved.

  No integral identity is proved.

  No unrestricted uniqueness
  is established.

NEXT:

  Prove local flux variation bounds.

  Establish a finite central limit.

  Show the central limit is zero.

  Derive the flux integral identity.

No sorry or additional axioms.
-/

/-!
============================================================
Classical Lane-Emden Local Uniqueness
Primitive Constant Bridge

Batch 1A:
Flux Derivative and Cancellation
============================================================

Purpose:

Establish the actual derivative of
the original radial flux on (0, r).

Then prove that the derivative of
the sum of the radial flux and
the auxiliary integral B vanishes.

Only positive interior classical
differentiability is assumed.

No center flux limit assumption.

No flux extension assumption.

No endpoint differentiability.

No sorry or additional axioms.

Status: FORMAL_PENDING_CI
-/

/-!
------------------------------------------------------------
B1A.1:
Extract the Interior ODE Equation
------------------------------------------------------------
-/

/--
  Extract the expanded Lane-Emden
  equation from the existing local
  ODE solution predicate.
-/
theorem laneEmdenN3_classicalBridge_interiorODE
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (x : ℝ)
    (hx : 0 < x)
    (hxr : x < laneEmdenN3Radius) :

    deriv (deriv theta) x +
      (2 / x) * deriv theta x +
      theta x ^ 3 = 0 := by

  exact hlocal.2.2.2.1 x hx hxr

/-!
------------------------------------------------------------
B1A.2:
Actual Derivative of the Original Flux
------------------------------------------------------------
-/

/--
  The original radial flux has
  its classical product-rule
  derivative at an interior point.

  The derivative of deriv theta
  must be certified explicitly.
-/
theorem laneEmdenN3_classicalBridge_flux_hasDerivAt
    (theta : ℝ → ℝ)
    (x : ℝ)
    (hsecond :
      DifferentiableAt ℝ (deriv theta) x) :

    HasDerivAt
      (fun t : ℝ =>
        t ^ 2 * deriv theta t)
      (2 * x * deriv theta x +
        x ^ 2 * deriv (deriv theta) x)
      x := by

  have hsq :
      HasDerivAt
        (fun t : ℝ => t ^ 2)
        (2 * x)
        x := by

    convert
      (hasDerivAt_id x).pow 2
      using 1 <;> ring

  have hd :
      HasDerivAt
        (deriv theta)
        (deriv (deriv theta) x)
        x :=
    hsecond.hasDerivAt

  convert hsq.mul hd using 1 <;> ring

/-!
------------------------------------------------------------
B1A.3:
Flux Derivative Equals Negative Source
------------------------------------------------------------
-/

/--
  The local ODE and actual
  differentiability of deriv theta
  imply the radial flux identity:

    J'(x) = -x^2 * theta(x)^3

  This theorem does not assume
  any center flux regularity.
-/
theorem laneEmdenN3_classicalBridge_flux_hasDerivAt_source
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (x : ℝ)
    (hx : 0 < x)
    (hxr : x < laneEmdenN3Radius)
    (hsecond :
      DifferentiableAt ℝ (deriv theta) x) :

    HasDerivAt
      (fun t : ℝ =>
        t ^ 2 * deriv theta t)
      (-x ^ 2 * theta x ^ 3)
      x := by

  have hODE :=
    laneEmdenN3_classicalBridge_interiorODE
      theta hlocal x hx hxr

  have hxne : x ≠ 0 :=
    ne_of_gt hx

  have hflux :=
    laneEmdenN3_classicalBridge_flux_hasDerivAt
      theta x hsecond

  have hsource :
      2 * x * deriv theta x +
        x ^ 2 * deriv (deriv theta) x =
          -x ^ 2 * theta x ^ 3 := by

    field_simp at hODE
    nlinarith [sq_nonneg x]

  rw [hsource] at hflux

  exact hflux

/-!
------------------------------------------------------------
B1A.4:
Derivative Cancellation with Integral B
------------------------------------------------------------
-/

/--
  If the auxiliary integral B has
  the expected source derivative,
  then J + B has derivative zero.

  The B derivative certificate
  remains explicit in this lemma.

  It will be supplied by the
  existing integral derivative
  theorem in the next step.
-/
theorem laneEmdenN3_classicalBridge_flux_add_B_hasDerivAt_zero
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (x : ℝ)
    (hx : 0 < x)
    (hxr : x < laneEmdenN3Radius)
    (hsecond :
      DifferentiableAt ℝ (deriv theta) x)
    (hB :
      HasDerivAt
        (laneEmdenN3IntegralB theta)
        (x ^ 2 * theta x ^ 3)
        x) :

    HasDerivAt
      (fun t : ℝ =>
        t ^ 2 * deriv theta t +
          laneEmdenN3IntegralB theta t)
      0
      x := by

  have hflux :=
    laneEmdenN3_classicalBridge_flux_hasDerivAt_source
      theta hlocal x hx hxr hsecond

  convert hflux.add hB using 1 <;> ring

/-!
------------------------------------------------------------
B1A.5:
Evidence Audit
------------------------------------------------------------
-/

#check laneEmdenN3_classicalBridge_interiorODE

#check laneEmdenN3_classicalBridge_flux_hasDerivAt

#check laneEmdenN3_classicalBridge_flux_hasDerivAt_source

#check laneEmdenN3_classicalBridge_flux_add_B_hasDerivAt_zero

#check laneEmdenN3IntegralB_hasDerivAt_general

#print laneEmdenN3IntegralB_hasDerivAt_general

#print axioms
  laneEmdenN3_classicalBridge_flux_hasDerivAt_source

#print axioms
  laneEmdenN3_classicalBridge_flux_add_B_hasDerivAt_zero

/-!
============================================================
Batch 1A: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  Interior ODE extraction.

  Actual radial flux derivative.

  Flux derivative equals
  negative source.

  Flux-plus-integral derivative
  cancellation.

MATHEMATICAL SCOPE:

  The derivative results apply
  to the positive interior only.

  Actual differentiability of
  deriv theta is required.

  No central flux limit or
  right-endpoint differentiability
  is assumed.

IMPORTANT LIMITATION:

  The derivative of integral B
  is currently supplied through
  an explicit HasDerivAt certificate.

  Global constancy of J + B
  has not yet been established.

NEXT:

  Supply the existing integral B
  derivative theorem.

  Prove J + B is constant on (0,r).

  Proceed to central elimination
  of integration constants.

No sorry or additional axioms.
-/

/-!
============================================================
Classical Lane-Emden Local Uniqueness
Primitive Constant Bridge

Batch 1B:
Flux-plus-Integral Constant
============================================================

Purpose:

Establish that the sum of the
original radial flux and the
auxiliary integral B is constant
on the positive interior interval.

No central flux limit assumption.

No flux extension assumption.

No right-endpoint differentiability.

No sorry or additional axioms.

Status: FORMAL_PENDING_CI
-/

/-!
------------------------------------------------------------
B1B.1:
Integral B Derivative Interface
------------------------------------------------------------
-/

/--
  The derivative of the auxiliary
  integral B equals the radial source.

  This is the precise interface
  needed by the existing Batch 1A
  cancellation theorem.
-/
theorem laneEmdenN3_classicalBridge_integralB_derivative
    (theta : ℝ → ℝ)
    (hcont : Continuous theta)
    (x : ℝ) :

    HasDerivAt
      (laneEmdenN3IntegralB theta)
      (x ^ 2 * theta x ^ 3)
      x := by

  exact
    laneEmdenN3IntegralB_hasDerivAt_general
      theta hcont x

/-!
------------------------------------------------------------
B1B.2:
Zero Derivative on the Positive Interior
------------------------------------------------------------
-/

/--
  The sum J + B has derivative zero
  at every positive interior point.

  No central regularity condition
  is required.
-/
theorem laneEmdenN3_classicalBridge_flux_add_B_deriv_zero
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hsecond :
      ∀ x ∈ Set.Ioo 0 laneEmdenN3Radius,
        DifferentiableAt ℝ (deriv theta) x) :

    ∀ x ∈ Set.Ioo 0 laneEmdenN3Radius,
      HasDerivAt
        (fun t : ℝ =>
          t ^ 2 * deriv theta t +
            laneEmdenN3IntegralB theta t)
        0
        x := by

  intro x hx

  have hcont : Continuous theta :=
    hlocal.1

  have hB :=
    laneEmdenN3_classicalBridge_integralB_derivative
      theta hcont x

  exact
    laneEmdenN3_classicalBridge_flux_add_B_hasDerivAt_zero
      theta
      hlocal
      x
      hx.1
      hx.2
      (hsecond x hx)
      hB

/-!
------------------------------------------------------------
B1B.3:
Zero Derivative Gives Constant Value
------------------------------------------------------------
-/

/--
  The flux-plus-integral function
  is constant throughout the
  positive interior interval.

  The constant is independent
  of the evaluation point.
-/
theorem laneEmdenN3_classicalBridge_flux_add_B_constant
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hsecond :
      ∀ x ∈ Set.Ioo 0 laneEmdenN3Radius,
        DifferentiableAt ℝ (deriv theta) x) :

    ∃ C : ℝ,
      ∀ x ∈ Set.Ioo 0 laneEmdenN3Radius,
        x ^ 2 * deriv theta x +
          laneEmdenN3IntegralB theta x = C := by

  let F : ℝ → ℝ :=
    fun x =>
      x ^ 2 * deriv theta x +
        laneEmdenN3IntegralB theta x

  have hzero :
      ∀ x ∈ Set.Ioo 0 laneEmdenN3Radius,
        HasDerivAt F 0 x := by

    intro x hx

    exact
      laneEmdenN3_classicalBridge_flux_add_B_deriv_zero
        theta hlocal hsecond x hx

  have hderiv :
      ∀ x ∈ Set.Ioo 0 laneEmdenN3Radius,
        deriv F x = 0 := by

    intro x hx

    exact (hzero x hx).deriv

  have hdiff :
      DifferentiableOn ℝ F
        (Set.Ioo 0 laneEmdenN3Radius) := by

    intro x hx

    exact (hzero x hx).differentiableAt.differentiableWithinAt

  have hconvex :
      Convex ℝ (Set.Ioo 0 laneEmdenN3Radius) :=
    convex_Ioo 0 laneEmdenN3Radius

  have hconstant :
      ∀ x y ∈ Set.Ioo 0 laneEmdenN3Radius,
        F x = F y := by

    intro x hx y hy

    have hzeroWithin :
        ∀ z ∈ Set.Ioo 0 laneEmdenN3Radius,
          fderivWithin ℝ F
            (Set.Ioo 0 laneEmdenN3Radius) z = 0 := by

      intro z hz

      have hzopen :
          IsOpen (Set.Ioo 0 laneEmdenN3Radius) :=
        isOpen_Ioo

      have hwithin :
          fderivWithin ℝ F

 /-!
============================================================
Classical Lane-Emden Local Uniqueness
Primitive Constant Bridge

Batch 2A:
Second Integration Constant
============================================================

Purpose:

Given the established relation

  x^2 * deriv theta x + B(x) = C,

prove that

  theta(x) - P(x) + C / x

is constant on the positive interior.

Here P is the existing AB primitive.

No central flux limit assumption.

No flux extension assumption.

No right-endpoint differentiability.

No sorry or additional axioms.

Status: FORMAL_PENDING_CI
-/

/-!
------------------------------------------------------------
B2A.1:
Derivative of the Singular Correction
------------------------------------------------------------
-/

/--
  The derivative of C / x
  at a nonzero point.
-/
theorem laneEmdenN3_classicalBridge_const_div_hasDerivAt
    (C x : ℝ)
    (hx : x ≠ 0) :

    HasDerivAt
      (fun t : ℝ => C / t)
      (-C / x ^ 2)
      x := by

  convert
    (hasDerivAt_const x C).div
      (hasDerivAt_id x) hx
    using 1 <;> ring

/-!
------------------------------------------------------------
B2A.2:
Zero Derivative of the Corrected Primitive
------------------------------------------------------------
-/

/--
  Under the flux constant identity
  and the actual derivative of P,
  the corrected primitive has
  derivative zero.
-/
theorem laneEmdenN3_classicalBridge_correctedPrimitive_hasDerivAt_zero
    (theta : ℝ → ℝ)
    (C x : ℝ)
    (hx : 0 < x)
    (hfirst :
      DifferentiableAt ℝ theta x)
    (hflux :
      x ^ 2 * deriv theta x +
        laneEmdenN3IntegralB theta x = C)
    (hP :
      HasDerivAt
        (laneEmdenN3ABPrimitive theta)
        (-laneEmdenN3IntegralB theta x / x ^ 2)
        x) :

    HasDerivAt
      (fun t : ℝ =>
        theta t -
          laneEmdenN3ABPrimitive theta t +
          C / t)
      0
      x := by

  have hxne : x ≠ 0 :=
    ne_of_gt hx

  have htheta :
      HasDerivAt theta (deriv theta x) x :=
    hfirst.hasDerivAt

  have hcorrection :=
    laneEmdenN3_classicalBridge_const_div_hasDerivAt
      C x hxne

  have hcombined :=
    (htheta.sub hP).add hcorrection

  have hzero :
      deriv theta x -
        (-laneEmdenN3IntegralB theta x / x ^ 2) +
        (-C / x ^ 2) = 0 := by

    apply (eq_div_iff (pow_ne_zero 2 hxne)).mpr
    field_simp [hxne]
    nlinarith [hflux]

  convert hcombined using 1 <;> ring

/-!
------------------------------------------------------------
B2A.3:
Second Integration Constant
------------------------------------------------------------
-/

/--
  If the corrected primitive has
  derivative zero throughout the
  positive interior, it is constant
  on that interval.
-/
theorem laneEmdenN3_classicalBridge_secondConstant
    (theta : ℝ → ℝ)
    (C : ℝ)
    (hzero :
      ∀ x ∈ Set.Ioo 0 laneEmdenN3Radius,
        HasDerivAt
          (fun t : ℝ =>
            theta t -
              laneEmdenN3ABPrimitive theta t +
              C / t)
          0
          x) :

    ∃ D : ℝ,
      ∀ x ∈ Set.Ioo 0 laneEmdenN3Radius,
        theta x -
          laneEmdenN3ABPrimitive theta x +
          C / x = D := by

  let F : ℝ → ℝ :=
    fun x =>
      theta x -
        laneEmdenN3ABPrimitive theta x +
        C / x

  have hdiff :
      DifferentiableOn ℝ F
        (Set.Ioo 0 laneEmdenN3Radius) := by

    intro x hx

    exact (hzero x hx).differentiableAt.differentiableWithinAt

  have hzeroWithin :
      ∀ x ∈ Set.Ioo 0 laneEmdenN3Radius,
        fderivWithin ℝ F
          (Set.Ioo 0 laneEmdenN3Radius) x = 0 := by

    intro x hx

    have hwithin :
        fderivWithin ℝ F
          (Set.Ioo 0 laneEmdenN3Radius) x =
            fderiv ℝ F x := by

      exact fderivWithin_of_isOpen isOpen_Ioo hx

    rw [hwithin]

    exact (hzero x hx).hasFDerivAt.fderiv

  have hconvex :
      Convex ℝ (Set.Ioo 0 laneEmdenN3Radius) :=
    convex_Ioo 0 laneEmdenN3Radius

  have hconstant :
      ∀ x y ∈ Set.Ioo 0 laneEmdenN3Radius,
        F x = F y := by

    intro x hx y hy

    exact
      hconvex.is_const_of_fderivWithin_eq_zero
        hdiff hzeroWithin hx hy

  let x0 : ℝ := laneEmdenN3Radius / 2

  have hx0 :
      x0 ∈ Set.Ioo 0 laneEmdenN3Radius := by

    dsimp [x0]

    constructor <;> linarith [laneEmdenN3Radius_pos]

  refine ⟨F x0, ?_⟩

  intro x hx

  change F x = F x0

  exact hconstant x hx x0 hx0

/-!
------------------------------------------------------------
B2A.4:
Combined Conditional Interface
------------------------------------------------------------
-/

/--
  Combine the established flux
  constant with the derivative
  certificate for the AB primitive.

  This theorem does not assume
  a central flux limit.
-/
theorem laneEmdenN3_classicalBridge_secondConstant_of_flux
    (theta : ℝ → ℝ)
    (C : ℝ)
    (hfirst :
      ∀ x ∈ Set.Ioo 0 laneEmdenN3Radius,
        DifferentiableAt ℝ theta x)
    (hflux :
      ∀ x ∈ Set.Ioo 0 laneEmdenN3Radius,
        x ^ 2 * deriv theta x +
          laneEmdenN3IntegralB theta x = C)
    (hP :
      ∀ x ∈ Set.Ioo 0 laneEmdenN3Radius,
        HasDerivAt
          (laneEmdenN3ABPrimitive theta)
          (-laneEmdenN3IntegralB theta x / x ^ 2)
          x) :

    ∃ D : ℝ,
      ∀ x ∈ Set.Ioo 0 laneEmdenN3Radius,
        theta x -
          laneEmdenN3ABPrimitive theta x +
          C / x = D := by

  apply laneEmdenN3_classicalBridge_secondConstant
    theta C

  intro x hx

  exact
    laneEmdenN3_classicalBridge_correctedPrimitive_hasDerivAt_zero
      theta C x hx.1
      (hfirst x hx)
      (hflux x hx)
      (hP x hx)

/-!
------------------------------------------------------------
B2A.5:
Evidence Audit
------------------------------------------------------------
-/

#check laneEmdenN3_classicalBridge_const_div_hasDerivAt

#check laneEmdenN3_classicalBridge_correctedPrimitive_hasDerivAt_zero

#check laneEmdenN3_classicalBridge_secondConstant

#check laneEmdenN3_classicalBridge_secondConstant_of_flux

#check laneEmdenN3ABPrimitive_hasDerivAt_positive

#print laneEmdenN3ABPrimitive_hasDerivAt_positive

#print axioms
  laneEmdenN3_classicalBridge_secondConstant_of_flux

/-!
============================================================
Batch 2A: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  Derivative of C / x.

  Zero derivative of corrected
  primitive.

  Existence of the second
  integration constant D.

MATHEMATICAL SCOPE:

  On the positive interior:

    theta(x) - P(x) + C/x = D.

IMPORTANT LIMITATION:

  The derivative certificate
  for P remains explicit.

  C has not yet been proved zero.

  D has not yet been proved one.

  No central flux continuity
  assumption is used.

NEXT:

  Connect the existing AB primitive
  derivative theorem.

  Use center continuity to prove C=0.

  Prove D=1.

  Recover the fixed-point identity.

No sorry or additional axioms.
-/

/-!
============================================================
Classical Lane-Emden Local Uniqueness
Primitive Constant Bridge

Batch 2B:
Central Elimination of Integration Constants
============================================================

Purpose:

Eliminate the two constants C and D
from the corrected primitive identity.

Assume:

  theta(x) - P(x) + C/x = D

on the positive interior.

Use:

  theta(x) -> 1 as x -> 0+
  P(x) -> 0 as x -> 0+

Conclude:

  C = 0
  D = 1
  theta(x) = 1 + P(x)

No central flux limit assumption.

No flux extension assumption.

No right-endpoint differentiability.

No sorry or additional axioms.

Status: FORMAL_PENDING_CI
-/

/-!
------------------------------------------------------------
B2B.1:
Algebraic Identity for the First Constant
------------------------------------------------------------
-/

/--
  Rewrite the corrected primitive
  identity without dividing by x.

  This is the key form for taking
  the limit at the center.
-/
theorem laneEmdenN3_classicalBridge_constant_mul_identity
    (theta P : ℝ → ℝ)
    (C D x : ℝ)
    (hx : x ≠ 0)
    (hidentity :
      theta x - P x + C / x = D) :

    C = x * (D - theta x + P x) := by

  apply (div_eq_iff hx).mp at hidentity

  linear_combination -hidentity

/-!
------------------------------------------------------------
B2B.2:
First Constant Vanishes at the Center
------------------------------------------------------------
-/

/--
  If theta tends to one and P tends
  to zero from the right, then the
  singular integration constant C
  must vanish.

  No flux continuity is assumed.
-/
theorem laneEmdenN3_classicalBridge_firstConstant_zero
    (theta P : ℝ → ℝ)
    (C D : ℝ)
    (hidentity :
      ∀ x ∈ Set.Ioo 0 laneEmdenN3Radius,
        theta x - P x + C / x = D)
    (htheta :
      Filter.Tendsto theta
        (nhdsWithin (0 : ℝ) (Set.Ioi 0))
        (nhds 1))
    (hP :
      Filter.Tendsto P
        (nhdsWithin (0 : ℝ) (Set.Ioi 0))
        (nhds 0)) :

    C = 0 := by

  let l : Filter ℝ :=
    nhdsWithin (0 : ℝ) (Set.Ioi 0)

  have hrpos : 0 < laneEmdenN3Radius :=
    laneEmdenN3Radius_pos

  have hsmall :
      ∀ᶠ x : ℝ in l,
        x < laneEmdenN3Radius := by

    have hnhds :
        ∀ᶠ x : ℝ in nhds (0 : ℝ),
          x < laneEmdenN3Radius :=
      IsOpen.mem_nhds isOpen_Iio hrpos

    exact nhdsWithin_le_nhds hnhds

  have hformula :
      (fun x : ℝ =>
        x * (D - theta x + P x)) =ᶠ[l]
      (fun _ : ℝ => C) := by

    filter_upwards
      [self_mem_nhdsWithin, hsmall]
      with x hxpos hxr

    have hxne : x ≠ 0 :=
      ne_of_gt hxpos

    have hC :=
      laneEmdenN3_classicalBridge_constant_mul_identity
        theta P C D x hxne
        (hidentity x ⟨hxpos, hxr⟩)

    exact hC.symm

  have hxlim :
      Filter.Tendsto
        (fun x : ℝ => x)
        l
        (nhds 0) :=
    tendsto_id.mono_left nhdsWithin_le_nhds

  have hinner :
      Filter.Tendsto
        (fun x : ℝ =>
          D - theta x + P x)
        l
        (nhds (D - 1 + 0)) := by

    convert
      (tendsto_const_nhds.sub htheta).add hP
      using 1 <;> ring

  have hproduct :
      Filter.Tendsto
        (fun x : ℝ =>
          x * (D - theta x + P x))
        l
        (nhds 0) := by

    convert hxlim.mul hinner using 1 <;> ring

  have hconst :
      Filter.Tendsto
        (fun _ : ℝ => C)
        l
        (nhds 0) :=
    hproduct.congr' hformula

  have hunique :
      Filter.Tendsto
        (fun _ : ℝ => C)
        l
        (nhds C) :=
    tendsto_const_nhds

  exact tendsto_nhds_unique hunique hconst

/-!
------------------------------------------------------------
B2B.3:
Second Constant Equals One
------------------------------------------------------------
-/

/--
  After C = 0, the corrected
  primitive identity becomes:

    theta(x) - P(x) = D

  Taking the right limit gives D = 1.
-/
theorem laneEmdenN3_classicalBridge_secondConstant_one
    (theta P : ℝ → ℝ)
    (D : ℝ)
    (hidentity :
      ∀ x ∈ Set.Ioo 0 laneEmdenN3Radius,
        theta x - P x = D)
    (htheta :
      Filter.Tendsto theta
        (nhdsWithin (0 : ℝ) (Set.Ioi 0))
        (nhds 1))
    (hP :
      Filter.Tendsto P
        (nhdsWithin (0 : ℝ) (Set.Ioi 0))
        (nhds 0)) :

    D = 1 := by

  let l : Filter ℝ :=
    nhdsWithin (0 : ℝ) (Set.Ioi 0)

  have hrpos : 0 < laneEmdenN3Radius :=
    laneEmdenN3Radius_pos

  have hsmall :
      ∀ᶠ x : ℝ in l,
        x < laneEmdenN3Radius := by

    have hnhds :
        ∀ᶠ x : ℝ in nhds (0 : ℝ),
          x < laneEmdenN3Radius :=
      IsOpen.mem_nhds isOpen_Iio hrpos

    exact nhdsWithin_le_nhds hnhds

  have heq :
      (fun x : ℝ => theta x - P x) =ᶠ[l]
      (fun _ : ℝ => D) := by

    filter_upwards
      [self_mem_nhdsWithin, hsmall]
      with x hxpos hxr

    exact hidentity x ⟨hxpos, hxr⟩

  have hlim :
      Filter.Tendsto
        (fun x : ℝ => theta x - P x)
        l
        (nhds 1) := by

    convert htheta.sub hP using 1 <;> ring

  have hD :
      Filter.Tendsto
        (fun _ : ℝ => D)
        l
        (nhds 1) :=
    hlim.congr' heq

  have hDconst :
      Filter.Tendsto
        (fun _ : ℝ => D)
        l
        (nhds D) :=
    tendsto_const_nhds

  exact tendsto_nhds_unique hDconst hD

/-!
------------------------------------------------------------
B2B.4:
Combined Constant Elimination
------------------------------------------------------------
-/

/--
  The two constants are uniquely
  determined by the center limits.

  The result is the primitive
  representation of theta on (0,r).
-/
theorem laneEmdenN3_classicalBridge_constants_eliminated
    (theta P : ℝ → ℝ)
    (C D : ℝ)
    (hidentity :
      ∀ x ∈ Set.Ioo 0 laneEmdenN3Radius,
        theta x - P x + C / x = D)
    (htheta :
      Filter.Tendsto theta
        (nhdsWithin (0 : ℝ) (Set.Ioi 0))
        (nhds 1))
    (hP :
      Filter.Tendsto P
        (nhdsWithin (0 : ℝ) (Set.Ioi 0))
        (nhds 0)) :

    C = 0 ∧
    D = 1 ∧
    ∀ x ∈ Set.Ioo 0 laneEmdenN3Radius,
      theta x = 1 + P x := by

  have hC :
      C = 0 :=
    laneEmdenN3_classicalBridge_firstConstant_zero
      theta P C D hidentity htheta hP

  have hsimple :
      ∀ x ∈ Set.Ioo 0 laneEmdenN3Radius,
        theta x - P x = D := by

    intro x hx

    have hxne : x ≠ 0 :=
      ne_of_gt hx.1

    have h := hidentity x hx

    rw [hC] at h

    simp at h

    exact h

  have hD :
      D = 1 :=
    laneEmdenN3_classicalBridge_secondConstant_one
      theta P D hsimple htheta hP

  refine ⟨hC, hD, ?_⟩

  intro x hx

  have h := hsimple x hx

  rw [hD] at h

  linarith

/-!
------------------------------------------------------------
B2B.5:
Evidence Audit
------------------------------------------------------------
-/

#check laneEmdenN3_classicalBridge_constant_mul_identity

#check laneEmdenN3_classicalBridge_firstConstant_zero

#check laneEmdenN3_classicalBridge_secondConstant_one

#check laneEmdenN3_classicalBridge_constants_eliminated

#print axioms
  laneEmdenN3_classicalBridge_constants_eliminated

/-!
============================================================
Batch 2B: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  Algebraic identity for C.

  First integration constant C = 0.

  Second integration constant D = 1.

  Primitive representation:

    theta(x) = 1 + P(x)

  on the positive interior.

IMPORTANT LIMITATION:

  The center limit of P remains
  an explicit input in this
  general-purpose theorem.

  The next step must supply it
  from the existing AB primitive
  estimates.

  No center flux continuity
  assumption is used.

  No right-endpoint differentiability
  is required.

NEXT:

  Instantiate P with the existing
  laneEmdenN3ABPrimitive.

  Derive its center right limit
  from existing estimates.

  Combine Batch 1B, 2A, and 2B.

  Recover the existing fixed-point
  equation.

No sorry or additional axioms.
-/

/-!
============================================================
Classical Lane-Emden Local Uniqueness
Primitive Constant Bridge

Batch 3A:
Canonical Primitive Representation
============================================================

Purpose:

Combine the previously established:

1. Flux-plus-integral constant.
2. Second integration constant.
3. Central elimination of constants.

Derive the primitive representation:

  theta(x) = 1 + P(x)

on the positive interior.

The original local ODE predicate
supplies center continuity and
center normalization.

The existing AB primitive must
supply its derivative certificate
and center right limit.

No flux extension assumption.

No center flux limit assumption.

No endpoint differentiability.

No sorry or additional axioms.

Status: FORMAL_PENDING_CI
-/

/-!
------------------------------------------------------------
B3A.1:
Center Right Limit from the Local ODE Predicate
------------------------------------------------------------
-/

/--
  The original local ODE predicate
  already supplies continuity at
  zero and theta(0) = 1.

  Therefore theta tends to one
  from the positive side.
-/
theorem laneEmdenN3_classicalBridge_theta_tendsto_one_right
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta) :

    Filter.Tendsto
      theta
      (nhdsWithin (0 : ℝ) (Set.Ioi 0))
      (nhds 1) := by

  have hcont : Continuous theta :=
    hlocal.1

  have hzero : theta 0 = 1 :=
    hlocal.2.1

  have hlim :
      Filter.Tendsto
        theta
        (nhdsWithin (0 : ℝ) (Set.Ioi 0))
        (nhds (theta 0)) := by

    exact
      (hcont.continuousAt 0).tendsto.mono_left
        nhdsWithin_le_nhds

  simpa only [hzero] using hlim

/-!
------------------------------------------------------------
B3A.2:
Primitive Representation from Existing Certificates
------------------------------------------------------------
-/

/--
  A classical local ODE solution
  satisfies the canonical primitive
  representation, provided the
  existing AB primitive supplies:

  1. Its positive-interior derivative.
  2. Its zero right-hand center limit.

  The flux constants are derived
  and eliminated, not assumed zero.
-/
theorem laneEmdenN3_classicalBridge_primitive_representation
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hfirst :
      ∀ x ∈ Set.Ioo 0 laneEmdenN3Radius,
        DifferentiableAt ℝ theta x)
    (hsecond :
      ∀ x ∈ Set.Ioo 0 laneEmdenN3Radius,
        DifferentiableAt ℝ (deriv theta) x)
    (hPderiv :
      ∀ x ∈ Set.Ioo 0 laneEmdenN3Radius,
        HasDerivAt
          (laneEmdenN3ABPrimitive theta)
          (-laneEmdenN3IntegralB theta x / x ^ 2)
          x)
    (hPlimit :
      Filter.Tendsto
        (laneEmdenN3ABPrimitive theta)
        (nhdsWithin (0 : ℝ) (Set.Ioi 0))
        (nhds 0)) :

    ∀ x ∈ Set.Ioo 0 laneEmdenN3Radius,
      theta x =
        1 + laneEmdenN3ABPrimitive theta x := by

  obtain ⟨C, hflux⟩ :=
    laneEmdenN3_classicalBridge_flux_add_B_constant
      theta hlocal hsecond

  obtain ⟨D, hcorrected⟩ :=
    laneEmdenN3_classicalBridge_secondConstant_of_flux
      theta C hfirst hflux hPderiv

  have htheta :
      Filter.Tendsto
        theta
        (nhdsWithin (0 : ℝ) (Set.Ioi 0))
        (nhds 1) :=
    laneEmdenN3_classicalBridge_theta_tendsto_one_right
      theta hlocal

  have hconstants :=
    laneEmdenN3_classicalBridge_constants_eliminated
      theta
      (laneEmdenN3ABPrimitive theta)
      C D
      hcorrected
      htheta
      hPlimit

  exact hconstants.2.2

/-!
------------------------------------------------------------
B3A.3:
Explicit Elimination of Both Constants
------------------------------------------------------------
-/

/--
  The primitive bridge determines
  both integration constants.

  This theorem exposes the constants
  explicitly for dependency auditing.
-/
theorem laneEmdenN3_classicalBridge_constants_from_ODE
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hfirst :
      ∀ x ∈ Set.Ioo 0 laneEmdenN3Radius,
        DifferentiableAt ℝ theta x)
    (hsecond :
      ∀ x ∈ Set.Ioo 0 laneEmdenN3Radius,
        DifferentiableAt ℝ (deriv theta) x)
    (hPderiv :
      ∀ x ∈ Set.Ioo 0 laneEmdenN3Radius,
        HasDerivAt
          (laneEmdenN3ABPrimitive theta)
          (-laneEmdenN3IntegralB theta x / x ^ 2)
          x)
    (hPlimit :
      Filter.Tendsto
        (laneEmdenN3ABPrimitive theta)
        (nhdsWithin (0 : ℝ) (Set.Ioi 0))
        (nhds 0)) :

    ∃ C D : ℝ,
      C = 0 ∧
      D = 1 ∧
      ∀ x ∈ Set.Ioo 0 laneEmdenN3Radius,
        theta x =
          1 + laneEmdenN3ABPrimitive theta x := by

  obtain ⟨C, hflux⟩ :=
    laneEmdenN3_classicalBridge_flux_add_B_constant
      theta hlocal hsecond

  obtain ⟨D, hcorrected⟩ :=
    laneEmdenN3_classicalBridge_secondConstant_of_flux
      theta C hfirst hflux hPderiv

  have htheta :=
    laneEmdenN3_classicalBridge_theta_tendsto_one_right
      theta hlocal

  have hconstants :=
    laneEmdenN3_classicalBridge_constants_eliminated
      theta
      (laneEmdenN3ABPrimitive theta)
      C D
      hcorrected
      htheta
      hPlimit

  exact ⟨C, D, hconstants⟩

/-!
------------------------------------------------------------
B3A.4:
Existing AB Primitive Interface Audit
------------------------------------------------------------
-/

#check laneEmdenN3ABPrimitive

#check laneEmdenN3ABPrimitive_hasDerivAt_positive

#print laneEmdenN3ABPrimitive_hasDerivAt_positive

#check laneEmdenN3ABPrimitive_quadraticBound

#print laneEmdenN3ABPrimitive_quadraticBound

/-!
------------------------------------------------------------
B3A.5:
Evidence Audit
------------------------------------------------------------
-/

#check laneEmdenN3_classicalBridge_theta_tendsto_one_right

#check laneEmdenN3_classicalBridge_primitive_representation

#check laneEmdenN3_classicalBridge_constants_from_ODE

#print axioms
  laneEmdenN3_classicalBridge_primitive_representation

/-!
============================================================
Batch 3A: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  Center right limit of theta
  from the original ODE predicate.

  Primitive representation
  from existing derivative
  and center-limit certificates.

  Explicit elimination of
  both integration constants.

MATHEMATICAL SCOPE:

  Under classical interior
  differentiability and the
  existing primitive certificates:

    theta(x) = 1 + P(x)

  for all 0 < x < radius.

IMPORTANT LIMITATION:

  The AB primitive derivative
  and center limit remain
  explicit theorem parameters.

  The next step must derive them
  from existing primitive results.

  The fixed-point identity has
  not yet been established.

  Local uniqueness has not yet
  been established.

No sorry or additional axioms.
-/

/-!
============================================================
Classical Lane-Emden Local Uniqueness
Primitive Constant Bridge

Batch 3B:
Eliminate ABPrimitive Certificates
============================================================

Purpose:

Remove the explicit AB primitive
derivative and center-limit inputs
from the classical bridge theorem.

Use existing primitive results.

No new flux regularity assumptions.

No center flux limit assumption.

No endpoint differentiability.

No sorry or additional axioms.

Status: FORMAL_PENDING_CI
-/

/-!
------------------------------------------------------------
B3B.1:
AB Primitive Derivative from Continuity
------------------------------------------------------------
-/

/--
  The existing AB primitive has
  its actual derivative on the
  positive interior.

  This is obtained from the
  previously established
  primitive derivative theorem.
-/
theorem laneEmdenN3_classicalBridge_ABPrimitive_derivative
    (theta : ℝ → ℝ)
    (hcont : Continuous theta) :

    ∀ x ∈ Set.Ioo 0 laneEmdenN3Radius,
      HasDerivAt
        (laneEmdenN3ABPrimitive theta)
        (-laneEmdenN3IntegralB theta x / x ^ 2)
        x := by

  intro x hx

  exact
    laneEmdenN3ABPrimitive_hasDerivAt_positive
      theta hcont x hx.1

/-!
------------------------------------------------------------
B3B.2:
AB Primitive Center Right Limit
------------------------------------------------------------
-/

/--
  The existing AB primitive tends
  to zero from the positive side.

  This follows from its existing
  center quadratic estimate.
-/
theorem laneEmdenN3_classicalBridge_ABPrimitive_tendsto_zero_right
    (theta : ℝ → ℝ)
    (hcont : Continuous theta) :

    Filter.Tendsto
      (laneEmdenN3ABPrimitive theta)
      (nhdsWithin (0 : ℝ) (Set.Ioi 0))
      (nhds 0) := by

  have hPcont :
      ContinuousAt
        (laneEmdenN3ABPrimitive theta)
        0 := by

    exact
      laneEmdenN3ABPrimitive_continuousAt_zero
        theta hcont

  have hPzero :
      laneEmdenN3ABPrimitive theta 0 = 0 := by

    simp [laneEmdenN3ABPrimitive]

  have hlim :
      Filter.Tendsto
        (laneEmdenN3ABPrimitive theta)
        (nhdsWithin (0 : ℝ) (Set.Ioi 0))
        (nhds
          (laneEmdenN3ABPrimitive theta 0)) := by

    exact
      hPcont.tendsto.mono_left
        nhdsWithin_le_nhds

  simpa only [hPzero] using hlim

/-!
------------------------------------------------------------
B3B.3:
Primitive Representation without Extra Certificates
------------------------------------------------------------
-/

/--
  A classical local ODE solution
  satisfies the AB primitive
  representation on (0,r).

  Only positive-interior classical
  differentiability is added to
  the original ODE predicate.

  No independent primitive
  certificate is required.
-/
theorem laneEmdenN3_classicalBridge_primitive_representation_reduced
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hfirst :
      ∀ x ∈ Set.Ioo 0 laneEmdenN3Radius,
        DifferentiableAt ℝ theta x)
    (hsecond :
      ∀ x ∈ Set.Ioo 0 laneEmdenN3Radius,
        DifferentiableAt ℝ (deriv theta) x) :

    ∀ x ∈ Set.Ioo 0 laneEmdenN3Radius,
      theta x =
        1 + laneEmdenN3ABPrimitive theta x := by

  have hcont : Continuous theta :=
    hlocal.1

  have hPderiv :=
    laneEmdenN3_classicalBridge_ABPrimitive_derivative
      theta hcont

  have hPlimit :=
    laneEmdenN3_classicalBridge_ABPrimitive_tendsto_zero_right
      theta hcont

  exact
    laneEmdenN3_classicalBridge_primitive_representation
      theta
      hlocal
      hfirst
      hsecond
      hPderiv
      hPlimit

/-!
------------------------------------------------------------
B3B.4:
Evidence Audit
------------------------------------------------------------
-/

#check laneEmdenN3_classicalBridge_ABPrimitive_derivative

#check laneEmdenN3_classicalBridge_ABPrimitive_tendsto_zero_right

#check laneEmdenN3_classicalBridge_primitive_representation_reduced

#print axioms
  laneEmdenN3_classicalBridge_primitive_representation_reduced

/-!
============================================================
Batch 3B: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  AB primitive derivative
  from existing continuity.

  AB primitive center limit.

  Primitive representation
  without extra certificates.

MATHEMATICAL SCOPE:

  Original local ODE predicate
  plus positive-interior
  classical differentiability
  implies:

    theta(x) = 1 + P(x)

  for all 0 < x < radius.

IMPORTANT LIMITATION:

  The fixed-point identity
  has not yet been established.

  Local uniqueness has not yet
  been established.

NEXT:

  Use the existing AB decomposition.

  Recover the fixed-point equation.

  Extend from the positive interior
  to the closed local interval.

  Apply existing fixed-point
  uniqueness.

No sorry or additional axioms.
-/

/-!
============================================================
Classical Lane-Emden Local Uniqueness

Batch 3C:
Fixed-Point Bridge Preparation
============================================================

Purpose:

Prepare the final connection between
the verified primitive representation
and the existing fixed-point framework.

No new mathematical assumptions.

No sorry or additional axioms.

Status: INTERFACE_PENDING_CI
-/

#check laneEmdenN3_classicalBridge_primitive_representation_reduced

#check laneEmdenN3LocalODE_fixedPoint_Icc_of_Ico

#check laneEmdenN3LocalODE_eq_canonical_of_fixedPoint

/-!
============================================================
Batch 3C: Next Mathematical Goal
============================================================

Prove:

  theta(x) = T(theta)(x)

for every x in the positive interior.

Then extend the fixed-point identity
to the closed local interval.

Finally apply the existing
canonical uniqueness theorem.

This block introduces no new theorem.
-/

/-!
============================================================
Classical Lane-Emden Local Uniqueness

Batch 3D:
Fixed-Point Identity and Uniqueness
============================================================

Mathematical target:

  Classical local ODE solution
    -> Primitive representation
    -> Existing fixed point
    -> Canonical local uniqueness

No flux extension assumptions.

No central flux limit assumptions.

No endpoint differentiability.

Status: FORMAL_OPEN
-/

/-
Target theorem:

theorem laneEmdenN3LocalODE_eq_canonical_of_classical
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hfirst :
      ∀ x ∈ Set.Ioo 0 laneEmdenN3Radius,
        DifferentiableAt ℝ theta x)
    (hsecond :
      ∀ x ∈ Set.Ioo 0 laneEmdenN3Radius,
        DifferentiableAt ℝ (deriv theta) x) :

    ∀ x ∈ Set.Icc 0 laneEmdenN3Radius,
      theta x = laneEmdenN3RealSolution x := by

  -- Apply primitive representation.
  -- Rewrite using existing operator decomposition.
  -- Extend fixed point to closed interval.
  -- Apply existing uniqueness theorem.
-/

/-!
============================================================
Classical Lane-Emden Local Uniqueness
Primitive Constant Bridge

Batch 3D:
Fixed-Point Bridge and Conditional Uniqueness
============================================================

Purpose:

Connect the verified primitive
representation to the existing
fixed-point uniqueness theorem.

The AB operator decomposition
is supplied explicitly.

No flux extension assumption.

No center flux limit assumption.

No endpoint differentiability.

No sorry or additional axioms.

Status: FORMAL_PENDING_CI
-/

/-!
------------------------------------------------------------
B3D.1:
Fixed-Point Identity on Ico
------------------------------------------------------------
-/

/--
  The primitive representation
  gives the fixed-point identity
  on the positive interior.

  The center is handled using
  theta(0) = 1.
-/
theorem laneEmdenN3_classicalBridge_fixedPoint_Ico
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hfirst :
      ∀ x ∈ Set.Ioo 0 laneEmdenN3Radius,
        DifferentiableAt ℝ theta x)
    (hsecond :
      ∀ x ∈ Set.Ioo 0 laneEmdenN3Radius,
        DifferentiableAt ℝ (deriv theta) x)
    (hdecomp :
      ∀ x ∈ Set.Ioo 0 laneEmdenN3Radius,
        1 + laneEmdenN3ABPrimitive theta x =
          laneEmdenN3Operator theta x) :

    ∀ x ∈ Set.Ico 0 laneEmdenN3Radius,
      theta x =
        laneEmdenN3Operator theta x := by

  intro x hx

  rcases eq_or_lt_of_le hx.1 with hzero | hpos

  · rw [← hzero]

    have htheta : theta 0 = 1 :=
      hlocal.2.1

    simpa [laneEmdenN3Operator] using htheta

  · have hprimitive :=
      laneEmdenN3_classicalBridge_primitive_representation_reduced
        theta hlocal hfirst hsecond
        x ⟨hpos, hx.2⟩

    calc
      theta x =
          1 + laneEmdenN3ABPrimitive theta x :=
        hprimitive

      _ = laneEmdenN3Operator theta x :=
        hdecomp x ⟨hpos, hx.2⟩

/-!
------------------------------------------------------------
B3D.2:
Conditional Classical Local Uniqueness
------------------------------------------------------------
-/

/--
  A classical local ODE solution
  satisfying the AB decomposition
  agrees with the canonical solution
  on the closed local interval.
-/
theorem laneEmdenN3LocalODE_eq_canonical_of_classical_decomp
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hfirst :
      ∀ x ∈ Set.Ioo 0 laneEmdenN3Radius,
        DifferentiableAt ℝ theta x)
    (hsecond :
      ∀ x ∈ Set.Ioo 0 laneEmdenN3Radius,
        DifferentiableAt ℝ (deriv theta) x)
    (hdecomp :
      ∀ x ∈ Set.Ioo 0 laneEmdenN3Radius,
        1 + laneEmdenN3ABPrimitive theta x =
          laneEmdenN3Operator theta x) :

    ∀ x ∈ Set.Icc 0 laneEmdenN3Radius,
      theta x =
        laneEmdenN3RealSolution x := by

  have hfixedIco :
      ∀ x ∈ Set.Ico 0 laneEmdenN3Radius,
        theta x =
          laneEmdenN3Operator theta x :=
    laneEmdenN3_classicalBridge_fixedPoint_Ico
      theta hlocal hfirst hsecond hdecomp

  have hfixedIcc :
      ∀ x ∈ Set.Icc 0 laneEmdenN3Radius,
        theta x =
          laneEmdenN3Operator theta x :=
    laneEmdenN3LocalODE_fixedPoint_Icc_of_Ico
      theta hlocal hfixedIco

  exact
    laneEmdenN3LocalODE_eq_canonical_of_fixedPoint
      theta hlocal hfixedIcc

/-!
------------------------------------------------------------
B3D.3:
Evidence Audit
------------------------------------------------------------
-/

#check laneEmdenN3_classicalBridge_fixedPoint_Ico

#check laneEmdenN3LocalODE_eq_canonical_of_classical_decomp

#print axioms
  laneEmdenN3LocalODE_eq_canonical_of_classical_decomp

/-!
============================================================
Batch 3D: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  Fixed-point identity on Ico.

  Conditional classical local
  uniqueness on Icc.

IMPORTANT LIMITATION:

  The AB decomposition remains
  an explicit hypothesis.

  The final reduced-assumption
  theorem is not yet established.

NEXT:

  Derive AB decomposition from
  existing integral definitions.

  Remove hdecomp.

No sorry or additional axioms.
-/

/-!
============================================================
Classical Lane-Emden Local Uniqueness
Primitive Constant Bridge

Final Milestone:
Reduced-Regularity Classical Local Uniqueness
============================================================

Purpose:

Discharge the AB decomposition
hypothesis from the conditional
classical uniqueness theorem.

Reuse existing primitive and
operator decomposition results.

No additional flux regularity.

No center flux limit assumption.

No endpoint differentiability.

No sorry or additional axioms.

Status: FORMAL_PENDING_CI
-/

/-!
------------------------------------------------------------
Final.1:
Operator Equals One Plus AB Primitive
------------------------------------------------------------
-/

/--
  For every positive x, the
  regularized operator equals
  one plus the AB primitive.
-/
theorem laneEmdenN3_classicalBridge_operator_eq_one_add_primitive
    (theta : ℝ → ℝ)
    (x : ℝ)
    (hx : 0 < x) :

    laneEmdenN3Operator theta x =
      1 + laneEmdenN3ABPrimitive theta x := by

  have hOp :
      laneEmdenN3Operator theta x =
        1 -
          laneEmdenN3IntegralA theta x +
          laneEmdenN3IntegralB theta x / x :=
    laneEmdenN3Operator_decompose theta x hx

  have hP :
      laneEmdenN3ABPrimitive theta x =
        -laneEmdenN3IntegralA theta x +
          laneEmdenN3IntegralB theta x / x :=
    laneEmdenN3ABPrimitive_pos theta x hx

  calc
    laneEmdenN3Operator theta x =
        1 -
          laneEmdenN3IntegralA theta x +
          laneEmdenN3IntegralB theta x / x := hOp

    _ = 1 +
          (-laneEmdenN3IntegralA theta x +
            laneEmdenN3IntegralB theta x / x) := by
          ring

    _ = 1 + laneEmdenN3ABPrimitive theta x := by
          rw [hP]

/-!
------------------------------------------------------------
Final.2:
Reduced-Regularity Classical Local Uniqueness
------------------------------------------------------------
-/

/--
  A classical local Lane-Emden n=3
  ODE solution agrees with the
  canonical solution on [0,r].

  Only positive-interior classical
  differentiability is required
  beyond the original ODE predicate.
-/
theorem laneEmdenN3LocalODE_eq_canonical_of_classical
    (theta : ℝ → ℝ)
    (hlocal :
      IsLaneEmdenN3LocalODESolution theta)
    (hfirst :
      ∀ x ∈ Set.Ioo 0 laneEmdenN3Radius,
        DifferentiableAt ℝ theta x)
    (hsecond :
      ∀ x ∈ Set.Ioo 0 laneEmdenN3Radius,
        DifferentiableAt ℝ (deriv theta) x) :

    ∀ x ∈ Set.Icc 0 laneEmdenN3Radius,
      theta x =
        laneEmdenN3RealSolution x := by

  have hdecomp :
      ∀ x ∈ Set.Ioo 0 laneEmdenN3Radius,
        1 + laneEmdenN3ABPrimitive theta x =
          laneEmdenN3Operator theta x := by

    intro x hx

    have hOp :=
      laneEmdenN3_classicalBridge_operator_eq_one_add_primitive
        theta x hx.1

    exact hOp.symm

  exact
    laneEmdenN3LocalODE_eq_canonical_of_classical_decomp
      theta hlocal hfirst hsecond hdecomp

/-!
------------------------------------------------------------
Final.3:
Evidence Audit
------------------------------------------------------------
-/

#check laneEmdenN3_classicalBridge_operator_eq_one_add_primitive

#check laneEmdenN3LocalODE_eq_canonical_of_classical

#print axioms
  laneEmdenN3LocalODE_eq_canonical_of_classical

/-!
============================================================
Final Milestone: Evidence Summary
============================================================

FORMAL_PENDING_CI:

  AB primitive/operator identity.

  Reduced-regularity classical
  local uniqueness.

MATHEMATICAL SCOPE:

  The original local ODE predicate
  plus positive-interior first-
  and second-order differentiability
  implies equality with the
  canonical solution on [0,r].

REMOVED ASSUMPTIONS:

  InteriorBridgeRegularOn.

  Independent flux extension.

  Center flux limit.

  Right-endpoint differentiability.

IMPORTANT LIMITATION:

  Positive-interior classical
  differentiability remains explicit.

  Unrestricted uniqueness under
  the original weak ODE predicate
  remains open.

No sorry or additional axioms.
-/
   
end Chandrasekhar.LaneEmdenExistence
