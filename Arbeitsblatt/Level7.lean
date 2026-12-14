import Mathlib
import Arbeitsblatt.Level6

/-!
# Level 7 (Bonus) – Exponentielle Schranke

Aus `uₙ ≤ (1 + c)ⁿ u₀` wird die vertraute Form `uₙ ≤ exp(n c) u₀`.
Dafür braucht man `u₀ ≥ 0` – sonst dreht sich die Ungleichung um.

**Neue Lemmata**

* `Real.add_one_le_exp : ∀ x, x + 1 ≤ Real.exp x`
* `Real.exp_nat_mul : Real.exp (n * x) = Real.exp x ^ n`

**Neues Werkzeug**

* Bereits bewiesene Sätze wiederverwenden: `Level6.gronwall_homogen` aus der
  vorigen Datei (per `import`).
* `gcongr` auf `a ^ n * x ≤ b ^ n * x` reduziert das Ziel auf `a ≤ b`
  plus Vorzeichenbedingungen.
-/

namespace Level7

theorem gronwall_exp (u : ℕ → ℝ) (c : ℝ) (hc : 0 ≤ c) (hu₀ : 0 ≤ u 0)
    (h : ∀ n, u (n+1) ≤ (1 + c) * u n) (n : ℕ) :
    u n ≤ Real.exp (n * c) * u 0 := by
  calc u n ≤ (1 + c) ^ n * u 0 := Level6.gronwall_homogen u c hc h n
    _ ≤ Real.exp c ^ n * u 0 := by
<<<<<<< HEAD
      gcongr <;> linarith [Real.add_one_le_exp c]
    _ = Real.exp (n * c) * u 0 := by rw [Real.exp_nat_mul]
=======
      -- Tipp: `gcongr`, danach `linarith [Real.add_one_le_exp c]`
      sorry
    _ = Real.exp (n * c) * u 0 := by sorry  -- Tipp: `rw [Real.exp_nat_mul]`
>>>>>>> main

end Level7
