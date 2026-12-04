import DenseExecution
import MultiCertificate

open Matrix
namespace SpectralMenus.VerifierMenu
open Binary64 SoftwareInterval VerifierExpressions VerifierFormula ArchiveModel

theorem site_minimum {n r : Nat} (hr : r≤n) {H : Matrix (Fin n) (Fin n) ℝ} (hh : H.IsHermitian) :
    let s := ∑ j : Fin r,hh.eigenvalues (Tuple.sort hh.eigenvalues (Fin.castLE hr j))
    (∀ P : Preset n r,s≤(H*P.val).trace) ∧ (∃ P : Preset n r,(H*P.val).trace≤s) :=
  Inertia.minimum_from_ordered hr hh _ _ (fun _ => ⟨le_rfl,le_rfl⟩)

/-- The optimum method takes the minimum of the lower endpoints and the
minimum of the upper endpoints independently, in the same order as the host. -/
def minWord (a b : Nat) := if index a ≤ index b then a else b
def minBox (a b : Box) : Box := ⟨minWord a.lo b.lo,minWord a.hi b.hi⟩

theorem min_value (a b : Nat) : value (minWord a b)=min (value a) (value b) := by
  have mono := (strictMono_int_of_lt_succ ordered_succ).monotone
  unfold minWord
  split
  · rename_i h
    rw [min_eq_left (by simpa only [index_value] using mono h)]
  · rename_i h
    rw [min_eq_right (by simpa only [index_value] using mono (le_of_not_ge h))]

theorem min_finite {a b : Nat} (ha : finiteWord a=true) (hb : finiteWord b=true) :
    finiteWord (minWord a b)=true := by unfold minWord; split <;> assumption

theorem minBox_ok {a b : Box} {x y : ℝ} (ha : Holds a x) (hb : Holds b y) :
    Holds (minBox a b) (min x y) := by
  refine ⟨min_finite ha.1 hb.1,min_finite ha.2.1 hb.2.1,?_,?_⟩
  · exact (min_value ..).trans_le (min_le_min ha.2.2.1 hb.2.2.1)
  · exact (min_le_min ha.2.2.2 hb.2.2.2).trans_eq (min_value ..).symm

def minBoxes (b : Nat → Box) : Nat → Box
  | 0 => b 0
  | k+1 => minBox (minBoxes b k) (b (k+1))

noncomputable def minValues (v : Nat → ℝ) : Nat → ℝ
  | 0 => v 0
  | k+1 => min (minValues v k) (v (k+1))

theorem optimum_ok (b : Nat → Box) (v : Nat → ℝ) {m : Nat} (h : ∀ s≤m, Holds (b s) (v s)) :
    Holds (minBoxes b m) (minValues v m) := by
  induction m with
  | zero => exact h 0 le_rfl
  | succ m ih => exact minBox_ok (ih (fun s hs => h s (by omega))) (h _ le_rfl)

theorem minValues_properties (v : Nat → ℝ) (m : Nat) :
    (∀ s≤m, minValues v m≤v s) ∧ ∃ s≤m, v s=minValues v m := by
  induction m with
  | zero =>
    refine ⟨?_,0,le_rfl,rfl⟩
    intro s h
    rw [Nat.eq_zero_of_le_zero h]; exact le_rfl
  | succ m ih =>
    refine ⟨?_,?_⟩
    · intro s hs
      by_cases low : s≤m
      · exact (min_le_left ..).trans (ih.1 s low)
      · have eq : s=m+1 := by omega
        rw [eq]; exact min_le_right ..
    · obtain ⟨s,hs,e⟩ := ih.2
      by_cases h : minValues v m≤v (m+1)
      · exact ⟨s,by omega,e.trans (min_eq_left h).symm⟩
      · exact ⟨m+1,le_rfl,(min_eq_right (le_of_not_ge h)).symm⟩

variable {n r m : Nat}

theorem attained_optimum (M : Data n (Fin (m+1))) (p : ℝ) (hp : 0≤p) (v : Nat → ℝ)
    (site : ∀ s : Fin (m+1), (∀ P : Preset n r, v s≤(branch M s P).eval p) ∧
      ∃ P : Preset n r, (branch M s P).eval p≤v s) :
    (∀ s : Fin (m+1), ∀ P : Preset n r, minValues v m≤(branch M s P).eval p) ∧
    ∃ U : Preset n r, (effective M U).eval p≤minValues v m := by
  have prop := minValues_properties v m
  refine ⟨fun s P => (prop.1 s.val (by omega)).trans ((site s).1 P),?_⟩
  obtain ⟨k,hk,eq⟩ := prop.2
  let s : Fin (m+1) := ⟨k,by omega⟩
  obtain ⟨U,hu⟩ := (site s).2
  exact ⟨U,((effective_le M s U hp).trans hu).trans_eq eq⟩

/-- At a nonnegative price, reducing the site boxes returned by the branch
verifier encloses the physical adaptive envelope. Only the local enclosures
of the ordered spectral sums are required. -/
theorem physical_optimum [Nonempty (Preset n r)] (hr : r≤n) (M : Data n (Fin (m+1)))
    (p : ℝ) (hp : 0≤p) (boxes : Nat → Box)
    (sym : ∀ s, (Pencils.pencil M.task (M.cost s) p).IsHermitian)
    (checked : ∀ s : Fin (m+1), Holds (boxes s)
      ((∑ j : Fin r, (sym s).eigenvalues (Tuple.sort (sym s).eigenvalues (Fin.castLE hr j)))+
        p*M.overhead s)) :
    Holds (minBoxes boxes m) ((family (r:=r) M).F p) := by
  let v : Nat → ℝ := fun k => if h : k<m+1 then
    (∑ j : Fin r, (sym ⟨k,h⟩).eigenvalues
      (Tuple.sort (sym ⟨k,h⟩).eigenvalues (Fin.castLE hr j)))+p*M.overhead ⟨k,h⟩ else 0
  have enclosed := optimum_ok boxes v (m:=m) (by
    intro k hk
    simpa only [v, dif_pos (show k<m+1 by omega)] using checked ⟨k,by omega⟩)
  obtain ⟨least,U,upper⟩ := attained_optimum (r:=r) M p hp v (by
    intro s
    simp only [v,dif_pos s.isLt,Fin.eta]
    obtain ⟨lb,P,hP⟩ := site_minimum hr (sym s)
    refine ⟨fun Q => ?_,P,?_⟩
    · rw [eval_branch]; exact add_le_add_right (lb Q) _
    · rw [eval_branch]; exact add_le_add_right hP _)
  obtain ⟨Q,hQ⟩ := (family (r:=r) M).attain p
  obtain ⟨s,hsite,_⟩ := choose_site M Q
  have eq : (family (r:=r) M).F p=minValues v m := by
    apply le_antisymm (((family M).above U p).trans upper)
    rw [←hQ, family_line, hsite]
    exact least s Q
  rwa [eq]

theorem endpoint (M : Data n (Fin (m+1))) (s : Fin (m+1)) (P : Preset n r)
    {p e f : ℝ} (hp : 0≤p) (obj opt difference : Box)
    (own : Holds obj ((branch M s P).eval p)) (adaptive : Holds opt f)
    (least : ∀ t (Q : Preset n r),f≤(branch M t Q).eval p)
    (ret : sub obj opt=some difference) (upper : value difference.hi≤e) :
    Covers (effective M) P p e := by
  have diff := (sub_ok own adaptive ret).2.2.2.trans upper
  exact MultiCertificate.endpoint M s P hp (by linarith) least

theorem pair (M : Data n (Fin (m+1))) {a b fa fb e : ℝ} (ab : a<b)
    (wa : ∃ U : Preset n r,(effective M U).eval a≤fa)
    (wb : ∃ U : Preset n r,(effective M U).eval b≤fb)
    (words : Fin (m+1) → WordField → Nat) (boxes : Fin (m+1) → BoxField → Box)
    (xs : Fin (m+1) → BoxField → ℝ) (out : Fin (m+1) → Box)
    (inputs : ∀ s i, Holds (boxes s i) (xs s i))
    (left : ∀ s,value (words s .left)=a) (right : ∀ s,value (words s .right)=b)
    (start : ∀ s,xs s .start=fa) (finish : ∀ s,xs s .finish=fb)
    (inside : ∀ s,value (words s .price)∈Set.Icc a b)
    (site : ∀ s (P : Preset n r),xs s .site≤(branch M s P).eval (value (words s .price)))
    (run : ∀ s,IntervalExpr.run (words s) (boxes s) pairValue=some (out s))
    (strict : ∀ s,e<value (out s).lo) (P : Preset n r) :
    ¬ (Covers (effective M) P a e ∧ Covers (effective M) P b e) := by
  apply pair_exclusion M ab wa wb (fun s => value (words s .price)) (fun s => xs s .site) inside _ _ P
  · intro s Q; simpa only [eval_branch] using site s Q
  · intro s
    have h := (strict s).trans_le (VerifierFormula.pair_lower _ _ _ (inputs s) (run s))
    dsimp only at h ⊢
    rw [left,right,start,finish] at h
    linarith

/-- Bind the three operands read by the extracted chord expression. -/
def pairInputs {α : Type*} (left right site zero : α) : BoxField → α
  | .start => left
  | .finish => right
  | .site => site
  | .center | .correction => zero

/-- The two calls to optimum and one call to branch in pair_lower suffice.
Their enclosures need only contain the corresponding physical values; no
optimal eigenbasis or witness preset is supplied by the caller. -/
theorem pair_of_spectral_boxes [Nonempty (Preset n r)] (hr : r≤n)
    (M : Data n (Fin (m+1))) {a b e : ℝ} (ab : a<b)
    (words : Fin (m+1) → WordField → Nat) (A B : Box) (branchBox out : Fin (m+1) → Box)
    (left : ∀ s,value (words s .left)=a) (right : ∀ s,value (words s .right)=b)
    (inside : ∀ s,value (words s .price)∈Set.Icc a b)
    (ha : Holds A ((family (r:=r) M).F a)) (hb : Holds B ((family (r:=r) M).F b))
    (sym : ∀ s, (Pencils.pencil M.task (M.cost s) (value (words s .price))).IsHermitian)
    (localBound : ∀ s, Holds (branchBox s)
      ((∑ j : Fin r,(sym s).eigenvalues (Tuple.sort (sym s).eigenvalues (Fin.castLE hr j)))+
        value (words s .price)*M.overhead s))
    (run : ∀ s, IntervalExpr.run (words s) (pairInputs A B (branchBox s) (point 0))
      pairValue=some (out s)) (strict : ∀ s,e<value (out s).lo) (P : Preset n r) :
    ¬(Covers (effective M) P a e ∧ Covers (effective M) P b e) := by
  let v := fun s => (∑ j : Fin r,(sym s).eigenvalues
    (Tuple.sort (sym s).eigenvalues (Fin.castLE hr j)))+value (words s .price)*M.overhead s
  have hit (x : ℝ) : ∃ U : Preset n r,(effective M U).eval x≤(family (r:=r) M).F x := by
    obtain ⟨U,h⟩ := (family (r:=r) M).attain x
    exact ⟨U,h.le⟩
  apply pair M ab (hit a) (hit b) words _
    (fun s => pairInputs ((family (r:=r) M).F a) ((family (r:=r) M).F b) (v s) 0) out
    _ left right (fun _ => rfl) (fun _ => rfl) inside _ run strict P
  · intro s field
    cases field <;> first | exact ha | exact hb | exact localBound s | exact SoftwareMatmul.zero_ok
  · intro s Q
    rw [eval_branch]
    exact add_le_add_right ((site_minimum hr (sym s)).1 Q) _

end SpectralMenus.VerifierMenu
