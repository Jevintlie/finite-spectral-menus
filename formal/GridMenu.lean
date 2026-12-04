import GridMenuLogic
import GridBounds

namespace SpectralMenus.GridMenu
open GridMenuLogic

theorem raw : Raw where
  hZero0Lo := GridBounds.boundZero0Lo
  hZero0Hi := GridBounds.boundZero0Hi
  hEnd0Lo := GridBounds.boundEnd0Lo
  hEnd1Lo := GridBounds.boundEnd1Lo
  hW1Hi := GridBounds.boundW1Hi
  hV0Hi := GridBounds.boundV0Hi
  hD000Lo := GridBounds.boundD000Lo
  hD011Lo := GridBounds.boundD011Lo
  hD100Lo := GridBounds.boundD100Lo
  hD111Lo := GridBounds.boundD111Lo

theorem minimax : lower < Greedy.optimum model 2 2 ∧ Greedy.optimum model 2 2 ≤ upper :=
  GridMenuLogic.minimax raw

theorem banded_minimax : lower < Greedy.optimum model 2 2 ∧ Greedy.optimum model 2 2 ≤ bandUpper :=
  ⟨minimax.1,minimax.2.trans (by norm_num [upper,bandUpper])⟩

theorem every_menu_lower (Q : Fin 2 → Preset) :
    ∃ x ∈ Set.Icc (0:ℝ) 2, ∀ i, ¬ Covers L (Q i) x lower := GridMenuLogic.every_menu_lower raw Q

theorem saved_menu_upper : ∃ P Q : Preset,
    P.val*PackedTrace.basis 128 2 GridBases.u0 GridBases.u0Scale=PackedTrace.basis 128 2 GridBases.u0 GridBases.u0Scale ∧
    Q.val*PackedTrace.basis 128 2 GridBases.u1 GridBases.u1Scale=PackedTrace.basis 128 2 GridBases.u1 GridBases.u1Scale ∧
    ∀ x : ℝ, 0≤x → x≤2 → Covers L P x upper ∨ Covers L Q x upper := GridMenuLogic.saved_menu_upper raw

end SpectralMenus.GridMenu
