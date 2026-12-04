import BandFactor
import PackedProducts

namespace SpectralMenus.BandWords
open DigitRows ExactFrame PackedBand PackedTrace BandFactor

def window (offset width : Nat) (f : Nat → Int) (j : Nat) : Int :=
  if offset≤j ∧ j<offset+width then f (j-offset) else 0

theorem pack_congr (B : Int) (n : Nat) (a b : Nat → Int) (eq : ∀ j<n, a j=b j) :
    pack B n a=pack B n b := by
  induction n generalizing a b with
  | zero => rfl
  | succ n ih =>
    rw [pack,pack,eq 0 (by omega),ih _ _ (fun j hj => eq (j+1) (by omega))]

theorem pad_tail (B : Int) (m n : Nat) (f : Nat → Int) (h : n≤m) :
    pack B m (window 0 n f)=pack B n f := by
  induction n generalizing m f with
  | zero =>
    have e : window 0 0 f=(fun _ => 0) := by funext j; simp [window]
    rw [e,pack_zeros]; rfl
  | succ n ih =>
    obtain ⟨m,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (show m≠0 by omega)
    rw [pack,pack]
    have eq : (fun j => window 0 (n+1) f (j+1))=window 0 n (fun j => f (j+1)) := by
      funext j; simp [window]
    rw [eq,ih _ _ (by omega)]
    simp [window]

theorem pack_window (B : Int) (m s n : Nat) (f : Nat → Int) (h : s+n≤m) :
    pack B m (window s n f)=B^s*pack B n f := by
  induction s generalizing m with
  | zero => simpa using pad_tail B m n f (by omega)
  | succ s ih =>
    obtain ⟨m,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (show m≠0 by omega)
    rw [pack]
    have eq : (fun j => window (s+1) n f (j+1))=window s n f := by
      funext j
      simp only [window,Nat.succ_le_succ_iff,Nat.succ_sub_succ_eq_sub]
      have cmp : j+1<s+1+n ↔ j<s+n := by omega
      simp only [cmp]
    rw [eq,ih _ (by omega),pow_succ]
    simp [window]; ring

def column (b : Entries) (n k gap : Nat) : Int :=
  if k+gap<n then b (k+gap) gap else 0

def right (n w start : Nat) (b : Entries) (k : Nat) :=
  window k (w+1) (column b n (start+k))

def left (w i : Nat) (b : Entries) (d : Nat → Int) (_ k : Nat) :=
  leg b w i (i-w+k)*d (i-w+k)

theorem right_eq {n w s k j : Nat} (b : Entries) (hj : s+j<n) :
    right n w s b k j=leg b w (s+j) (s+k) := by
  by_cases range : k≤j ∧ j<k+(w+1)
  · have yes : s+k≤s+j ∧ s+j-(s+k)≤w := by omega
    have add : s+k+(j-k)=s+j := by omega
    rw [show leg b w (s+j) (s+k)=b (s+j) (s+j-(s+k)) from if_pos yes]
    simp [right,window,range,column,add,hj,Nat.add_sub_add_left]
  · have no : ¬(s+k≤s+j ∧ s+j-(s+k)≤w) := by omega
    rw [show leg b w (s+j) (s+k)=0 from if_neg no]
    simp [right,window,range]

theorem gram_local {n w i j : Nat} (b : Entries) (d : Nat → Int) (hi : i<n) (hj : i-w+j<n) :
    signedGram n w b d i (i-w+j)=
    product (i-(i-w)+1) (left w i b d) (right n w (i-w) b) 0 j := by
  let f := fun k => leg b w i k*d k*leg b w (i-w+j) k
  have outside (k : Nat) (hk : k∈Finset.range n) (no : k∉Finset.Ico (i-w) (i+1)) : f k=0 := by
    have h : ¬(k ≤ i ∧ i-k≤w) := by simp only [Finset.mem_Ico,not_and] at no; omega
    dsimp only [f]; rw [show leg b w i k=0 from if_neg h]; simp
  have sub : Finset.Ico (i-w) (i+1) ⊆ Finset.range n := by
    intro k hk; exact Finset.mem_range.mpr (by have := (Finset.mem_Ico.mp hk).2; omega)
  rw [gram_sum]
  change (∑ k : Fin n, f k.val)=_
  rw [Fin.sum_univ_eq_sum_range]
  change (∑ k ∈ Finset.range n, f k)=_
  rw [←Finset.sum_subset sub outside,Finset.sum_Ico_eq_sum_range,product,isum_range]
  have len : i+1-(i-w)=i-(i-w)+1 := by omega
  rw [len]
  exact Finset.sum_congr rfl (fun k _ => by rw [right_eq b hj]; rfl)

def output (n w : Nat) (g : Entries) (i j : Nat) :=
  if i-w+j<n then coeff g w i (i-w+j) else 0

def rowWord (B : Int) (w i : Nat) (b : Entries) (d words : Nat → Int) :=
  isum (i-(i-w)+1) (fun k => left w i b d 0 k*(B^k*words (i-w+k)))

set_option maxHeartbeats 1500000 in
theorem checked_gram {n w : Nat} (b g : Entries) (d words : Nat → Int) (B A G : Int)
    (pos : 0<B) (ha : 0≤A) (hg : 0≤G) (size : ((w: Int)+1)*A*A+G<B)
    (bl : ∀ i<n, ∀ j≤w, |b i j|≤A) (gl : ∀ i<n, ∀ j≤w, |g i j|≤G)
    (dl : ∀ i<n, |d i|≤1)
    (cols : ∀ k<n, pack B (w+1) (column b n k)=words k)
    (rows : ∀ i<n, rowWord B w i b d words=pack B (2*w+1) (output n w g i)) :
    ∀ i<n, ∀ j<n, signedGram n w b d i j=coeff g w i j := by
  intro i hi j hj
  by_cases far : w<max i j-min i j
  · rw [gram_far b d far]; simp [coeff,not_le.mpr far]
  let s := i-w
  let k := i-s+1
  let m := 2*w+1
  let a := left w i b d
  let c := right n w s b
  have sk (l : Nat) (hl : l<k) : s+l ≤ i := by dsimp [k,s] at hl ⊢; omega
  have hlen : k≤w+1 := by dsimp [k,s]; omega
  have al (l : Nat) (hl : l<k) : |a 0 l|≤A := by
    have sin := sk l hl
    have gap : i-(s+l)≤w := by dsimp [s]; omega
    change |leg b w i (s+l)*d (s+l)|≤A
    rw [show leg b w i (s+l)=b i (i-(s+l)) from if_pos ⟨sin,gap⟩,abs_mul]
    simpa using mul_le_mul (bl i hi _ gap) (dl _ (sin.trans_lt hi)) (abs_nonneg _) ha
  have cl (l v : Nat) : |c l v|≤A := by
    change |window l (w+1) (column b n (s+l)) v|≤A
    unfold window column
    split_ifs with range inside
    · exact bl _ inside _ (by omega)
    all_goals simpa using ha
  have ol (v : Nat) : |output n w g i v|≤G := by
    by_cases inside : i-w+v<n
    · rw [output,if_pos inside]
      by_cases gap : max i (i-w+v)-min i (i-w+v)≤w
      · simpa only [coeff,if_pos gap] using gl _ (max_lt hi inside) _ gap
      · simpa only [coeff,if_neg gap,abs_zero] using hg
    · simpa only [output,if_neg inside,abs_zero] using hg
  have cw (l : Nat) (hl : l<k) : pack B m (c l)=B^l*words (s+l) := by
    rw [show c l=window l (w+1) (column b n (s+l)) from rfl,pack_window,cols _ ((sk l hl).trans_lt hi)]
    dsimp [m]; omega
  have eq : pack B m (product k a c 0)=pack B m (output n w g i) := by
    rw [packed_product,←rows i hi,rowWord,isum_fin,isum_fin]
    exact Finset.sum_congr rfl (fun l _ => by rw [cw l l.isLt])
  have fits (v : Nat) : |product k a c 0 v-output n w g i v|<B := by
    have z : (k:Int)≤(w:Int)+1 := by exact_mod_cast hlen
    have bound := product_bound k 0 v al (fun l _ => cl l v)
    exact ((abs_sub ..).trans (add_le_add bound (ol v))).trans_lt
      ((add_le_add_right (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right z ha) ha) _).trans_lt size)
  let v := j-s
  have sv : s+v=j := by dsimp [v,s]; omega
  have vm : v<m := by dsimp [v,m,s]; omega
  have decoded := pack_zero pos m (fun l => product k a c 0 l-output n w g i l)
    (fun l _ => fits l) (by rw [pack_sub,eq,sub_self]) v vm
  have idx : i-w+v=j := sv
  have localGram := gram_local (w:=w) (j:=v) b d hi (idx ▸ hj)
  rw [idx] at localGram
  rw [localGram,sub_eq_zero.mp decoded]
  simp [output,idx,hj]

def storedRow (n w : Nat) (h g : Entries) (t : Int) (i : Nat) :=
  bandSum n w i fun j => |coeff h w i j-(if i=j then t else 0)-coeff g w i j|

theorem error_of_gram {n w : Nat} (h b g : Entries) (d : Nat → Int) (t : Int)
    (gram : ∀ i<n, ∀ j<n, signedGram n w b d i j=coeff g w i j) {i : Nat} (hi : i<n) :
    rowError n w h b d t i=storedRow n w h g t i := by
  rw [error_sum,storedRow,band_sum_eq]
  · exact Finset.sum_congr rfl (fun j _ => by simp only [error,gram i hi j.val j.isLt])
  · intro j _ far
    have neq : i≠j := by omega
    simp [coeff,not_le.mpr far,neq]

theorem digit_bound (rows : Nat → Nat) {bits radius : Nat}
    (size : 2^bits=2*radius) (i j : Nat) :
    |PackedProducts.unpack rows bits (radius:Int) i j|≤(radius:Int) := by
  let v := ((rows i) >>> (bits*j)) % (2^bits)
  have lt : v<2*radius := (Nat.mod_lt _ (show 0<2^bits by positivity)).trans_eq size
  have lt' : (v:Int)<2*(radius:Int) := by exact_mod_cast lt
  have nn : 0≤(v:Int) := by exact_mod_cast (Nat.zero_le v)
  change |(v:Int)-(radius:Int)|≤(radius:Int)
  apply abs_le.mpr
  constructor <;> omega

end SpectralMenus.BandWords
