import Mathlib

/-!
# Level 6 – Endgegner: diskrete Gronwall-Ungleichung (homogen)

**Satz.** Sei `(uₙ)` eine reelle Folge und `c ≥ 0` mit
`u_{n+1} ≤ (1 + c) uₙ` für alle `n`. Dann gilt `uₙ ≤ (1 + c)ⁿ u₀`.

Hier kommt alles zusammen: Induktion (Level 5), `∀`-Hypothesen (Level 2),
`calc` und `ring` (Level 3) und die Monotonie der Multiplikation (Level 4).

Bemerkung: Für die Aussage braucht man **kein** Vorzeichen von `u₀`.
Es lohnt sich, auf Papier zu prüfen, wo im Beweis `c ≥ 0` gebraucht wird.
-/

namespace Level6

theorem gronwall_homogen (u : ℕ → ℝ) (c : ℝ) (hc : 0 ≤ c)
    (h : ∀ n, u (n+1) ≤ (1 + c) * u n) (n : ℕ) :
    u n ≤ (1 + c) ^ n * u 0 := by
  induction n with
  | zero => simp
  | succ n ih =>
    calc u (n+1) ≤ (1 + c) * u n := h n
      _ ≤ (1 + c) * ((1 + c) ^ n * u 0) := mul_le_mul_of_nonneg_left ih (by linarith)
      _ = (1 + c) ^ (n+1) * u 0 := by ring

end Level6
