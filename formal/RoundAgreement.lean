import SoftwareRound

namespace SpectralMenus.RoundAgreement
open Binary64 RoundedOps SoftwareRound

theorem ticks_strict : StrictMono signedTicks := by
  intro i j h
  have t := strictMono_int_of_lt_succ ordered_succ h
  rw [ordered_ticks,ordered_ticks,div_lt_div_iff_of_pos_right (by norm_num [scale])] at t
  exact_mod_cast t

theorem midpoint_strict {q : Ratio} (d : 0<q.den) : StrictMono (fun i => upperMid i q.den) := by
  intro i j h
  exact mul_lt_mul_of_pos_right (add_lt_add (ticks_strict h) (ticks_strict (add_lt_add_right h 1))) d

theorem past_before {q : Ratio} (d : 0<q.den) {i j : Int} (lt : i<j) (b : past q j=true) :
    past q i=true := by
  simp only [past,decide_eq_true_eq] at b ⊢
  have lt' := midpoint_strict d lt
  exact Or.inl (lt_of_lt_of_le lt' (b.elim le_of_lt (fun h => h.1.le)))

theorem edges {q : Ratio} {w : Nat} (h : accepts q w=true) :
    0<q.den ∧ |index w|<(maxMag:Int) ∧ past q (index w-1)=true ∧ past q (index w)=false := by
  simp only [accepts,Bool.and_eq_true,decide_eq_true_eq] at h
  obtain ⟨_,d,inter,l,r,tie⟩ := h
  have same : upperMid (index w-1) q.den=lowerMid (index w) q.den := by simp [upperMid,lowerMid,add_comm]
  refine ⟨d,inter,?_,?_⟩
  · simp only [past,same,decide_eq_true_eq]
    rcases lt_or_eq_of_le l with lt|eq
    · exact Or.inl lt
    · exact Or.inr ⟨eq,by have := tie (Or.inl eq); omega⟩
  · simp only [past,decide_eq_false_iff_not]
    rintro (lt|⟨eq,odd⟩)
    · exact (not_lt_of_ge r) lt
    · exact odd (tie (Or.inr eq.symm))

theorem accepted_unique {q : Ratio} {a b : Nat} (ha : accepts q a=true) (hb : accepts q b=true) :
    index a=index b := by
  obtain ⟨d,_,al,ah⟩ := edges ha
  obtain ⟨_,_,bl,bh⟩ := edges hb
  have ordered_indices (i j : Int) (h : past q i=false) (l : past q (j-1)=true) : j≤ i := by
    by_contra! lt
    have le : i≤j-1 := by omega
    rcases lt_or_eq_of_le le with u|u
    · rw [past_before d u l] at h; contradiction
    · rw [u,l] at h; contradiction
  exact le_antisymm (ordered_indices _ _ bh al) (ordered_indices _ _ ah bl)

/-- An accepted result from the host is reproduced in value by the executable
rounder. The two signs of an exact zero have the same value. -/
theorem agreement {q : Ratio} {host : Nat} (h : accepts q host=true) :
    ∃ software, SoftwareRound.round q=some software ∧ index software=index host ∧ value software=value host := by
  obtain ⟨d,inside,lo,hi⟩ := edges h
  obtain ⟨low,high⟩ := abs_lt.mp inside
  have l : first≤ index host-1 := by unfold first; omega
  have r : index host≤last := by unfold last; omega
  have firstPast : past q first=true := (lt_or_eq_of_le l).elim (fun lt => past_before d lt lo) (fun eq => eq ▸ lo)
  have lastBefore : past q last=false := by
    rcases lt_or_eq_of_le r with lt|eq
    · cases b : past q last with
      | false => rfl
      | true => rw [past_before d lt b] at hi; contradiction
    · exact eq ▸ hi
  have inside' : SoftwareRound.interior q=true := by
    simp only [SoftwareRound.interior,decide_eq_true d,firstPast,lastBefore,Bool.not_false,Bool.and_self]
  obtain ⟨w,ret,hw⟩ := rounded inside'
  have idx := accepted_unique hw h
  exact ⟨w,ret,idx,by rw [←index_value,idx,index_value]⟩

end SpectralMenus.RoundAgreement
