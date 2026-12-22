import Mathlib

/-!
# Level 6 – Endgegner: diskrete Gronwall-Ungleichung (homogen)

**Satz.** Sei `(uₙ)` eine reelle Folge und `c ≥ 0` mit
`u_{n+1} ≤ (1 + c) uₙ` für alle `n`. Dann gilt `uₙ ≤ (1 + c)ⁿ u₀`.

Das ist ein einfacher Spezialfall der diskreten Analoga der Gronwall-Ungleichung,
vgl. D. Willett, J. S. W. Wong, Monatsh. Math. 69 (1965), 362–367,
doi:10.1007/BF01297622.

Hier kommt alles zusammen: Induktion (Level 5), `∀`-Hypothesen (Level 2),
`calc` und `ring` (Level 3) und die Monotonie der Multiplikation (Level 4).

Bemerkung: Für die Aussage braucht man **kein** Vorzeichen von `u₀`.
Es lohnt sich, auf Papier zu prüfen, wo im Beweis `c ≥ 0` gebraucht wird.
**Neuer Befehl**

* `#print axioms name` – listet die Axiome, von denen ein Satz abhängt. Ein
  vollständiger Beweis braucht hier nur die Standardaxiome `propext`,
  `Classical.choice` (kommt über die Konstruktion von `ℝ` herein) und `Quot.sound`.
  Steht `sorryAx` in der Liste, ist der Beweis noch nicht fertig – auch wenn
  das `sorry` tief in einem benutzten Hilfslemma steckt.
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

-- Ist der Beweis vollständig? Erwartet: [propext, Classical.choice, Quot.sound],
-- solange oben noch `sorry` steht, zusätzlich `sorryAx`.
#print axioms Level6.gronwall_homogen
