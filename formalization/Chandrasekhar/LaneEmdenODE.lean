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

end Chandrasekhar.LaneEmdenODE
