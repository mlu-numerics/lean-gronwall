import Mathlib

/-!
# Level 2 – Folgen und Hypothesen mit `∀`

Eine reelle Folge ist in Lean einfach eine Funktion `u : ℕ → ℝ`; `u n` ist das
`n`-te Folgenglied. Eine Hypothese `h : ∀ n, u (n+1) ≤ u n` ist eine *Funktion*,
die zu jedem `n` einen Beweis liefert: `h 3 : u (3+1) ≤ u 3`.

**Neue Taktiken**

* `exact t` – schließt das Ziel mit einem Term `t`, der genau das Ziel beweist.
* `have name : Aussage := t` – fügt dem Kontext eine Zwischenaussage hinzu.
* `intro n` – für ein Ziel `∀ n, P n`: „Sei `n` beliebig.“
-/

namespace Level2

/-- Eine `∀`-Hypothese wird wie eine Funktion auf `0` angewendet. -/
example (u : ℕ → ℝ) (h : ∀ n, u (n+1) ≤ u n) : u 1 ≤ u 0 := by
  exact h 0

/-- Zwei Instanzen der Hypothese erzeugen und mit `linarith` verketten. -/
example (u : ℕ → ℝ) (h : ∀ n, u (n+1) ≤ u n) : u 2 ≤ u 0 := by
  have h₁ : u 2 ≤ u 1 := h 1
  have h₀ : u 1 ≤ u 0 := h 0
  linarith

/-- Ein `∀`-Ziel: zuerst `intro`, dann wie gewohnt. -/
example (u : ℕ → ℝ) (C : ℝ) (h : ∀ n, u n ≤ C) : ∀ n, u n - 1 ≤ C := by
  intro n
  have hn : u n ≤ C := h n
  linarith

end Level2
