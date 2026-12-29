/-
  Applications/Chandrasekhar/Basic.lean

  Chandrasekhar physical parameters and
  ultra-relativistic equation-of-state coefficient.

  Evidence:
  [FORMAL_DEF] Physical parameter structure and EOS coefficient
  [FORMAL_PENDING_CI] Positivity theorem
-/

import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Data.Real.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic

open Real

/--
  Physical parameters for the idealized Chandrasekhar model.

  Positivity assumptions are explicit.

  [FORMAL_DEF]
-/
structure ChandrasekharParams where
  G        : ℝ
  hbar     : ℝ
  c        : ℝ
  m_e      : ℝ
  m_H      : ℝ
  mu_e     : ℝ
  G_pos    : G > 0
  hbar_pos : hbar > 0
  c_pos    : c > 0
  m_e_pos  : m_e > 0
  m_H_pos  : m_H > 0
  mu_e_pos : mu_e > 0

/--
  Ultra-relativistic equation-of-state coefficient.

  K = (hbar * c / 4)
      * (3 / pi)^(1/3)
      * (1 / (mu_e * m_H))^(4/3)

  [FORMAL_DEF]
-/
noncomputable def eosCoefficient
    (p : ChandrasekharParams) : ℝ :=
  (p.hbar * p.c / 4) *
  (3 / Real.pi) ^ (1 / 3 : ℝ) *
  (1 / (p.mu_e * p.m_H)) ^ (4 / 3 : ℝ)

/--
  The EOS coefficient is positive under
  the explicit positivity assumptions.

  [FORMAL_PENDING_CI]
-/
theorem eosCoefficient_pos
    (p : ChandrasekharParams) :
    eosCoefficient p > 0 := by

  unfold eosCoefficient

  have hfirst :
      0 < p.hbar * p.c / 4 := by
    exact div_pos
      (mul_pos p.hbar_pos p.c_pos)
      (by norm_num)

  have hsecond :
      0 < (3 / Real.pi) ^ (1 / 3 : ℝ) := by
    apply rpow_pos_of_pos
    exact div_pos (by norm_num) Real.pi_pos

  have hthird :
      0 < (1 / (p.mu_e * p.m_H)) ^ (4 / 3 : ℝ) := by
    apply rpow_pos_of_pos
    exact div_pos
      one_pos
      (mul_pos p.mu_e_pos p.m_H_pos)

  exact mul_pos (mul_pos hfirst hsecond) hthird
