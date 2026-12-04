import DenseSiteAudit
import DensePresetAudit
import WordCertificate

open Matrix
namespace SpectralMenus.DenseMenuAudit
open Binary64 SoftwareInterval VerifierMatrices ArchiveModel VerifierMenu DenseExecution

structure Model (S : Nat) where
  task : Words2
  cost : Fin S → Words2
  overhead : Fin S → Nat

noncomputable def Model.data {S : Nat} (M : Model S) (n : Nat) : Data n (Fin S) :=
  ⟨values n n M.task,fun s => values n n (M.cost s),fun s => value (M.overhead s)⟩

def symmetric (n : Nat) (a : Words2) : Bool := decide
  (∀ i j : Fin n, finiteWord (a i j)=true ∧ index (a i j)=index (a j i))

private theorem entry_swap {n : Nat} {a : Words2} (ha : symmetric n a=true) (i j : Fin n) :
    values n n a j i=values n n a i j := by
  have eq := ((of_decide_eq_true ha) j i).2
  exact (index_value _).symm.trans ((congrArg ordered eq).trans (index_value _))

def Model.valid {S : Nat} (M : Model S) (n : Nat) := decide
  (symmetric n M.task=true ∧ ∀ s,symmetric n (M.cost s)=true ∧ finiteWord (M.overhead s)=true)

theorem pencil_symmetric {S n : Nat} (M : Model S) (ok : M.valid n=true) (s : Fin S) (p : Nat) :
    (physical n M.task (M.cost s) p).IsHermitian := by
  obtain ⟨task,sites⟩ := of_decide_eq_true ok
  ext i j
  simp only [physical,Pencils.pencil,Matrix.conjTranspose_apply,Matrix.add_apply,Matrix.neg_apply,
    Matrix.smul_apply,smul_eq_mul,star_trivial,entry_swap task i j,entry_swap (sites s).1 i j]

structure SiteCall where
  eigenvectors : Words2
  eigenvalues : Nat → Nat
  trace : DenseSiteAudit.Trace

/-- Rebind a branch return to the site and price requested by its caller.
The numerical proposals remain free to differ between calls. -/
def SiteCall.valid {S : Nat} (call : SiteCall) (d r : Nat) (M : Model S) (s : Fin S)
    (p : Nat) : Bool := decide
  (call.trace.words .price=p ∧ call.trace.words .overhead=M.overhead s ∧
   DenseSiteAudit.accepts d r M.task (M.cost s) call.eigenvectors call.eigenvalues call.trace=true)

theorem site_sound {S d r : Nat} (hr : r≤d+1) (M : Model S) (modelOK : M.valid (d+1)=true)
    (s : Fin S) (p : Nat) (call : SiteCall) (ok : call.valid d r M s p=true) :
    let sym := pencil_symmetric M modelOK s p
    Holds call.trace.result ((∑ j : Fin r,sym.eigenvalues (Tuple.sort sym.eigenvalues (Fin.castLE hr j)))+
      value p*value (M.overhead s)) := by
  obtain ⟨price,cost,checked⟩ := of_decide_eq_true ok
  subst p
  simpa only [cost] using DenseSiteAudit.sound hr M.task (M.cost s) call.eigenvectors call.eigenvalues
    call.trace (pencil_symmetric M modelOK s _) checked

def adaptiveBox {m : Nat} (calls : Fin (m+1) → SiteCall) : Box :=
  minBoxes (fun k => if h : k<m+1 then (calls ⟨k,h⟩).trace.result else point 0) m

theorem adaptive_sound {m d r : Nat} [Nonempty (Preset (d+1) r)] (hr : r≤d+1)
    (M : Model (m+1)) (modelOK : M.valid (d+1)=true) (p : Nat) (hp : 0≤value p)
    (calls : Fin (m+1) → SiteCall) (ok : ∀ s,(calls s).valid d r M s p=true) :
    Holds (adaptiveBox calls) ((family (r:=r) (M.data (d+1))).F (value p)) := by
  apply physical_optimum hr (M.data (d+1)) _ hp _ (fun s => pencil_symmetric M modelOK s p)
  intro s
  simpa only [dif_pos s.isLt,Fin.eta,Model.data] using site_sound hr M modelOK s p (calls s) (ok s)

open WordCertificate VerifierExpressions

structure Endpoint (m : Nat) where
  adaptive : Fin (m+1) → SiteCall
  preset : Fin (m+1) → DensePresetAudit.Trace
  difference : Fin (m+1) → Box

def Endpoint.record {m : Nat} (t : Endpoint m) (s : Fin (m+1)) : EndpointReturn :=
  ⟨(t.preset s).result,adaptiveBox t.adaptive,t.difference s⟩

def Endpoint.valid {m : Nat} (t : Endpoint m) (d r : Nat) (M : Model (m+1))
    (u : Words2) (f : DensePresetAudit.Frame) (p : Nat) : Bool :=
  decide (∀ s, (t.adaptive s).valid d r M s p=true ∧
    (t.preset s).words .price=p ∧ (t.preset s).words .overhead=M.overhead s ∧
    DensePresetAudit.accepts (d+1) r M.task (M.cost s) u f (t.preset s)=true ∧
    SoftwareInterval.sub (t.preset s).result (adaptiveBox t.adaptive)=some (t.difference s))

structure WitnessPair (m : Nat) where
  price : Fin (m+1) → Nat
  site : Fin (m+1) → SiteCall
  result : Fin (m+1) → Box

def pairWords (a b p : Nat) : WordField → Nat
  | .left => a
  | .right => b
  | .price => p
  | _ => 0

def WitnessPair.record {m : Nat} (t : WitnessPair m) (a b : Nat) (start finish : Box) :
    PairReturn (Fin (m+1)) :=
  ⟨start,finish,fun s => pairWords a b (t.price s),fun s => (t.site s).trace.result,t.result⟩

def WitnessPair.valid {m : Nat} (t : WitnessPair m) (d r : Nat) (M : Model (m+1))
    (a b : Nat) (start finish : Box) : Bool :=
  decide (∀ s, index a ≤ index (t.price s) ∧ index (t.price s) ≤ index b ∧
    (t.site s).valid d r M s (t.price s)=true ∧
    IntervalExpr.run (pairWords a b (t.price s))
      (pairInputs start finish (t.site s).trace.result (point 0)) pairValue=some (t.result s))

structure Menu (K m : Nat) where
  basis : Fin K → Words2
  frame : Fin K → DensePresetAudit.Frame
  left : Fin K → Endpoint m
  right : Fin K → Endpoint m
  witness : Fin (K+1) → Fin (m+1) → SiteCall
  pair : Fin K → WitnessPair m

/-- Check the entire dense menu against one model and layout. A witness
envelope box is computed from its site calls once and shared by adjacent
pairs. No certificate bound or spectral approximation is trusted. -/
def accepts {K m : Nat} (hk : 0<K) (d r : Nat) (M : Model (m+1)) (q : Layout K) (t : Menu K m) : Bool :=
  decide (M.valid (d+1)=true ∧ WordCertificate.valid q=true ∧
    (∀ i,DensePresetAudit.acceptsFrame (d+1) r (t.basis i) (t.frame i)=true ∧
      (t.left i).valid d r M (t.basis i) (t.frame i) (q.left i)=true ∧
      (t.right i).valid d r M (t.basis i) (t.frame i) (q.right i)=true) ∧
    (∀ j s,(t.witness j s).valid d r M s (q.witness j)=true) ∧
    (∀ i,(t.pair i).valid d r M (q.witness i.castSucc) (q.witness i.succ)
      (adaptiveBox (t.witness i.castSucc)) (adaptiveBox (t.witness i.succ))=true) ∧
    menuUpperIndex hk (Nat.zero_lt_succ m) (fun i s => ((t.left i).difference s).hi)
      (fun i s => ((t.right i).difference s).hi) ≤ index q.hi ∧
    ∀ i,index q.lo < pairLowerIndex (Nat.zero_lt_succ m) (fun s => ((t.pair i).result s).lo))

/-- An accepted nonempty menu supplies a physical projector from its first saved frame. -/
theorem hasPreset {K m d r : Nat} (hk : 0<K) (M : Model (m+1)) (q : Layout K) (t : Menu K m)
    (ok : accepts hk d r M q t=true) : Nonempty (Preset (d+1) r) := by
  have i : Fin K := ⟨0,hk⟩
  have frame := ((of_decide_eq_true ok).2.2.1 i).1
  obtain ⟨P,_,_⟩ := DensePresetAudit.sound (t.basis i) (t.frame i) frame
  exact ⟨P⟩

theorem sound {K m d r : Nat} [Nonempty (Preset (d+1) r)] (hk : 0<K) (hr : r≤d+1)
    (M : Model (m+1)) (q : Layout K) (t : Menu K m) (ok : accepts hk d r M q t=true) :
    value q.lo < Greedy.optimum (family (r:=r) (M.data (d+1))) (value q.stop) K ∧
    Greedy.optimum (family (r:=r) (M.data (d+1))) (value q.stop) K ≤ value q.hi := by
  obtain ⟨modelOK,layoutOK,ends,witness,pairs,upper,lower⟩ := of_decide_eq_true ok
  choose saved span objective using fun i => DensePresetAudit.sound (t.basis i) (t.frame i) (ends i).1
  have endpointOK (i : Fin K) (p : Nat) (hp : 0≤value p) (ep : Endpoint m)
      (accepted : ep.valid d r M (t.basis i) (t.frame i) p=true) (s : Fin (m+1)) :
      (ep.record s).Sound (M.data (d+1)) (saved i) s (value p) := by
    have allSites := of_decide_eq_true accepted
    obtain ⟨_,price,offset,localOK,diff⟩ := allSites s
    have enclosure := objective i M.task (M.cost s) (ep.preset s) (pencil_symmetric M modelOK s _) localOK
    refine ⟨?_,adaptive_sound hr M modelOK p hp _ (fun j => (allSites j).1),diff⟩
    rw [ArchiveModel.eval_branch]
    simpa only [price,offset,Model.data,DenseExecution.physical] using enclosure
  obtain ⟨_,_,_,_,_,_,_,_,_,wit,_⟩ := of_decide_eq_true layoutOK
  have witPos (j : Fin (K+1)) : 0≤value (q.witness j) := by
    simpa only [SoftwareRowNorm.zero_order,index_value] using
      (strictMono_int_of_lt_succ ordered_succ).monotone (wit j).2.1
  apply WordCertificate.physical_minimax hr hk (M.data (d+1)) q layoutOK saved
    (fun i => (t.left i).record) (fun i => (t.right i).record)
    (fun i => (t.pair i).record (q.witness i.castSucc) (q.witness i.succ)
      (adaptiveBox (t.witness i.castSucc)) (adaptiveBox (t.witness i.succ)))
    (fun i => endpointOK i _ (endpoints_nonnegative q layoutOK i).1 _ (ends i).2.1)
    (fun i => endpointOK i _ (endpoints_nonnegative q layoutOK i).2 _ (ends i).2.2) _ upper lower
  intro i
  refine ⟨adaptive_sound hr M modelOK _ (witPos _) _ (witness i.castSucc),
    adaptive_sound hr M modelOK _ (witPos _) _ (witness i.succ),?_⟩
  intro s
  obtain ⟨lo,hi,call,formula⟩ := of_decide_eq_true (pairs i) s
  have mono := (strictMono_int_of_lt_succ ordered_succ).monotone
  exact ⟨rfl,rfl,⟨by simpa only [index_value] using mono lo,by simpa only [index_value] using mono hi⟩,
    ⟨pencil_symmetric M modelOK s _,site_sound hr M modelOK s _ _ call⟩,formula⟩

end SpectralMenus.DenseMenuAudit
