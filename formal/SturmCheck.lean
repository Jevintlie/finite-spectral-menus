import LDL

open Matrix
open scoped Matrix
namespace SpectralMenus.SturmCheck

/-- Integer diagonal entry and incoming off-diagonal entry in one scaled row. -/
abbrev Row := Int × Int

def flip (b d : Int) : Bool := if b<0 then decide (0<d) else decide (d<0)

theorem flip_negative (b d : Int) (nb : b ≠ 0) :
    flip b d = true ↔ (d:ℝ)/(b:ℝ) < 0 := by
  rw [div_neg_iff]
  norm_cast
  by_cases neg : b<0 <;> simp [flip,neg] <;> omega

/-- Sign changes of the leading principal determinants. The incoming edge
of the first row can be arbitrary because the initial older determinant is zero. -/
def walk (older previous : Int) (count : ℕ) : List Row → Option ℕ
  | [] => some count
  | (a,e)::rest =>
    let d := a*previous - (e*e)*older
    if d=0 then none else
      walk previous d (count + (if flip previous d then 1 else 0)) rest

inductive Tracks : ℝ → List Row → List ℝ → Prop
  | nil (inverse : ℝ) : Tracks inverse [] []
  | cons {inverse p : ℝ} {a e : Int} {rows pivots}
      (step : p=(a:ℝ)-(e:ℝ)^2*inverse) (tail : Tracks p⁻¹ rows pivots) :
      Tracks inverse ((a,e)::rows) (p::pivots)

theorem walk_sound {older previous : Int} (nz : previous ≠ 0) {rows : List Row} {pivots : List ℝ}
    (track : Tracks ((older:ℝ)/(previous:ℝ)) rows pivots) {count answer : ℕ}
    (ok : walk older previous count rows=some answer) :
    (∀ p ∈ pivots, p ≠ 0) ∧ answer=count+(pivots.filter (fun p => decide (p<0))).length := by
  induction rows generalizing older previous pivots count answer with
  | nil =>
    cases track
    simpa [walk] using ok.symm
  | cons row rest ih =>
    obtain ⟨a,e⟩ := row
    cases track with
    | @cons _ p _ _ _ ps step tail =>
      let d := a*previous-(e*e)*older
      change (if d=0 then none else walk previous d (count + _) rest)=some answer at ok
      split at ok
      · cases ok
      rename_i dn
      have np : (previous:ℝ) ≠ 0 := by exact_mod_cast nz
      have nd : (d:ℝ) ≠ 0 := by exact_mod_cast dn
      have eq : p=(d:ℝ)/(previous:ℝ) := by
        rw [step,eq_div_iff np]; dsimp [d]; push_cast
        rw [sub_mul,mul_assoc,div_mul_cancel₀ _ np]; ring
      have ne : p ≠ 0 := eq ▸ div_ne_zero nd np
      have ti : p⁻¹=(previous:ℝ)/(d:ℝ) := by rw [eq,inv_div]
      rw [ti] at tail
      obtain ⟨nonzero,result⟩ := ih dn tail ok
      refine ⟨fun x hx => ?_,?_⟩
      · rcases List.mem_cons.mp hx with rfl|hx
        · exact ne
        · exact nonzero _ hx
      · change answer=(count+(if flip previous d then 1 else 0))+_ at result
        have iff : flip previous d=true ↔ p<0 := eq ▸ flip_negative previous d nz
        by_cases neg : p<0
        · have yes := iff.mpr neg
          simp [neg,yes] at result ⊢; omega
        · have no : flip previous d=false := Bool.eq_false_iff.mpr (fun h => neg (iff.mp h))
          simp [neg,no] at result ⊢; omega

theorem tracks_ofFn {n : ℕ} (rows : Fin n → Row) (ps : Fin n → ℝ) (inverse : ℝ)
    (start : ∀ i : Fin n, i.val=0 → ps i=(rows i).1-(rows i).2^2*inverse)
    (next : ∀ j i : Fin n, i.val=j.val+1 → ps i=(rows i).1-(rows i).2^2*(ps j)⁻¹) :
    Tracks inverse (List.ofFn rows) (List.ofFn ps) := by
  induction n generalizing inverse with
  | zero => simp [Tracks.nil]
  | succ n ih =>
    rw [List.ofFn_succ,List.ofFn_succ]
    refine Tracks.cons (start 0 rfl) (ih _ _ _ ?_ ?_)
    · intro i hi; exact next 0 i.succ (by simpa using hi)
    · intro j i eq; exact next j.succ i.succ (by simp [eq])

/-- Bind an executable determinant count to the eigenvalues of the original
real tridiagonal matrix. The scale is common to the diagonal and edges. -/
theorem certified_count {n : ℕ} {H : LDL.Square n} (hH : H.IsHermitian) (t : ℝ)
    (scale : ℝ) (positive : 0<scale) (rows : Fin n → Row)
    (diag : ∀ i, ((rows i).1:ℝ)=(H i i-t)*scale)
    (edge : ∀ j i : Fin n, i.val=j.val+1 → ((rows i).2:ℝ)=H i j*scale)
    (band : LDL.banded (H-t • 1) 1) (answer : ℕ)
    (checked : walk 0 1 0 (List.ofFn rows)=some answer) :
    (Finset.univ.filter fun i => hH.eigenvalues i<t).card=answer := by
  classical
  let A := H-t • (1 : LDL.Square n)
  let p (i : Fin n) := LDL.pivot A i*scale
  have track := tracks_ofFn rows p 0 (by
    intro i hi; simp [p,LDL.pivot,hi,LDL.stage,A,diag]) (by
    intro j i succ
    have ne : i ≠ j := by intro eq; subst i; omega
    change LDL.pivot A i*scale=_
    rw [LDL.tridiagonal_pivot A band j i succ,diag,edge j i succ]
    simp only [A,Matrix.sub_apply,Matrix.smul_apply,Matrix.one_apply_eq,Matrix.one_apply_ne ne,
      smul_eq_mul,mul_one,mul_zero,sub_zero,p,_root_.mul_inv_rev]
    by_cases zero : LDL.pivot (H-t • 1) j=0
    · simp [zero]
    · field_simp [positive.ne',zero]; ring)
  have track' : Tracks (((0:Int):ℝ)/((1:Int):ℝ)) (List.ofFn rows) (List.ofFn p) := by simpa using track
  obtain ⟨nz,cnt⟩ := walk_sound (by decide : (1:Int) ≠ 0) track' checked
  have nonzero (i : Fin n) : LDL.pivot A i ≠ 0 := by
    have ne := nz (p i) (List.mem_ofFn.mpr ⟨i,rfl⟩)
    intro h; exact ne (by simp [p,h])
  rw [LDL.exact_count hH t nonzero]
  have sign (i : Fin n) : p i<0 ↔ LDL.pivot A i<0 := by
    change LDL.pivot A i*scale<0 ↔ _
    rw [mul_neg_iff]; simp [positive,not_lt.mpr positive.le]
  simp only [Nat.zero_add] at cnt
  rw [cnt]
  change _ = Multiset.card ((List.ofFn p : Multiset ℝ).filter (fun x => x<0))
  rw [←Fin.univ_val_map,Multiset.filter_map,Multiset.card_map]
  simp [Inertia.negatives,Finset.card,Function.comp_def,sign,A]

/-- Decode a symmetric tridiagonal matrix from scaled integer diagonal and
lower-edge entries. Row zero has no incoming edge. -/
noncomputable def matrix {n : ℕ} (rows : Fin n → Row) (scale : Int) : LDL.Square n :=
  fun i j => if i=j then ((rows i).1:ℝ)/scale
    else if i.val=j.val+1 then ((rows i).2:ℝ)/scale
    else if j.val=i.val+1 then ((rows j).2:ℝ)/scale else 0

theorem matrix_symmetric {n : ℕ} (rows : Fin n → Row) (scale : Int) : (matrix rows scale).IsHermitian := by
  have sym : (matrix rows scale)ᵀ=matrix rows scale := by
    ext i j
    by_cases eq : i=j
    · subst j; rfl
    · simp only [Matrix.transpose_apply,matrix,if_neg eq,if_neg (Ne.symm eq)]
      split_ifs <;> first | rfl | omega
  simpa [Matrix.IsHermitian] using sym

def pencilRows {n : ℕ} (a c : Fin n → Row) (aMul cMul shift : Int) (i : Fin n) : Row :=
  (cMul*(c i).1 - aMul*(a i).1 - shift, cMul*(c i).2 - aMul*(a i).2)

/-- Raw task and cost arrays give the pencil. Integer scaling of the exact
price and threshold gives the input to the executable determinant check. -/
theorem pencil_count {n : ℕ} (a c : Fin n → Row) (base aMul cMul shift : Int)
    (basePos : 0<base) (mulPos : 0<aMul) (answer : ℕ)
    (ok : walk 0 1 0 (List.ofFn (pencilRows a c aMul cMul shift))=some answer) :
    let price := (cMul:ℝ)/aMul
    let threshold := (shift:ℝ)/((base:ℝ)*aMul)
    let h := Pencils.symmetric_pencil (matrix_symmetric a base) (matrix_symmetric c base) price
    (Finset.univ.filter fun i => h.eigenvalues i<threshold).card=answer := by
  let price := (cMul:ℝ)/aMul
  let H := Pencils.pencil (matrix a base) (matrix c base) price
  let threshold := (shift:ℝ)/((base:ℝ)*aMul)
  have hb : (0:ℝ)<base := by exact_mod_cast basePos
  have hm : (0:ℝ)<aMul := by exact_mod_cast mulPos
  apply certified_count _ _ _ (mul_pos hb hm) _ _ _ _ _ ok
  · intro i
    simp [pencilRows,Pencils.pencil,matrix]
    field_simp; ring
  · intro j i succ
    have ne : i ≠ j := by intro eq; subst i; omega
    simp [pencilRows,Pencils.pencil,matrix,ne,succ]
    field_simp; ring
  · intro i j off
    have ne : i ≠ j := by intro eq; subst j; omega
    have a : i.val ≠ j.val+1 := by omega
    have b : j.val ≠ i.val+1 := by omega
    simp [Pencils.pencil,matrix,Matrix.one_apply,ne,a,b]

end SpectralMenus.SturmCheck
