import MinimaxCertificate
import PathMenu

namespace SpectralMenus.PathValue
open PathModel PathMenu SpectralFamily

noncomputable def model : Family Preset := by
  letI : Nonempty Preset := ⟨Classical.choose saved_menu_upper⟩
  have intercept : Continuous (fun u => (effective u).intercept) :=
    (continuous_const.matrix_mul continuous_subtype_val).matrix_trace.neg
  have slope (s : Bool) : Continuous (fun u => (branch s u).slope) :=
    (continuous_const.matrix_mul continuous_subtype_val).matrix_trace.add continuous_const
  exact envelope (fun u => (effective u).intercept) (fun u => (effective u).slope)
    intercept ((slope false).min (slope true))

theorem minimax : lower < Greedy.optimum model 2 2 ∧ Greedy.optimum model 2 2 ≤ upper := by
  apply MinimaxCertificate.optimum_bounds model (by norm_num) (by norm_num [lower])
    (by norm_num [upper]) (by decide)
  · intro Q
    obtain ⟨x,l,h,fail⟩ := every_menu_lower Q
    exact ⟨x,⟨l,h⟩,fail⟩
  · obtain ⟨P,Q,_,_,cover⟩ := saved_menu_upper
    refine ⟨![P,Q],?_⟩
    intro x hx
    rcases cover x hx.1 hx.2 with left|right
    · exact ⟨0,left⟩
    · exact ⟨1,right⟩

end SpectralMenus.PathValue
