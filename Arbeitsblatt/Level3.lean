import Mathlib

/-!
# Level 3 – Rechenketten mit `calc` und `ring`

**Neue Taktiken**

* `ring` – beweist Gleichungen, die in jedem kommutativen Ring gelten
  (Ausmultiplizieren, Zusammenfassen, Potenzgesetze mit festen Exponenten).
* `calc` – schreibt einen Beweis als Kette `a ≤ b = c ≤ d`, genau wie auf Papier.
  Jede Zeile `_ ≤ x := Begründung` bezieht sich mit `_` auf die rechte Seite
  der Zeile davor.
-/

namespace Level3

/-- Binomische Formel: reine Ringrechnung. -/
example (a b : ℝ) : (a + b) ^ 2 = a ^ 2 + 2 * a * b + b ^ 2 := by
  sorry

/-- Diese Umformung brauchen wir im Induktionsschritt des Endgegners:
`ring` kennt `x ^ (n+1) = x ^ n * x` auch für eine Variable `n`. -/
example (c x : ℝ) (n : ℕ) : (1 + c) * ((1 + c) ^ n * x) = (1 + c) ^ (n + 1) * x := by
  sorry

/-- Eine `calc`-Kette: jede Zeile hat ihre eigene Begründung. -/
example (x y z : ℝ) (h₁ : x ≤ y) (h₂ : y + 1 = z) : x ≤ z - 1 := by
  calc x ≤ y := sorry
    _ = z - 1 := by sorry

end Level3
