import RoundAgreement

namespace SpectralMenus.FastRound
open Binary64 RoundedOps SoftwareRound

/-- Express the exact magnitude in units of the candidate binade and round
the significand to the nearest even integer. Subnormals use unit spacing. -/
def propose (q : Ratio) : Nat :=
  let num := q.num.natAbs
  let den := q.den.toNat
  let shift := min 2046 ((num/den).log2-52)
  let step := den * 2^shift
  let mantissa := num/step
  let twice := 2*(num%step)
  let carry : Nat := if step<twice ∨ (step=twice ∧ mantissa%2=1) then 1 else 0
  let mag : Int := (shift*fracBase+mantissa+carry:Nat)
  word (if q.num<0 then -mag else mag)

/-- Check the two exact midpoints before taking the direct result. The
reference search covers every rejected proposal, including boundary cases. -/
def round (q : Ratio) : Option Nat :=
  let w := propose q
  if accepts q w && (word (index w) == w) then some w else SoftwareRound.round q

private theorem canonical {q : Ratio} {v : Nat} (ret : SoftwareRound.round q=some v) :
    word (index v)=v := by
  unfold SoftwareRound.round at ret
  split at ret
  · rename_i good
    obtain ⟨⟨_,l⟩,u⟩ := show (0<q.den ∧ past q first=true) ∧ past q last=false by
      simpa only [SoftwareRound.interior,Bool.and_eq_true,decide_eq_true_eq,Bool.not_eq_true'] using good
    obtain ⟨lo,hi,_,_⟩ := boundary_spec (past q) 64 first last (by decide) (by decide) l u
    have within : |boundary (past q) 64 first last|≤(maxMag:Int) := by
      rw [abs_le]
      dsimp only [first,last] at lo hi ⊢
      omega
    cases ret
    rw [(encode within).2]
  · contradiction

/-- Word-for-word agreement, including the canonical zero and all failures. -/
theorem eq_search (q : Ratio) : round q=SoftwareRound.round q := by
  dsimp only [round]
  split
  · rename_i good
    obtain ⟨ok,canon⟩ := Bool.and_eq_true_iff.mp good
    obtain ⟨v,ret,same,_⟩ := RoundAgreement.agreement ok
    rw [ret]
    exact congrArg some ((beq_iff_eq.mp canon).symm.trans ((congrArg word same).symm.trans (canonical ret)))
  · rfl

end SpectralMenus.FastRound
