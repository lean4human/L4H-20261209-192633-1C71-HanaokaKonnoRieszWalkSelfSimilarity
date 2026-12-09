import Mathlib

open scoped BigOperators
open LaurentPolynomial

/-- Finite truncations of the base-four Riesz product in Section 2.2. -/
noncomputable def HanaokaKonnoRieszWalk.rieszProduct (K : ℕ) : LaurentPolynomial ℚ :=
  ∏ k ∈ Finset.range K,
    (1 + (1 / 2 : ℚ) • T ((4 : ℤ) ^ (k + 1)) +
      (1 / 2 : ℚ) • T (-((4 : ℤ) ^ (k + 1))))

open HanaokaKonnoRieszWalk

noncomputable def HanaokaKonnoRieszWalk.rieszMoment (j : ℤ) : ℚ :=
  (rieszProduct (Nat.log 4 j.natAbs + 1)).coeff j

noncomputable def HanaokaKonnoRieszWalk.seriesTail (a : ℕ → ℝ) (n : ℕ) : PowerSeries ℝ :=
  PowerSeries.mk fun j => a (n + j)

noncomputable def HanaokaKonnoRieszWalk.caratheodory : PowerSeries ℝ :=
  PowerSeries.mk (fun n => if n = 0 then 1 else 2 * (rieszMoment (n : ℤ) : ℝ))

noncomputable def HanaokaKonnoRieszWalk.schur0 : PowerSeries ℝ :=
  seriesTail
    (fun k => PowerSeries.coeff k ((caratheodory - 1) * (caratheodory + 1)⁻¹)) 1

noncomputable def HanaokaKonnoRieszWalk.schurStep (f : PowerSeries ℝ) : PowerSeries ℝ :=
  let a := PowerSeries.constantCoeff f
  seriesTail
    (fun k => PowerSeries.coeff k ((f - PowerSeries.C a) * (1 - PowerSeries.C a * f)⁻¹)) 1

noncomputable def HanaokaKonnoRieszWalk.schurSeq : ℕ → PowerSeries ℝ
  | 0 => schur0
  | k + 1 => schurStep (schurSeq k)

noncomputable def HanaokaKonnoRieszWalk.alpha (k : ℕ) : ℝ :=
  PowerSeries.constantCoeff (schurSeq k)

noncomputable def HanaokaKonnoRieszWalk.szegoRho (alpha : ℂ) : ℝ :=
  Real.sqrt (1 - Complex.normSq alpha)

/-- The three transition blocks of the half-line walk in Section 2.1. -/
noncomputable def HanaokaKonnoRieszWalk.stayBlock (x : ℕ) : Matrix (Fin 2) (Fin 2) ℝ :=
  if x = 0 then
    !![alpha 0, (szegoRho (alpha 0 : ℂ));
       (szegoRho (alpha 0 : ℂ)) * alpha 1, -alpha 0 * alpha 1]
  else
    !![-alpha (2 * x - 1) * alpha (2 * x),
       -alpha (2 * x - 1) * (szegoRho (alpha (2 * x) : ℂ));
       (szegoRho (alpha (2 * x) : ℂ)) * alpha (2 * x + 1),
       -alpha (2 * x) * alpha (2 * x + 1)]

noncomputable def HanaokaKonnoRieszWalk.rightShiftBlock (x : ℕ) : Matrix (Fin 2) (Fin 2) ℝ :=
  !![(szegoRho (alpha (2 * x) : ℂ)) * (szegoRho (alpha (2 * x + 1) : ℂ)),
     -alpha (2 * x) * (szegoRho (alpha (2 * x + 1) : ℂ));
     0, 0]

noncomputable def HanaokaKonnoRieszWalk.leftShiftBlock (x : ℕ) : Matrix (Fin 2) (Fin 2) ℝ :=
  !![0, 0;
     (szegoRho (alpha (2 * x - 1) : ℂ)) * alpha (2 * x),
     (szegoRho (alpha (2 * x - 1) : ℂ)) * (szegoRho (alpha (2 * x) : ℂ))]

noncomputable def HanaokaKonnoRieszWalk.step (v : ℕ → ℝ) (j : ℕ) : ℝ :=
  let x := j / 2
  let i : Fin 2 := Fin.ofNat 2 j
  ∑ c : Fin 2, stayBlock x i c * v (2 * x + c) +
    (if x = 0 then 0 else ∑ c : Fin 2, rightShiftBlock (x - 1) i c * v (2 * (x - 1) + c)) +
    ∑ c : Fin 2, leftShiftBlock (x + 1) i c * v (2 * (x + 1) + c)

/-- The initial state occupies the left component at site zero. -/
noncomputable def HanaokaKonnoRieszWalk.psi : ℕ → ℕ → ℝ
  | 0 => Pi.single 0 1
  | t + 1 => step (psi t)

noncomputable def HanaokaKonnoRieszWalk.siteProb (t x : ℕ) : ℝ :=
  psi t (2 * x) ^ 2 + psi t (2 * x + 1) ^ 2

noncomputable def HanaokaKonnoRieszWalk.normalizedProb (t : ℕ) (S : Set ℚ) : ℝ := by
  classical
  exact ∑' y : ℕ, if ((y : ℚ) / t) ∈ S then siteProb t y else 0

noncomputable def HanaokaKonnoRieszWalk.block (n k : ℕ) : Set ℚ :=
  if k = 0 then {0} else Set.Ioc (((k : ℚ) - 1) / n) ((k : ℚ) / n)

/-- Hanaoka and Konno, Conjecture 4.2. -/
def wishpool_target_prop : Prop :=
  ∀ t : ℕ, 1 ≤ t → ∀ k : ℕ, k ≤ t →
    normalizedProb (2 * t) (block t k) = normalizedProb (8 * t) (block t k)
