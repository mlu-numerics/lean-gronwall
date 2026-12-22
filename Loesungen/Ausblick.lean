import Mathlib

/-!
# Ausblick – Mathlib kann das schon

Seit 2026 enthält Mathlib die Datei `Mathlib.Analysis.ODE.DiscreteGronwall`
(Autor: Dennj Osele) mit

* `discrete_gronwall_prod_general` – Produktform über geordneten Halbringen,
* `discrete_gronwall` – Exponentialform über `ℝ` mit variablen `c n`, `b n`,
* `discrete_gronwall_Ico` – gleichmäßige Schranke auf einem Intervall.

Hier spezialisieren wir `discrete_gronwall` auf konstante Koeffizienten.
Die Summen `∑ k ∈ Finset.Ico 0 n, b` vereinfacht `simp` zu `n * b`.

Für die Lemmasuche: `#check`, die Mathlib-Dokumentation und `exact?`.
-/

#check @discrete_gronwall

namespace Ausblick

theorem gronwall_mathlib (u : ℕ → ℝ) (b c : ℝ) (hb : 0 ≤ b) (hc : 0 ≤ c) (hu₀ : 0 ≤ u 0)
    (h : ∀ n, u (n+1) ≤ (1 + c) * u n + b) (n : ℕ) :
    u n ≤ (u 0 + n * b) * Real.exp (n * c) := by
  have := discrete_gronwall (u := u) (b := fun _ => b) (c := fun _ => c) (n₀ := 0) hu₀
    (fun n _ => h n) (fun _ _ => hc) (fun _ _ => hb) (Nat.zero_le n)
  simpa using this

end Ausblick
