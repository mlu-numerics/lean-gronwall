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
**Neues Lemma** `one_le_pow₀ : 1 ≤ a → 1 ≤ a ^ n`.
-/

namespace Level8

theorem gronwall_inhomogen (u : ℕ → ℝ) (b c : ℝ) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (h : ∀ n, u (n+1) ≤ (1 + c) * u n + b) (n : ℕ) :
    u n ≤ (1 + c) ^ n * (u 0 + n * b) := by
  sorry

end Level8
