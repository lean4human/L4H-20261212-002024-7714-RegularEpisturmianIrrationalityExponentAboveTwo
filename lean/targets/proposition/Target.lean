import Mathlib

private theorem peltomakiPalindromeExtensionExists {b : Nat} (w : List (Fin b)) :
    ∃ n : Nat, ∃ p : List (Fin b), w <+: p ∧ List.Palindrome p ∧ p.length = n := by
  exact ⟨_, w ++ w.reverse, List.prefix_append _ _, List.Palindrome.append_reverse w, rfl⟩

/-- The shortest palindrome having the given word as a prefix. -/
noncomputable def peltomakiPalClosure {b : Nat} (w : List (Fin b)) : List (Fin b) := by
  classical
  exact Classical.choose (Nat.find_spec (peltomakiPalindromeExtensionExists w))

private theorem peltomakiPalClosurePrefix {b : Nat} (w : List (Fin b)) :
    w <+: peltomakiPalClosure w := by
  classical
  exact (Classical.choose_spec (Nat.find_spec (peltomakiPalindromeExtensionExists w))).1

/-- The central words obtained by successive right palindromic closures. -/
noncomputable def peltomakiCentral {b : Nat} (delta : Nat → Fin b) : Nat → List (Fin b)
  | 0 => []
  | k + 1 => peltomakiPalClosure (peltomakiCentral delta k ++ [delta k])

private theorem peltomakiCentralLength {b : Nat} (delta : Nat → Fin b) (k : Nat) :
    k ≤ (peltomakiCentral delta k).length := by
  induction k with
  | zero => simp [peltomakiCentral]
  | succ k ih =>
      have hlen := (peltomakiPalClosurePrefix (peltomakiCentral delta k ++ [delta k])).length_le
      simp only [List.length_append, List.length_singleton] at hlen
      change k + 1 ≤ (peltomakiPalClosure (peltomakiCentral delta k ++ [delta k])).length
      omega

/-- The limit of the central words, using zero-based digit indices. -/
noncomputable def peltomakiStandardWord {b : Nat} (delta : Nat → Fin b) (n : Nat) : Fin b :=
  (peltomakiCentral delta (n + 1)).get
    ⟨n, by
      have h := peltomakiCentralLength delta (n + 1)
      omega⟩

/-- The language of finite contiguous factors of an infinite word. -/
def peltomakiLanguage {b : Nat} (t : Nat → Fin b) : Set (List (Fin b)) :=
  {w | ∃ i, ∀ j : Fin w.length, w.get j = t (i + j.val)}

/-- The starting position of a run is the sum of the preceding run lengths. -/
def peltomakiRunStart (runLength : Nat → Nat) : Nat → Nat
  | 0 => 0
  | k + 1 => peltomakiRunStart runLength k + runLength k

/-- The successive maximal runs of equal digits follow a cycle of distinct digits. -/
def peltomakiRegularDirective {b : Nat} (delta : Nat → Fin b) : Prop :=
  ∃ (d : Nat) (hd : 2 ≤ d) (cycle : Fin d → Fin b) (runLength : Nat → Nat),
    Function.Injective cycle ∧
    (∀ k, 0 < runLength k) ∧
    ∀ k j : Nat, j < runLength k →
      delta (peltomakiRunStart runLength k + j) = cycle ⟨k % d, Nat.mod_lt k (by omega)⟩

/-- The real number with digits t in base b after the radix point. -/
noncomputable def peltomakiBaseValue {b : Nat} (t : Nat → Fin b) : ℝ :=
  tsum (fun n : Nat => ((t n).val : ℝ) / (b : ℝ) ^ (n + 1))

/-- An exponent above two admits reduced rational approximants of unbounded denominator. -/
def peltomakiIrrationalityAboveTwo (x : ℝ) : Prop :=
  ∃ ρ : ℝ, 2 < ρ ∧
    ∀ Q : Nat, ∃ (p : Int) (q : Nat),
      Q ≤ q ∧ 0 < q ∧ Nat.Coprime p.natAbs q ∧
      |x - (p : ℝ) / (q : ℝ)| < 1 / (q : ℝ) ^ ρ

/-- The affirmative proposition of the first question in Question Eight dot Seven. -/
def wishpool_target_prop : Prop :=
  ∀ (b : Nat) (t : Nat → Fin b), 2 ≤ b →
    (∃ delta : Nat → Fin b,
      peltomakiRegularDirective delta ∧
      peltomakiLanguage t = peltomakiLanguage (peltomakiStandardWord delta)) →
    peltomakiIrrationalityAboveTwo (peltomakiBaseValue t)
