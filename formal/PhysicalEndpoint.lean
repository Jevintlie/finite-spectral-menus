import TraceInterval
import Endpoint
import Greedy
import SiteFaces
import ActiveDerivatives

open Matrix Set
open scoped Matrix
namespace SpectralMenus.PhysicalEndpoint
open SpectralFamily Pencils

variable {ι I : Type*} [Fintype ι] [DecidableEq ι] [Fintype I] [Nonempty I]

noncomputable def site (R : Finset ι) (A C : Matrix ι ι ℝ) (d : ℝ) :
    Family (grass ι R.card) := by
  letI : Nonempty (grass ι R.card) := ⟨diagPreset R⟩
  exact envelope (fun u : grass ι R.card => -(A*u.val).trace)
    (fun u => (C*u.val).trace+d) (continuous_const.matrix_mul continuous_subtype_val).matrix_trace.neg
    ((continuous_const.matrix_mul continuous_subtype_val).matrix_trace.add continuous_const)

theorem site_filled (R : Finset ι) {A C : Matrix ι ι ℝ} (a : A.IsHermitian)
    (c : C.IsHermitian) (d B : ℝ) : Filled (site R A C d) B := by
  intro p _ u v au av s hs
  let F := site R A C d
  let H := pencil A C p
  let m := F.F p-p*d
  have obj (w : grass ι R.card) : (F.L w).eval p = (H*w.val).trace+p*d :=
    (pencil_cost A C w.val p d).symm
  have slope (w : grass ι R.card) : (F.L w).slope=(C*w.val).trace+d := rfl
  have lower (w : grass ι R.card) : m ≤ (H*w.val).trace := by
    have b := F.above w p; rw [obj] at b; dsimp [m]; linarith
  have hit (w : grass ι R.card) (active : Active F w p) : (H*w.val).trace=m := by
    change (F.L w).eval p=F.F p at active
    rw [obj] at active; dsimp [m]; linarith
  change s ∈ Icc ((F.L u).slope) ((F.L v).slope) at hs
  rw [slope,slope] at hs
  obtain ⟨w,hw,cw⟩ := TraceInterval.face_interval (symmetric_pencil a c p) c R.card
    (show s-d ∈ Icc (C*u.val).trace (C*v.val).trace from ⟨by linarith [hs.1],by linarith [hs.2]⟩)
    lower (by
      intro x hx
      rcases hx with rfl|hx
      · exact ⟨u,hit u au,rfl⟩
      · exact ⟨v,hit v av,(Set.mem_singleton_iff.mp hx).symm⟩)
  refine ⟨w,?_,?_⟩
  · change (F.L w).eval p=F.F p
    rw [obj,hw]; dsimp [m]; ring
  · change (C*w.val).trace+d=s
    linarith

def worst (l : Line) (a b fa fb : ℝ) := max (l.eval a-fa) (l.eval b-fb)

noncomputable def dual (F : ℝ → ℝ) (a b fa fb : ℝ) :=
  sSup ((fun p => F p-fa-(p-a)*((fb-fa)/(b-a))) '' Icc a b)

theorem fixed_site_endpoint (R : Finset ι) {A C : Matrix ι ι ℝ} (hA : A.IsHermitian)
    (hC : C.IsHermitian) (d : ℝ) {a b : ℝ} (ha : 0 ≤ a) (ab : a<b) (fa fb : ℝ) :
    let F := site R A C d
    let D := dual F.F a b fa fb
    (∃ p ∈ Icc a b, ∃ u, Active F u p ∧ worst (F.L u) a b fa fb=D ∧
      D=F.F p-fa-(p-a)*((fb-fa)/(b-a))) ∧
    ∀ v, D ≤ worst (F.L v) a b fa fb := by
  let F := site R A C d
  obtain ⟨p,hp,u,active,attain,maxp,lb⟩ := site_endpoint F (site_filled R hA hC d b) ha ab le_rfl fa fb
  have D : dual F.F a b fa fb=F.F p-fa-(p-a)*((fb-fa)/(b-a)) := by
    exact IsGreatest.csSup_eq ⟨⟨p,hp,rfl⟩,fun _ ⟨x,hx,eq⟩ => eq ▸ maxp x hx⟩
  exact ⟨⟨p,hp,u,active,attain.trans D.symm,D⟩,fun v => D.le.trans (lb v)⟩

theorem free_site_endpoint (R : Finset ι) {A : Matrix ι ι ℝ} {C : I → Matrix ι ι ℝ}
    (hA : A.IsHermitian) (hC : ∀ i, (C i).IsHermitian) (d : I → ℝ)
    {a b : ℝ} (ha : 0 ≤ a) (ab : a<b) :
    let F := family R A C d
    let D := fun i => dual (site R A (C i) (d i)).F a b (F.F a) (F.F b)
    Greedy.endpointError F a b = sInf (D '' univ) ∧ ∃ i, ∃ u : grass ι R.card,
      D i=Greedy.endpointError F a b ∧ worst (F.L u) a b (F.F a) (F.F b)=D i := by
  let F := family R A C d
  let S (i : I) := site R A (C i) (d i)
  let D (i : I) := dual (S i).F a b (F.F a) (F.F b)
  let cost (i : I) (u : grass ι R.card) := (C i*u.val).trace+d i
  let wg (u : grass ι R.card) := worst (F.L u) a b (F.F a) (F.F b)
  let ws (i : I) (u : grass ι R.card) := worst ((S i).L u) a b (F.F a) (F.F b)
  have least (u : grass ι R.card) := finite_site_min (fun i => cost i u)
  have chosen (u : grass ι R.card) : ∃ i, wg u=ws i u := by
    obtain ⟨i,hi,_⟩ := least u
    have line : F.L u = (S i).L u := by
      apply Line.mk.injEq _ _ _ _ |>.mpr
      exact ⟨rfl,hi⟩
    exact ⟨i,congrArg (fun l => worst l a b (F.F a) (F.F b)) line⟩
  have below (i : I) (u : grass ι R.card) : wg u ≤ ws i u := by
    obtain ⟨j,hj,lb⟩ := least u
    have le : (F.L u).slope ≤ ((S i).L u).slope := hj.le.trans (lb i)
    have eval (x : ℝ) (hx : 0 ≤ x) : (F.L u).eval x ≤ ((S i).L u).eval x :=
      add_le_add_left (mul_le_mul_of_nonneg_left le hx) _
    exact max_le_max (sub_le_sub_right (eval a ha) _) (sub_le_sub_right (eval b (ha.trans ab.le)) _)
  obtain ⟨i,eqD,minD⟩ := finite_site_min D
  have bound (u : grass ι R.card) : D i ≤ wg u := by
    obtain ⟨j,eq⟩ := chosen u
    exact ((minD j).trans ((fixed_site_endpoint R hA (hC j) _ ha ab _ _).2 u)).trans_eq eq.symm
  obtain ⟨p,_,u,_,hit,_⟩ := (fixed_site_endpoint R hA (hC i) (d i) ha ab (F.F a) (F.F b)).1
  have eq : wg u=D i := le_antisymm ((below i u).trans_eq hit) (bound u)
  have glb : Greedy.endpointError F a b=D i :=
    IsLeast.csInf_eq ⟨⟨u,mem_univ _,eq⟩,fun _ ⟨v,_,hv⟩ => hv ▸ bound v⟩
  exact ⟨glb.trans eqD.symm,i,u,glb.symm,eq⟩

theorem degenerate_endpoint {P : Type*} [TopologicalSpace P] (F : Family P) (p : ℝ) :
    Greedy.endpointError F p p = 0 := by
  obtain ⟨u,h⟩ := F.attain p
  apply IsLeast.csInf_eq
  exact ⟨⟨u,mem_univ _,by simp [h]⟩,fun _ ⟨v,_,hv⟩ => hv ▸ by simpa using sub_nonneg.mpr (F.above v p)⟩

/-- At positive prices the physical active slopes form the union over minimizing
sites of their closed cost intervals. The endpoints are the one-sided derivatives. -/
theorem physical_active_union (R : Finset ι) {A : Matrix ι ι ℝ} {C : I → Matrix ι ι ℝ}
    (hA : A.IsHermitian) (hC : ∀ i, (C i).IsHermitian) (d : I → ℝ) {p : ℝ} (hp : 0 < p) :
    let F := family R A C d
    let S := fun i => site R A (C i) (d i)
    {s | ∃ u, Active F u p ∧ (F.L u).slope=s} =
      {s | ∃ i, (S i).F p=F.F p ∧ s ∈ Icc (derivWithin (S i).F (Ioi p) p)
        (derivWithin (S i).F (Iio p) p)} := by
  let F := family R A C d
  let S (i : I) := site R A (C i) (d i)
  let cost (i : I) (u : grass ι R.card) := (C i*u.val).trace+d i
  let inter (u : grass ι R.card) := -(A*u.val).trace
  let global (p : ℝ) := sInf ((fun i => (S i).F p) '' univ)
  let D : SiteCosts (grass ι R.card) I := {
    intercept := inter, cost := cost, cheapest := fun u => (F.L u).slope
    chooseSite := fun u => by
      obtain ⟨i,eq,_⟩ := finite_site_min (fun i => cost i u); exact ⟨i,eq.symm⟩
    leastSite := fun i u => by
      obtain ⟨j,eq,le⟩ := finite_site_min (fun i => cost i u); exact eq.le.trans (le i)
    branch := fun i => (S i).F
    branchBelow := fun i u p => (S i).above u p
    global := global
    globalBelow := fun i p => by
      obtain ⟨j,eq,le⟩ := finite_site_min (fun i => (S i).F p); exact eq.le.trans (le i) }
  obtain ⟨lb,⟨u,i,att⟩⟩ := objective_identity R A C d p hp.le
  obtain ⟨j,hj,_⟩ := finite_site_min (fun i => (S i).F p)
  obtain ⟨v,hv⟩ := (S j).attain p
  have eq : F.F p = D.global p := le_antisymm (((lb v j).trans_eq hv).trans_eq hj.symm)
    (((D.globalBelow i p).trans ((S i).above u p)).trans_eq att.symm)
  have union := D.active_union hp
  have one (i : I) := filled_derivative_interval (S i) (p+1) p ⟨hp,by linarith⟩
    (site_filled R hA (hC i) (d i) (p+1))
  ext s
  constructor
  · rintro ⟨w,aw,sl⟩
    have mem : s ∈ {s | ∃ u, D.intercept u+p*D.cheapest u=D.global p ∧ D.cheapest u=s} :=
      ⟨w,aw.trans eq,sl⟩
    rw [union] at mem
    obtain ⟨k,z,br,act,cost⟩ := mem
    exact ⟨k,br.trans eq.symm,(one k) ▸ (show ∃ v, Active (S k) v p ∧ ((S k).L v).slope=s
      from ⟨z,act,cost⟩)⟩
  · rintro ⟨k,br,mem⟩
    rw [←one k] at mem
    obtain ⟨z,act,sl⟩ := mem
    have m : s ∈ {s | ∃ i u, D.branch i p=D.global p ∧ D.intercept u+p*D.cost i u=D.branch i p ∧
        D.cost i u=s} := ⟨k,z,br.trans eq,act,sl⟩
    rw [←union] at m
    obtain ⟨w,aw,sw⟩ := m
    exact ⟨w,aw.trans eq.symm,sw⟩

end SpectralMenus.PhysicalEndpoint
