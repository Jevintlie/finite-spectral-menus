import Inertia

open Matrix
open scoped Matrix
namespace SpectralMenus.DenseBounds
open BasisEnclosure Inertia

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

def mass (x : ι → ℝ) := ∑ i, (x i)^2
noncomputable def ray (H : Matrix ι ι ℝ) (x : ι → ℝ) := quadratic H x / mass x

omit [DecidableEq ι] in
theorem mass_positive {x : ι → ℝ} (nz : x ≠ 0) : 0 < mass x := by
  obtain ⟨j,hj⟩ := Function.ne_iff.mp nz
  exact Finset.sum_pos' (fun i _ => sq_nonneg (x i)) ⟨j,Finset.mem_univ _,sq_pos_of_ne_zero hj⟩

theorem quadratic_one (x : ι → ℝ) : quadratic (1 : Matrix ι ι ℝ) x=mass x := by
  simp [quadratic,mass,dotProduct,pow_two]

theorem mass_map (V : Matrix ι ι ℝ) (x : ι → ℝ) : mass (V*ᵥx)=quadratic (Vᵀ*V) x := by
  rw [←quadratic_one,←congruence,Matrix.mul_one]

omit [DecidableEq ι] in
theorem sub_form (A B : Matrix ι ι ℝ) (x : ι → ℝ) :
    quadratic (A-B) x=quadratic A x-quadratic B x := by simp [quadratic,Matrix.sub_mulVec,dotProduct_sub]

omit [DecidableEq ι] in
theorem form_error {H : Matrix ι ι ℝ} {b : ℝ} (sym : Hᵀ=H) (bound : rowBound H b) (x : ι → ℝ) :
    |quadratic H x| ≤ b*mass x := by
  simpa only [quadratic,mass,Matrix.mulVec,dotProduct,Finset.mul_sum] using quadratic_bound H sym bound x

theorem diagonal_bound (v : ι → ℝ) {b : ℝ} (hv : ∀ i, |v i| ≤ b) :
    rowBound (diagonal v) b := by intro i; simpa [Matrix.diagonal_apply,apply_ite abs] using hv i

/-- Uniform quotient error after perturbing both numerator and denominator. -/
theorem quotient_error {m g d s η ρ b : ℝ} (hs : 0<s) (small : η<1) (hb : 0≤b)
    (gram : |g-s| ≤ η*s) (res : |m-d| ≤ ρ*s) (val : |d| ≤ b*s) :
    0<g ∧ |m/g-d/s| ≤ (ρ+b*η)/(1-η) := by
  have gmin : (1-η)*s ≤ g := by linarith [(abs_le.mp gram).1]
  have hg := (mul_pos (sub_pos.mpr small) hs).trans_le gmin
  have en : 0≤η := nonneg_of_mul_nonneg_left ((abs_nonneg _).trans gram) hs
  have rn : 0≤ρ := nonneg_of_mul_nonneg_left ((abs_nonneg _).trans res) hs
  have ds : |d/s| ≤ b := by rw [abs_div,abs_of_pos hs]; exact (div_le_iff₀ hs).mpr val
  have algebra : (m/g-d/s)*g=(m-d)+(d/s)*(s-g) := by field_simp; ring
  have upper : |m/g-d/s| *g ≤ (ρ+b*η)*s := calc
    _ = |(m/g-d/s)*g| := by rw [abs_mul,abs_of_pos hg]
    _ ≤ |m-d| + |(d/s)*(s-g)| := algebra ▸ abs_add_le _ _
    _ ≤ ρ*s + b*(η*s) := by
      rw [abs_mul,abs_sub_comm s g]
      exact add_le_add res (mul_le_mul ds gram (abs_nonneg _) hb)
    _ = _ := by ring
  refine ⟨hg,(le_div_iff₀ (sub_pos.mpr small)).mpr ?_⟩
  apply le_of_mul_le_mul_right (a:=s) _ hs
  calc
    _ = |m/g-d/s| *((1-η)*s) := by ring
    _ ≤ |m/g-d/s| *g := mul_le_mul_of_nonneg_left gmin (abs_nonneg _)
    _ ≤ _ := upper

theorem ray_enclosure (H V : Matrix ι ι ℝ) (sym : Hᵀ=H) (w : ι → ℝ) {η ρ b : ℝ} (small : η<1)
    (hb : 0≤b) (mag : ∀ i, |w i| ≤ b) (gram : rowBound (Vᵀ*V-1) η)
    (res : rowBound (Vᵀ*H*V-diagonal w) ρ) {x : ι → ℝ} (nx : x ≠ 0) :
    0<mass (V*ᵥx) ∧ |ray H (V*ᵥx)-ray (diagonal w) x| ≤ (ρ+b*η)/(1-η) := by
  have g := form_error (H:=Vᵀ*V-1) (by simp) gram x
  rw [sub_form,quadratic_one,←mass_map] at g
  have m := form_error (H:=Vᵀ*H*V-diagonal w) (by simp [sym,Matrix.mul_assoc]) res x
  rw [sub_form,congruence] at m
  exact quotient_error (mass_positive nx) small hb g m (form_error (by simp) (diagonal_bound w mag) x)

theorem negative_iff (v : ι → ℝ) (x : ι → ℝ) (t : ℝ) :
    diagonalForm (fun i => v i-t) x < 0 ↔ x ≠ 0 ∧ ray (diagonal v) x < t := by
  have sub : diagonalForm (fun i => v i-t) x = diagonalForm v x - t*mass x := by
    simp [diagonalForm,mass,sub_mul,Finset.sum_sub_distrib,Finset.mul_sum]
  rw [sub]
  by_cases nx : x=0
  · subst x; simp [diagonalForm,mass]
  · rw [ray,diagonal_quadratic,div_lt_iff₀ (mass_positive nx)]
    exact ⟨fun h => ⟨nx,by linarith⟩,fun h => by linarith [h.2]⟩

theorem count_transport (v w : ι → ℝ) (N : Matrix ι ι ℝ) (t s : ℝ)
    (transport : ∀ x ≠ 0, ray (diagonal v) x<t →
      N*ᵥx ≠ 0 ∧ ray (diagonal w) (N*ᵥx)<s) :
    (Finset.univ.filter fun i => v i<t).card ≤ (Finset.univ.filter fun i => w i<s).card := by
  have compare := negative_count_le (fun i => v i-t) (fun i => w i-s) N.mulVecLin (by
    intro x h
    obtain ⟨nx,lt⟩ := (negative_iff v x t).mp h
    exact (negative_iff w _ s).mpr (transport x nx lt))
  simpa [negatives,sub_neg] using compare

/-- A uniform Rayleigh-quotient comparison under an invertible change of
coordinates controls each ordered eigenvalue, with multiplicities. -/
theorem ordered_error {n : ℕ} (w v : Fin n → ℝ) (sortw : Monotone w)
    (N : Matrix (Fin n) (Fin n) ℝ) (δ : ℝ)
    (near : ∀ x ≠ 0, N*ᵥx ≠ 0 ∧ |ray (diagonal v) (N*ᵥx)-ray (diagonal w) x| ≤ δ)
    (j : Fin n) : |v (Tuple.sort v j)-w j| ≤ δ := by
  have inj : Function.Injective N.mulVecLin := by
    apply (injective_iff_map_eq_zero N.mulVecLin).mpr
    intro x hx; by_contra ne; exact (near x ne).1 hx
  have unit := Matrix.mulVec_injective_iff_isUnit.mp inj
  obtain ⟨inv,invEq⟩ := unit
  let W := (↑(inv⁻¹) : Matrix (Fin n) (Fin n) ℝ)
  have NW : N*W=1 := invEq ▸ inv.mul_inv
  have fwd (t : ℝ) := count_transport w v N t (t+δ) (by
    intro x nx lt; obtain ⟨nonzero,bound⟩ := near x nx
    exact ⟨nonzero,by linarith [(abs_le.mp bound).2]⟩)
  have rev (t : ℝ) := count_transport v w W t (t+δ) (by
    intro y ny lt
    have recover : N*ᵥ(W*ᵥy)=y := by rw [Matrix.mulVec_mulVec,NW,Matrix.one_mulVec]
    have nx : W*ᵥy ≠ 0 := fun z => ny (by rw [←recover,z,Matrix.mulVec_zero])
    obtain ⟨_,bound⟩ := near (W*ᵥy) nx
    rw [recover] at bound
    exact ⟨nx,by linarith [(abs_le.mp bound).1]⟩)
  have cut (t : ℝ) : j.val < (Finset.univ.filter fun i => v i<t).card ↔ v (Tuple.sort v j)<t := by
    rw [←count_reindex v (Tuple.sort v) t]
    exact ordered_cut (v ∘ Tuple.sort v) (Tuple.monotone_sort v) j t
  rw [abs_le]
  constructor
  · by_contra! h
    have small := (cut (w j-δ)).mpr (by linarith)
    have out := Nat.lt_of_lt_of_le small (rev (w j-δ))
    rw [sub_add_cancel] at out
    exact lt_irrefl _ ((ordered_cut w sortw j (w j)).mp out)
  · by_contra! h
    have small := (ordered_cut w sortw j (v (Tuple.sort v j)-δ)).mpr (by linarith)
    have out := Nat.lt_of_lt_of_le small (fwd (v (Tuple.sort v j)-δ))
    rw [sub_add_cancel] at out
    exact lt_irrefl _ ((cut _).mp out)

theorem ordered_eigenvalues {n : ℕ} (H V : Matrix (Fin n) (Fin n) ℝ) (hH : H.IsHermitian)
    (w : Fin n → ℝ) (sorted : Monotone w) {η ρ b : ℝ} (small : η<1) (hb : 0≤b)
    (mag : ∀ i, |w i| ≤ b) (gram : rowBound (Vᵀ*V-1) η) (res : rowBound (Vᵀ*H*V-diagonal w) ρ)
    (j : Fin n) : |hH.eigenvalues (Tuple.sort hH.eigenvalues j)-w j| ≤ (ρ+b*η)/(1-η) := by
  let T := (hH.eigenvectorUnitary : Matrix (Fin n) (Fin n) ℝ)
  obtain ⟨ortho,vt,diag⟩ := TraceInterval.eigenbasis_data hH
  apply ordered_error w hH.eigenvalues sorted (Tᵀ*V)
  intro x nx
  have sym : Hᵀ=H := by simpa [Matrix.IsHermitian] using hH
  obtain ⟨pos,bound⟩ := ray_enclosure H V sym w small hb mag gram res nx
  have m : mass ((Tᵀ*V)*ᵥx)=mass (V*ᵥx) := by
    rw [←Matrix.mulVec_mulVec,mass_map,Matrix.transpose_transpose,show T*Tᵀ=1 from ortho,quadratic_one]
  have form : quadratic (diagonal hH.eigenvalues) ((Tᵀ*V)*ᵥx)=quadratic H (V*ᵥx) := by
    rw [←Matrix.mulVec_mulVec,←congruence,Matrix.transpose_transpose,←diag]
  refine ⟨fun z => ?_,?_⟩
  · rw [←m,z] at pos; simp [mass] at pos
  · simpa only [ray,form,m] using bound

/-- This is the dense checker's rank-scaled radius about its sorted eigenvalue sum. -/
theorem trace_enclosure {n r : ℕ} (hr : r ≤ n) (H V : Matrix (Fin n) (Fin n) ℝ) (hH : H.IsHermitian)
    (w : Fin n → ℝ) (sorted : Monotone w) {η ρ b : ℝ} (small : η<1) (hb : 0≤b)
    (mag : ∀ i, |w i| ≤ b) (gram : rowBound (Vᵀ*V-1) η) (res : rowBound (Vᵀ*H*V-diagonal w) ρ) :
    let center := ∑ j : Fin r, w (Fin.castLE hr j)
    let δ := (ρ+b*η)/(1-η)
    (∀ P : SpectralFamily.grass (Fin n) r, center-(r:ℝ)*δ ≤ (H*P.val).trace) ∧
    (∃ P : SpectralFamily.grass (Fin n) r, (H*P.val).trace ≤ center+(r:ℝ)*δ) := by
  let δ := (ρ+b*η)/(1-η)
  have bounds (j : Fin r) := abs_le.mp (ordered_eigenvalues H V hH w sorted small hb mag gram res
    (Fin.castLE hr j))
  have h := minimum_from_ordered hr hH (fun j => w (Fin.castLE hr j)-δ) (fun j => w (Fin.castLE hr j)+δ)
    (fun j => ⟨by dsimp [δ]; linarith [(bounds j).1],by dsimp [δ]; linarith [(bounds j).2]⟩)
  simpa [Finset.sum_add_distrib,Finset.sum_sub_distrib,δ] using h

end SpectralMenus.DenseBounds
