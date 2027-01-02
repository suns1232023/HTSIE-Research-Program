/-
  Chandrasekhar/LaneEmdenODE.lean
  =================================

  Lane-Emden n=3 ODE Analysis

  Purpose:

  Establish the basic formal interface for the
  n=3 Lane-Emden differential equation.

  This module extracts the differential equation
  and central boundary conditions from the
  existing IsLaneEmdenSolution definition.

  Evidence classification:

    [FORMAL_DEF]
      Mathematical definitions and proof goals.

    [FORMAL_PENDING_CI]
      Completed proof scripts awaiting compilation.

    [FORMAL_OPEN]
      Existence and regularity results not yet proved.

  No sorry or additional axioms are introduced.
-/

import Chandrasekhar.Math
import Mathlib.Tactic

namespace Chandrasekhar.LaneEmdenODE

/-!
============================================================
Section 1: n=3 Lane-Emden Equation
============================================================

For n=3, the expanded Lane-Emden equation is

  xi^2 * theta''
    + 2*xi*theta'
    + xi^2*theta^3 = 0.

The equation is considered at positive xi.
-/

/--
  The n=3 Lane-Emden equation on the
  positive radial domain.

  [FORMAL_DEF]
-/
def LaneEmdenN3Equation
    (theta : ℝ → ℝ)
    (xi : ℝ) : Prop :=

  LaneEmdenEq 3 theta xi

/-!
============================================================
Section 2: Extracting the Boundary Conditions
============================================================

The central boundary conditions are:

  theta(0) = 1
  theta'(0) = 0.
-/

/--
  Every n=3 Lane-Emden solution satisfies
  the central boundary conditions.

  [FORMAL_PENDING_CI]
-/
theorem n3_solution_boundary_conditions
    (theta : ℝ → ℝ)
    (h : IsLaneEmdenSolution 3 theta) :

    LaneEmdenBC theta := by

  exact h.1

/--
  Every n=3 Lane-Emden solution has
  normalized central value theta(0) = 1.

  [FORMAL_PENDING_CI]
-/
theorem n3_solution_central_value
    (theta : ℝ → ℝ)
    (h : IsLaneEmdenSolution 3 theta) :

    theta 0 = 1 := by

  exact h.1.1

/--
  Every n=3 Lane-Emden solution has
  zero first derivative at the center.

  [FORMAL_PENDING_CI]
-/
theorem n3_solution_central_derivative
    (theta : ℝ → ℝ)
    (h : IsLaneEmdenSolution 3 theta) :

    deriv theta 0 = 0 := by

  exact h.1.2

/-!
============================================================
Section 3: Equation at Positive Radius
============================================================

A solution satisfies the Lane-Emden equation
at every strictly positive radial coordinate.
-/

/--
  Extract the n=3 Lane-Emden equation
  from the solution predicate.

  [FORMAL_PENDING_CI]
-/
theorem n3_solution_equation
    (theta : ℝ → ℝ)
    (xi : ℝ)
    (h : IsLaneEmdenSolution 3 theta)
    (hxi : 0 < xi) :

    LaneEmdenN3Equation theta xi := by

  exact h.2 xi hxi

/--
  A solution satisfies the expanded
  differential equation at positive xi.

  [FORMAL_PENDING_CI]
-/
theorem n3_solution_expanded_equation
    (theta : ℝ → ℝ)
    (xi : ℝ)
    (h : IsLaneEmdenSolution 3 theta)
    (hxi : 0 < xi) :

    xi ^ 2 * deriv (deriv theta) xi +
    2 * xi * deriv theta xi +
    xi ^ 2 * theta xi ^ (3 : ℝ) = 0 := by

  have heq :
      LaneEmdenEq 3 theta xi :=
    h.2 xi hxi

  exact heq.2

/-!
============================================================
Section 4: Local Existence Goal
============================================================

The preceding theorems extract consequences
of an assumed Lane-Emden solution.

They do not establish that such a solution exists.

The next research objective is to establish
a solution near the singular center xi = 0.
-/

/--
  Local existence goal near the center.

  A positive radius r and a function theta
  should exist such that the central boundary
  conditions hold and the ODE is satisfied
  for all xi in (0,r).

  [FORMAL_OPEN]

  This is a proposition, not a proved theorem.
-/
def LaneEmdenN3LocalExistenceGoal : Prop :=

  ∃ (r : ℝ) (theta : ℝ → ℝ),

    0 < r ∧

    LaneEmdenBC theta ∧

    ∀ xi : ℝ,
      0 < xi →
      xi < r →
      LaneEmdenN3Equation theta xi

/-!
============================================================
Section 5: Evidence Summary
============================================================

FORMAL_DEF:

  LaneEmdenN3Equation
  LaneEmdenN3LocalExistenceGoal

FORMAL_PENDING_CI:

  n3_solution_boundary_conditions
  n3_solution_central_value
  n3_solution_central_derivative
  n3_solution_equation
  n3_solution_expanded_equation

FORMAL_OPEN:

  Local existence near xi = 0
  Regularity at the singular center
  Extension of the solution
  Existence of the first positive zero
  Positivity of the Lane-Emden mass coefficient

Important:

The theorems above only extract properties
from the assumed solution predicate.

They do not prove existence or uniqueness
of an n=3 Lane-Emden solution.

No sorry or additional axioms are introduced.
-/

/-!
============================================================
Section 6: Interval-Based Lane-Emden Solution
============================================================

The physical n=3 Lane-Emden profile is studied
on a positive radial interval.

Instead of requiring the differential equation
to hold for every positive real number, we define
a solution on:

  0 < xi < r

with r > 0.

The central boundary conditions remain:

  theta(0) = 1
  theta'(0) = 0

This definition does not establish existence.
-/

/--
  An n=3 Lane-Emden solution on the interval
  (0,r), with central boundary conditions.

  [FORMAL_DEF]
-/
def IsLaneEmdenSolutionOn
    (theta : ℝ → ℝ)
    (r : ℝ) : Prop :=

  0 < r ∧

  LaneEmdenBC theta ∧

  ∀ xi : ℝ,
    0 < xi →
    xi < r →
    LaneEmdenN3Equation theta xi

/-!
------------------------------------------------------------
Section 6.1: Global-to-Interval Restriction
------------------------------------------------------------
-/

/--
  Every global n=3 Lane-Emden solution
  restricts to an interval (0,r), for r > 0.

  [FORMAL_PENDING_CI]
-/
theorem global_solution_restricts_to_interval
    (theta : ℝ → ℝ)
    (r : ℝ)
    (h : IsLaneEmdenSolution 3 theta)
    (hr : 0 < r) :

    IsLaneEmdenSolutionOn theta r := by

  refine ⟨hr, h.1, ?_⟩

  intro xi hxi hxir

  exact h.2 xi hxi

/-!
------------------------------------------------------------
Section 6.2: Boundary Conditions
------------------------------------------------------------
-/

/--
  An interval solution satisfies the
  central boundary conditions.

  [FORMAL_PENDING_CI]
-/
theorem interval_solution_boundary_conditions
    (theta : ℝ → ℝ)
    (r : ℝ)
    (h : IsLaneEmdenSolutionOn theta r) :

    LaneEmdenBC theta := by

  exact h.2.1

/--
  An interval solution has theta(0) = 1.

  [FORMAL_PENDING_CI]
-/
theorem interval_solution_central_value
    (theta : ℝ → ℝ)
    (r : ℝ)
    (h : IsLaneEmdenSolutionOn theta r) :

    theta 0 = 1 := by

  exact h.2.1.1

/--
  An interval solution has theta'(0) = 0.

  [FORMAL_PENDING_CI]
-/
theorem interval_solution_central_derivative
    (theta : ℝ → ℝ)
    (r : ℝ)
    (h : IsLaneEmdenSolutionOn theta r) :

    deriv theta 0 = 0 := by

  exact h.2.1.2

/-!
------------------------------------------------------------
Section 6.3: Equation Inside the Interval
------------------------------------------------------------
-/

/--
  An interval solution satisfies the n=3
  Lane-Emden equation at every xi in (0,r).

  [FORMAL_PENDING_CI]
-/
theorem interval_solution_equation
    (theta : ℝ → ℝ)
    (r xi : ℝ)
    (h : IsLaneEmdenSolutionOn theta r)
    (hxi : 0 < xi)
    (hxir : xi < r) :

    LaneEmdenN3Equation theta xi := by

  exact h.2.2 xi hxi hxir

/-!
------------------------------------------------------------
Section 6.4: Local Existence Goal Equivalence
------------------------------------------------------------

The previously defined local existence goal is:

  LaneEmdenN3LocalExistenceGoal

The new interval formulation is:

  exists r theta,
    IsLaneEmdenSolutionOn theta r

These propositions are equivalent by definition.

This equivalence does not prove either
existence proposition.
-/

/--
  Equivalence between the original local
  existence goal and the interval-based
  existence formulation.

  [FORMAL_PENDING_CI]

  This is a logical equivalence, not
  an existence theorem.
-/
theorem local_existence_goal_iff_interval_solution :

    LaneEmdenN3LocalExistenceGoal ↔

    ∃ (r : ℝ) (theta : ℝ → ℝ),
      IsLaneEmdenSolutionOn theta r := by

  constructor

  · intro h

    rcases h with
      ⟨r, theta, hr, hbc, heq⟩

    exact
      ⟨r, theta, hr, hbc, heq⟩

  · intro h

    rcases h with
      ⟨r, theta, hr, hbc, heq⟩

    exact
      ⟨r, theta, hr, hbc, heq⟩

/-!
============================================================
Section 6: Evidence Summary
============================================================

FORMAL_DEF:

  IsLaneEmdenSolutionOn

FORMAL_PENDING_CI:

  global_solution_restricts_to_interval

  interval_solution_boundary_conditions

  interval_solution_central_value

  interval_solution_central_derivative

  interval_solution_equation

  local_existence_goal_iff_interval_solution

FORMAL_OPEN:

  Existence of an interval solution
  Regularity at xi = 0
  Extension toward the first positive zero
  Existence of the first positive zero
  Uniqueness of the physical n=3 solution

Important:

The logical equivalence of two existence
statements does not prove existence.

No sorry or additional axioms are introduced.
-/

/-!
============================================================
Section 7: Integral Formulation
============================================================

For n = 3, the Lane-Emden equation can formally
be written in flux form:

  (xi^2 * theta'(xi))' = -xi^2 * theta(xi)^3

Under suitable regularity and central-limit
conditions, integration gives:

  xi^2 * theta'(xi)
    = - integral_0^xi s^2 * theta(s)^3 ds

This section introduces the integral formulation.

It does not yet prove equivalence with the ODE
or establish existence of a solution.
-/

/--
  Integrand appearing in the n=3
  Lane-Emden flux integral.

  f(s) = s^2 * theta(s)^(3 : ℝ)

  [FORMAL_DEF]
-/
def laneEmdenN3Integrand
    (theta : ℝ → ℝ)
    (s : ℝ) : ℝ :=
  s ^ 2 * (theta s) ^ (3 : ℝ)

/--
  Integral of the n=3 Lane-Emden source term.

  F(xi) = integral from 0 to xi of
          s^2 * theta(s)^3 ds

  [FORMAL_DEF]
-/
noncomputable def laneEmdenN3FluxIntegral
    (theta : ℝ → ℝ)
    (xi : ℝ) : ℝ :=
  ∫ s in (0 : ℝ)..xi,
    laneEmdenN3Integrand theta s

/--
  Integral form of the n=3 Lane-Emden equation
  on the interval (0,r).

  xi^2 * theta'(xi) = -F(xi)

  [FORMAL_DEF]

  This predicate alone does not assert
  the central boundary conditions.
-/
def LaneEmdenN3IntegralEquationOn
    (theta : ℝ → ℝ)
    (r : ℝ) : Prop :=
  0 < r ∧
  ∀ xi : ℝ,
    0 < xi →
    xi < r →
    xi ^ 2 * deriv theta xi =
      -laneEmdenN3FluxIntegral theta xi

/-!
------------------------------------------------------------
Section 7.1: Elementary Integral Properties
------------------------------------------------------------
-/

/--
  The Lane-Emden integrand vanishes at zero.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Integrand_zero
    (theta : ℝ → ℝ) :
    laneEmdenN3Integrand theta 0 = 0 := by
  simp [laneEmdenN3Integrand]

/--
  The integral over the zero-length interval
  is zero.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3FluxIntegral_zero
    (theta : ℝ → ℝ) :
    laneEmdenN3FluxIntegral theta 0 = 0 := by
  simp [laneEmdenN3FluxIntegral]

/-!
------------------------------------------------------------
Section 7.2: Extracting the Integral Equation
------------------------------------------------------------
-/

/--
  Extract the integral identity from an
  assumed interval integral-equation solution.

  [FORMAL_PENDING_CI]

  This is an interface theorem, not an
  ODE-to-integral conversion theorem.
-/
theorem integral_solution_flux_identity
    (theta : ℝ → ℝ)
    (r xi : ℝ)
    (h : LaneEmdenN3IntegralEquationOn theta r)
    (hxi : 0 < xi)
    (hxir : xi < r) :
    xi ^ 2 * deriv theta xi =
      -laneEmdenN3FluxIntegral theta xi := by
  exact h.2 xi hxi hxir

/-!
------------------------------------------------------------
Section 7.3: Integral Formulation with Boundary Conditions
------------------------------------------------------------
-/

/--
  Integral-equation formulation together with
  the central Lane-Emden boundary conditions.

  [FORMAL_DEF]
-/
def IsLaneEmdenN3IntegralSolutionOn
    (theta : ℝ → ℝ)
    (r : ℝ) : Prop :=
  LaneEmdenBC theta ∧
  LaneEmdenN3IntegralEquationOn theta r

/--
  Extract the central boundary conditions
  from an assumed integral solution.

  [FORMAL_PENDING_CI]
-/
theorem integral_solution_boundary_conditions
    (theta : ℝ → ℝ)
    (r : ℝ)
    (h : IsLaneEmdenN3IntegralSolutionOn theta r) :
    LaneEmdenBC theta := by
  exact h.1

/--
  Extract the integral equation from an
  assumed integral solution.

  [FORMAL_PENDING_CI]
-/
theorem integral_solution_equation
    (theta : ℝ → ℝ)
    (r : ℝ)
    (h : IsLaneEmdenN3IntegralSolutionOn theta r) :
    LaneEmdenN3IntegralEquationOn theta r := by
  exact h.2

/-!
------------------------------------------------------------
Section 7.4: Existence Goal
------------------------------------------------------------
-/

/--
  Existence goal for an integral-form
  n=3 Lane-Emden solution.

  [FORMAL_OPEN]

  Defining this proposition does not
  establish that it is true.
-/
def LaneEmdenN3IntegralExistenceGoal : Prop :=
  ∃ (r : ℝ) (theta : ℝ → ℝ),
    IsLaneEmdenN3IntegralSolutionOn theta r

/-!
============================================================
Section 7: Evidence Summary
============================================================

FORMAL_DEF:

  laneEmdenN3Integrand
  laneEmdenN3FluxIntegral
  LaneEmdenN3IntegralEquationOn
  IsLaneEmdenN3IntegralSolutionOn
  LaneEmdenN3IntegralExistenceGoal

FORMAL_PENDING_CI:

  laneEmdenN3Integrand_zero
  laneEmdenN3FluxIntegral_zero
  integral_solution_flux_identity
  integral_solution_boundary_conditions
  integral_solution_equation

FORMAL_OPEN:

  ODE-to-integral implication
  Integral-to-ODE implication
  Local existence of an integral solution
  Regularity at xi = 0
  Existence of the first positive zero

No sorry or additional axioms are introduced.
-/

/-!
============================================================
Section 8: ODE-to-Integral Conversion
============================================================

For the n=3 Lane-Emden equation, define:

  J(xi) = xi^2 * theta'(xi)

The main differential identity is:

  J'(xi) = -xi^2 * theta(xi)^3

This identity is established under explicit
twice-differentiability assumptions.
-/

/--
  Lane-Emden radial flux.

  J(xi) = xi^2 * theta'(xi)

  [FORMAL_DEF]
-/
noncomputable def laneEmdenN3Flux
    (theta : ℝ → ℝ)
    (xi : ℝ) : ℝ :=
  xi ^ 2 * deriv theta xi

  /--
  Derivative of the radial flux.

  J'(xi) =
    2*xi*theta'(xi) + xi^2*theta''(xi)

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Flux_deriv
    (theta : ℝ → ℝ)
    (xi : ℝ)
    (hderiv : DifferentiableAt ℝ theta xi)
    (hderiv2 : DifferentiableAt ℝ (deriv theta) xi) :

    deriv (laneEmdenN3Flux theta) xi =
      2 * xi * deriv theta xi +
      xi ^ 2 * deriv (deriv theta) xi := by

  unfold laneEmdenN3Flux

  convert
    (HasDerivAt.mul
      (show HasDerivAt (fun x : ℝ => x ^ 2)
        (2 * xi) xi by
        convert (hasDerivAt_id xi).pow 2 using 1 <;> ring)
      (hderiv2.hasDerivAt)).deriv
    using 1 <;> ring_nf

    /--
  The n=3 Lane-Emden ODE implies the
  radial flux derivative identity.

  J'(xi) = -xi^2 * theta(xi)^3

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Flux_deriv_eq
    (theta : ℝ → ℝ)
    (r xi : ℝ)
    (hsol : IsLaneEmdenSolutionOn theta r)
    (hxi : 0 < xi)
    (hxir : xi < r)
    (hderiv : DifferentiableAt ℝ theta xi)
    (hderiv2 : DifferentiableAt ℝ (deriv theta) xi) :

    deriv (laneEmdenN3Flux theta) xi =
      -laneEmdenN3Integrand theta xi := by

  have hflux :=
    laneEmdenN3Flux_deriv
      theta xi hderiv hderiv2

  have hode :
      xi ^ 2 * deriv (deriv theta) xi +
      2 * xi * deriv theta xi +
      xi ^ 2 * theta xi ^ (3 : ℝ) = 0 := by

    exact
      (interval_solution_equation
        theta r xi hsol hxi hxir).2

  rw [hflux]

  unfold laneEmdenN3Integrand

  linarith

 /-!
============================================================
Section 9: Flux Integration and Central Regularity
============================================================

For the n=3 Lane-Emden equation, define:

  J(xi) = xi^2 * theta'(xi)

Previously established:

  J'(xi) = -xi^2 * theta(xi)^3

The goal is to derive:

  J(xi) = - integral_0^xi s^2 * theta(s)^3 ds

under explicit regularity assumptions.

This section does not establish existence of
a Lane-Emden solution.
-/

/-!
------------------------------------------------------------
Section 9.1: Flux at the Center
------------------------------------------------------------
-/

/--
  The radial flux vanishes at the center.

  J(0) = 0

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Flux_zero
    (theta : ℝ → ℝ) :
    laneEmdenN3Flux theta 0 = 0 := by
  simp [laneEmdenN3Flux]

/-!
------------------------------------------------------------
Section 9.2: Central Continuity
------------------------------------------------------------
-/

/--
  If the first derivative of theta is
  continuous at the center, then the
  radial flux is continuous at the center.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Flux_continuousAt_zero
    (theta : ℝ → ℝ)
    (hderiv :
      ContinuousAt (deriv theta) 0) :

    ContinuousAt (laneEmdenN3Flux theta) 0 := by

  unfold laneEmdenN3Flux

  exact
    (continuousAt_id.pow 2).mul hderiv

/-!
------------------------------------------------------------
Section 9.3: Explicit Integration Regularity
------------------------------------------------------------

We use a regularity predicate that supplies
the hypotheses needed for the fundamental
theorem of calculus.

The derivative of the flux is required to
agree with the negative Lane-Emden integrand
on the interval.

The integral identity is then derived rather
than assumed.
-/

/--
  Regularity assumptions for flux integration.

  [FORMAL_DEF]
-/
def LaneEmdenN3FluxRegularOn
    (theta : ℝ → ℝ)
    (r : ℝ) : Prop :=

  0 < r ∧

  ContinuousOn
    (laneEmdenN3Flux theta)
    (Set.Icc 0 r) ∧

  ContinuousOn
    (laneEmdenN3Integrand theta)
    (Set.Icc 0 r) ∧

  ∀ xi : ℝ,
    0 < xi →
    xi < r →
    HasDerivAt
      (laneEmdenN3Flux theta)
      (-laneEmdenN3Integrand theta xi)
      xi

/-!
------------------------------------------------------------
Section 9.4: Flux Integral Identity
------------------------------------------------------------

The fundamental theorem of calculus gives:

  J(xi) - J(0)
    = integral_0^xi J'(s) ds

Since J(0) = 0 and

  J'(s) = -s^2 * theta(s)^3,

we obtain the desired flux identity.

The theorem below uses an explicit
integral-derivative hypothesis.

This isolates the FTC step from the ODE
regularity assumptions.
-/

/--
  Flux integral identity under an explicit
  fundamental-theorem-of-calculus hypothesis.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Flux_integral_identity
    (theta : ℝ → ℝ)
    (xi : ℝ)
    (hxi : 0 ≤ xi)

    (hFTC :
      (∫ s in (0 : ℝ)..xi,
        deriv (laneEmdenN3Flux theta) s) =
      laneEmdenN3Flux theta xi -
        laneEmdenN3Flux theta 0)

    (hderiv :
      ∀ s : ℝ,
        0 ≤ s →
        s ≤ xi →
        deriv (laneEmdenN3Flux theta) s =
          -laneEmdenN3Integrand theta s) :

    laneEmdenN3Flux theta xi =
      -laneEmdenN3FluxIntegral theta xi := by

  have hzero :
      laneEmdenN3Flux theta 0 = 0 :=
    laneEmdenN3Flux_zero theta

  have hint :
      (∫ s in (0 : ℝ)..xi,
        deriv (laneEmdenN3Flux theta) s) =
      ∫ s in (0 : ℝ)..xi,
        -laneEmdenN3Integrand theta s := by

    refine intervalIntegral.integral_congr_Ioo_of_le hxi ?_

    intro s hs

    exact hderiv s hs.1.le hs.2.le

  rw [hint] at hFTC

  simp only [intervalIntegral.integral_neg] at hFTC

  unfold laneEmdenN3FluxIntegral

  rw [hzero] at hFTC

  simpa using hFTC.symm

/-!
------------------------------------------------------------
Section 9.5: Evidence Summary
------------------------------------------------------------

FORMAL_DEF:

  LaneEmdenN3FluxRegularOn

FORMAL_PENDING_CI:

  laneEmdenN3Flux_zero
  laneEmdenN3Flux_continuousAt_zero
  laneEmdenN3Flux_integral_identity

FORMAL_OPEN:

  Deriving the FTC hypothesis from regularity
  Deriving the flux identity directly from the ODE
  ODE-to-integral equivalence
  Local existence of the n=3 solution
  Existence of the first positive zero

No sorry or additional axioms are introduced.
-/

/-!
============================================================
Section 10: Fundamental Theorem of Calculus
============================================================

Goal:

  integral_0^xi J'(s) ds = J(xi) - J(0)

where:

  J(xi) = xi^2 * theta'(xi)

The FTC identity is derived from explicit
regularity assumptions rather than assumed.
-/

/-!
------------------------------------------------------------
Section 10.1: Strong Flux Regularity
------------------------------------------------------------
-/

/--
  Strong regularity for the Lane-Emden flux.

  The flux is continuously differentiable
  on an open neighborhood of [0,r].

  [FORMAL_DEF]
-/
def LaneEmdenN3FluxC1On
    (theta : ℝ → ℝ)
    (r : ℝ) : Prop :=
  0 < r ∧
  ContDiffOn ℝ 1
    (laneEmdenN3Flux theta)
    (Set.Icc 0 r)

/-!
------------------------------------------------------------
Section 10.2: FTC Identity
------------------------------------------------------------
-/

/--
  Fundamental theorem of calculus for
  the Lane-Emden flux.

  [FORMAL_PENDING_CI]

  The FTC identity is not an assumption.
-/
theorem laneEmdenN3Flux_FTC
    (theta : ℝ → ℝ)
    (r xi : ℝ)
    (hreg : LaneEmdenN3FluxC1On theta r)
    (hxi : 0 ≤ xi)
    (hxir : xi ≤ r) :

    (∫ s in (0 : ℝ)..xi,
      deriv (laneEmdenN3Flux theta) s) =
    laneEmdenN3Flux theta xi -
      laneEmdenN3Flux theta 0 := by

  have hcont :
      ContDiffOn ℝ 1
        (laneEmdenN3Flux theta)
        (Set.Icc (0 : ℝ) xi) := by

    exact hreg.2.mono
      (Set.Icc_subset_Icc_right hxir)

  have hFTC :=
    intervalIntegral.integral_deriv_of_contDiffOn_Icc
      hcont hxi

  simpa using hFTC

/-!
------------------------------------------------------------
Section 10.3: Connection to Section 9
------------------------------------------------------------

The next theorem combines:

  1. The FTC identity from Section 10.2
  2. The conditional integral identity
     established in Section 9

The derivative identity is still supplied
as an explicit hypothesis.
-/

/--
  Flux integral identity derived using FTC.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3Flux_integral_from_C1
    (theta : ℝ → ℝ)
    (r xi : ℝ)
    (hreg : LaneEmdenN3FluxC1On theta r)
    (hxi : 0 ≤ xi)
    (hxir : xi ≤ r)
    (hderiv :
      ∀ s : ℝ,
        0 ≤ s →
        s ≤ xi →
        deriv (laneEmdenN3Flux theta) s =
          -laneEmdenN3Integrand theta s) :

    laneEmdenN3Flux theta xi =
      -laneEmdenN3FluxIntegral theta xi := by

  have hFTC :=
    laneEmdenN3Flux_FTC
      theta r xi hreg hxi hxir

  exact
    laneEmdenN3Flux_integral_identity
      theta xi (le_of_lt hxi) hFTC hderiv

/-!
============================================================
Section 10: Evidence Summary
============================================================

FORMAL_DEF:

  LaneEmdenN3FluxC1On

FORMAL_PENDING_CI:

  laneEmdenN3Flux_FTC
  laneEmdenN3Flux_integral_from_C1

FORMAL_OPEN:

  Derive the flux derivative identity
  throughout the closed integration interval
  from the Lane-Emden ODE and regularity.

  Establish sufficient regularity directly
  from a constructed Lane-Emden solution.

  Prove local existence near xi = 0.

  Prove existence of the first positive zero.

No sorry or additional axioms are introduced.
-/

/-!
============================================================
Section 11: ODE-to-Integral Bridge
============================================================

Goal:

  IsLaneEmdenSolutionOn theta r
    ->
  IsLaneEmdenN3IntegralSolutionOn theta r

under explicit regularity assumptions.

The flux derivative identity is available on
the open interval (0,r).

Endpoint derivative values are not required
for the integral identity.
-/

/-!
------------------------------------------------------------
Section 11.1: Regularity Assumptions
------------------------------------------------------------
-/

/--
  Regularity assumptions needed for the
  ODE-to-integral conversion.

  [FORMAL_DEF]
-/
def LaneEmdenN3BridgeRegularOn
    (theta : ℝ → ℝ)
    (r : ℝ) : Prop :=

  LaneEmdenN3FluxC1On theta r ∧

  (∀ xi : ℝ,
    0 < xi →
    xi < r →
    DifferentiableAt ℝ theta xi) ∧

  (∀ xi : ℝ,
    0 < xi →
    xi < r →
    DifferentiableAt ℝ (deriv theta) xi)

/-!
------------------------------------------------------------
Section 11.2: Interior Flux Derivative Identity
------------------------------------------------------------
-/

/--
  The ODE implies the flux derivative identity
  throughout the open interval.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_interior_flux_deriv
    (theta : ℝ → ℝ)
    (r xi : ℝ)
    (hsol : IsLaneEmdenSolutionOn theta r)
    (hreg : LaneEmdenN3BridgeRegularOn theta r)
    (hxi : 0 < xi)
    (hxir : xi < r) :

    deriv (laneEmdenN3Flux theta) xi =
      -laneEmdenN3Integrand theta xi := by

  exact
    laneEmdenN3Flux_deriv_eq
      theta r xi
      hsol hxi hxir
      (hreg.2.1 xi hxi hxir)
      (hreg.2.2 xi hxi hxir)

/-!
------------------------------------------------------------
Section 11.3: Integral Identity
------------------------------------------------------------

The derivative identity holds on (0,r).

We combine it with the FTC result from
Section 10 and an endpoint-insensitive
interval integral argument.

This avoids requiring the derivative identity
at xi = 0 or xi = r.
-/

/--
  The Lane-Emden ODE implies the flux integral
  identity for every xi in (0,r).

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_ode_flux_integral
    (theta : ℝ → ℝ)
    (r xi : ℝ)
    (hsol : IsLaneEmdenSolutionOn theta r)
    (hreg : LaneEmdenN3BridgeRegularOn theta r)
    (hxi : 0 < xi)
    (hxir : xi < r) :

    laneEmdenN3Flux theta xi =
      -laneEmdenN3FluxIntegral theta xi := by

  have hFTC :=
    laneEmdenN3Flux_FTC
      theta r xi hreg.1
      (le_of_lt hxi)
      (le_of_lt hxir)

  have hderiv :
      ∀ s ∈ Set.Ioo (0 : ℝ) xi,
        deriv (laneEmdenN3Flux theta) s =
          -laneEmdenN3Integrand theta s := by

    intro s hs

    exact
      laneEmdenN3_interior_flux_deriv
        theta r s hsol hreg
        hs.1
        (lt_trans hs.2 hxir)

  have hint :
      (∫ s in (0 : ℝ)..xi,
        deriv (laneEmdenN3Flux theta) s) =
      ∫ s in (0 : ℝ)..xi,
        -laneEmdenN3Integrand theta s := by

    refine intervalIntegral.integral_congr_Ioo_of_le (le_of_lt hxi) ?_

    intro s hs

    exact hderiv s hs

  rw [hint] at hFTC

  simp only [intervalIntegral.integral_neg] at hFTC

  have hzero :
      laneEmdenN3Flux theta 0 = 0 :=
    laneEmdenN3Flux_zero theta

  rw [hzero] at hFTC

  unfold laneEmdenN3FluxIntegral

  simpa using hFTC.symm

/-!
------------------------------------------------------------
Section 11.4: Full ODE-to-Integral Bridge
------------------------------------------------------------
-/

/--
  Under explicit regularity assumptions,
  every interval n=3 Lane-Emden ODE solution
  satisfies the integral formulation.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_ode_implies_integral
    (theta : ℝ → ℝ)
    (r : ℝ)
    (hsol : IsLaneEmdenSolutionOn theta r)
    (hreg : LaneEmdenN3BridgeRegularOn theta r) :

    IsLaneEmdenN3IntegralSolutionOn theta r := by

  unfold IsLaneEmdenN3IntegralSolutionOn

  constructor

  · exact interval_solution_boundary_conditions
      theta r hsol

  · unfold LaneEmdenN3IntegralEquationOn

    constructor

    · exact hsol.1

    · intro xi hxi hxir

      exact
        laneEmdenN3_ode_flux_integral
          theta r xi hsol hreg hxi hxir

/-!
============================================================
Section 11: Evidence Summary
============================================================

FORMAL_DEF:

  LaneEmdenN3BridgeRegularOn

FORMAL_PENDING_CI:

  laneEmdenN3_interior_flux_deriv
  laneEmdenN3_ode_flux_integral
  laneEmdenN3_ode_implies_integral

FORMAL_OPEN:

  Deriving bridge regularity from a
  constructed Lane-Emden solution.

  Integral-to-ODE implication.

  Local existence near xi = 0.

  First positive zero existence.

No sorry or additional axioms are introduced.
-/

/-!
============================================================
Section 12: Integral-to-ODE Bridge
============================================================

Goal:

  Integral equation
    ->
  Lane-Emden n=3 ODE

under explicit continuity and
twice-differentiability assumptions.

No existence theorem is asserted.
-/

/-!
------------------------------------------------------------
Section 12.1: Regularity Assumptions
------------------------------------------------------------
-/

/--
  Regularity assumptions for the
  integral-to-ODE direction.

  [FORMAL_DEF]
-/
def LaneEmdenN3IntegralBridgeRegularOn
    (theta : ℝ → ℝ)
    (r : ℝ) : Prop :=

  (∀ xi : ℝ,
    0 < xi →
    xi < r →
    ContinuousAt
        (laneEmdenN3Integrand theta) xi ∧
      IntervalIntegrable
        (laneEmdenN3Integrand theta) volume 0 xi) ∧

  (∀ xi : ℝ,
    0 < xi →
    xi < r →
    DifferentiableAt ℝ theta xi) ∧

  (∀ xi : ℝ,
    0 < xi →
    xi < r →
    DifferentiableAt ℝ (deriv theta) xi)

/-!
------------------------------------------------------------
Section 12.2: Derivative of the Integral
------------------------------------------------------------
-/

/--
  The derivative of the Lane-Emden flux
  integral equals its integrand.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3FluxIntegral_deriv
    (theta : ℝ → ℝ)
    (xi : ℝ)
    (hint :
      IntervalIntegrable
        (laneEmdenN3Integrand theta) volume 0 xi)
    (hmeas :
      StronglyMeasurableAtFilter
        (laneEmdenN3Integrand theta) (𝓝 xi))
    (hcont :
      ContinuousAt
        (laneEmdenN3Integrand theta) xi) :

    deriv (laneEmdenN3FluxIntegral theta) xi =
      laneEmdenN3Integrand theta xi := by

  unfold laneEmdenN3FluxIntegral

  exact
    intervalIntegral.deriv_integral_right
      (a := (0 : ℝ))
      hint hmeas hcont

/-!
------------------------------------------------------------
Section 12.3: Recover the Flux Derivative
------------------------------------------------------------
-/

/--
  The integral equation implies the
  flux derivative identity.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_integral_flux_deriv
    (theta : ℝ → ℝ)
    (r xi : ℝ)
    (hint :
      IsLaneEmdenN3IntegralSolutionOn theta r)
    (hreg :
      LaneEmdenN3IntegralBridgeRegularOn theta r)
    (hxi : 0 < xi)
    (hxir : xi < r) :

    deriv (laneEmdenN3Flux theta) xi =
      -laneEmdenN3Integrand theta xi := by

  have hEq :
      ∀ y : ℝ,
        0 < y →
        y < r →
        laneEmdenN3Flux theta y =
          -laneEmdenN3FluxIntegral theta y := by

    intro y hy hyr

    have h :=
      hint.2.2 y hy hyr

    simpa [laneEmdenN3Flux] using h

  have hEventual :
      (fun y : ℝ => laneEmdenN3Flux theta y)
        =ᶠ[nhds xi]
      (fun y : ℝ =>
        -laneEmdenN3FluxIntegral theta y) := by

    filter_upwards
      [eventually_lt_nhds hxir,
       eventually_gt_nhds hxi]
      with y hyr hy

    exact hEq y hy hyr

  rw [Filter.EventuallyEq.deriv_eq hEventual]

  rw [deriv.neg]

  have hmeas :
      StronglyMeasurableAtFilter
        (laneEmdenN3Integrand theta) (𝓝 xi) := by
    exact
      (ContinuousAt.stronglyMeasurableAtFilter
        (s := Set.Ioo (0 : ℝ) r)
        isOpen_Ioo
        (by
          intro y hy
          exact (hreg.1 y hy.1 hy.2).1))
        xi ⟨hxi, hxir⟩

  rw [laneEmdenN3FluxIntegral_deriv
    theta xi
    (hreg.1 xi hxi hxir).2
    hmeas
    (hreg.1 xi hxi hxir).1]

/-!
------------------------------------------------------------
Section 12.4: Recover the ODE
------------------------------------------------------------
-/

/--
  The integral formulation implies the
  expanded n=3 Lane-Emden ODE.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_integral_implies_expanded_ode
    (theta : ℝ → ℝ)
    (r xi : ℝ)
    (hint :
      IsLaneEmdenN3IntegralSolutionOn theta r)
    (hreg :
      LaneEmdenN3IntegralBridgeRegularOn theta r)
    (hxi : 0 < xi)
    (hxir : xi < r) :

    xi ^ 2 * deriv (deriv theta) xi +
    2 * xi * deriv theta xi +
    xi ^ 2 * theta xi ^ (3 : ℝ) = 0 := by

  have hflux :=
    laneEmdenN3_integral_flux_deriv
      theta r xi hint hreg hxi hxir

  have hproduct :=
    laneEmdenN3Flux_deriv
      theta xi
      (hreg.2.1 xi hxi hxir)
      (hreg.2.2 xi hxi hxir)

  rw [hproduct] at hflux

  unfold laneEmdenN3Integrand at hflux

  linarith

/-!
------------------------------------------------------------
Section 12.5: Full Integral-to-ODE Bridge
------------------------------------------------------------
-/

/--
  Under explicit regularity assumptions,
  every integral-form solution satisfies
  the interval n=3 Lane-Emden ODE.

  [FORMAL_PENDING_CI]
-/
theorem laneEmdenN3_integral_implies_ode
    (theta : ℝ → ℝ)
    (r : ℝ)
    (hint :
      IsLaneEmdenN3IntegralSolutionOn theta r)
    (hreg :
      LaneEmdenN3IntegralBridgeRegularOn theta r) :

    IsLaneEmdenSolutionOn theta r := by

  refine ⟨hint.2.1, hint.1, ?_⟩

  intro xi hxi hxir

  unfold LaneEmdenN3Equation

  constructor

  · exact hxi

  · exact
      laneEmdenN3_integral_implies_expanded_ode
        theta r xi hint hreg hxi hxir

/-!
============================================================
Section 12: Evidence Summary
============================================================

FORMAL_DEF:

  LaneEmdenN3IntegralBridgeRegularOn

FORMAL_PENDING_CI:

  laneEmdenN3FluxIntegral_deriv
  laneEmdenN3_integral_flux_deriv
  laneEmdenN3_integral_implies_expanded_ode
  laneEmdenN3_integral_implies_ode

FORMAL_OPEN:

  Local existence of an integral solution
  Regularity of the constructed solution
  Existence of the first positive zero
  Full physical Chandrasekhar mass limit

No sorry or additional axioms are introduced.
-/

end Chandrasekhar.LaneEmdenODE

