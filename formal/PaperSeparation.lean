import PaperObjective
import Separation

open Matrix Set
namespace SpectralMenus.PaperSeparation
open ArchiveModel PaperObjective

abbrev PlanePreset := Preset 2 1

private def diagonalPair (a b : ℝ) : Matrix (Fin 2) (Fin 2) ℝ := diagonal ![a,b]

def singleSite : Data 2 Unit := ⟨diagonalPair 1 0, fun _ => diagonalPair 2 0, fun _ => 0⟩
def twoSites : Data 2 Bool :=
  ⟨diagonalPair 1 0, fun s => if s then diagonalPair 4 0 else diagonalPair 2 2, fun _ => 0⟩

private def weight (P : PlanePreset) := P.val 0 0

private theorem weight_unit (P : PlanePreset) : UnitPrice (weight P) :=
  Projectors.weights P.property.1 0

private theorem all_weights {t : ℝ} (ht : UnitPrice t) : ∃ P : PlanePreset, weight P = t := by
  obtain ⟨u,hu⟩ := weight_onto ht
  let U : Matrix (Fin 2) (Fin 1) ℝ := fun i _ => ![u.x,u.y] i
  have orth : Uᵀ * U = 1 := by
    ext i j
    fin_cases i; fin_cases j
    simpa [U, Matrix.mul_apply, Fin.sum_univ_two, pow_two] using u.norm_sq
  obtain ⟨proj,tr⟩ := Projectors.of_frame orth
  refine ⟨⟨U * Uᵀ,proj,by simpa using tr⟩,?_⟩
  simpa [weight,U,UnitColumn.weight,Matrix.mul_apply,pow_two] using hu

local instance : Nonempty PlanePreset :=
  let ⟨P,_⟩ := all_weights (t := 0) ⟨le_rfl,zero_le_one⟩
  ⟨P⟩

private theorem trace_pair (a b : ℝ) (P : PlanePreset) :
    (diagonalPair a b * P.val).trace = a * weight P + b * (1-weight P) := by
  have tr : P.val 0 0 + P.val 1 1 = 1 := by
    simpa [Matrix.trace,Fin.sum_univ_two] using P.property.2
  simp [diagonalPair,Matrix.trace,Matrix.diagonal_mul,Fin.sum_univ_two,weight]
  exact Or.inl (by linarith)

private theorem single_cost (P : PlanePreset) (p : ℝ) (_hp : UnitPrice p) :
    presetCost singleSite P p = modelS (weight P) p := by
  apply IsLeast.csInf_eq
  have eq : siteCost singleSite P () p = modelS (weight P) p := by
    simp [siteCost,singleSite,trace_pair,modelS]; ring
  exact ⟨⟨(), eq⟩,fun _ ⟨(),h⟩ => h ▸ eq.ge⟩

private theorem double_cost (P : PlanePreset) (p : ℝ) (hp : UnitPrice p) :
    presetCost twoSites P p = modelM (weight P) p := by
  let t := weight P
  have a : siteCost twoSites P false p = -t + p*2 := by
    simp only [siteCost,twoSites,trace_pair, if_false, Bool.false_eq_true, t, one_mul, zero_mul,
      add_zero]
    ring
  have b : siteCost twoSites P true p = -t + p*(4*t) := by
    simp [siteCost,twoSites,trace_pair,t]
  apply IsLeast.csInf_eq
  by_cases h : 2 ≤ 4*t
  · change IsLeast _ (-t + p*min 2 (4*t))
    rw [min_eq_left h]
    refine ⟨⟨false,a⟩,?_⟩
    rintro _ ⟨s,rfl⟩
    cases s
    · exact a.ge
    · exact (add_le_add_left (mul_le_mul_of_nonneg_left h hp.1) _).trans_eq b.symm
  · change IsLeast _ (-t + p*min 2 (4*t))
    rw [min_eq_right (le_of_not_ge h)]
    refine ⟨⟨true,b⟩,?_⟩
    rintro _ ⟨s,rfl⟩
    cases s
    · exact (add_le_add_left (mul_le_mul_of_nonneg_left (le_of_not_ge h) hp.1) _).trans_eq a.symm
    · exact b.ge

private theorem transfer {S : Type} [Fintype S] [Nonempty S] (M : Data 2 S)
    (J : ℝ → ℝ → ℝ) (cost : ∀ (P : PlanePreset) p, UnitPrice p → presetCost M P p = J (weight P) p)
    {v : ℝ} (env : Envelope J curve) (opt : OptimalOne J v) :
    (∀ p, UnitPrice p → adaptive M 1 p = curve p) ∧ bestMenu M 1 1 1 = v := by
  have curve_eq (p : ℝ) (hp : UnitPrice p) : adaptive M 1 p = curve p := by
    apply IsLeast.csInf_eq
    obtain ⟨lb,t,ht,hit⟩ := env p hp
    obtain ⟨P,hP⟩ := all_weights ht
    refine ⟨⟨P,(cost P p hp).trans (hP ▸ hit)⟩,?_⟩
    rintro _ ⟨Q,rfl⟩
    exact (lb _ (weight_unit Q)).trans_eq (cost Q p hp).symm
  refine ⟨curve_eq,?_⟩
  have one (Q : Fin 1 → PlanePreset) (e : ℝ) :
      menuLoss M Q 1 ≤ e ↔ Serves J (weight (Q 0)) e := by
    rw [tolerance_iff M (by decide) (by norm_num)]
    constructor
    · intro h p hp
      obtain ⟨i,hi⟩ := h p hp
      fin_cases i
      simpa only [cost _ _ hp,curve_eq _ hp] using hi
    · intro h p hp
      exact ⟨0, by rw [cost _ _ hp,curve_eq _ hp]; exact h p hp⟩
  obtain ⟨Q,hQ,lower⟩ := bestMenu_attained (r := 1) M 1 1
  obtain ⟨⟨t,ht,serves⟩,optimal⟩ := opt
  obtain ⟨P,hP⟩ := all_weights ht
  apply le_antisymm
  · apply (lower (fun _ => P)).trans ((one _ v).mpr ?_)
    simpa only [hP] using serves
  · exact optimal _ _ (weight_unit _) ((one Q _).mp hQ.le)

/-- The same adaptive curve, but different exact fixed-menu optima, on matrix inputs. -/
theorem matrix_separation :
    (∀ p, UnitPrice p → adaptive singleSite 1 p = curve p ∧ adaptive twoSites 1 p = curve p) ∧
    bestMenu singleSite 1 1 1 = 1/2 ∧ bestMenu twoSites 1 1 1 = 3/4 := by
  obtain ⟨s,v⟩ := transfer _ _ single_cost shared_curve.1 exact_regrets.1
  obtain ⟨m,w⟩ := transfer _ _ double_cost shared_curve.2 exact_regrets.2
  exact ⟨fun p hp => ⟨s p hp,m p hp⟩,v,w⟩

end SpectralMenus.PaperSeparation
