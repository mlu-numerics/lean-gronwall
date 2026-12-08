import Mathlib

/-!
# Level 4 – Monotonie der Multiplikation, Lemmata finden

`x ≤ y ⟹ a * x ≤ a * y` gilt nur für `0 ≤ a`. Das ist ein *nichtlinearer* Schluss,
`linarith` hilft hier nicht. Wir brauchen ein Lemma aus Mathlib.

**Neues Lemma**

* `mul_le_mul_of_nonneg_left : b ≤ c → 0 ≤ a → a * b ≤ a * c`

**Neue Werkzeuge**

* `exact?` – durchsucht Mathlib nach einem Lemma, das das Ziel direkt schließt, und
  schlägt den fertigen Aufruf vor (Klick im Infoview übernimmt ihn).
* `gcongr` – „generalized congruence“: zerlegt `f x ≤ f y` in `x ≤ y` plus
  Nebenbedingungen (z. B. Vorzeichen). Leichte Nebenbedingungen erledigt es selbst
  (mit `positivity`), schwierigere bleiben als neue Ziele stehen.

Tipp: Die Mathlib-Namen folgen festen Regeln: `mul_le_mul_of_nonneg_left` liest sich
als „mul ≤ mul, falls nonneg, links“. Mit etwas Übung kann man Namen raten.
-/

namespace Level4

/-- Direkt mit dem Lemma. (Live: zuerst `exact?` ausprobieren! Es schlägt evtl. eine
allgemeinere Variante vor, z. B. `PosMulMono.mul_le_mul_of_nonneg_left`.) -/
example (a x y : ℝ) (ha : 0 ≤ a) (h : x ≤ y) : a * x ≤ a * y := by
  exact mul_le_mul_of_nonneg_left h ha

/-- Dasselbe mit `gcongr`: die Nebenbedingung `0 ≤ a` findet es im Kontext. -/
example (a x y : ℝ) (ha : 0 ≤ a) (h : x ≤ y) : a * x ≤ a * y := by
  gcongr

/-- Die Situation aus dem Endgegner: Faktor `1 + c` mit `0 ≤ c`.
Hier bleibt die Nebenbedingung `0 ≤ 1 + c` übrig – die erledigt `linarith`. -/
example (c x y : ℝ) (hc : 0 ≤ c) (h : x ≤ y) : (1 + c) * x ≤ (1 + c) * y := by
  exact mul_le_mul_of_nonneg_left h (by linarith)

end Level4
