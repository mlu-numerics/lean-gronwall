import Mathlib

/-!
# Level 5 – Induktion über ℕ

**Neue Taktiken**

* `induction n with | zero => … | succ n ih => …` – vollständige Induktion.
  Im Fall `succ` heißt die Induktionsvoraussetzung `ih`, das Ziel ist die
  Aussage für `n + 1`.
* `simp` – vereinfacht mit einer großen Sammlung von Rechenregeln
  (z. B. `x ^ 0 = 1`, `1 * x = x`). Ideal für Induktionsanfänge.
* `push_cast` – schiebt Typumwandlungen nach innen, z. B. `↑(n + 1)` zu `↑n + 1`.
* `positivity` – beweist Ziele `0 ≤ …` bzw. `0 < …` durch Zerlegen des Ausdrucks
  (Produkte, Summen, Quadrate, eingebettete natürliche Zahlen, Hypothesen wie `0 ≤ c`).

Zum Vergleich: `nlinarith` multipliziert je *zwei* Hypothesen miteinander. Für
`0 ≤ n * c * c` (drei Faktoren) reicht das nicht – `positivity` schon.

Wichtig: `n` muss im Satz eine *Variable vor dem Doppelpunkt* sein, sonst gibt
es nichts zu induzieren.
-/

namespace Level5

/-- Eine monoton fallende Folge bleibt unter ihrem Startwert. -/
example (u : ℕ → ℝ) (h : ∀ n, u (n+1) ≤ u n) (n : ℕ) : u n ≤ u 0 := by
  induction n with
  | zero => simp
  | succ n ih =>
    calc u (n+1) ≤ u n := h n
      _ ≤ u 0 := ih

/-- **Bernoulli-Ungleichung** `1 + n c ≤ (1 + c)^n` für `c ≥ 0`.
Beachte die Typumwandlung `(n : ℝ)`: Lean unterscheidet `n : ℕ` und seine
Einbettung in `ℝ`. `push_cast` schiebt diese Umwandlungen nach innen. -/
theorem bernoulli (c : ℝ) (hc : 0 ≤ c) (n : ℕ) : 1 + n * c ≤ (1 + c) ^ n := by
  induction n with
  | zero => simp
  | succ n ih =>
    push_cast
    calc 1 + (n + 1) * c ≤ (1 + n * c) * (1 + c) := by
          -- rechte Seite so umformen, dass der Unterschied `n * c * c` sichtbar wird
          have t1 : (1 + n * c) * (1 + c) = 1 + (n + 1) * c + n * c * c := by ring
          rw [t1]
          have t2 : 0 ≤ (n : ℝ) * c * c := by positivity
          linarith
      _ ≤ (1 + c) ^ n * (1 + c) := by
          have t3 : 0 ≤ 1 + c := by linarith
          exact mul_le_mul_of_nonneg_right ih t3
      _ = (1 + c) ^ (n + 1) := by ring

end Level5
