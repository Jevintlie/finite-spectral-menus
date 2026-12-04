import BasisEnclosure
import Mathlib.Data.Fin.Tuple.Sort

open Matrix
open scoped Matrix
namespace SpectralMenus.Inertia

variable {ι κ : Type*} [Fintype ι] [Fintype κ]

def quadratic (H : Matrix ι ι ℝ) (x : ι → ℝ) := x ⬝ᵥ (H *ᵥ x)

def diagonalForm (v : ι → ℝ) (x : ι → ℝ) := ∑ i, v i*(x i)^2

noncomputable def negatives (v : ι → ℝ) := Finset.univ.filter fun i => v i < 0

theorem diagonal_quadratic [DecidableEq ι] (v : ι → ℝ) (x : ι → ℝ) :
    quadratic (diagonal v) x = diagonalForm v x := by
  simp only [quadratic,diagonalForm,dotProduct,mulVec_diagonal]
  apply Finset.sum_congr rfl; intro i _; ring

theorem congruence (H : Matrix κ κ ℝ) (V : Matrix κ ι ℝ) (x : ι → ℝ) :
    quadratic (Vᵀ*H*V) x = quadratic H (V*ᵥx) := by
  simp only [quadratic,←Matrix.mulVec_mulVec, dotProduct_mulVec x Vᵀ, Matrix.vecMul_transpose]

noncomputable def extend [DecidableEq ι] (s : Finset ι) : (s → ℝ) →ₗ[ℝ] (ι → ℝ) where
  toFun x i := if h : i ∈ s then x ⟨i,h⟩ else 0
  map_add' x y := by ext i; by_cases h : i ∈ s <;> simp [h]
  map_smul' a x := by ext i; by_cases h : i ∈ s <;> simp [h]

/-- A linear map taking every strictly negative vector to a strictly negative
vector cannot decrease the number of available negative coordinate directions. -/
theorem negative_count_le (v : ι → ℝ) (w : κ → ℝ) (f : (ι → ℝ) →ₗ[ℝ] (κ → ℝ))
    (h : ∀ x, diagonalForm v x < 0 → diagonalForm w (f x) < 0) :
    (negatives v).card ≤ (negatives w).card := by
  classical
  let s := negatives v
  let t := negatives w
  let restrict : (κ → ℝ) →ₗ[ℝ] (t → ℝ) := LinearMap.pi fun i : t => LinearMap.proj i.val
  let g := restrict.comp (f.comp (extend s))
  have inj : Function.Injective g := by
    apply (injective_iff_map_eq_zero g).mpr
    intro x zero
    by_contra nx
    obtain ⟨i,ni⟩ := Function.ne_iff.mp nx
    change x i ≠ 0 at ni
    have le (j : ι) : v j*(extend s x j)^2 ≤ 0 := by
      by_cases hj : j ∈ s
      · exact mul_nonpos_of_nonpos_of_nonneg (Finset.mem_filter.mp hj).2.le (sq_nonneg _)
      · simp [extend,hj]
    have strict : v i.val*(extend s x i.val)^2 < 0 := by
      simpa [extend,i.property] using mul_neg_of_neg_of_pos (Finset.mem_filter.mp i.property).2
        (sq_pos_of_ne_zero ni)
    have neg := h (extend s x) (Finset.sum_neg' (fun j _ => le j) ⟨i.val,Finset.mem_univ _,strict⟩)
    apply (not_le_of_gt neg)
    apply Finset.sum_nonneg
    intro j _
    by_cases hj : j ∈ t
    · have eq := congrFun zero (⟨j,hj⟩ : t)
      change f (extend s x) j=0 at eq
      simp [eq]
    · have notNeg : ¬w j < 0 := fun lt => hj (Finset.mem_filter.mpr ⟨Finset.mem_univ _,lt⟩)
      exact mul_nonneg (le_of_not_gt notNeg) (sq_nonneg _)
  simpa [s,t] using LinearMap.finrank_le_finrank_of_injective inj

theorem diagonal_inertia [DecidableEq ι] [DecidableEq κ] (v : ι → ℝ) (w : κ → ℝ)
    (V : Matrix κ ι ℝ) (W : Matrix ι κ ℝ) (inv : V*W=1)
    (diag : Vᵀ*diagonal w*V=diagonal v) : (negatives v).card=(negatives w).card := by
  have eq (x : ι → ℝ) : diagonalForm w (V*ᵥx) = diagonalForm v x := by
    rw [←diagonal_quadratic,←congruence,diag,diagonal_quadratic]
  apply le_antisymm (negative_count_le v w V.mulVecLin fun x h => (eq x).trans_lt h)
  apply negative_count_le w v W.mulVecLin
  intro x h
  change diagonalForm v (W*ᵥx) < 0
  rwa [←eq,Matrix.mulVec_mulVec,inv,Matrix.one_mulVec]

theorem shifted_inertia [DecidableEq ι] {H : Matrix ι ι ℝ} (hH : H.IsHermitian) (t : ℝ)
    (L W : Matrix ι ι ℝ) (d : ι → ℝ) (inv : W*L=1)
    (factor : H-t • 1=L*diagonal d*Lᵀ) :
    (Finset.univ.filter fun i => hH.eigenvalues i<t).card=(negatives d).card := by
  let V := (hH.eigenvectorUnitary : Matrix ι ι ℝ)
  obtain ⟨v,vt,diag⟩ := TraceInterval.eigenbasis_data hH
  have ortho : Vᵀ*V=1 := vt
  have inverse : (Lᵀ*V)*(Vᵀ*Wᵀ)=1 := calc
    _ = Lᵀ*(V*Vᵀ)*Wᵀ := by simp only [Matrix.mul_assoc]
    _ = _ := by rw [show V*Vᵀ=1 from v,Matrix.mul_one,←Matrix.transpose_mul,inv,Matrix.transpose_one]
  have form : (Lᵀ*V)ᵀ*diagonal d*(Lᵀ*V)=diagonal (fun i => hH.eigenvalues i-t) := calc
    _ = Vᵀ*(L*diagonal d*Lᵀ)*V := by simp only [Matrix.transpose_mul,Matrix.transpose_transpose,Matrix.mul_assoc]
    _ = Vᵀ*H*V-t • (Vᵀ*V) := by rw [←factor]; simp [Matrix.mul_sub,Matrix.sub_mul]
    _ = diagonal hH.eigenvalues-t • (1 : Matrix ι ι ℝ) := by
      rw [ortho]; congr 1
      conv_lhs => rw [diag]
      exact TraceInterval.undo_basis V _ ortho
    _ = _ := by ext i j; by_cases h : i=j <;> simp [Matrix.diagonal_apply,Matrix.one_apply,h]
  simpa [negatives,sub_neg] using diagonal_inertia _ d _ _ inverse form

theorem ordered_cut {n : ℕ} (v : Fin n → ℝ) (order : Monotone v) (j : Fin n) (t : ℝ) :
    j.val < (Finset.univ.filter fun i => v i < t).card ↔ v j < t := by
  constructor
  · intro more
    by_contra no
    have sub : (Finset.univ.filter fun i => v i < t) ⊆ Finset.Iio j := by
      intro i hi
      exact Finset.mem_Iio.mpr (lt_of_not_ge fun h => no ((order h).trans_lt (Finset.mem_filter.mp hi).2))
    have := Finset.card_le_card sub
    rw [Fin.card_Iio] at this
    omega
  · intro h
    have sub : Finset.Iic j ⊆ (Finset.univ.filter fun i => v i < t) := by
      intro i hi
      exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,(order (Finset.mem_Iic.mp hi)).trans_lt h⟩
    have := Finset.card_le_card sub
    rw [Fin.card_Iic] at this
    omega

theorem count_reindex {n : ℕ} (v : Fin n → ℝ) (e : Equiv.Perm (Fin n)) (t : ℝ) :
    (Finset.univ.filter fun i => v (e i)<t).card=(Finset.univ.filter fun i => v i<t).card := by
  classical
  apply Finset.card_bij (fun i _ => e i)
  · intro i hi; simpa using hi
  · intro _ _ _ _ h; exact e.injective h
  · intro j hj; exact ⟨e.symm j,by simpa using hj,e.apply_symm_apply _⟩

/-- Exactly the two strict-count tests used to enclose the j-th ordered eigenvalue. -/
theorem eigenvalue_bracket {n : ℕ} {H : Matrix (Fin n) (Fin n) ℝ} (hH : H.IsHermitian)
    (j : Fin n) (lo hi : ℝ)
    (lowerCount : (Finset.univ.filter fun i => hH.eigenvalues i<lo).card ≤ j.val)
    (upperCount : j.val < (Finset.univ.filter fun i => hH.eigenvalues i<hi).card) :
    let e := Tuple.sort hH.eigenvalues
    lo ≤ hH.eigenvalues (e j) ∧ hH.eigenvalues (e j)<hi := by
  let v := hH.eigenvalues
  let e := Tuple.sort v
  have cut (t : ℝ) : j.val < (Finset.univ.filter fun i => v i<t).card ↔ v (e j)<t := by
    rw [←count_reindex v e t]
    exact ordered_cut (v ∘ e) (Tuple.monotone_sort v) j t
  exact ⟨le_of_not_gt (fun h => (Nat.not_lt.mpr lowerCount) ((cut lo).mpr h)),(cut hi).mp upperCount⟩

/-- Enclose the attained fixed-rank trace minimum by summing ordered brackets. -/
theorem minimum_from_ordered {n r : ℕ} (hr : r ≤ n) {H : Matrix (Fin n) (Fin n) ℝ}
    (hH : H.IsHermitian) (lo hi : Fin r → ℝ)
    (bounds : ∀ j : Fin r, let e := Tuple.sort hH.eigenvalues
      lo j ≤ hH.eigenvalues (e (Fin.castLE hr j)) ∧ hH.eigenvalues (e (Fin.castLE hr j)) ≤ hi j) :
    (∀ P : SpectralFamily.grass (Fin n) r, ∑ j, lo j ≤ (H*P.val).trace) ∧
    (∃ P : SpectralFamily.grass (Fin n) r, (H*P.val).trace ≤ ∑ j, hi j) := by
  classical
  let e := Tuple.sort hH.eigenvalues
  let f := (Fin.castLEEmb hr).trans e.toEmbedding
  let S := Finset.univ.map f
  have card : S.card = r := by simp [S]
  have order : Monotone (hH.eigenvalues ∘ e) := Tuple.monotone_sort _
  have split (i j : Fin n) (ins : i ∈ S) (out : j ∉ S) : hH.eigenvalues i ≤ hH.eigenvalues j := by
    obtain ⟨k,_,rfl⟩ := Finset.mem_map.mp ins
    have ge : r ≤ (e.symm j).val := by
      by_contra! lt
      apply out
      refine Finset.mem_map.mpr ⟨⟨(e.symm j).val,lt⟩,Finset.mem_univ _,?_⟩
      exact e.apply_symm_apply j
    have le : (Fin.castLE hr k) ≤ e.symm j := by change k.val ≤ _; omega
    exact (order le).trans_eq (congrArg hH.eigenvalues (e.apply_symm_apply j))
  have cutoff : ∃ c : ℝ, (∀ i ∈ S, hH.eigenvalues i ≤ c) ∧ ∀ j ∉ S, c ≤ hH.eigenvalues j := by
    by_cases h : S.Nonempty
    · obtain ⟨i,mem,greatest⟩ := S.exists_max_image hH.eigenvalues h
      exact ⟨_,greatest,fun j hj => split i j mem hj⟩
    · by_cases ne : (Finset.univ : Finset (Fin n)).Nonempty
      · obtain ⟨j,_,least⟩ := Finset.univ.exists_min_image hH.eigenvalues ne
        exact ⟨_,fun i hi => (h ⟨i,hi⟩).elim,fun i _ => least i (Finset.mem_univ _)⟩
      · exact ⟨0,fun i _ => (ne ⟨i,Finset.mem_univ _⟩).elim,fun i _ => (ne ⟨i,Finset.mem_univ _⟩).elim⟩
  obtain ⟨c,select,rest⟩ := cutoff
  have sum : ∑ i ∈ S, hH.eigenvalues i = ∑ j : Fin r, hH.eigenvalues (f j) := by simp [S]
  constructor
  · intro P
    have lb := (Projectors.spectral_cutoff hH P.property.1 S c (by rw [P.property.2,card]) select rest).1
    rw [sum] at lb
    exact (Finset.sum_le_sum (fun j _ => (bounds j).1)).trans lb
  · obtain ⟨P,hP,tr,obj⟩ := Projectors.spectral_attainment hH S
    exact ⟨⟨P,hP,card ▸ tr⟩,((obj.trans sum).le.trans (Finset.sum_le_sum fun j _ => (bounds j).2))⟩

theorem minimum_bracket {n r : ℕ} (hr : r ≤ n) {H : Matrix (Fin n) (Fin n) ℝ}
    (hH : H.IsHermitian) (lo hi : Fin r → ℝ)
    (low : ∀ j, (Finset.univ.filter fun i => hH.eigenvalues i<lo j).card ≤ j.val)
    (high : ∀ j, j.val < (Finset.univ.filter fun i => hH.eigenvalues i<hi j).card) :
    (∀ P : SpectralFamily.grass (Fin n) r, ∑ j, lo j ≤ (H*P.val).trace) ∧
    (∃ P : SpectralFamily.grass (Fin n) r, (H*P.val).trace ≤ ∑ j, hi j) := by
  apply minimum_from_ordered hr hH
  intro j
  have pair := eigenvalue_bracket hH (Fin.castLE hr j) (lo j) (hi j) (low j) (high j)
  exact ⟨pair.1,pair.2.le⟩

end SpectralMenus.Inertia
