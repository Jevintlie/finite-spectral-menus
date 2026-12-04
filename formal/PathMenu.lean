import PathModel
import PathBases
import PathZero
import PathEnd
import PathWitnessOne
import PathWitnessTwo
import PathDual0Site0
import PathDual0Site1
import PathDual1Site0
import PathDual1Site1

namespace SpectralMenus.PathMenu
open PathModel PathBases
open scoped Matrix
set_option maxHeartbeats 0
set_option maxRecDepth 12000

noncomputable def upper : ℝ := ((4610641233350081:ℝ)/72057594037927936)
noncomputable def lower : ℝ := ((2304960328704851:ℝ)/36028797018963968)
noncomputable def pZ : ℝ := ((0:ℝ)/1)
noncomputable def loZ0 : ℝ := ((-1445505569575:ℝ)/274877906944)
theorem loZ0_bound : ∀ P : Preset, loZ0≤((Pencils.pencil A (C false) pZ)*P.val).trace+pZ*overhead false := by
  have hp : pZ=PathZero.price := by norm_num [pZ,PathZero.price,PathZero.cMul,PathZero.aMul]
  have v : (∑ j, PathZero.lo0 j)+PathZero.price*overhead false=loZ0 := by norm_num [Fin.sum_univ_two,PathZero.lo0,PathRecord.base,PathZero.aMul,PathZero.price,PathZero.cMul,overhead,pZ,loZ0]
  intro P; rw [hp,←v]
  exact add_le_add_right (PathZero.enclosure0.1 P) _
noncomputable def hiZ0 : ℝ := ((-2891011139149:ℝ)/549755813888)
theorem hiZ0_bound : ∃ P : Preset, ((Pencils.pencil A (C false) pZ)*P.val).trace+pZ*overhead false≤hiZ0 := by
  have hp : pZ=PathZero.price := by norm_num [pZ,PathZero.price,PathZero.cMul,PathZero.aMul]
  have v : (∑ j, PathZero.hi0 j)+PathZero.price*overhead false=hiZ0 := by norm_num [Fin.sum_univ_two,PathZero.hi0,PathRecord.base,PathZero.aMul,PathZero.price,PathZero.cMul,overhead,pZ,hiZ0]
  obtain ⟨P,h⟩ := PathZero.enclosure0.2
  refine ⟨P,?_⟩; rw [hp,←v]; exact add_le_add_right h _
noncomputable def pS : ℝ := ((4472575:ℝ)/16777216)
noncomputable def loS0 : ℝ := ((-11467111499500953432719029:ℝ)/2417851639229258349412352)
theorem loS0_bound : ∀ P : Preset, loS0≤((Pencils.pencil A (C false) pS)*P.val).trace+pS*overhead false := by
  have hp : pS=PathRecord.price := by norm_num [pS,PathRecord.price,PathRecord.cMul,PathRecord.aMul]
  have v : (∑ j, PathRecord.lo0 j)+PathRecord.price*overhead false=loS0 := by norm_num [Fin.sum_univ_two,PathRecord.lo0,PathRecord.base,PathRecord.aMul,PathRecord.price,PathRecord.cMul,overhead,pS,loS0]
  intro P; rw [hp,←v]
  exact add_le_add_right (PathRecord.enclosure0.1 P) _
noncomputable def hiS0 : ℝ := ((-11467111499496555386207925:ℝ)/2417851639229258349412352)
noncomputable def loS1 : ℝ := ((-351266745819434359290263:ℝ)/75557863725914323419136)
theorem loS1_bound : ∀ P : Preset, loS1≤((Pencils.pencil A (C true) pS)*P.val).trace+pS*overhead true := by
  have hp : pS=PathRecord.price := by norm_num [pS,PathRecord.price,PathRecord.cMul,PathRecord.aMul]
  have v : (∑ j, PathRecord.lo1 j)+PathRecord.price*overhead true=loS1 := by norm_num [Fin.sum_univ_two,PathRecord.lo1,PathRecord.base,PathRecord.aMul,PathRecord.price,PathRecord.cMul,overhead,pS,loS1]
  intro P; rw [hp,←v]
  exact add_le_add_right (PathRecord.enclosure1.1 P) _
noncomputable def hiS1 : ℝ := ((-351266745819296920336791:ℝ)/75557863725914323419136)
noncomputable def pE : ℝ := ((2:ℝ)/1)
noncomputable def loE0 : ℝ := ((-241709559077598795:ℝ)/72057594037927936)
theorem loE0_bound : ∀ P : Preset, loE0≤((Pencils.pencil A (C false) pE)*P.val).trace+pE*overhead false := by
  have hp : pE=PathEnd.price := by norm_num [pE,PathEnd.price,PathEnd.cMul,PathEnd.aMul]
  have v : (∑ j, PathEnd.lo0 j)+PathEnd.price*overhead false=loE0 := by norm_num [Fin.sum_univ_two,PathEnd.lo0,PathRecord.base,PathEnd.aMul,PathEnd.price,PathEnd.cMul,overhead,pE,loE0]
  intro P; rw [hp,←v]
  exact add_le_add_right (PathEnd.enclosure0.1 P) _
noncomputable def hiE0 : ℝ := ((-241709559077467723:ℝ)/72057594037927936)
noncomputable def loE1 : ℝ := ((-6540457458044265:ℝ)/2251799813685248)
theorem loE1_bound : ∀ P : Preset, loE1≤((Pencils.pencil A (C true) pE)*P.val).trace+pE*overhead true := by
  have hp : pE=PathEnd.price := by norm_num [pE,PathEnd.price,PathEnd.cMul,PathEnd.aMul]
  have v : (∑ j, PathEnd.lo1 j)+PathEnd.price*overhead true=loE1 := by norm_num [Fin.sum_univ_two,PathEnd.lo1,PathRecord.base,PathEnd.aMul,PathEnd.price,PathEnd.cMul,overhead,pE,loE1]
  intro P; rw [hp,←v]
  exact add_le_add_right (PathEnd.enclosure1.1 P) _
noncomputable def hiE1 : ℝ := ((-6540457458040169:ℝ)/2251799813685248)
noncomputable def pW : ℝ := ((4802046314014765:ℝ)/18014398509481984)
noncomputable def loW0 : ℝ := ((-12312776332845230178411606653158191:ℝ)/2596148429267413814265248164610048)
theorem loW0_bound : ∀ P : Preset, loW0≤((Pencils.pencil A (C false) pW)*P.val).trace+pW*overhead false := by
  have hp : pW=PathWitnessOne.price := by norm_num [pW,PathWitnessOne.price,PathWitnessOne.cMul,PathWitnessOne.aMul]
  have v : (∑ j, PathWitnessOne.lo0 j)+PathWitnessOne.price*overhead false=loW0 := by norm_num [Fin.sum_univ_two,PathWitnessOne.lo0,PathRecord.base,PathWitnessOne.aMul,PathWitnessOne.price,PathWitnessOne.cMul,overhead,pW,loW0]
  intro P; rw [hp,←v]
  exact add_le_add_right (PathWitnessOne.enclosure0.1 P) _
noncomputable def hiW0 : ℝ := ((-12312776332840507811928737007944495:ℝ)/2596148429267413814265248164610048)
theorem hiW0_bound : ∃ P : Preset, ((Pencils.pencil A (C false) pW)*P.val).trace+pW*overhead false≤hiW0 := by
  have hp : pW=PathWitnessOne.price := by norm_num [pW,PathWitnessOne.price,PathWitnessOne.cMul,PathWitnessOne.aMul]
  have v : (∑ j, PathWitnessOne.hi0 j)+PathWitnessOne.price*overhead false=hiW0 := by norm_num [Fin.sum_univ_two,PathWitnessOne.hi0,PathRecord.base,PathWitnessOne.aMul,PathWitnessOne.price,PathWitnessOne.cMul,overhead,pW,hiW0]
  obtain ⟨P,h⟩ := PathWitnessOne.enclosure0.2
  refine ⟨P,?_⟩; rw [hp,←v]; exact add_le_add_right h _
noncomputable def pV : ℝ := ((9005603064365201:ℝ)/4503599627370496)
noncomputable def loV0 : ℝ := ((-2177287447797046322836855850844283:ℝ)/649037107316853453566312041152512)
theorem loV0_bound : ∀ P : Preset, loV0≤((Pencils.pencil A (C false) pV)*P.val).trace+pV*overhead false := by
  have hp : pV=PathWitnessTwo.price := by norm_num [pV,PathWitnessTwo.price,PathWitnessTwo.cMul,PathWitnessTwo.aMul]
  have v : (∑ j, PathWitnessTwo.lo0 j)+PathWitnessTwo.price*overhead false=loV0 := by norm_num [Fin.sum_univ_two,PathWitnessTwo.lo0,PathRecord.base,PathWitnessTwo.aMul,PathWitnessTwo.price,PathWitnessTwo.cMul,overhead,pV,loV0]
  intro P; rw [hp,←v]
  exact add_le_add_right (PathWitnessTwo.enclosure0.1 P) _
noncomputable def hiV0 : ℝ := ((-2177287447795865731216138439540859:ℝ)/649037107316853453566312041152512)
theorem hiV0_bound : ∃ P : Preset, ((Pencils.pencil A (C false) pV)*P.val).trace+pV*overhead false≤hiV0 := by
  have hp : pV=PathWitnessTwo.price := by norm_num [pV,PathWitnessTwo.price,PathWitnessTwo.cMul,PathWitnessTwo.aMul]
  have v : (∑ j, PathWitnessTwo.hi0 j)+PathWitnessTwo.price*overhead false=hiV0 := by norm_num [Fin.sum_univ_two,PathWitnessTwo.hi0,PathRecord.base,PathWitnessTwo.aMul,PathWitnessTwo.price,PathWitnessTwo.cMul,overhead,pV,hiV0]
  obtain ⟨P,h⟩ := PathWitnessTwo.enclosure0.2
  refine ⟨P,?_⟩; rw [hp,←v]; exact add_le_add_right h _
noncomputable def pD00 : ℝ := ((1601234110986445:ℝ)/9007199254740992)
noncomputable def loD000 : ℝ := ((-6296461541733241200117307450237455:ℝ)/1298074214633706907132624082305024)
theorem loD000_bound : ∀ P : Preset, loD000≤((Pencils.pencil A (C false) pD00)*P.val).trace+pD00*overhead false := by
  have hp : pD00=PathDual0Site0.price := by norm_num [pD00,PathDual0Site0.price,PathDual0Site0.cMul,PathDual0Site0.aMul]
  have v : (∑ j, PathDual0Site0.lo0 j)+PathDual0Site0.price*overhead false=loD000 := by norm_num [Fin.sum_univ_two,PathDual0Site0.lo0,PathRecord.base,PathDual0Site0.aMul,PathDual0Site0.price,PathDual0Site0.cMul,overhead,pD00,loD000]
  intro P; rw [hp,←v]
  exact add_le_add_right (PathDual0Site0.enclosure0.1 P) _
noncomputable def hiD000 : ℝ := ((-6296461541730880016875872627630607:ℝ)/1298074214633706907132624082305024)
noncomputable def pD01 : ℝ := ((1049441482545461:ℝ)/4503599627370496)
noncomputable def loD011 : ℝ := ((-95392839623172365477977639163837:ℝ)/20282409603651670423947251286016)
theorem loD011_bound : ∀ P : Preset, loD011≤((Pencils.pencil A (C true) pD01)*P.val).trace+pD01*overhead true := by
  have hp : pD01=PathDual0Site1.price := by norm_num [pD01,PathDual0Site1.price,PathDual0Site1.cMul,PathDual0Site1.aMul]
  have v : (∑ j, PathDual0Site1.lo1 j)+PathDual0Site1.price*overhead true=loD011 := by norm_num [Fin.sum_univ_two,PathDual0Site1.lo1,PathRecord.base,PathDual0Site1.aMul,PathDual0Site1.price,PathDual0Site1.cMul,overhead,pD01,loD011]
  intro P; rw [hp,←v]
  exact add_le_add_right (PathDual0Site1.enclosure1.1 P) _
noncomputable def hiD011 : ℝ := ((-95392839623135471989830220060605:ℝ)/20282409603651670423947251286016)
noncomputable def pD10 : ℝ := ((1028215513682943:ℝ)/1125899906842624)
noncomputable def loD100 : ℝ := ((-675128014401352643199063563101621:ℝ)/162259276829213363391578010288128)
theorem loD100_bound : ∀ P : Preset, loD100≤((Pencils.pencil A (C false) pD10)*P.val).trace+pD10*overhead false := by
  have hp : pD10=PathDual1Site0.price := by norm_num [pD10,PathDual1Site0.price,PathDual1Site0.cMul,PathDual1Site0.aMul]
  have v : (∑ j, PathDual1Site0.lo0 j)+PathDual1Site0.price*overhead false=loD100 := by norm_num [Fin.sum_univ_two,PathDual1Site0.lo0,PathRecord.base,PathDual1Site0.aMul,PathDual1Site0.price,PathDual1Site0.cMul,overhead,pD10,loD100]
  intro P; rw [hp,←v]
  exact add_le_add_right (PathDual1Site0.enclosure0.1 P) _
noncomputable def hiD100 : ℝ := ((-675128014401057495293884210275765:ℝ)/162259276829213363391578010288128)
noncomputable def pD11 : ℝ := ((6564559517154643:ℝ)/4503599627370496)
noncomputable def loD111 : ℝ := ((-66632773372010298871537626746379:ℝ)/20282409603651670423947251286016)
theorem loD111_bound : ∀ P : Preset, loD111≤((Pencils.pencil A (C true) pD11)*P.val).trace+pD11*overhead true := by
  have hp : pD11=PathDual1Site1.price := by norm_num [pD11,PathDual1Site1.price,PathDual1Site1.cMul,PathDual1Site1.aMul]
  have v : (∑ j, PathDual1Site1.lo1 j)+PathDual1Site1.price*overhead true=loD111 := by norm_num [Fin.sum_univ_two,PathDual1Site1.lo1,PathRecord.base,PathDual1Site1.aMul,PathDual1Site1.price,PathDual1Site1.cMul,overhead,pD11,loD111]
  intro P; rw [hp,←v]
  exact add_le_add_right (PathDual1Site1.enclosure1.1 P) _
noncomputable def hiD111 : ℝ := ((-66632773371973405383390207643147:ℝ)/20282409603651670423947251286016)
theorem zero_other (P : Preset) : loZ0 ≤ ((Pencils.pencil A (C true) pZ)*P.val).trace+pZ*overhead true := by
  have hz : pZ=0 := by norm_num [pZ]
  simpa only [hz,Pencils.pencil,zero_smul,zero_mul,add_zero] using loZ0_bound P

noncomputable def bottomZ : ℝ := ((-1445505569575:ℝ)/274877906944)
theorem bottomZ_bound (t : Bool) (P : Preset) : bottomZ ≤ ((Pencils.pencil A (C t) pZ)*P.val).trace+pZ*overhead t := by
  cases t
  · exact (by norm_num [bottomZ,loZ0] : bottomZ≤loZ0).trans (loZ0_bound P)
  · exact (by norm_num [bottomZ,loZ0] : bottomZ≤loZ0).trans (zero_other P)
noncomputable def bottomS : ℝ := ((-11467111499500953432719029:ℝ)/2417851639229258349412352)
theorem bottomS_bound (t : Bool) (P : Preset) : bottomS ≤ ((Pencils.pencil A (C t) pS)*P.val).trace+pS*overhead t := by
  cases t
  · exact (by norm_num [bottomS,loS0] : bottomS≤loS0).trans (loS0_bound P)
  · exact (by norm_num [bottomS,loS1] : bottomS≤loS1).trans (loS1_bound P)
noncomputable def bottomE : ℝ := ((-241709559077598795:ℝ)/72057594037927936)
theorem bottomE_bound (t : Bool) (P : Preset) : bottomE ≤ ((Pencils.pencil A (C t) pE)*P.val).trace+pE*overhead t := by
  cases t
  · exact (by norm_num [bottomE,loE0] : bottomE≤loE0).trans (loE0_bound P)
  · exact (by norm_num [bottomE,loE1] : bottomE≤loE1).trans (loE1_bound P)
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

end SpectralMenus.PathMenu
