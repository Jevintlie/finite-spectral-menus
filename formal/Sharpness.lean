import Separation
import Exactness
import Mathlib.Topology.Algebra.Order.Field

namespace SpectralMenus

def modelK (k t p : ℝ) := -t+p*min 2 (k*t)

theorem k_lower {k t p : ℝ} (hk : 2<k) (ht : UnitPrice t) (hp : UnitPrice p) :
    curve p ≤ modelK k t p := by
  have h : 2*t ≤ min 2 (k*t) := le_min (by linarith [ht.2])
    (by nlinarith [mul_nonneg ht.1 (sub_nonneg.mpr hk.le)])
  have a := s_lower (p:=p) ht
  unfold modelS at a; unfold modelK
  nlinarith [mul_le_mul_of_nonneg_left h hp.1]

theorem k_envelope {k : ℝ} (hk : 2<k) : Envelope (modelK k) curve := by
  intro p hp
  refine ⟨fun t ht => k_lower hk ht hp,?_⟩
  rcases le_total (-1+2*p) 0 with h|h
  · exact ⟨1,⟨by norm_num,le_rfl⟩,by unfold curve; rw [min_eq_left h]; simp [modelK,min_eq_left hk.le,mul_comm]⟩
  · exact ⟨0,⟨le_rfl,by norm_num⟩,by simp [modelK,curve,min_eq_right h]⟩

theorem k_regret {k : ℝ} (hk : 2<k) : OptimalOne (modelK k) (1-1/k) := by
  have kpos : 0<k := by linarith
  have t0 := one_div_pos.mpr kpos
  have t1 : 1/k ≤ 1 := (div_le_one kpos).mpr (by linarith)
  have kt : k*(1/k)=1 := by field_simp
  constructor
  · refine ⟨1/k,⟨t0.le,t1⟩,?_⟩
    intro p hp
    unfold modelK curve
    rw [kt,min_eq_right (by norm_num : (1 : ℝ) ≤ 2)]
    rcases le_total (-1+2*p) 0 with h|h
    · rw [min_eq_left h]; linarith [hp.1]
    · rw [min_eq_right h]; linarith [hp.2]
  · intro t e ht serves
    have a := serves 0 ⟨le_rfl,by norm_num⟩
    have b := serves 1 ⟨by norm_num,le_rfl⟩
    norm_num [modelK,curve] at a b
    rcases b with h|h
    · linarith [ht.2]
    · by_contra! lt
      have big : 1/k < t := by linarith
      nlinarith [mul_pos (sub_pos.mpr big) (show 0<k-1 by linarith)]

theorem k_strict {k t p : ℝ} (hk : 2<k) (h0 : 0<t) (h1 : t<1) (hp : UnitPrice p) :
    curve p < modelK k t p := by
  rcases eq_or_lt_of_le hp.1 with eq|pos
  · rw [←eq]; norm_num [modelK,curve]; linarith
  have h : 2*t < min 2 (k*t) := lt_min (by linarith) (by nlinarith [mul_pos h0 (sub_pos.mpr hk)])
  have hs := s_lower (p:=p) (show UnitPrice t from ⟨h0.le,h1.le⟩)
  unfold modelS at hs; unfold modelK
  nlinarith [mul_pos pos (sub_pos.mpr h)]

def kLine (k : ℝ) (t : {t : ℝ // UnitPrice t}) : Line := ⟨-t.val, min 2 (k*t.val)⟩

theorem k_diagonal (u : UnitColumn) (k p : ℝ) :
    -diagonalTrace u 1 0 + p*min (diagonalTrace u 2 2) (diagonalTrace u k 0) =
      modelK k u.weight p := by
  have h : diagonalTrace u 2 2 = 2 := by unfold diagonalTrace; linarith [u.norm_sq]
  rw [h]
  simp [diagonalTrace, modelK, UnitColumn.weight]

theorem k_active_iff {k t : ℝ} (hk : 2 < k) (ht : UnitPrice t) :
    (∃ p, UnitPrice p ∧ modelK k t p = curve p) ↔ t = 0 ∨ t = 1 := by
  constructor
  · rintro ⟨p,hp,eq⟩
    by_contra! hn
    exact (k_strict hk (lt_of_le_of_ne ht.1 hn.1.symm) (lt_of_le_of_ne ht.2 hn.2) hp).ne eq.symm
  · rintro (rfl|rfl)
    · exact ⟨1, ⟨by norm_num,le_rfl⟩, by norm_num [modelK,curve]⟩
    · exact ⟨0, ⟨le_rfl,by norm_num⟩, by norm_num [modelK,curve]⟩

theorem k_supported_cost {k t : ℝ} (hk : 2 < k) (ht : UnitPrice t)
    (active : ∃ p, UnitPrice p ∧ modelK k t p = curve p) :
    Serves (modelK k) t 1 ∧ ∀ d, Serves (modelK k) t d → 1 ≤ d := by
  have ends := (k_active_iff hk ht).mp active
  have hm := supported_cost ht ((optimal_m_endpoints ht).mpr ends)
  have eq : ∀ p, modelK k t p = modelM t p := by
    rcases ends with rfl|rfl <;> intro p <;> norm_num [modelK,modelM,min_eq_left hk.le]
  simpa only [Serves, eq] using hm

/-- The relaxed optimum over all finite convex combinations of actual presets. -/
theorem k_relaxed_cost {k : ℝ} (hk : 2 < k) :
    (∃ l, Relaxed (kLine k) l ∧ ∀ p, UnitPrice p → l.eval p - curve p ≤ 1/2) ∧
    (∀ l, Relaxed (kLine k) l → ∀ d, (∀ p, UnitPrice p → l.eval p - curve p ≤ d) → 1/2 ≤ d) := by
  let z : {t : ℝ // UnitPrice t} := ⟨0,le_rfl,by norm_num⟩
  let o : {t : ℝ // UnitPrice t} := ⟨1,by norm_num,le_rfl⟩
  constructor
  · refine ⟨mix (kLine k z) (kLine k o) (1/2),
      Relaxed.combine (.preset z) (.preset o) ⟨by norm_num,by norm_num⟩,?_⟩
    intro p hp
    rw [mix_eval]
    rcases le_total (-1+2*p) 0 with h|h
    · norm_num [kLine,z,o,Line.eval,curve,min_eq_left hk.le,min_eq_left h]; linarith [hp.1]
    · norm_num [kLine,z,o,Line.eval,curve,min_eq_left hk.le,min_eq_right h]; linarith [hp.2]
  · intro l hl
    have mid : curve (1/2) ≤ l.eval (1/2) := by
      induction hl with
      | preset t => exact k_lower hk t.property ⟨by norm_num,by norm_num⟩
      | combine hl hm hw ihl ihm =>
        rw [mix_eval]
        nlinarith [mul_nonneg (sub_nonneg.mpr hw.2) (sub_nonneg.mpr ihl),
          mul_nonneg hw.1 (sub_nonneg.mpr ihm)]
    intro d serves
    have a := serves 0 ⟨le_rfl,by norm_num⟩
    have b := serves 1 ⟨by norm_num,le_rfl⟩
    norm_num [curve,Line.eval] at mid a b
    linarith

theorem k_realizes_each_regret {d : ℝ} (lo : 1/2 < d) (hi : d < 1) :
    ∃ k > (2 : ℝ), OptimalOne (modelK k) d := by
  have pos : 0 < 1-d := by linarith
  have hk : 2 < 1/(1-d) := (lt_div_iff₀ pos).mpr (by linarith)
  refine ⟨_,hk,?_⟩
  simpa using k_regret hk

open Filter Topology

theorem k_realizable_relaxed_limit :
    Tendsto (fun k : ℝ => (1-1/k)/(1/2)) atTop (𝓝 2) := by
  have h := (tendsto_const_nhds (x := (1:ℝ))).sub
    (tendsto_inv_atTop_zero (𝕜 := ℝ))
  simpa [div_eq_mul_inv] using h.div_const (1/2)

theorem k_supported_realizable_limit :
    Tendsto (fun k : ℝ => 1/(1-1/k)) (𝓝[>] 2) (𝓝 2) := by
  have h : ContinuousAt (fun k : ℝ => 1/(1-1/k)) 2 :=
    continuousAt_const.div (continuousAt_const.sub
      (continuousAt_const.div continuousAt_id (by norm_num))) (by norm_num)
  convert h.continuousWithinAt.tendsto (s := Set.Ioi 2) using 1; norm_num

end SpectralMenus
