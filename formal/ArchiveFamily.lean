import ArchiveModel

namespace SpectralMenus.ArchiveModel
open Set

noncomputable def family {n r : Nat} {S : Type} [Fintype S] [Nonempty S]
    [Nonempty (Preset n r)] (M : Data n S) : Family (Preset n r) := by
  letI : TopologicalSpace S := ⊥
  letI : DiscreteTopology S := ⟨rfl⟩
  let rate (P : Preset n r) (s : S) := (M.cost s*P.val).trace+M.overhead s
  have hr : Continuous (Function.uncurry rate) :=
    (((continuous_of_discreteTopology (f:=M.cost)).comp continuous_snd).matrix_mul
    (continuous_subtype_val.comp continuous_fst)).matrix_trace.add
    ((continuous_of_discreteTopology (f:=M.overhead)).comp continuous_snd)
  exact SpectralFamily.envelope (fun P => (effective M P).intercept)
    (fun P => (effective M P).slope)
    (continuous_const.matrix_mul continuous_subtype_val).matrix_trace.neg
    (isCompact_univ.continuous_sInf hr)

theorem family_line {n r : Nat} {S : Type} [Fintype S] [Nonempty S]
    [Nonempty (Preset n r)] (M : Data n S) (P : Preset n r) :
    ((family M).L P) = effective M P := rfl

end SpectralMenus.ArchiveModel
