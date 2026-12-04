import ArchiveFamily
import RayTrace
import IntegerDual

namespace SpectralMenus.SingleSiteRay
open ArchiveModel PackedTrace PackedBand

noncomputable def data (n w : Nat) (a c : Entries) (b : Int) (d : ℝ) : Data n Unit :=
  ⟨matrix n w a b,fun _ => matrix n w c b,fun _ => d⟩

theorem single_branch {n r : Nat} (M : Data n Unit) (P : Preset n r) :
    effective M P=branch M () P := by
  obtain ⟨s,eq,_⟩ := choose_site M P
  exact eq

theorem ray {n w : Nat} (a c : Entries) (b : Int) (d : ℝ) (u : Columns)
    {g ta tc : Int} (hg : 0<g) (gram_ok : gram n u 0 0=g)
    (fa : center n w 1 a u=ta) (fc : center n w 1 c u=tc) :
    ∃ P : Preset n 1, P.val*basis n 1 u 1=basis n 1 u 1 ∧
      effective (data n w a c b d) P=⟨-((ta:ℝ)/(g*b)),(tc:ℝ)/(g*b)+d⟩ := by
  obtain ⟨P,fix,values⟩ := RayTrace.actual_ray u hg gram_ok
  obtain aeq := values w a b
  obtain ceq := values w c b
  rw [fa] at aeq
  rw [fc] at ceq
  exact ⟨P,fix,by rw [single_branch]; simp only [branch,data,aeq,ceq]⟩

theorem floor_at {n w : Nat} (a c : Entries) (b am cm z s t eta : Int) (d : ℝ)
    (factor : Columns) (hb : 0<b) (hm : 0<am) (hs : 0<s) (scale : z*(b*am)=s^2)
    (rows : ∀ i<n, IntegerDual.rowError n w 0 n (IntegerDual.priced a c am cm z)
      (fun _ _ => 0) factor t i≤eta) (P : Preset n 1) :
    ((t:ℝ)-eta)/(s:ℝ)^2+((cm:ℝ)/am)*d≤(effective (data n w a c b d) P).eval ((cm:ℝ)/am) := by
  have lower := IntegerDual.lower _ _ _ hs rows P
  have E : IntegerDual.energy n 0 (fun _ _ => 0)=0 := by simp [IntegerDual.energy,IntegerDual.dot,isum_fin]
  rw [E] at lower
  rw [single_branch,eval_branch]
  change _≤(Pencils.pencil (matrix n w a b) (matrix n w c b) _*P.val).trace+_
  rw [IntegerDual.pencil_eq n w a c b am cm z s hb hm hs scale]
  exact add_le_add_right (by simpa only [Nat.cast_one,one_mul,Int.cast_zero,sub_zero] using lower) _

end SpectralMenus.SingleSiteRay
