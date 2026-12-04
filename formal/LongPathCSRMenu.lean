import LongPathCSRU0
import LongPathCSRU1
import LongPathModelV0
import LongPathModelV1
import LongPathModelV2
import LongPathModelE0S0
import LongPathModelE0S1
import LongPathModelE1S0
import LongPathModelE1S1
import LongPathModelE2S0
import LongPathModelE2S1
import LongPathModelD0S0
import LongPathModelD0S1
import LongPathModelD1S0
import LongPathModelD1S1

namespace SpectralMenus.LongPathCSRMenu
open LongPathModelData ArchiveModel
open scoped Matrix
set_option maxHeartbeats 0
noncomputable def upper : ℝ := ((6147988521330305:ℝ)/72057594037927936)
noncomputable def lower : ℝ := ((3073633972694963:ℝ)/36028797018963968)
noncomputable def duration : ℝ := ((2:ℝ)/1)
noncomputable def cut0 : ℝ := ((0:ℝ)/1)
noncomputable def bottom0 : ℝ := ((-1453242380051:ℝ)/274877906944)
theorem bottom0_bound (s : Fin 2) (P : Preset) : bottom0≤(branch M s P).eval cut0 := by
  fin_cases s
  · exact (by norm_num [bottom0,LongPathModelE0S0.value] : bottom0≤LongPathModelE0S0.value).trans (LongPathModelE0S0.floor P)
  · exact (by norm_num [bottom0,LongPathModelE0S1.value] : bottom0≤LongPathModelE0S1.value).trans (LongPathModelE0S1.floor P)
noncomputable def cut1 : ℝ := ((48921289:ℝ)/67108864)
noncomputable def bottom1 : ℝ := ((-39918346013702723919747767:ℝ)/9671406556917033397649408)
theorem bottom1_bound (s : Fin 2) (P : Preset) : bottom1≤(branch M s P).eval cut1 := by
  fin_cases s
  · exact (by norm_num [bottom1,LongPathModelE1S0.value] : bottom1≤LongPathModelE1S0.value).trans (LongPathModelE1S0.floor P)
  · exact (by norm_num [bottom1,LongPathModelE1S1.value] : bottom1≤LongPathModelE1S1.value).trans (LongPathModelE1S1.floor P)
noncomputable def cut2 : ℝ := ((2:ℝ)/1)
noncomputable def bottom2 : ℝ := ((-56361303987544673:ℝ)/18014398509481984)
theorem bottom2_bound (s : Fin 2) (P : Preset) : bottom2≤(branch M s P).eval cut2 := by
  fin_cases s
  · exact (by norm_num [bottom2,LongPathModelE2S0.value] : bottom2≤LongPathModelE2S0.value).trans (LongPathModelE2S0.floor P)
  · exact (by norm_num [bottom2,LongPathModelE2S1.value] : bottom2≤LongPathModelE2S1.value).trans (LongPathModelE2S1.floor P)
noncomputable def saved : Fin 2 → Preset := ![LongPathCSRU0.P,LongPathCSRU1.P]
theorem seg0 (p : ℝ) (a : cut0≤p) (b : p≤cut1) : Covers L LongPathCSRU0.P p upper := by
  apply covers_between a b
  · apply MultiCertificate.endpoint M (0:Fin 2) _ (by norm_num [cut0]) _ bottom0_bound
    rw [LongPathCSRU0.branch0]; norm_num [LongPathCSRU0.line0,cut0,bottom0,upper,Line.eval]
  · apply MultiCertificate.endpoint M (0:Fin 2) _ (by norm_num [cut1]) _ bottom1_bound
    rw [LongPathCSRU0.branch0]; norm_num [LongPathCSRU0.line0,cut1,bottom1,upper,Line.eval]
theorem seg1 (p : ℝ) (a : cut1≤p) (b : p≤cut2) : Covers L LongPathCSRU1.P p upper := by
  apply covers_between a b
  · apply MultiCertificate.endpoint M (0:Fin 2) _ (by norm_num [cut1]) _ bottom1_bound
    rw [LongPathCSRU1.branch0]; norm_num [LongPathCSRU1.line0,cut1,bottom1,upper,Line.eval]
  · apply MultiCertificate.endpoint M (0:Fin 2) _ (by norm_num [cut2]) _ bottom2_bound
    rw [LongPathCSRU1.branch0]; norm_num [LongPathCSRU1.line0,cut2,bottom2,upper,Line.eval]
theorem saved_upper (p : ℝ) (hp : p∈Set.Icc 0 duration) : ∃ i, Covers L (saved i) p upper := by
  have left0 : cut0≤p := by simpa [cut0] using hp.1
  by_cases right0 : p≤cut1
  · exact ⟨0,seg0 p left0 right0⟩
  have left1 := le_of_not_ge right0
  exact ⟨1,seg1 p left1 (by simpa [cut2,duration] using hp.2)⟩
noncomputable def w0 : ℝ := ((0:ℝ)/1)
noncomputable def cap0 : ℝ := ((-2906484760101:ℝ)/549755813888)
theorem witness0 : (branch M (0:Fin 2) LongPathModelV0.P).eval w0≤cap0 := by
  exact LongPathModelV0.witness
noncomputable def w1 : ℝ := ((6565539872699415:ℝ)/9007199254740992)
noncomputable def cap1 : ℝ := ((-5357850435389362061146984262583913:ℝ)/1298074214633706907132624082305024)
theorem witness1 : (branch M (0:Fin 2) LongPathModelV1.P).eval w1≤cap1 := by
  exact LongPathModelV1.witness
noncomputable def w2 : ℝ := ((9006291590572541:ℝ)/4503599627370496)
noncomputable def cap2 : ℝ := ((-507676687313786019972203576640221:ℝ)/162259276829213363391578010288128)
theorem witness2 : (branch M (1:Fin 2) LongPathModelV2.P).eval w2≤cap2 := by
  exact LongPathModelV2.witness
noncomputable def dual0 : Fin 2 → ℝ := ![LongPathModelD0S0.price,LongPathModelD0S1.price]
noncomputable def floors0 : Fin 2 → ℝ := ![LongPathModelD0S0.value,LongPathModelD0S1.value]
theorem pair0 (P : Preset) : ¬ (Covers L P w0 lower ∧ Covers L P w1 lower) := by
  apply MultiCertificate.pair M (by norm_num [w0,w1]) _ _ _ _
    (by norm_num [w0]) (by norm_num [w1]) witness0 witness1 dual0 floors0 _ _ _ P
  · intro s; fin_cases s
    · change LongPathModelD0S0.price∈Set.Icc w0 w1; norm_num [Set.mem_Icc,w0,w1,LongPathModelD0S0.price]
    · change LongPathModelD0S1.price∈Set.Icc w0 w1; norm_num [Set.mem_Icc,w0,w1,LongPathModelD0S1.price]
  · intro s Q; fin_cases s
    · exact LongPathModelD0S0.floor Q
    · exact LongPathModelD0S1.floor Q
  · intro s; fin_cases s
    · change (1-(LongPathModelD0S0.price-w0)/(w1-w0))*cap0+(LongPathModelD0S0.price-w0)/(w1-w0)*cap1+lower<LongPathModelD0S0.value
      norm_num [dual0,floors0,w0,w1,cap0,cap1,lower,LongPathModelD0S0.price,LongPathModelD0S0.value]
    · change (1-(LongPathModelD0S1.price-w0)/(w1-w0))*cap0+(LongPathModelD0S1.price-w0)/(w1-w0)*cap1+lower<LongPathModelD0S1.value
      norm_num [dual0,floors0,w0,w1,cap0,cap1,lower,LongPathModelD0S1.price,LongPathModelD0S1.value]
noncomputable def dual1 : Fin 2 → ℝ := ![LongPathModelD1S0.price,LongPathModelD1S1.price]
noncomputable def floors1 : Fin 2 → ℝ := ![LongPathModelD1S0.value,LongPathModelD1S1.value]
theorem pair1 (P : Preset) : ¬ (Covers L P w1 lower ∧ Covers L P w2 lower) := by
  apply MultiCertificate.pair M (by norm_num [w1,w2]) _ _ _ _
    (by norm_num [w1]) (by norm_num [w2]) witness1 witness2 dual1 floors1 _ _ _ P
  · intro s; fin_cases s
    · change LongPathModelD1S0.price∈Set.Icc w1 w2; norm_num [Set.mem_Icc,w1,w2,LongPathModelD1S0.price]
    · change LongPathModelD1S1.price∈Set.Icc w1 w2; norm_num [Set.mem_Icc,w1,w2,LongPathModelD1S1.price]
  · intro s Q; fin_cases s
    · exact LongPathModelD1S0.floor Q
    · exact LongPathModelD1S1.floor Q
  · intro s; fin_cases s
    · change (1-(LongPathModelD1S0.price-w1)/(w2-w1))*cap1+(LongPathModelD1S0.price-w1)/(w2-w1)*cap2+lower<LongPathModelD1S0.value
      norm_num [dual1,floors1,w1,w2,cap1,cap2,lower,LongPathModelD1S0.price,LongPathModelD1S0.value]
    · change (1-(LongPathModelD1S1.price-w1)/(w2-w1))*cap1+(LongPathModelD1S1.price-w1)/(w2-w1)*cap2+lower<LongPathModelD1S1.value
      norm_num [dual1,floors1,w1,w2,cap1,cap2,lower,LongPathModelD1S1.price,LongPathModelD1S1.value]
noncomputable def pts : Fin 3 → ℝ := ![w0,w1,w2]
theorem every_menu_lower (Q : Fin 2 → Preset) :
    ∃ p ∈ Set.Icc 0 duration, ∀ i, ¬ Covers L (Q i) p lower := by
  have ord : Monotone pts := by
    apply Fin.monotone_iff_le_succ.mpr; intro i; fin_cases i
    · change w0≤w1; norm_num [w0,w1]
    · change w1≤w2; norm_num [w1,w2]
  have adj (i : Fin 2) (P : Preset) : ¬ (Covers L P (pts i.castSucc) lower ∧ Covers L P (pts i.succ) lower) := by
    fin_cases i
    · exact pair0 P
    · exact pair1 P
  obtain ⟨i,h⟩ := lower_certificate _ Q pts ord lower adj
  exact ⟨pts i,⟨(by change 0≤w0; norm_num [w0] : 0≤pts 0).trans (ord (Fin.zero_le i)),
    (ord (Fin.le_last i)).trans (by change w2≤duration; norm_num [w2,duration])⟩,h⟩
noncomputable def model : Family Preset := by
  letI : Nonempty Preset := ⟨LongPathCSRU0.P⟩
  exact family M
theorem minimax : lower < Greedy.optimum model duration 2 ∧ Greedy.optimum model duration 2 ≤ upper := by
  apply MinimaxCertificate.optimum_bounds model (by norm_num [duration]) (by norm_num [lower]) (by norm_num [upper]) (by decide)
  · exact every_menu_lower
  · exact ⟨saved,saved_upper⟩

end SpectralMenus.LongPathCSRMenu
