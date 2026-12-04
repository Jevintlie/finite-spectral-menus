import PathValue
import PathTriBases

namespace SpectralMenus.PathTriMenu
open PathModel PathTriBases
open PathMenu hiding lower upper saved_menu_upper every_menu_lower competitorZ competitorW competitorV pair0 pair1
open scoped Matrix
set_option maxHeartbeats 0
set_option maxRecDepth 12000
noncomputable def lower : ℝ := ((2304960328704947:ℝ)/36028797018963968)
noncomputable def upper : ℝ := ((4610641233350273:ℝ)/72057594037927936)
theorem saved_menu_upper : ∃ P Q : Preset,
    P.val*DyadicTrace.basis 10 u0 u0Scale=DyadicTrace.basis 10 u0 u0Scale ∧
    Q.val*DyadicTrace.basis 10 u1 u1Scale=DyadicTrace.basis 10 u1 u1Scale ∧
    ∀ x : ℝ, 0≤x → x≤2 → Covers effective P x upper ∨ Covers effective Q x upper := by
  obtain ⟨P,fix0,ta0,tc0,_⟩ := u0_projector
  have PZ : Covers effective P pZ upper := by
    apply endpoint_cover P false (b:=bottomZ) (v:=bottomZ+upper) (by norm_num [pZ]) _ bottomZ_bound le_rfl
    change -(_*P.val).trace+pZ*((_*P.val).trace+overhead false) ≤ _
    simp only [A,C,ta0,tc0]
    norm_num [u0taskValue,u0cost0Value,pZ,overhead,bottomZ,upper]
  have PS : Covers effective P pS upper := by
    apply endpoint_cover P false (b:=bottomS) (v:=bottomS+upper) (by norm_num [pS]) _ bottomS_bound le_rfl
    change -(_*P.val).trace+pS*((_*P.val).trace+overhead false) ≤ _
    simp only [A,C,ta0,tc0]
    norm_num [u0taskValue,u0cost0Value,pS,overhead,bottomS,upper]
  obtain ⟨Q,fix1,ta1,tc1,_⟩ := u1_projector
  have QS : Covers effective Q pS upper := by
    apply endpoint_cover Q false (b:=bottomS) (v:=bottomS+upper) (by norm_num [pS]) _ bottomS_bound le_rfl
    change -(_*Q.val).trace+pS*((_*Q.val).trace+overhead false) ≤ _
    simp only [A,C,ta1,tc1]
    norm_num [u1taskValue,u1cost0Value,pS,overhead,bottomS,upper]
  have QE : Covers effective Q pE upper := by
    apply endpoint_cover Q false (b:=bottomE) (v:=bottomE+upper) (by norm_num [pE]) _ bottomE_bound le_rfl
    change -(_*Q.val).trace+pE*((_*Q.val).trace+overhead false) ≤ _
    simp only [A,C,ta1,tc1]
    norm_num [u1taskValue,u1cost0Value,pE,overhead,bottomE,upper]
  refine ⟨P,Q,fix0,fix1,?_⟩
  intro x hx hb; by_cases h : x≤pS
  · exact Or.inl (covers_between (by simpa [pZ] using hx) h PZ PS)
  · exact Or.inr (covers_between (le_of_not_ge h) (by simpa [pE] using hb) QS QE)

theorem competitorZ : ∃ P, (effective P).eval pZ≤hiZ0 := witness_upper (by norm_num [pZ]) false hiZ0_bound
theorem competitorW : ∃ P, (effective P).eval pW≤hiW0 := witness_upper (by norm_num [pW]) false hiW0_bound
theorem competitorV : ∃ P, (effective P).eval pV≤hiV0 := witness_upper (by norm_num [pV]) false hiV0_bound
theorem pair0 (P : Preset) : ¬ (Covers effective P pZ lower ∧ Covers effective P pW lower) := by
  apply both_exclude competitorZ competitorW _ P
  intro s U; cases s
  · apply site_excludes _ _ (p:=pD00) (low:=loD000)
      (by norm_num [pZ,pW]) (by norm_num [pZ,pD00]) (by norm_num [pD00,pW]) (loD000_bound U)
    norm_num [pZ,pW,pD00,hiZ0,hiW0,lower,loD000]
  · apply site_excludes _ _ (p:=pD01) (low:=loD011)
      (by norm_num [pZ,pW]) (by norm_num [pZ,pD01]) (by norm_num [pD01,pW]) (loD011_bound U)
    norm_num [pZ,pW,pD01,hiZ0,hiW0,lower,loD011]
theorem pair1 (P : Preset) : ¬ (Covers effective P pW lower ∧ Covers effective P pV lower) := by
  apply both_exclude competitorW competitorV _ P
  intro s U; cases s
  · apply site_excludes _ _ (p:=pD10) (low:=loD100)
      (by norm_num [pW,pV]) (by norm_num [pW,pD10]) (by norm_num [pD10,pV]) (loD100_bound U)
    norm_num [pW,pV,pD10,hiW0,hiV0,lower,loD100]
  · apply site_excludes _ _ (p:=pD11) (low:=loD111)
      (by norm_num [pW,pV]) (by norm_num [pW,pD11]) (by norm_num [pD11,pV]) (loD111_bound U)
    norm_num [pW,pV,pD11,hiW0,hiV0,lower,loD111]
theorem every_menu_lower (Q : Fin 2 → Preset) :
    ∃ x : ℝ, 0≤x ∧ x≤2 ∧ ∀ i, ¬ Covers effective (Q i) x lower := by
  let w : Fin 3 → ℝ := ![pZ,pW,pV]
  have order : Monotone w := by
    apply Fin.monotone_iff_le_succ.mpr; intro i; fin_cases i
    · change pZ≤pW; norm_num [pZ,pW]
    · change pW≤pV; norm_num [pW,pV]
  have adj (i : Fin 2) (P : Preset) : ¬ (Covers effective P (w i.castSucc) lower ∧ Covers effective P (w i.succ) lower) := by
    fin_cases i
    · exact pair0 P
    · exact pair1 P
  obtain ⟨j,h⟩ := lower_certificate effective Q w order lower adj
  refine ⟨w j,?_,?_,h⟩
  · exact (by norm_num [w,pZ] : 0≤w 0).trans (order (Fin.zero_le j))
  · exact (order (Fin.le_last j)).trans (by change pV≤2; norm_num [pV])

theorem minimax : lower < Greedy.optimum PathValue.model 2 2 ∧ Greedy.optimum PathValue.model 2 2≤upper := by
  apply MinimaxCertificate.optimum_bounds PathValue.model (by norm_num) (by norm_num [lower])
    (by norm_num [upper]) (by decide)
  · intro Q
    obtain ⟨x,l,h,fail⟩ := every_menu_lower Q
    exact ⟨x,⟨l,h⟩,fail⟩
  · obtain ⟨P,Q,_,_,cover⟩ := saved_menu_upper
    refine ⟨![P,Q],?_⟩
    intro x hx
    rcases cover x hx.1 hx.2 with left|right
    · exact ⟨0,left⟩
    · exact ⟨1,right⟩

end SpectralMenus.PathTriMenu
