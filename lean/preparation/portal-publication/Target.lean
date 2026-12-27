import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Order.Lattice.Nat

def quetTest (s r : ℕ) : Prop :=
  1 ≤ r ∧ r ≤ s ∧ Nat.Coprime r s

noncomputable def quetNext (xs : List ℕ) : ℕ :=
  let s := xs.sum
  sInf {k : ℕ | 1 ≤ k ∧ k ∉ xs ∧ ∀ r : ℕ, quetTest s r → Nat.Coprime r k}

noncomputable def quetPrefix : ℕ → List ℕ
  | 0 => []
  | 1 => [1]
  | n + 2 =>
    let xs := quetPrefix (n + 1)
    quetNext xs :: xs

noncomputable def quetTerm (n : ℕ) : ℕ :=
  (quetPrefix n).headD 0

def quetData : List ℕ :=
  [1,2,3,4,5,9,6,8,16,12,11,7,14,28,18,24,21,27,32,31,81,10,20,13,169,22,33,19,17,39,26,49,37,44,36,48,54,64,25,35,40,29,41,15,45,30,50,80,58,52,60,72,47,1369,42,56,98,59,57,38,76,62,116,128,75,87,23,115,46,91]

def wishpool_target_prop : Prop :=
  quetData.length = 70 ∧
    ∀ i k : ℕ, quetData[i]? = some k → quetTerm (i + 1) = k
