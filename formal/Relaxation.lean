import Exactness

namespace SpectralMenus
open Set

/-- For a nondegenerate segment, an optimal relaxed line mixes two actual
presets active at one interior contact. Its endpoints have equal regret,
and every relaxed line has at least that maximum endpoint regret. -/
theorem optimal_mix {P : Type*} [TopologicalSpace P] [CompactSpace P]
    (A : Family P) {a b : ℝ} (ab : a<b) :
    ∃ p ∈ Ioo a b, ∃ u v w, UnitPrice w ∧ Active A u p ∧ Active A v p ∧
    let g := mix (A.L u) (A.L v) w
    let d := A.F p-A.F a-(p-a)*((A.F b-A.F a)/(b-a))
    g.eval a-A.F a=d ∧ g.eval b-A.F b=d ∧
      (∀ x ∈ Icc a b, A.F x-A.F a-(x-a)*((A.F b-A.F a)/(b-a)) ≤ d) ∧
      ∀ h, Relaxed A.L h → d ≤ max (h.eval a-A.F a) (h.eval b-A.F b) := by
  let s := (A.F b-A.F a)/(b-a)
  have ch : A.F b-A.F a=(b-a)*s := by
    dsimp [s]; rw [mul_comm,div_mul_cancel₀ _ (sub_pos.mpr ab).ne']
  obtain ⟨p,hp,peak⟩ := contact A ab s ch
  obtain ⟨⟨u,lo,au⟩,⟨v,hi,av⟩⟩ := bracket A hp.1 hp.2 peak
  have weight : ∃ w : ℝ, UnitPrice w ∧ (1-w)*(A.L u).slope+w*(A.L v).slope=s := by
    rcases lt_or_eq_of_le (lo.trans hi) with lt|eq
    · let w := (s-(A.L u).slope)/((A.L v).slope-(A.L u).slope)
      have den := sub_pos.mpr lt
      have wm := div_mul_cancel₀ (s-(A.L u).slope) den.ne'
      change w*((A.L v).slope-(A.L u).slope)=_ at wm
      exact ⟨w,⟨div_nonneg (sub_nonneg.mpr lo) den.le,
        (div_le_one den).mpr (by linarith)⟩,by linarith only [wm]⟩
    · exact ⟨0,⟨le_rfl,by norm_num⟩,by simp; linarith⟩
  obtain ⟨w,hw,sw⟩ := weight
  let g := mix (A.L u) (A.L v) w
  have gp : g.eval p=A.F p := by
    change (mix _ _ _).eval p=_
    rw [mix_eval,au,av]; ring
  have gs : g.slope=s := sw
  have value (x : ℝ) : g.eval x=A.F p+(x-p)*s := by
    unfold Line.eval at gp ⊢; rw [gs] at gp ⊢; linarith
  refine ⟨p,hp,u,v,w,hw,au,av,?_,?_,?_,?_⟩
  · change g.eval a-A.F a=A.F p-A.F a-(p-a)*s
    rw [value]; ring
  · change g.eval b-A.F b=A.F p-A.F a-(p-a)*s
    rw [value]; linarith only [ch]
  · intro x hx; change A.F x-A.F a-(x-a)*s ≤ A.F p-A.F a-(p-a)*s
    linarith only [peak x hx]
  · intro h hh
    let e := max (h.eval a-A.F a) (h.eval b-A.F b)
    have ha : h.eval a-A.F a ≤ e := le_max_left _ _
    have hb : h.eval b-A.F b ≤ e := le_max_right _ _
    let c : Line := ⟨A.F a-a*s+e,s⟩
    have ca : h.eval a ≤ c.eval a+0 := by change h.eval a ≤ A.F a-a*s+e+a*s+0; linarith
    have cb : h.eval b ≤ c.eval b+0 := by change h.eval b ≤ A.F a-a*s+e+b*s+0; linarith
    have cp := affine_between h c hp.1.le hp.2.le ca cb
    change h.eval p ≤ A.F a-a*s+e+p*s+0 at cp
    change A.F p-A.F a-(p-a)*s ≤ e
    linarith only [cp,relaxed_above A hh p]

end SpectralMenus
