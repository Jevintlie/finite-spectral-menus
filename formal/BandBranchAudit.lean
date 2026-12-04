import PackedBand
import SparseBranch

open Matrix
namespace SpectralMenus.BandBranchAudit
open Binary64 SoftwareInterval PackedBand

/-- Convert the verifier's (gap, column) array to the packed checker's
(row, gap) addresses. Entries have the common exact denominator 2^1074. -/
def entries (words : Nat → Nat → Nat) : Entries := fun row gap => ticks (words gap (row-gap))

private theorem scale_pos : (0:ℤ)<RoundedOps.scale := by unfold RoundedOps.scale; positivity
private theorem word_value (w : Nat) : value w = (ticks w:ℝ)/(RoundedOps.scale:ℝ) := by
  simp [value,RoundedOps.scale]

theorem entry {n : Nat} (w : Nat) (words : Nat → Nat → Nat) (i j : Fin n) :
    matrix n w (entries words) RoundedOps.scale i j =
      let row := max i.val j.val
      let col := min i.val j.val
      if row-col≤w then value (words (row-col) col) else 0 := by
  have le : min i.val j.val ≤ max i.val j.val := (min_le_left _ _).trans (le_max_left _ _)
  simp [matrix,entries,word_value,show max i.val j.val-(max i.val j.val-min i.val j.val)=min i.val j.val by omega]

structure History where
  factor : Int
  store : Store

/-- A positive extra denominator accommodates directed decimal buffers as
well as binary64. Each checker row visits only its active band updates. -/
def History.valid (h : History) (n w : Nat) (a c : Entries) (p cut : Nat) : Bool :=
  let am := RoundedOps.scale*h.factor
  decide (0<h.factor ∧ finiteWord cut=true ∧ ∀ k : Fin n,
    rowCheck n w a c h.store am (ticks p*h.factor) (ticks cut*am) k=true)

private theorem count {n w p cut : Nat} (a c : Entries) (h : History)
    (ok : h.valid n w a c p cut=true) :
    let sym := Pencils.symmetric_pencil (symmetric n w a RoundedOps.scale)
      (symmetric n w c RoundedOps.scale) (value p)
    (Finset.univ.filter fun i => sym.eigenvalues i<value cut).card=countNeg h.store w n := by
  obtain ⟨factor,_,rows⟩ := of_decide_eq_true ok
  let am := RoundedOps.scale*h.factor
  have amPos : 0<am := mul_pos scale_pos factor
  have hs : (0:ℝ)<(RoundedOps.scale:ℝ) := by exact_mod_cast scale_pos
  have hf : (0:ℝ)<(h.factor:ℝ) := by exact_mod_cast factor
  have cp : ((ticks p*h.factor:ℤ):ℝ)/(am:ℝ)=value p := by
    rw [word_value]; simp only [am,Int.cast_mul]; field_simp; ring
  have ct : ((ticks cut*am:ℤ):ℝ)/((RoundedOps.scale:ℝ)*(am:ℝ))=value cut := by
    rw [word_value]; simp only [am,Int.cast_mul]; field_simp; ring
  have checked := pencil_count_rows a c h.store RoundedOps.scale am (ticks p*h.factor) (ticks cut*am)
    scale_pos amPos (fun k hk => rows ⟨k,hk⟩)
  simpa only [cp,ct] using checked

structure Trace (r : Nat) where
  bracket : Fin r → Box
  low : Fin r → History
  high : Fin r → History
  result : Box

def accepts {r : Nat} (n w p d : Nat) (task cost : Nat → Nat → Nat) (t : Trace r) : Bool :=
  decide (finiteWord p=true ∧ finiteWord d=true ∧
    (∀ k : Fin (w+1),∀ j : Fin (n-k.val),finiteWord (task k j)=true ∧ finiteWord (cost k j)=true) ∧
    (∀ j,(t.low j).valid n w (entries task) (entries cost) p (t.bracket j).lo=true ∧
      (t.high j).valid n w (entries task) (entries cost) p (t.bracket j).hi=true ∧
      countNeg (t.low j).store w n≤j.val ∧ j.val<countNeg (t.high j).store w n) ∧
    SparseBranch.branch .pairwise (List.ofFn t.bracket) p d=some t.result)

theorem sound {n w r : Nat} (hr : r≤n) (p d : Nat) (task cost : Nat → Nat → Nat) (t : Trace r)
    (ok : accepts n w p d task cost t=true) :
    let H := Pencils.pencil (matrix n w (entries task) RoundedOps.scale)
      (matrix n w (entries cost) RoundedOps.scale) (value p)
    (∀ P : ArchiveModel.Preset n r,value t.result.lo≤(H*P.val).trace+value p*value d) ∧
    (∃ P : ArchiveModel.Preset n r,(H*P.val).trace+value p*value d≤value t.result.hi) := by
  obtain ⟨hp,hd,_,brackets,ret⟩ := of_decide_eq_true ok
  apply SparseBranch.minimum hr (Pencils.symmetric_pencil (symmetric n w (entries task) RoundedOps.scale)
    (symmetric n w (entries cost) RoundedOps.scale) (value p)) t.bracket p d .pairwise _ _ _ hp hd ret
  · exact fun j => ⟨(of_decide_eq_true (brackets j).1).2.1,(of_decide_eq_true (brackets j).2.1).2.1⟩
  · intro j; rw [count _ _ _ (brackets j).1]; exact (brackets j).2.2.1
  · intro j; rw [count _ _ _ (brackets j).2.1]; exact (brackets j).2.2.2

end SpectralMenus.BandBranchAudit
