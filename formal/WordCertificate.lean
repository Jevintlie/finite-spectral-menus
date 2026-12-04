import VerifierMenu
import VerifierReductions
import MinimaxCertificate

namespace SpectralMenus.WordCertificate
open Binary64

/-- Saved evidence uses binary64 words for segment and witness prices.
The lengths of all three arrays are fixed by the theorem's budget. -/
structure Layout (K : Nat) where
  stop : Nat
  lo : Nat
  hi : Nat
  left : Fin K → Nat
  right : Fin K → Nat
  witness : Fin (K+1) → Nat

def valid {K : Nat} (q : Layout K) : Bool := decide
  (0<K ∧ finiteWord q.stop=true ∧ finiteWord q.lo=true ∧ finiteWord q.hi=true ∧
   0≤ index q.stop ∧ 0≤ index q.lo ∧ 0≤ index q.hi ∧
   (∀ i : Fin K,finiteWord (q.left i)=true ∧ finiteWord (q.right i)=true ∧
      index (q.left i)≤ index (q.right i) ∧
      (i.val=0 → index (q.left i)=0) ∧
      (i.val+1=K → index (q.right i)=index q.stop)) ∧
   (∀ i j : Fin K,j.val=i.val+1 → index (q.right i)=index (q.left j)) ∧
   (∀ j : Fin (K+1),finiteWord (q.witness j)=true ∧ 0≤ index (q.witness j) ∧
      index (q.witness j)≤ index q.stop) ∧
   (∀ i : Fin K,index (q.witness i.castSucc)< index (q.witness i.succ)))

theorem endpoints_nonnegative {K : Nat} (q : Layout K) (ok : valid q=true) (i : Fin K) :
    0≤value (q.left i) ∧ 0≤value (q.right i) := by
  obtain ⟨_,_,_,_,_,_,_,rows,touch,_,_⟩ := of_decide_eq_true ok
  have left (k : Nat) (hk : k<K) : 0 ≤ index (q.left ⟨k,hk⟩) := by
    induction k with
    | zero => rw [(rows ⟨0,hk⟩).2.2.2.1 rfl]
    | succ k ih =>
      let prev : Fin K := ⟨k,by omega⟩
      rw [←touch prev ⟨k+1,hk⟩ rfl]
      exact (ih prev.isLt).trans (rows prev).2.2.1
  have pos {w : Nat} (h : 0 ≤ index w) : 0≤value w := by
    simpa only [SoftwareRowNorm.zero_order,index_value] using
      (strictMono_int_of_lt_succ ordered_succ).monotone h
  exact ⟨pos (left i i.isLt),pos ((left i i.isLt).trans (rows i).2.2.1)⟩

theorem span {K : Nat} (q : Layout K) (ok : valid q=true) (x : ℝ)
    (hx : x∈Set.Icc 0 (value q.stop)) :
    ∃ i : Fin K,value (q.left i)≤x ∧ x≤value (q.right i) := by
  obtain ⟨hk,_,_,_,_,_,_,rows,touch,_,_⟩ := of_decide_eq_true ok
  have cover (t : Nat) (ht : t<K) (endp : x≤value (q.right ⟨t,ht⟩)) :
      ∃ i : Fin K,value (q.left i)≤x ∧ x≤value (q.right i) := by
    induction t with
    | zero =>
      refine ⟨⟨0,ht⟩,?_,endp⟩
      rw [←index_value,(rows ⟨0,ht⟩).2.2.2.1 rfl,SoftwareRowNorm.zero_order]
      exact hx.1
    | succ t ih =>
      let prev : Fin K := ⟨t,by omega⟩
      let next : Fin K := ⟨t+1,ht⟩
      by_cases before : x≤value (q.right prev)
      · exact ih prev.isLt before
      · have eq : value (q.right prev)=value (q.left next) := by
          rw [←index_value,←index_value,touch prev next rfl]
        exact ⟨next,eq ▸ (le_of_not_ge before),endp⟩
  let last : Fin K := ⟨K-1,by omega⟩
  apply cover last.val last.isLt
  have eq := (rows last).2.2.2.2 (by dsimp [last]; omega)
  rw [←index_value,eq,index_value]
  exact hx.2

/-- A checked layout, both endpoint bounds for each saved preset, and
strict exclusion at each adjacent witness pair certify the continuum
minimax bracket. Repeated segment endpoints are allowed. -/
theorem minimax {P : Type*} [TopologicalSpace P] [CompactSpace P] {K : Nat} (F : Family P)
    (q : Layout K) (ok : valid q=true) (saved : Fin K → P)
    (ends : ∀ i,Covers F.L (saved i) (value (q.left i)) (value q.hi) ∧
      Covers F.L (saved i) (value (q.right i)) (value q.hi))
    (exclude : ∀ (i : Fin K) (P' : P),¬(Covers F.L P' (value (q.witness i.castSucc)) (value q.lo) ∧
      Covers F.L P' (value (q.witness i.succ)) (value q.lo))) :
    value q.lo < Greedy.optimum F (value q.stop) K ∧ Greedy.optimum F (value q.stop) K≤value q.hi := by
  obtain ⟨hk,_,_,_,stop,lo,hi,_,_,wit,ord⟩ := of_decide_eq_true ok
  have mono := (strictMono_int_of_lt_succ ordered_succ).monotone
  have pos {w : Nat} (h : 0≤ index w) : 0≤value w := by
    simpa only [SoftwareRowNorm.zero_order,index_value] using mono h
  apply MinimaxCertificate.optimum_bounds F (pos stop) (pos lo) (pos hi) hk
  · intro other
    let ws := fun i => value (q.witness i)
    have ordered : Monotone ws := Fin.monotone_iff_le_succ.mpr fun i => by
      simpa only [ws,←index_value] using mono (ord i).le
    obtain ⟨j,hj⟩ := lower_certificate F.L other ws ordered _ exclude
    exact ⟨ws j,⟨pos (wit j).2.1,by simpa only [ws,index_value] using mono (wit j).2.2⟩,hj⟩
  · exact ⟨saved,fun x hx => upper_certificate F.L saved _ _ _ _ (fun y a b => span q ok y ⟨a,b⟩) ends x hx.1 hx.2⟩

/-- Once the per-site upper and lower endpoint calculations are sound, the
reported min/max reductions and the validated layout suffice to certify the
continuous minimax problem. The site attaining a segment bound is recovered
from the reduction; no trusted site index is needed. -/
theorem minimax_of_reductions {P : Type*} [TopologicalSpace P] [CompactSpace P]
    {K S : Nat} (hk : 0<K) (hs : 0<S) (F : Family P)
    (q : Layout K) (ok : valid q=true) (saved : Fin K → P)
    (left right lower : Fin K → Fin S → Nat)
    (atLeft : ∀ i s,Covers F.L (saved i) (value (q.left i)) (value (left i s)))
    (atRight : ∀ i s,Covers F.L (saved i) (value (q.right i)) (value (right i s)))
    (atPair : ∀ i, (∀ s,value q.lo < value (lower i s)) → ∀ u,
      ¬(Covers F.L u (value (q.witness i.castSucc)) (value q.lo) ∧
        Covers F.L u (value (q.witness i.succ)) (value q.lo)))
    (upper : menuUpperIndex hk hs left right ≤ index q.hi)
    (strict : ∀ i,index q.lo < pairLowerIndex hs (lower i)) :
    value q.lo < Greedy.optimum F (value q.stop) K ∧ Greedy.optimum F (value q.stop) K≤value q.hi := by
  apply minimax F q ok saved
  · intro i
    unfold menuUpperIndex at upper
    have row := (Finset.sup'_le_iff ..).mp upper i (Finset.mem_univ i)
    obtain ⟨s,_,bounds⟩ := (Finset.inf'_le_iff ..).mp row
    have real_le {a b : Nat} (h : index a ≤ index b) : value a ≤ value b := by
      simpa only [index_value] using (strictMono_int_of_lt_succ ordered_succ).monotone h
    exact ⟨fun u => (atLeft i s u).trans (add_le_add_left (real_le (max_le_iff.mp bounds).1) _),
      fun u => (atRight i s u).trans (add_le_add_left (real_le (max_le_iff.mp bounds).2) _)⟩
  · intro i
    apply atPair i
    intro s
    have h := (strict i).trans_le (Finset.inf'_le (fun t => index (lower i t)) (Finset.mem_univ s))
    simpa only [index_value] using (strictMono_int_of_lt_succ ordered_succ) h

open ArchiveModel SoftwareInterval VerifierExpressions VerifierMenu

/-- The three finite boxes in one subtraction in menu_upper. -/
structure EndpointReturn where
  objective : Box
  optimum : Box
  difference : Box

def EndpointReturn.Sound {n r m : Nat} [Nonempty (Preset n r)] (t : EndpointReturn)
    (M : Data n (Fin (m+1))) (P : Preset n r) (s : Fin (m+1)) (p : ℝ) : Prop :=
  Holds t.objective ((branch M s P).eval p) ∧ Holds t.optimum ((family (r:=r) M).F p) ∧
    sub t.objective t.optimum=some t.difference

private theorem EndpointReturn.covers {n r m : Nat} [Nonempty (Preset n r)] {t : EndpointReturn}
    {M : Data n (Fin (m+1))} {P : Preset n r} {s : Fin (m+1)} {p : ℝ} (hp : 0≤p)
    (h : t.Sound M P s p) : Covers (effective M) P p (value t.difference.hi) := by
  apply endpoint M s P hp t.objective t.optimum t.difference h.1 h.2.1 _ h.2.2 le_rfl
  intro j Q
  exact ((family M).above Q p).trans (effective_le M j Q hp)

structure PairReturn (S : Type*) where
  start : Box
  finish : Box
  words : S → WordField → Nat
  site : S → Box
  result : S → Box

/-- Local obligations for the branch boxes, adaptive values, and arithmetic
at one adjacent pair of witness prices. -/
def PairReturn.Sound {n r m : Nat} [Nonempty (Preset n r)] (t : PairReturn (Fin (m+1)))
    (M : Data n (Fin (m+1))) (hr : r≤n) (a b : ℝ) : Prop :=
  Holds t.start ((family (r:=r) M).F a) ∧ Holds t.finish ((family (r:=r) M).F b) ∧
  ∀ s, value (t.words s .left)=a ∧ value (t.words s .right)=b ∧
    value (t.words s .price)∈Set.Icc a b ∧
    (∃ h : (Pencils.pencil M.task (M.cost s) (value (t.words s .price))).IsHermitian,
      Holds (t.site s) ((∑ j : Fin r, h.eigenvalues (Tuple.sort h.eigenvalues (Fin.castLE hr j)))+
        value (t.words s .price)*M.overhead s)) ∧
    IntervalExpr.run (t.words s) (pairInputs t.start t.finish (t.site s) (point 0)) pairValue=some (t.result s)

/-- End-to-end composition at the finite-interval interface for a physical
menu. The local execution obligations refer to matrix objectives, ordered
eigenvalue sums and returned intervals. The conclusion quantifies over all
competing subspaces and every real price in the domain. -/
theorem physical_minimax {n r m K : Nat} [Nonempty (Preset n r)] (hr : r≤n) (hk : 0<K)
    (M : Data n (Fin (m+1))) (q : Layout K) (ok : valid q=true) (saved : Fin K → Preset n r)
    (left right : Fin K → Fin (m+1) → EndpointReturn) (pairs : Fin K → PairReturn (Fin (m+1)))
    (hl : ∀ i s,(left i s).Sound M (saved i) s (value (q.left i)))
    (hright : ∀ i s,(right i s).Sound M (saved i) s (value (q.right i)))
    (hpair : ∀ i,(pairs i).Sound M hr (value (q.witness i.castSucc)) (value (q.witness i.succ)))
    (upper : menuUpperIndex hk (Nat.zero_lt_succ m) (fun i s => (left i s).difference.hi)
      (fun i s => (right i s).difference.hi) ≤ index q.hi)
    (lower : ∀ i,index q.lo < pairLowerIndex (Nat.zero_lt_succ m) (fun s => ((pairs i).result s).lo)) :
    value q.lo < Greedy.optimum (family (r:=r) M) (value q.stop) K ∧
    Greedy.optimum (family (r:=r) M) (value q.stop) K ≤ value q.hi := by
  apply minimax_of_reductions hk (Nat.zero_lt_succ m) (family M) q ok saved _ _ _
    (fun i s => EndpointReturn.covers (endpoints_nonnegative q ok i).1 (hl i s))
    (fun i s => EndpointReturn.covers (endpoints_nonnegative q ok i).2 (hright i s)) _ upper lower
  intro i strict P
  obtain ⟨_,_,_,_,_,_,_,_,_,_,ord⟩ := of_decide_eq_true ok
  have ab : value (q.witness i.castSucc)<value (q.witness i.succ) := by
    simpa only [index_value] using (strictMono_int_of_lt_succ ordered_succ) (ord i)
  obtain ⟨ha,hb,sites⟩ := hpair i
  choose sym local_ok using fun s => (sites s).2.2.2.1
  exact pair_of_spectral_boxes hr M ab (pairs i).words _ _ (pairs i).site _
    (fun s => (sites s).1) (fun s => (sites s).2.1) (fun s => (sites s).2.2.1)
    ha hb sym local_ok (fun s => (sites s).2.2.2.2) strict P

end SpectralMenus.WordCertificate
