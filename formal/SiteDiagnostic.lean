import SpanIdentity
import MultiCertificate

open Matrix
namespace SpectralMenus.SiteDiagnostic
open ArchiveModel Pencils

/-- Enclose the lowest-r eigenvalue sum plus its overhead from a universal
projector lower bound and one feasible frame. The minimum allows repeated eigenvalues. -/
theorem eigen_sum {n r : Nat} {S : Type} [Fintype S] [Nonempty S]
    (M : Data n S) (s : S) (p lo hi : ℝ) (hr : r≤n)
    (hh : (pencil M.task (M.cost s) p).IsHermitian)
    (lower : ∀ P : Preset n r, lo≤(branch M s P).eval p)
    (U : Preset n r) (upper : (branch M s U).eval p≤hi) :
    ∃ J : Finset (Fin n), J.card=r ∧
      (∀ T : Finset (Fin n), T.card=r → ∑ i∈J,hh.eigenvalues i≤∑ i∈T,hh.eigenvalues i) ∧
      lo≤(∑ i∈J,hh.eigenvalues i)+p*M.overhead s ∧
      (∑ i∈J,hh.eigenvalues i)+p*M.overhead s≤hi := by
  obtain ⟨J,card,least,allP,V,attain⟩ := eigenvalue_minimum hh r (by simpa using hr)
  have lb := lower V
  rw [eval_branch,attain] at lb
  rw [eval_branch] at upper
  exact ⟨J,card,least,lb,(add_le_add_right (allP U) _).trans upper⟩

theorem frame_objective {n r : Nat} {S : Type} [Fintype S] [Nonempty S]
    (M : Data n S) (s : S) (p lo hi : ℝ) (P : Preset n r) (U : Matrix (Fin n) (Fin r) ℝ)
    (fixed : P.val*U=U) (box : lo≤(branch M s P).eval p ∧ (branch M s P).eval p≤hi)
    (Q : Matrix (Fin n) (Fin r) ℝ) (orth : Qᵀ*Q=1)
    (in_span : ∃ T : Matrix (Fin r) (Fin r) ℝ, Q=U*T) :
    let x := ((pencil M.task (M.cost s) p)*(Q*Qᵀ)).trace+p*M.overhead s
    lo≤x ∧ x≤hi := by
  obtain ⟨T,h⟩ := in_span
  have fix : P.val*Q=Q := by rw [h,←Matrix.mul_assoc,fixed]
  have same := SpanIdentity.from_fixed_frame P.property.1 P.property.2 Q orth fix
  rw [eval_branch,same] at box
  exact box

end SpectralMenus.SiteDiagnostic
