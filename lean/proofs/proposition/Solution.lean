-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.Walks.RieszWalkSelfSimilarity

open D5.S3.Quantum.Walks

theorem Bridge.schurSeq_eq (k : ℕ) :
    HanaokaKonnoRieszWalk.schurSeq k = CMV.Geronimus.Functions.schurSeq k := by
  induction k with
  | zero => rfl
  | succ k ih =>
      show HanaokaKonnoRieszWalk.schurStep (HanaokaKonnoRieszWalk.schurSeq k) =
        CMV.Geronimus.Functions.schurStep (CMV.Geronimus.Functions.schurSeq k)
      rw [ih]
      rfl

theorem Bridge.alpha_eq :
    HanaokaKonnoRieszWalk.alpha = CMV.Geronimus.Functions.alpha := by
  funext k
  unfold HanaokaKonnoRieszWalk.alpha CMV.Geronimus.Functions.alpha
  rw [Bridge.schurSeq_eq]

theorem Bridge.step_eq :
    HanaokaKonnoRieszWalk.step = CMV.Representation.Walk.step := by
  have hR : HanaokaKonnoRieszWalk.stayBlock = CMV.Representation.Walk.R := by
    funext x
    unfold HanaokaKonnoRieszWalk.stayBlock CMV.Representation.Walk.R
    rw [Bridge.alpha_eq]
    rfl
  have hP : HanaokaKonnoRieszWalk.rightShiftBlock = CMV.Representation.Walk.P := by
    funext x
    unfold HanaokaKonnoRieszWalk.rightShiftBlock CMV.Representation.Walk.P
    rw [Bridge.alpha_eq]
    rfl
  have hQ : HanaokaKonnoRieszWalk.leftShiftBlock = CMV.Representation.Walk.Q := by
    funext x
    unfold HanaokaKonnoRieszWalk.leftShiftBlock CMV.Representation.Walk.Q
    rw [Bridge.alpha_eq]
    rfl
  funext v j
  unfold HanaokaKonnoRieszWalk.step CMV.Representation.Walk.step
  rw [hR, hP, hQ]

theorem Bridge.psi_eq (t : ℕ) :
    HanaokaKonnoRieszWalk.psi t = CMV.Representation.Walk.psi t := by
  induction t with
  | zero => rfl
  | succ t ih =>
      show HanaokaKonnoRieszWalk.step (HanaokaKonnoRieszWalk.psi t) =
        CMV.Representation.Walk.step (CMV.Representation.Walk.psi t)
      rw [ih, Bridge.step_eq]

theorem Bridge.prob_eq (t : ℕ) (S : Set ℚ) :
    HanaokaKonnoRieszWalk.normalizedProb t S = RieszWalkSelfSimilarity.prob t S := by
  have hmu : HanaokaKonnoRieszWalk.siteProb = CMV.Representation.Walk.mu := by
    funext t x
    unfold HanaokaKonnoRieszWalk.siteProb CMV.Representation.Walk.mu
    rw [Bridge.psi_eq]
  unfold HanaokaKonnoRieszWalk.normalizedProb RieszWalkSelfSimilarity.prob
  rw [hmu]

theorem wishpool_solution : wishpool_target_prop := by
  intro t ht k hk
  rw [Bridge.prob_eq, Bridge.prob_eq]
  exact RieszWalkSelfSimilarity.result t ht k hk
