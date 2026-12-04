import BGrid128R2Seed6401U0
import BGrid128R2Seed6401U1
import BGrid128R2Seed6401V0
import BGrid128R2Seed6401V1
import BGrid128R2Seed6401V2
import BGrid128R2Seed6401E0S0
import BGrid128R2Seed6401E0S1
import BGrid128R2Seed6401E1S0
import BGrid128R2Seed6401E1S1
import BGrid128R2Seed6401E2S0
import BGrid128R2Seed6401E2S1
import BGrid128R2Seed6401D0S0
import BGrid128R2Seed6401D0S1
import BGrid128R2Seed6401D1S0
import BGrid128R2Seed6401D1S1

namespace SpectralMenus.BGrid128R2Seed6401Menu
open BGrid128R2Seed6401Data ArchiveModel
open scoped Matrix
set_option maxHeartbeats 0
noncomputable def upper : ℝ := ((6412178092369857:ℝ)/72057594037927936)
noncomputable def lower : ℝ := ((3205728758214739:ℝ)/36028797018963968)
noncomputable def duration : ℝ := ((2:ℝ)/1)
noncomputable def cut0 : ℝ := ((0:ℝ)/1)
noncomputable def bottom0 : ℝ := ((-38445081840045448235071618125883800657867358918706651682599335234017:ℝ)/6739986666787659948666753771754907668409286105635143120275902562304)
theorem bottom0_bound (s : Fin 2) (P : Preset) : bottom0≤(branch M s P).eval cut0 := by
  fin_cases s
  · exact (by norm_num [bottom0,BGrid128R2Seed6401E0S0.value] : bottom0≤BGrid128R2Seed6401E0S0.value).trans (BGrid128R2Seed6401E0S0.floor P)
  · exact (by norm_num [bottom0,BGrid128R2Seed6401E0S1.value] : bottom0≤BGrid128R2Seed6401E0S1.value).trans (BGrid128R2Seed6401E0S1.floor P)
noncomputable def cut1 : ℝ := ((27407099:ℝ)/33554432)
noncomputable def bottom1 : ℝ := ((-25368502762038222557924449620300863385585068597531914092173681519669:ℝ)/6739986666787659948666753771754907668409286105635143120275902562304)
theorem bottom1_bound (s : Fin 2) (P : Preset) : bottom1≤(branch M s P).eval cut1 := by
  fin_cases s
  · exact (by norm_num [bottom1,BGrid128R2Seed6401E1S0.value] : bottom1≤BGrid128R2Seed6401E1S0.value).trans (BGrid128R2Seed6401E1S0.floor P)
  · exact (by norm_num [bottom1,BGrid128R2Seed6401E1S1.value] : bottom1≤BGrid128R2Seed6401E1S1.value).trans (BGrid128R2Seed6401E1S1.floor P)
noncomputable def cut2 : ℝ := ((2:ℝ)/1)
noncomputable def bottom2 : ℝ := ((-5639897610659660346839421133663653061564239811464659719681438914563:ℝ)/3369993333393829974333376885877453834204643052817571560137951281152)
theorem bottom2_bound (s : Fin 2) (P : Preset) : bottom2≤(branch M s P).eval cut2 := by
  fin_cases s
  · exact (by norm_num [bottom2,BGrid128R2Seed6401E2S0.value] : bottom2≤BGrid128R2Seed6401E2S0.value).trans (BGrid128R2Seed6401E2S0.floor P)
  · exact (by norm_num [bottom2,BGrid128R2Seed6401E2S1.value] : bottom2≤BGrid128R2Seed6401E2S1.value).trans (BGrid128R2Seed6401E2S1.floor P)
noncomputable def saved : Fin 2 → Preset := ![BGrid128R2Seed6401U0.P,BGrid128R2Seed6401U1.P]
theorem seg0 (p : ℝ) (a : cut0≤p) (b : p≤cut1) : Covers L BGrid128R2Seed6401U0.P p upper := by
  apply covers_between a b
  · apply MultiCertificate.endpoint M (1:Fin 2) _ (by norm_num [cut0]) _ bottom0_bound
    rw [BGrid128R2Seed6401U0.branch1]; norm_num [BGrid128R2Seed6401U0.line1,cut0,bottom0,upper,Line.eval]
  · apply MultiCertificate.endpoint M (1:Fin 2) _ (by norm_num [cut1]) _ bottom1_bound
    rw [BGrid128R2Seed6401U0.branch1]; norm_num [BGrid128R2Seed6401U0.line1,cut1,bottom1,upper,Line.eval]
theorem seg1 (p : ℝ) (a : cut1≤p) (b : p≤cut2) : Covers L BGrid128R2Seed6401U1.P p upper := by
  apply covers_between a b
  · apply MultiCertificate.endpoint M (0:Fin 2) _ (by norm_num [cut1]) _ bottom1_bound
    rw [BGrid128R2Seed6401U1.branch0]; norm_num [BGrid128R2Seed6401U1.line0,cut1,bottom1,upper,Line.eval]
  · apply MultiCertificate.endpoint M (0:Fin 2) _ (by norm_num [cut2]) _ bottom2_bound
    rw [BGrid128R2Seed6401U1.branch0]; norm_num [BGrid128R2Seed6401U1.line0,cut2,bottom2,upper,Line.eval]
theorem saved_upper (p : ℝ) (hp : p∈Set.Icc 0 duration) : ∃ i, Covers L (saved i) p upper := by
  have left0 : cut0≤p := by simpa [cut0] using hp.1
  by_cases right0 : p≤cut1
  · exact ⟨0,seg0 p left0 right0⟩
  have left1 := le_of_not_ge right0
  exact ⟨1,seg1 p left1 (by simpa [cut2,duration] using hp.2)⟩
noncomputable def w0 : ℝ := ((0:ℝ)/1)
noncomputable def cap0 : ℝ := ((-42270814513928422997207117657704487970460204700896793218004572396112781870052855:ℝ)/7410693711188237086518138815744052847365437526284144667856566644360592628908032)
theorem witness0 : (branch M (0:Fin 2) BGrid128R2Seed6401V0.P).eval w0≤cap0 := by
  rw [BGrid128R2Seed6401V0.branch0]; norm_num [cap0,w0,BGrid128R2Seed6401V0.line0,Line.eval]
noncomputable def w1 : ℝ := ((7356524991018007:ℝ)/9007199254740992)
noncomputable def cap1 : ℝ := ((-200995982370552687057142961869653225407758798513307502166437353151468324438370908985221990077123:ℝ)/53399675898022785105480180352427035416339135004979582066607721932853346889439322497490192695296)
theorem witness1 : (branch M (1:Fin 2) BGrid128R2Seed6401V1.P).eval w1≤cap1 := by
  rw [BGrid128R2Seed6401V1.branch1]; norm_num [cap1,w1,BGrid128R2Seed6401V1.line1,Line.eval]
noncomputable def w2 : ℝ := ((9006679022193223:ℝ)/4503599627370496)
noncomputable def cap2 : ℝ := ((-55860375626709563989945021518718388497735028036916311094743470559781036562376756060029401477553:ℝ)/33374797436264195913034818080396743256734566887279091255138561041881945072597887865586804850688)
theorem witness2 : (branch M (0:Fin 2) BGrid128R2Seed6401V2.P).eval w2≤cap2 := by
  rw [BGrid128R2Seed6401V2.branch0]; norm_num [cap2,w2,BGrid128R2Seed6401V2.line0,Line.eval]
noncomputable def dual0 : Fin 2 → ℝ := ![BGrid128R2Seed6401D0S0.price,BGrid128R2Seed6401D0S1.price]
noncomputable def floors0 : Fin 2 → ℝ := ![BGrid128R2Seed6401D0S0.value,BGrid128R2Seed6401D0S1.value]
theorem pair0 (P : Preset) : ¬ (Covers L P w0 lower ∧ Covers L P w1 lower) := by
  apply MultiCertificate.pair M (by norm_num [w0,w1]) _ _ _ _
    (by norm_num [w0]) (by norm_num [w1]) witness0 witness1 dual0 floors0 _ _ _ P
  · intro s; fin_cases s
    · change BGrid128R2Seed6401D0S0.price∈Set.Icc w0 w1; norm_num [Set.mem_Icc,w0,w1,BGrid128R2Seed6401D0S0.price]
    · change BGrid128R2Seed6401D0S1.price∈Set.Icc w0 w1; norm_num [Set.mem_Icc,w0,w1,BGrid128R2Seed6401D0S1.price]
  · intro s Q; fin_cases s
    · exact BGrid128R2Seed6401D0S0.floor Q
    · exact BGrid128R2Seed6401D0S1.floor Q
  · intro s; fin_cases s
    · change (1-(BGrid128R2Seed6401D0S0.price-w0)/(w1-w0))*cap0+(BGrid128R2Seed6401D0S0.price-w0)/(w1-w0)*cap1+lower<BGrid128R2Seed6401D0S0.value
      norm_num [dual0,floors0,w0,w1,cap0,cap1,lower,BGrid128R2Seed6401D0S0.price,BGrid128R2Seed6401D0S0.value]
    · change (1-(BGrid128R2Seed6401D0S1.price-w0)/(w1-w0))*cap0+(BGrid128R2Seed6401D0S1.price-w0)/(w1-w0)*cap1+lower<BGrid128R2Seed6401D0S1.value
      norm_num [dual0,floors0,w0,w1,cap0,cap1,lower,BGrid128R2Seed6401D0S1.price,BGrid128R2Seed6401D0S1.value]
noncomputable def dual1 : Fin 2 → ℝ := ![BGrid128R2Seed6401D1S0.price,BGrid128R2Seed6401D1S1.price]
noncomputable def floors1 : Fin 2 → ℝ := ![BGrid128R2Seed6401D1S0.value,BGrid128R2Seed6401D1S1.value]
theorem pair1 (P : Preset) : ¬ (Covers L P w1 lower ∧ Covers L P w2 lower) := by
  apply MultiCertificate.pair M (by norm_num [w1,w2]) _ _ _ _
    (by norm_num [w1]) (by norm_num [w2]) witness1 witness2 dual1 floors1 _ _ _ P
  · intro s; fin_cases s
    · change BGrid128R2Seed6401D1S0.price∈Set.Icc w1 w2; norm_num [Set.mem_Icc,w1,w2,BGrid128R2Seed6401D1S0.price]
    · change BGrid128R2Seed6401D1S1.price∈Set.Icc w1 w2; norm_num [Set.mem_Icc,w1,w2,BGrid128R2Seed6401D1S1.price]
  · intro s Q; fin_cases s
    · exact BGrid128R2Seed6401D1S0.floor Q
    · exact BGrid128R2Seed6401D1S1.floor Q
  · intro s; fin_cases s
    · change (1-(BGrid128R2Seed6401D1S0.price-w1)/(w2-w1))*cap1+(BGrid128R2Seed6401D1S0.price-w1)/(w2-w1)*cap2+lower<BGrid128R2Seed6401D1S0.value
      norm_num [dual1,floors1,w1,w2,cap1,cap2,lower,BGrid128R2Seed6401D1S0.price,BGrid128R2Seed6401D1S0.value]
    · change (1-(BGrid128R2Seed6401D1S1.price-w1)/(w2-w1))*cap1+(BGrid128R2Seed6401D1S1.price-w1)/(w2-w1)*cap2+lower<BGrid128R2Seed6401D1S1.value
      norm_num [dual1,floors1,w1,w2,cap1,cap2,lower,BGrid128R2Seed6401D1S1.price,BGrid128R2Seed6401D1S1.value]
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
  letI : Nonempty Preset := ⟨BGrid128R2Seed6401U0.P⟩
  exact family M
theorem minimax : lower < Greedy.optimum model duration 2 ∧ Greedy.optimum model duration 2 ≤ upper := by
  apply MinimaxCertificate.optimum_bounds model (by norm_num [duration]) (by norm_num [lower]) (by norm_num [upper]) (by decide)
  · exact every_menu_lower
  · exact ⟨saved,saved_upper⟩

end SpectralMenus.BGrid128R2Seed6401Menu
