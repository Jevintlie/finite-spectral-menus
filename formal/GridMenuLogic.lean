import GridValue
import GridBases
import GridRates
import ArchiveFamily

namespace SpectralMenus.GridMenuLogic
open ArchiveModel GridRates GridBases
open scoped Matrix
set_option maxHeartbeats 0
set_option maxRecDepth 12000
abbrev Preset := ArchiveModel.Preset 128 2
noncomputable abbrev L := @effective 128 2 Bool M
noncomputable def lower : ℝ := ((6190662047008371:ℝ)/36028797018963968)
noncomputable def upper : ℝ := ((6191022334978561:ℝ)/36028797018963968)
noncomputable def bandUpper : ℝ := ((6191022337488577:ℝ)/36028797018963968)

structure Raw : Prop where
  hZero0Lo : ∀ P : Preset, ((-1542520590531:ℝ)/274877906944)≤((Pencils.pencil M.task (M.cost false) pZero)*P.val).trace
  hZero0Hi : ∃ P : Preset, ((Pencils.pencil M.task (M.cost false) pZero)*P.val).trace≤((-3085041181061:ℝ)/549755813888)
  hEnd0Lo : ∀ P : Preset, ((-742533445591:ℝ)/274877906944)≤((Pencils.pencil M.task (M.cost false) pEnd)*P.val).trace
  hEnd1Lo : ∀ P : Preset, ((-1364620975143:ℝ)/549755813888)≤((Pencils.pencil M.task (M.cost true) pEnd)*P.val).trace
  hW1Hi : ∃ P : Preset, ((Pencils.pencil M.task (M.cost true) pW)*P.val).trace≤((-4666646832505:ℝ)/1099511627776)
  hV0Hi : ∃ P : Preset, ((Pencils.pencil M.task (M.cost false) pV)*P.val).trace≤((-185639355157:ℝ)/68719476736)
  hD000Lo : ∀ P : Preset, ((-5152145452223:ℝ)/1099511627776)≤((Pencils.pencil M.task (M.cost false) pD00)*P.val).trace
  hD011Lo : ∀ P : Preset, ((-5454612885287:ℝ)/1099511627776)≤((Pencils.pencil M.task (M.cost true) pD01)*P.val).trace
  hD100Lo : ∀ P : Preset, ((-1049298437401:ℝ)/274877906944)≤((Pencils.pencil M.task (M.cost false) pD10)*P.val).trace
  hD111Lo : ∀ P : Preset, ((-3620635068407:ℝ)/1099511627776)≤((Pencils.pencil M.task (M.cost true) pD11)*P.val).trace

noncomputable def bottomZero : ℝ := ((-1542520590531:ℝ)/274877906944)
theorem bottomZero_bound (h : Raw) (s : Bool) (P : Preset) : bottomZero ≤
    ((Pencils.pencil M.task (M.cost s) pZero)*P.val).trace+pZero*M.overhead s := by
  cases s
  · have raw : ((-1542520590531:ℝ)/274877906944)≤((Pencils.pencil M.task (M.cost false) pZero)*P.val).trace := by
      exact h.hZero0Lo P
    exact (by norm_num [bottomZero,pZero,M] : bottomZero≤((-1542520590531:ℝ)/274877906944)+pZero*M.overhead false).trans
      (add_le_add_right raw _)
  · have raw : ((-1542520590531:ℝ)/274877906944)≤((Pencils.pencil M.task (M.cost true) pZero)*P.val).trace := by
      have hz : pZero=0 := by norm_num [pZero]
      simpa only [hz,Pencils.pencil,zero_smul,add_zero] using h.hZero0Lo P
    exact (by norm_num [bottomZero,pZero,M] : bottomZero≤((-1542520590531:ℝ)/274877906944)+pZero*M.overhead true).trans
      (add_le_add_right raw _)

noncomputable def bottomSplit : ℝ := ((-317247422588762126541023:ℝ)/75557863725914323419136)
theorem bottomSplit_bound (s : Bool) (P : Preset) : bottomSplit ≤
    ((Pencils.pencil M.task (M.cost s) pSplit)*P.val).trace+pSplit*M.overhead s := by
  cases s
  · have h := GridValue.minimum0.1 P
    have num : (∑ j, GridValue.lo0 j)=((-4585714836765:ℝ)/1099511627776) := by norm_num [Fin.sum_univ_two,GridValue.lo0]
    rw [num] at h
    have eqp : pSplit=GridData.price := by norm_num [pSplit,GridData.price]
    have raw : ((-4585714836765:ℝ)/1099511627776)≤((Pencils.pencil M.task (M.cost false) pSplit)*P.val).trace := by rw [eqp]; exact h
    exact (by norm_num [bottomSplit,pSplit,M] : bottomSplit≤((-4585714836765:ℝ)/1099511627776)+pSplit*M.overhead false).trans
      (add_le_add_right raw _)
  · have h := GridValue.minimum1.1 P
    have num : (∑ j, GridValue.lo1 j)=((-291663553253:ℝ)/68719476736) := by norm_num [Fin.sum_univ_two,GridValue.lo1]
    rw [num] at h
    have eqp : pSplit=GridData.price := by norm_num [pSplit,GridData.price]
    have raw : ((-291663553253:ℝ)/68719476736)≤((Pencils.pencil M.task (M.cost true) pSplit)*P.val).trace := by rw [eqp]; exact h
    exact (by norm_num [bottomSplit,pSplit,M] : bottomSplit≤((-291663553253:ℝ)/68719476736)+pSplit*M.overhead true).trans
      (add_le_add_right raw _)

noncomputable def bottomEnd : ℝ := ((-43569410761095773:ℝ)/18014398509481984)
theorem bottomEnd_bound (h : Raw) (s : Bool) (P : Preset) : bottomEnd ≤
    ((Pencils.pencil M.task (M.cost s) pEnd)*P.val).trace+pEnd*M.overhead s := by
  cases s
  · have raw : ((-742533445591:ℝ)/274877906944)≤((Pencils.pencil M.task (M.cost false) pEnd)*P.val).trace := by
      exact h.hEnd0Lo P
    exact (by norm_num [bottomEnd,pEnd,M] : bottomEnd≤((-742533445591:ℝ)/274877906944)+pEnd*M.overhead false).trans
      (add_le_add_right raw _)
  · have raw : ((-1364620975143:ℝ)/549755813888)≤((Pencils.pencil M.task (M.cost true) pEnd)*P.val).trace := by
      exact h.hEnd1Lo P
    exact (by norm_num [bottomEnd,pEnd,M] : bottomEnd≤((-1364620975143:ℝ)/549755813888)+pEnd*M.overhead true).trans
      (add_le_add_right raw _)

theorem saved_menu_upper (h : Raw) : ∃ P Q : Preset,
    P.val*PackedTrace.basis 128 2 u0 u0Scale=PackedTrace.basis 128 2 u0 u0Scale ∧ Q.val*PackedTrace.basis 128 2 u1 u1Scale=PackedTrace.basis 128 2 u1 u1Scale ∧
    ∀ x : ℝ, 0≤x → x≤2 → Covers L P x upper ∨ Covers L Q x upper := by
  obtain ⟨P,fix0,ta0,tc00,tc10⟩ := u0_projector
  have PZero : Covers L P pZero upper := by
    have hp : 0≤pZero := by norm_num [pZero]
    apply endpoint_cover M P false hp (upper_from_traces M P false hp ta0 tc00) (bottomZero_bound h)
    norm_num [pZero,bottomZero,upper,M,u0taskValue,u0taskError,u0cost0Value,u0cost0Error,u0Scale,u0Err,GridData.base,taskBound,cost0Bound]
  have PSplit : Covers L P pSplit upper := by
    have hp : 0≤pSplit := by norm_num [pSplit]
    apply endpoint_cover M P false hp (upper_from_traces M P false hp ta0 tc00) (bottomSplit_bound)
    norm_num [pSplit,bottomSplit,upper,M,u0taskValue,u0taskError,u0cost0Value,u0cost0Error,u0Scale,u0Err,GridData.base,taskBound,cost0Bound]
  obtain ⟨Q,fix1,ta1,tc01,tc11⟩ := u1_projector
  have QSplit : Covers L Q pSplit upper := by
    have hp : 0≤pSplit := by norm_num [pSplit]
    apply endpoint_cover M Q true hp (upper_from_traces M Q true hp ta1 tc11) (bottomSplit_bound)
    norm_num [pSplit,bottomSplit,upper,M,u1taskValue,u1taskError,u1cost1Value,u1cost1Error,u1Scale,u1Err,GridData.base,taskBound,cost1Bound]
  have QEnd : Covers L Q pEnd upper := by
    have hp : 0≤pEnd := by norm_num [pEnd]
    apply endpoint_cover M Q true hp (upper_from_traces M Q true hp ta1 tc11) (bottomEnd_bound h)
    norm_num [pEnd,bottomEnd,upper,M,u1taskValue,u1taskError,u1cost1Value,u1cost1Error,u1Scale,u1Err,GridData.base,taskBound,cost1Bound]
  refine ⟨P,Q,fix0,fix1,?_⟩
  intro x hx hb; by_cases cut : x≤pSplit
  · exact Or.inl (covers_between (by simpa [pZero] using hx) cut PZero PSplit)
  · exact Or.inr (covers_between (le_of_not_ge cut) (by simpa [pEnd] using hb) QSplit QEnd)

noncomputable def highZero : ℝ := ((-3085041181061:ℝ)/549755813888)
theorem competitorZero (h : Raw) : ∃ P, (L P).eval pZero≤highZero := by
  apply witness_upper M (by norm_num [pZero]) false
  obtain ⟨P,hit⟩ := h.hZero0Hi
  exact ⟨P,(add_le_add_right hit _).trans (by norm_num [highZero,pZero,M])⟩

noncomputable def highW : ℝ := ((-2725153258213590265085878692972095:ℝ)/649037107316853453566312041152512)
theorem competitorW (h : Raw) : ∃ P, (L P).eval pW≤highW := by
  apply witness_upper M (by norm_num [pW]) true
  obtain ⟨P,hit⟩ := h.hW1Hi
  exact ⟨P,(add_le_add_right hit _).trans (by norm_num [highW,pW,M])⟩

noncomputable def highV : ℝ := ((-392454871311966069680323916323625:ℝ)/162259276829213363391578010288128)
theorem competitorV (h : Raw) : ∃ P, (L P).eval pV≤highV := by
  apply witness_upper M (by norm_num [pV]) false
  obtain ⟨P,hit⟩ := h.hV0Hi
  exact ⟨P,(add_le_add_right hit _).trans (by norm_num [highV,pV,M])⟩

theorem pair0 (h : Raw) (P : Preset) : ¬ (Covers L P pZero lower ∧ Covers L P pW lower) := by
  apply pair_exclusion M (by norm_num [pZero,pW]) (competitorZero h) (competitorW h)
    (fun s => if s then pD01 else pD00)
    (fun s => if s then ((-6419404394179706996716111189006713:ℝ)/1298074214633706907132624082305024) else ((-1506108949599965700689594641929459:ℝ)/324518553658426726783156020576256)) _ _ _ P
  · intro s; cases s <;> norm_num [Set.mem_Icc,pZero,pW,pD00,pD01]
  · intro s U; cases s
    · exact (by norm_num [M,pD00] : ((-1506108949599965700689594641929459:ℝ)/324518553658426726783156020576256)≤((-5152145452223:ℝ)/1099511627776)+pD00*M.overhead false).trans
        (add_le_add_right (h.hD000Lo U) _)
    · exact (by norm_num [M,pD01] : ((-6419404394179706996716111189006713:ℝ)/1298074214633706907132624082305024)≤((-5454612885287:ℝ)/1099511627776)+pD01*M.overhead true).trans
        (add_le_add_right (h.hD011Lo U) _)
  · intro s; cases s <;> norm_num [pZero,pW,pD00,pD01,highZero,highW,lower]

theorem pair1 (h : Raw) (P : Preset) : ¬ (Covers L P pW lower ∧ Covers L P pV lower) := by
  apply pair_exclusion M (by norm_num [pW,pV]) (competitorW h) (competitorV h)
    (fun s => if s then pD11 else pD10)
    (fun s => if s then ((-129507928877726064441580478234519:ℝ)/40564819207303340847894502572032) else ((-1201100377032807408958981773054441:ℝ)/324518553658426726783156020576256)) _ _ _ P
  · intro s; cases s <;> norm_num [Set.mem_Icc,pW,pV,pD10,pD11]
  · intro s U; cases s
    · exact (by norm_num [M,pD10] : ((-1201100377032807408958981773054441:ℝ)/324518553658426726783156020576256)≤((-1049298437401:ℝ)/274877906944)+pD10*M.overhead false).trans
        (add_le_add_right (h.hD100Lo U) _)
    · exact (by norm_num [M,pD11] : ((-129507928877726064441580478234519:ℝ)/40564819207303340847894502572032)≤((-3620635068407:ℝ)/1099511627776)+pD11*M.overhead true).trans
        (add_le_add_right (h.hD111Lo U) _)
  · intro s; cases s <;> norm_num [pW,pV,pD10,pD11,highW,highV,lower]

theorem every_menu_lower (h : Raw) (Q : Fin 2 → Preset) :
    ∃ x ∈ Set.Icc (0:ℝ) 2, ∀ i, ¬ Covers L (Q i) x lower := by
  let w : Fin 3 → ℝ := ![pZero,pW,pV]
  have order : Monotone w := by
    apply Fin.monotone_iff_le_succ.mpr; intro i; fin_cases i
    · change pZero≤pW; norm_num [pZero,pW]
    · change pW≤pV; norm_num [pW,pV]
  have adj (i : Fin 2) (P : Preset) : ¬ (Covers L P (w i.castSucc) lower ∧ Covers L P (w i.succ) lower) := by
    fin_cases i
    · exact pair0 h P
    · exact pair1 h P
  obtain ⟨i,hi⟩ := lower_certificate L Q w order lower adj
  exact ⟨w i,⟨(by norm_num [w,pZero] : 0≤w 0).trans (order (Fin.zero_le i)),
    (order (Fin.le_last i)).trans (by change pV≤2; norm_num [pV])⟩,hi⟩

noncomputable def model : Family Preset := by
  letI : Nonempty Preset := ⟨Classical.choose u0_projector⟩
  exact family M

theorem minimax (h : Raw) : lower < Greedy.optimum model 2 2 ∧ Greedy.optimum model 2 2 ≤ upper := by
  apply MinimaxCertificate.optimum_bounds model (by norm_num) (by norm_num [lower]) (by norm_num [upper]) (by decide)
  · exact every_menu_lower h
  · obtain ⟨P,Q,_,_,hits⟩ := saved_menu_upper h
    refine ⟨![P,Q],?_⟩; intro x hx
    rcases hits x hx.1 hx.2 with a|b
    · exact ⟨0,a⟩
    · exact ⟨1,b⟩

end SpectralMenus.GridMenuLogic
