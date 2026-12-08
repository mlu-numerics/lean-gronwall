import Mathlib

/-!
# Level 8 – Inhomogener Fall (Vorlage für die Autoformalisierungs-Demo)

**Satz.** Seien `b, c ≥ 0` und `u_{n+1} ≤ (1 + c) uₙ + b` für alle `n`. Dann gilt
`uₙ ≤ (1 + c)ⁿ (u₀ + n b)`.

Das ist genau die Situation beim expliziten Euler-Verfahren:
`eₙ` = globaler Fehler, `c = h L` (Lipschitz-Konstante), `b` = lokaler Fehler.

Im Vortrag: Aussage gemeinsam formulieren, Beweis mit `sorry` stehen lassen und
von einer KI ergänzen lassen. Die Lösung hier dient als Referenz.

Der entscheidende neue Schritt ist `b ≤ (1 + c)^(n+1) * b`, also `1 ≤ (1 + c)^(n+1)`:
**Neue Lemmata** `one_le_pow₀ : 1 ≤ a → 1 ≤ a ^ n` und
`le_mul_of_one_le_left : 0 ≤ b → 1 ≤ a → b ≤ a * b`.
-/

namespace Level8

theorem gronwall_inhomogen (u : ℕ → ℝ) (b c : ℝ) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (h : ∀ n, u (n+1) ≤ (1 + c) * u n + b) (n : ℕ) :
    u n ≤ (1 + c) ^ n * (u 0 + n * b) := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hpow : 1 ≤ (1 + c) ^ (n + 1) := one_le_pow₀ (by linarith)
    calc u (n+1) ≤ (1 + c) * u n + b := h n
      _ ≤ (1 + c) * ((1 + c) ^ n * (u 0 + n * b)) + b := by
          have := mul_le_mul_of_nonneg_left ih (show (0 : ℝ) ≤ 1 + c by linarith)
          linarith
      _ = (1 + c) ^ (n + 1) * (u 0 + n * b) + b := by ring
      _ ≤ (1 + c) ^ (n + 1) * (u 0 + n * b) + (1 + c) ^ (n + 1) * b := by
          have : b ≤ (1 + c) ^ (n + 1) * b := le_mul_of_one_le_left hb hpow
          linarith
      _ = (1 + c) ^ (n + 1) * (u 0 + (n + 1 : ℕ) * b) := by push_cast; ring

end Level8
