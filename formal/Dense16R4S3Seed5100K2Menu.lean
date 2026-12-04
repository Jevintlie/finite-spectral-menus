import Dense16R4S3Seed5100K2U0
import Dense16R4S3Seed5100K2U1
import Dense16R4S3Seed5100K2V0
import Dense16R4S3Seed5100K2V1
import Dense16R4S3Seed5100K2V2
import Dense16R4S3Seed5100K2E0S0
import Dense16R4S3Seed5100K2E0S1
import Dense16R4S3Seed5100K2E0S2
import Dense16R4S3Seed5100K2E1S0
import Dense16R4S3Seed5100K2E1S1
import Dense16R4S3Seed5100K2E1S2
import Dense16R4S3Seed5100K2E2S0
import Dense16R4S3Seed5100K2E2S1
import Dense16R4S3Seed5100K2E2S2
import Dense16R4S3Seed5100K2D0S0
import Dense16R4S3Seed5100K2D0S1
import Dense16R4S3Seed5100K2D0S2
import Dense16R4S3Seed5100K2D1S0
import Dense16R4S3Seed5100K2D1S1
import Dense16R4S3Seed5100K2D1S2

namespace SpectralMenus.Dense16R4S3Seed5100K2Menu
open Dense16R4S3Seed5100K2Data ArchiveModel
open scoped Matrix
set_option maxHeartbeats 0
noncomputable def upper : ℝ := ((7518785387534337:ℝ)/36028797018963968)
noncomputable def lower : ℝ := ((7518425099564147:ℝ)/36028797018963968)
noncomputable def duration : ℝ := ((2:ℝ)/1)
noncomputable def cut0 : ℝ := ((0:ℝ)/1)
noncomputable def bottom0 : ℝ := ((-314151043486323635010883568635693341448754513072112791591078731774133:ℝ)/26959946667150639794667015087019630673637144422540572481103610249216)
theorem bottom0_bound (s : Fin 3) (P : Preset) : bottom0≤(branch M s P).eval cut0 := by
  fin_cases s
  · exact (by norm_num [bottom0,Dense16R4S3Seed5100K2E0S0.value] : bottom0≤Dense16R4S3Seed5100K2E0S0.value).trans (Dense16R4S3Seed5100K2E0S0.floor P)
  · exact (by norm_num [bottom0,Dense16R4S3Seed5100K2E0S1.value] : bottom0≤Dense16R4S3Seed5100K2E0S1.value).trans (Dense16R4S3Seed5100K2E0S1.floor P)
  · exact (by norm_num [bottom0,Dense16R4S3Seed5100K2E0S2.value] : bottom0≤Dense16R4S3Seed5100K2E0S2.value).trans (Dense16R4S3Seed5100K2E0S2.floor P)
noncomputable def cut1 : ℝ := ((27359341:ℝ)/33554432)
noncomputable def bottom1 : ℝ := ((-230164344876986916253871907916569525515966617587010965080445740751079:ℝ)/26959946667150639794667015087019630673637144422540572481103610249216)
theorem bottom1_bound (s : Fin 3) (P : Preset) : bottom1≤(branch M s P).eval cut1 := by
  fin_cases s
  · exact (by norm_num [bottom1,Dense16R4S3Seed5100K2E1S0.value] : bottom1≤Dense16R4S3Seed5100K2E1S0.value).trans (Dense16R4S3Seed5100K2E1S0.floor P)
  · exact (by norm_num [bottom1,Dense16R4S3Seed5100K2E1S1.value] : bottom1≤Dense16R4S3Seed5100K2E1S1.value).trans (Dense16R4S3Seed5100K2E1S1.floor P)
  · exact (by norm_num [bottom1,Dense16R4S3Seed5100K2E1S2.value] : bottom1≤Dense16R4S3Seed5100K2E1S2.value).trans (Dense16R4S3Seed5100K2E1S2.floor P)
noncomputable def cut2 : ℝ := ((2:ℝ)/1)
noncomputable def bottom2 : ℝ := ((-165374526365164210690990585383726199937777514710346509089019389289317:ℝ)/26959946667150639794667015087019630673637144422540572481103610249216)
theorem bottom2_bound (s : Fin 3) (P : Preset) : bottom2≤(branch M s P).eval cut2 := by
  fin_cases s
  · exact (by norm_num [bottom2,Dense16R4S3Seed5100K2E2S0.value] : bottom2≤Dense16R4S3Seed5100K2E2S0.value).trans (Dense16R4S3Seed5100K2E2S0.floor P)
  · exact (by norm_num [bottom2,Dense16R4S3Seed5100K2E2S1.value] : bottom2≤Dense16R4S3Seed5100K2E2S1.value).trans (Dense16R4S3Seed5100K2E2S1.floor P)
  · exact (by norm_num [bottom2,Dense16R4S3Seed5100K2E2S2.value] : bottom2≤Dense16R4S3Seed5100K2E2S2.value).trans (Dense16R4S3Seed5100K2E2S2.floor P)
noncomputable def saved : Fin 2 → Preset := ![Dense16R4S3Seed5100K2U0.P,Dense16R4S3Seed5100K2U1.P]
theorem seg0 (p : ℝ) (a : cut0≤p) (b : p≤cut1) : Covers L Dense16R4S3Seed5100K2U0.P p upper := by
  apply covers_between a b
  · apply MultiCertificate.endpoint M (1:Fin 3) _ (by norm_num [cut0]) _ bottom0_bound
    rw [Dense16R4S3Seed5100K2U0.branch1]; norm_num [Dense16R4S3Seed5100K2U0.line1,cut0,bottom0,upper,Line.eval]
  · apply MultiCertificate.endpoint M (1:Fin 3) _ (by norm_num [cut1]) _ bottom1_bound
    rw [Dense16R4S3Seed5100K2U0.branch1]; norm_num [Dense16R4S3Seed5100K2U0.line1,cut1,bottom1,upper,Line.eval]
theorem seg1 (p : ℝ) (a : cut1≤p) (b : p≤cut2) : Covers L Dense16R4S3Seed5100K2U1.P p upper := by
  apply covers_between a b
  · apply MultiCertificate.endpoint M (1:Fin 3) _ (by norm_num [cut1]) _ bottom1_bound
    rw [Dense16R4S3Seed5100K2U1.branch1]; norm_num [Dense16R4S3Seed5100K2U1.line1,cut1,bottom1,upper,Line.eval]
  · apply MultiCertificate.endpoint M (1:Fin 3) _ (by norm_num [cut2]) _ bottom2_bound
    rw [Dense16R4S3Seed5100K2U1.branch1]; norm_num [Dense16R4S3Seed5100K2U1.line1,cut2,bottom2,upper,Line.eval]
theorem saved_upper (p : ℝ) (hp : p∈Set.Icc 0 duration) : ∃ i, Covers L (saved i) p upper := by
  have left0 : cut0≤p := by simpa [cut0] using hp.1
  by_cases right0 : p≤cut1
  · exact ⟨0,seg0 p left0 right0⟩
  have left1 := le_of_not_ge right0
  exact ⟨1,seg1 p left1 (by simpa [cut2,duration] using hp.2)⟩
noncomputable def w0 : ℝ := ((0:ℝ)/1)
noncomputable def cap0 : ℝ := ((-5764039867581760214950066881755987555490820467001680645521103871489887212640494356522515314910481369935052954555375486426591552881349863592683050600362411681032028818347026919:ℝ)/494660802946209068142226368803999763432209636995010677175975136282127409794324808535404270516202821718266103313098599787410743755539384618035977434263896275483718157825212416)
theorem witness0 : (branch M (0:Fin 3) Dense16R4S3Seed5100K2V0.P).eval w0≤cap0 := by
  rw [Dense16R4S3Seed5100K2V0.branch0]; norm_num [cap0,w0,Dense16R4S3Seed5100K2V0.line0,Line.eval]
noncomputable def w1 : ℝ := ((7344027248555031:ℝ)/9007199254740992)
noncomputable def cap1 : ℝ := ((-304305189640066443029411154544732683395121206147671116758335891002382855249326559576810867431738208832559923294744746412112600709725845752285830060141539950195389434092239647144465003616771921:ℝ)/35644067325173400145812756397925547425532625780426201308260415836381707688352186716264860836283010814241471327818216596111024257501394260488305388351041503695675618471160716768657466443431936)
theorem witness1 : (branch M (1:Fin 3) Dense16R4S3Seed5100K2V1.P).eval w1≤cap1 := by
  rw [Dense16R4S3Seed5100K2V1.branch1]; norm_num [cap1,w1,Dense16R4S3Seed5100K2V1.line1,Line.eval]
noncomputable def w2 : ℝ := ((9006891045761355:ℝ)/4503599627370496)
noncomputable def cap2 : ℝ := ((-218647180398049496931762934283858382294754659438685560539233287419369524053913087587787743131732261723228950890532443911867098921106133792080538584361301966321139125517834067590296437297027167:ℝ)/35644067325173400143434823830815039248029395072216591633516881669749129313754400156455761085073304403168187548565565436654163105002402772194884840290485520364257489005174797533278347949244416)
theorem witness2 : (branch M (1:Fin 3) Dense16R4S3Seed5100K2V2.P).eval w2≤cap2 := by
  rw [Dense16R4S3Seed5100K2V2.branch1]; norm_num [cap2,w2,Dense16R4S3Seed5100K2V2.line1,Line.eval]
noncomputable def dual0 : Fin 3 → ℝ := ![Dense16R4S3Seed5100K2D0S0.price,Dense16R4S3Seed5100K2D0S1.price,Dense16R4S3Seed5100K2D0S2.price]
noncomputable def floors0 : Fin 3 → ℝ := ![Dense16R4S3Seed5100K2D0S0.value,Dense16R4S3Seed5100K2D0S1.value,Dense16R4S3Seed5100K2D0S2.value]
theorem pair0 (P : Preset) : ¬ (Covers L P w0 lower ∧ Covers L P w1 lower) := by
  apply MultiCertificate.pair M (by norm_num [w0,w1]) _ _ _ _
    (by norm_num [w0]) (by norm_num [w1]) witness0 witness1 dual0 floors0 _ _ _ P
  · intro s; fin_cases s
    · change Dense16R4S3Seed5100K2D0S0.price∈Set.Icc w0 w1; norm_num [Set.mem_Icc,w0,w1,Dense16R4S3Seed5100K2D0S0.price]
    · change Dense16R4S3Seed5100K2D0S1.price∈Set.Icc w0 w1; norm_num [Set.mem_Icc,w0,w1,Dense16R4S3Seed5100K2D0S1.price]
    · change Dense16R4S3Seed5100K2D0S2.price∈Set.Icc w0 w1; norm_num [Set.mem_Icc,w0,w1,Dense16R4S3Seed5100K2D0S2.price]
  · intro s Q; fin_cases s
    · exact Dense16R4S3Seed5100K2D0S0.floor Q
    · exact Dense16R4S3Seed5100K2D0S1.floor Q
    · exact Dense16R4S3Seed5100K2D0S2.floor Q
  · intro s; fin_cases s
    · change (1-(Dense16R4S3Seed5100K2D0S0.price-w0)/(w1-w0))*cap0+(Dense16R4S3Seed5100K2D0S0.price-w0)/(w1-w0)*cap1+lower<Dense16R4S3Seed5100K2D0S0.value
      norm_num [dual0,floors0,w0,w1,cap0,cap1,lower,Dense16R4S3Seed5100K2D0S0.price,Dense16R4S3Seed5100K2D0S0.value]
    · change (1-(Dense16R4S3Seed5100K2D0S1.price-w0)/(w1-w0))*cap0+(Dense16R4S3Seed5100K2D0S1.price-w0)/(w1-w0)*cap1+lower<Dense16R4S3Seed5100K2D0S1.value
      norm_num [dual0,floors0,w0,w1,cap0,cap1,lower,Dense16R4S3Seed5100K2D0S1.price,Dense16R4S3Seed5100K2D0S1.value]
    · change (1-(Dense16R4S3Seed5100K2D0S2.price-w0)/(w1-w0))*cap0+(Dense16R4S3Seed5100K2D0S2.price-w0)/(w1-w0)*cap1+lower<Dense16R4S3Seed5100K2D0S2.value
      norm_num [dual0,floors0,w0,w1,cap0,cap1,lower,Dense16R4S3Seed5100K2D0S2.price,Dense16R4S3Seed5100K2D0S2.value]
noncomputable def dual1 : Fin 3 → ℝ := ![Dense16R4S3Seed5100K2D1S0.price,Dense16R4S3Seed5100K2D1S1.price,Dense16R4S3Seed5100K2D1S2.price]
noncomputable def floors1 : Fin 3 → ℝ := ![Dense16R4S3Seed5100K2D1S0.value,Dense16R4S3Seed5100K2D1S1.value,Dense16R4S3Seed5100K2D1S2.value]
theorem pair1 (P : Preset) : ¬ (Covers L P w1 lower ∧ Covers L P w2 lower) := by
  apply MultiCertificate.pair M (by norm_num [w1,w2]) _ _ _ _
    (by norm_num [w1]) (by norm_num [w2]) witness1 witness2 dual1 floors1 _ _ _ P
  · intro s; fin_cases s
    · change Dense16R4S3Seed5100K2D1S0.price∈Set.Icc w1 w2; norm_num [Set.mem_Icc,w1,w2,Dense16R4S3Seed5100K2D1S0.price]
    · change Dense16R4S3Seed5100K2D1S1.price∈Set.Icc w1 w2; norm_num [Set.mem_Icc,w1,w2,Dense16R4S3Seed5100K2D1S1.price]
    · change Dense16R4S3Seed5100K2D1S2.price∈Set.Icc w1 w2; norm_num [Set.mem_Icc,w1,w2,Dense16R4S3Seed5100K2D1S2.price]
  · intro s Q; fin_cases s
    · exact Dense16R4S3Seed5100K2D1S0.floor Q
    · exact Dense16R4S3Seed5100K2D1S1.floor Q
    · exact Dense16R4S3Seed5100K2D1S2.floor Q
  · intro s; fin_cases s
    · change (1-(Dense16R4S3Seed5100K2D1S0.price-w1)/(w2-w1))*cap1+(Dense16R4S3Seed5100K2D1S0.price-w1)/(w2-w1)*cap2+lower<Dense16R4S3Seed5100K2D1S0.value
      norm_num [dual1,floors1,w1,w2,cap1,cap2,lower,Dense16R4S3Seed5100K2D1S0.price,Dense16R4S3Seed5100K2D1S0.value]
    · change (1-(Dense16R4S3Seed5100K2D1S1.price-w1)/(w2-w1))*cap1+(Dense16R4S3Seed5100K2D1S1.price-w1)/(w2-w1)*cap2+lower<Dense16R4S3Seed5100K2D1S1.value
      norm_num [dual1,floors1,w1,w2,cap1,cap2,lower,Dense16R4S3Seed5100K2D1S1.price,Dense16R4S3Seed5100K2D1S1.value]
    · change (1-(Dense16R4S3Seed5100K2D1S2.price-w1)/(w2-w1))*cap1+(Dense16R4S3Seed5100K2D1S2.price-w1)/(w2-w1)*cap2+lower<Dense16R4S3Seed5100K2D1S2.value
      norm_num [dual1,floors1,w1,w2,cap1,cap2,lower,Dense16R4S3Seed5100K2D1S2.price,Dense16R4S3Seed5100K2D1S2.value]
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
  letI : Nonempty Preset := ⟨Dense16R4S3Seed5100K2U0.P⟩
  exact family M
theorem minimax : lower < Greedy.optimum model duration 2 ∧ Greedy.optimum model duration 2 ≤ upper := by
  apply MinimaxCertificate.optimum_bounds model (by norm_num [duration]) (by norm_num [lower]) (by norm_num [upper]) (by decide)
  · exact every_menu_lower
  · exact ⟨saved,saved_upper⟩

end SpectralMenus.Dense16R4S3Seed5100K2Menu
