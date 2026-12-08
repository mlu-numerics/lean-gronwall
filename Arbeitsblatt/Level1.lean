import Mathlib

/-!
# Level 1 – Ungleichungen in ℝ

**Neue Taktiken**

* `norm_num` – rechnet mit konkreten Zahlen (Gleichungen, Ungleichungen, `≠`).
* `linarith` – beweist lineare (Un-)Gleichungen aus den Hypothesen im Kontext.
  Es sucht eine nichtnegative Linearkombination der Hypothesen, die zum Widerspruch
  mit der Negation des Ziels führt.

**Bedienung**

Der Cursor hinter `by` zeigt im *Infoview* das aktuelle Ziel (`⊢ …`) und den Kontext
(alle Variablen und Hypothesen darüber). Ein Beweis ist fertig, wenn dort
„No goals“ steht.
-/

namespace Level1

/-- Konkrete Zahlen: `norm_num` genügt. Die Typangabe `(2 : ℝ)` ist nötig, sonst würde
Lean die Zahlen als natürliche Zahlen lesen. -/
example : (2 : ℝ) + 3 ≤ 6 := by
  norm_num

/-- Zwei Hypothesen addieren: genau dafür ist `linarith` gemacht. -/
example (x y : ℝ) (h₁ : x ≤ 2) (h₂ : y ≤ 3) : x + y ≤ 5 := by
  linarith

/-- Eine kleine Abschätzung, wie sie in Fehleranalysen ständig vorkommt. -/
example (a b : ℝ) (hb : 0 ≤ b) : a ≤ a + b := by
  linarith

/-- `linarith` kann auch mit Konstanten multiplizieren: aus `x ≤ 1` folgt `3 * x ≤ 3`.
Produkte zweier *Variablen* sind dagegen nichtlinear – das schafft `linarith` nicht
(siehe Level 4). -/
example (x : ℝ) (h : x ≤ 1) : 3 * x + 1 ≤ 4 := by
  linarith

end Level1
