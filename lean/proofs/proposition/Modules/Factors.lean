import Target
import Mathlib

namespace Quet

def good (s k : ℕ) : Bool :=
  (List.range (k+1)).all fun r =>
    decide (r = 0 ∨ s < r ∨ ¬ Nat.Coprime r s ∨ Nat.Coprime r k)

lemma good_ok {s k : ℕ} (hk : 1 ≤ k) (h : good s k = true) :
    ∀ r, quetTest s r → Nat.Coprime r k := by
  rintro r ⟨l,u,c⟩
  apply Nat.coprime_of_dvd
  intro p hp a b
  simp only [good,List.all_eq_true,decide_eq_true_eq] at h
  have z := h p
    (List.mem_range.mpr (Nat.lt_succ_of_le (Nat.le_of_dvd hk b)))
  rcases z with e|e|e|e
  · exact hp.ne_zero e
  · exact (not_lt_of_ge (le_trans (Nat.le_of_dvd l a) u)) e
  · exact e (Nat.Coprime.of_dvd_left a c)
  · exact hp.coprime_iff_not_dvd.mp e b

def exclude (xs : List ℕ) (s j r : ℕ) : Bool :=
  decide (j = 0 ∨ j ∈ xs ∨
    (1 ≤ r ∧ r ≤ s ∧ Nat.Coprime r s ∧ ¬Nat.Coprime r j))

def block (xs : List ℕ) (s : ℕ) : ℕ → List ℕ → Bool
  | 0, _ => true
  | _+1, [] => false
  | j+1, r::rs => exclude xs s j r && block xs s j rs

lemma blocked {xs : List ℕ} {s i : ℕ} (l : 1 ≤ i) (u : i ∉ xs)
    (c : ∀ r, quetTest s r → Nat.Coprime r i)
    (k : ℕ) (rs : List ℕ) (h : block xs s k rs = true) : k ≤ i := by
  induction k generalizing rs with
  | zero => omega
  | succ k ih =>
    cases rs with
    | nil => simp [block] at h
    | cons r rs =>
      rw [block,Bool.and_eq_true] at h
      have a := ih rs h.2
      by_contra! e
      have : k = i := by omega
      subst k
      have z := h.1
      simp only [exclude,decide_eq_true_eq] at z
      rcases z with f|f|⟨b,d,g,t⟩
      · omega
      · exact u f
      · exact t (c r ⟨b,d,g⟩)

def valid (xs : List ℕ) (k : ℕ) (rs : List ℕ) :=
  decide (1 ≤ k ∧ k ∉ xs) && good xs.sum k && block xs xs.sum k rs

theorem first {xs : List ℕ} {k : ℕ} {rs : List ℕ} (h : valid xs k rs = true) :
    quetNext xs = k := by
  simp only [valid,Bool.and_eq_true,decide_eq_true_eq] at h
  apply IsLeast.csInf_eq
  refine ⟨⟨h.1.1.1,h.1.1.2,good_ok h.1.1.1 h.1.2⟩,?_⟩
  exact fun _ a => blocked a.1 a.2.1 a.2.2 _ _ h.2

def run : List ℕ → List ℕ → List (List ℕ) → Bool
  | _, [], _ => true
  | _, _::_, [] => false
  | xs, k::ks, rs::tail => valid xs k rs && run (k::xs) ks tail

theorem correct (ks : List ℕ) (n : ℕ) (xs : List ℕ) (proofs : List (List ℕ))
    (e : quetPrefix (n+1) = xs) (h : run xs ks proofs = true) :
    ∀ i k, ks[i]? = some k → quetTerm (n+1+i+1) = k := by
  induction ks generalizing xs n proofs with
  | nil => simp
  | cons a ks ih =>
    cases proofs with
    | nil => simp [run] at h
    | cons rs tail =>
      rw [run,Bool.and_eq_true] at h
      have step : quetPrefix (n+2) = a::xs := by
        rw [quetPrefix]
        simp only [e,first h.1]
      rintro (_|i) k hk
      · simp only [List.getElem?_cons_zero,Option.some.injEq] at hk
        subst k
        change (quetPrefix (n+2)).headD 0 = a
        rw [step]
        rfl
      · rw [show n+1+(i+1)+1 = (n+1)+1+i+1 by omega]
        exact ih (n+1) (a::xs) tail step h.2 i k hk
end Quet
