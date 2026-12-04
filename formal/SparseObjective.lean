import BandNorm

open Matrix
namespace SpectralMenus.SparseObjective
open Binary64 SoftwareInterval SoftwareMatmul SoftwareRowNorm VerifierMatrices
open DenseArithmetic IntervalExpr VerifierExpressions VerifierFormula

variable {n r : Nat}

def bandCell (price task cost : Nat) : Option Box := do
  let t ← mul (point price) (point cost)
  sub t (point task)

theorem bandCell_ok {p a c : Nat} {out : Box} (hp : finiteWord p=true)
    (ha : finiteWord a=true) (hc : finiteWord c=true) (ok : bandCell p a c=some out) :
    Holds out (value p*value c-value a) := by
  simp only [bandCell,bind,Option.bind_eq_some] at ok
  obtain ⟨t,ht,done⟩ := ok
  exact sub_ok (mul_ok (point_ok hp) (point_ok hc) ht) (point_ok ha) done

theorem pencil (w : Nat) (a c : Nat → Nat → ℝ) (p : ℝ) :
    BandObjective.matrix (n:=n) w (fun k j => p*c k j-a k j)=
    Pencils.pencil (BandObjective.matrix w a) (BandObjective.matrix w c) p := by
  have half (i j : Fin n) (le : j.val ≤ i.val) :
      BandObjective.matrix w (fun k t => p*c k t-a k t) i j=
      -(BandObjective.matrix w a i j)+p*(BandObjective.matrix w c i j) := by
    simp only [BandEntries.lower_entry w _ i j le]
    split_ifs <;> ring
  ext i j
  change _= -(BandObjective.matrix w a i j)+p*(BandObjective.matrix w c i j)
  rcases le_total j.val i.val with e|e
  · exact half i j e
  · rw [BandEntries.symmetric w a i j,BandEntries.symmetric w c i j,BandEntries.symmetric _ _ i j]
    exact half j i e

/-- The same saved projector is used at every price and site. The input
Gram boxes may be produced by the pairwise or sequential matrix products. -/
theorem saved (U : Matrix (Fin n) (Fin r) ℝ) (g d : Array2) (eta : Nat)
    (gram : encloses g (Uᵀ*U)) (diff : difference r r g eye d)
    (norm : normUpper r d=some eta) (small : value eta<1) :
    ∃ P : SpectralFamily.grass (Fin n) r, P.val*U=U ∧
      ∀ (H : LDL.Square n) (b : ℝ), Hᵀ=H → BasisEnclosure.rowBound H b →
      |(Uᵀ*H*U).trace-(H*P.val).trace|≤(r:ℝ)*b*value eta := by
  have defect := difference_ok gram (eye_ok r) diff
  obtain ⟨Q,V,ws,_,_,_,_,_,repr,orth,proj,tr,energy⟩ :=
    BasisEnclosure.polar_trace_enclosure U small (normUpper_ok _ _ defect norm)
  refine ⟨⟨Q*Qᵀ,proj,by simpa using tr⟩,?_,?_⟩
  · change Q*Qᵀ*U=U; rw [repr]
    simp only [←Matrix.mul_assoc,show Q*Qᵀ*Q=Q by rw [Matrix.mul_assoc,orth,Matrix.mul_one]]
  · simpa using energy

theorem corrected (U : Matrix (Fin n) (Fin r) ℝ) (H : LDL.Square n)
    (P : SpectralFamily.grass (Fin n) r) (words : WordField → Nat) (ctr err corr out : Box)
    (near : |(Uᵀ*H*U).trace-(H*P.val).trace|≤(r:ℝ)*value (words .norm)*value (words .eta))
    (sum : Holds ctr ((Uᵀ*H*U).trace)) (rank : value (words .rank)=(r:ℝ))
    (e : run words (fun _ => point 0) presetError=some err)
    (radius : centered err.hi=some corr) (result : run words (fields (point 0) ctr corr) presetResult=some out) :
    Holds out ((H*P.val).trace+value (words .price)*value (words .overhead)) := by
  let s := (H*P.val).trace
  let c := (Uᵀ*H*U).trace
  have er := VerifierFormula.preset_error words _ e
  rw [rank] at er
  have h : |s-c|≤value err.hi := (abs_sub_comm s c).trans_le (near.trans er)
  have inputs (i : BoxField) : Holds (fields (point 0) ctr corr i) (fields 0 c (s-c) i) := by
    cases i <;> first | exact zero_ok | exact sum | exact centered_ok radius h
  have z := VerifierFormula.preset_result words _ _ inputs result
  change Holds out (c+(s-c)+_) at z
  rwa [show c+(s-c)=s by ring] at z

theorem banded (w : Nat) (task cost u : Words2) (words : WordField → Nat)
    (bands : Array2) (terms : (k : Fin (w+1)) → Fin r → Fin (n-k.val) → Box)
    (parts : Fin (w+1) → Fin r → Box) (ctr err corr out : Box) (P : SpectralFamily.grass (Fin n) r)
    (hp : finiteWord (words .price)=true)
    (finite : ∀ k≤w,∀ j,j+k<n → finiteWord (task k j)=true ∧ finiteWord (cost k j)=true)
    (basis : ∀ i : Fin n,∀ c : Fin r,finiteWord (u i c)=true)
    (boxes : ∀ k≤w,∀ j,j+k<n → bandCell (words .price) (task k j) (cost k j)=some (bands k j))
    (products : ∀ (k : Fin (w+1)) (c : Fin r) (j : Fin (n-k.val)),
      BandObjective.term (bands k j) (u (BandObjective.upper k j) c) (u (BandObjective.lower k j) c)=some (terms k c j))
    (folds : ∀ k c,BandObjective.contribution k.val (List.ofFn (terms k c))=some (parts k c))
    (total : SparseBranch.sequential (List.ofFn (fun k => List.ofFn (parts k))).flatten (point 0)=some ctr)
    (norm : maximum (fun a => BandNorm.row n a bands w) n=some (words .norm))
    (energy : ∀ (H : LDL.Square n) (b : ℝ), Hᵀ=H → BasisEnclosure.rowBound H b →
       |((values n r u)ᵀ*H*values n r u).trace-(H*P.val).trace|≤(r:ℝ)*b*value (words .eta))
    (rank : value (words .rank)=(r:ℝ)) (e : run words (fun _ => point 0) presetError=some err)
    (radius : centered err.hi=some corr) (result : run words (fields (point 0) ctr corr) presetResult=some out) :
    let A := BandObjective.matrix (n:=n) w (fun k j => value (task k j))
    let C := BandObjective.matrix (n:=n) w (fun k j => value (cost k j))
    Holds out ((Pencils.pencil A C (value (words .price))*P.val).trace+value (words .price)*value (words .overhead)) := by
  let h := fun k j => value (words .price)*value (cost k j)-value (task k j)
  let H := BandObjective.matrix (n:=n) w h
  have en (k) (hk : k≤w) (j) (hj : j+k<n) : Holds (bands k j) (h k j) :=
    bandCell_ok hp (finite k hk j hj).1 (finite k hk j hj).2 (boxes k hk j hj)
  have each (k : Fin (w+1)) (c : Fin r) := BandObjective.column_band u h bands k.val c
    (terms k c) (parts k c) (fun j => en k (by omega) j (by have := j.isLt; omega))
    (fun i => basis i c) (products k c) (folds k c)
  have sum := BandObjective.accumulated (values n r u) w h parts each total
  have sym : Hᵀ=H := by ext i j; exact BandEntries.symmetric w h j i
  have ret := corrected _ H P words ctr err corr out (energy H _ sym (BandNorm.norm_ok w h bands en norm))
    sum rank e radius result
  simpa only [H,h,pencil] using ret

end SpectralMenus.SparseObjective
