# Lean-Arbeitsblatt: Die diskrete Gronwall-Ungleichung

Ein Einstieg in Lean 4 und Mathlib für die AG Numerische Mathematik.
Neun kurze Level führen Schritt für Schritt die Taktiken und Lemmata ein, die man
für einen Beweis der diskreten Gronwall-Ungleichung braucht. Die Idee stammt aus den
Lean-Spielen auf <https://adam.math.hhu.de/>.

## Aufbau

| Datei | Thema | Neu eingeführt |
|---|---|---|
| `Level1.lean` | Ungleichungen in ℝ | `norm_num`, `linarith` |
| `Level2.lean` | Folgen, Hypothesen mit `∀` | `exact`, `have`, `intro` |
| `Level3.lean` | Rechenketten | `ring`, `calc` |
| `Level4.lean` | Monotonie der Multiplikation | `mul_le_mul_of_nonneg_left`, `gcongr`, `exact?` |
| `Level5.lean` | Induktion, Bernoulli-Ungleichung | `induction`, `simp`, `push_cast`, `positivity` |
| `Level6.lean` | **Endgegner:** homogene diskrete Gronwall-Ungleichung | alles zusammen, `#print axioms` |
| `Level7.lean` | Bonus: Exponentialschranke | `Real.add_one_le_exp`, `Real.exp_nat_mul` |
| `Level8.lean` | Inhomogener Fall (Euler-Fehler), Vorlage für die KI-Demo | `one_le_pow₀`, `le_mul_of_one_le_left` |
| `Ausblick.lean` | Mathlibs `discrete_gronwall` anwenden | `simpa using` |

* `Arbeitsblatt/` – die Aufgaben, Beweise durch `sorry` ersetzt, mit Tipps.
* `Loesungen/` – vollständige Beweise.

Die Sätze im Überblick (für `u : ℕ → ℝ`, `b, c ≥ 0`):

* Level 6: `u (n+1) ≤ (1 + c) * u n` ⟹ `u n ≤ (1 + c)^n * u 0`
* Level 7: zusätzlich `u 0 ≥ 0` ⟹ `u n ≤ exp(n c) * u 0`
* Level 8: `u (n+1) ≤ (1 + c) * u n + b` ⟹ `u n ≤ (1 + c)^n * (u 0 + n b)`

## Einrichtung

Voraussetzung: [elan](https://github.com/leanprover/elan) (Toolchain-Manager für Lean),
Git und ca. 6 GB freier Plattenplatz.

```bash
# elan installieren (Linux/macOS)
curl https://elan.lean-lang.org/elan-init.sh -sSf | sh

git clone https://github.com/mlu-numerics/lean-gronwall.git
cd lean-gronwall
lake exe cache get   # vorkompilierte Mathlib laden (wichtig, sonst Stunden!)
lake build           # prüft die Lösungen
```

Editor: VS Code mit der Erweiterung **lean4** oder NeoVim mit
[`lean.nvim`](https://github.com/Julian/lean.nvim). Die Datei öffnen, den Cursor in
einen Beweis setzen und im *Infoview* den Beweiszustand ansehen.

Rechtschreibprüfung: Die `cspell.json` im Projekt bringt der VS-Code-Erweiterung
*Code Spell Checker* Lean- und Mathlib-Begriffe bei. Für deutsche Kommentare
zusätzlich die Erweiterung *German - Code Spell Checker* installieren.

Ohne Installation: Die Level-Dateien lassen sich auch in
<https://live.lean-lang.org> einfügen (Mathlib ist dort verfügbar; Level 7 importiert
Level 6 – dafür beide Dateien zusammenkopieren).

## Folien

Der Foliensatz zum Vortrag liegt in `folien/` (LaTeX Beamer, Theme *moloch*).

```bash
cd folien
latexmk vortrag.tex     # XeLaTeX, siehe latexmkrc
```

Voraussetzungen: TeX Live mit `beamer`, `moloch`, `listings`, `fontspec` und
`unicode-math`; keine externen Programme nötig. Indizes in Lean-Code auf den
Folien werden als `h(*₁*)` geschrieben (Grund: siehe Kommentar in `vortrag.tex`).
Für Lean-Code wird die Schrift *DejaVu Sans Mono* verwendet, falls vorhanden.

## Versionen

Geprüft mit Lean `v4.36.0` und Mathlib `v4.36.0` (alle Lösungen kompilieren ohne `sorry`). Mathlib benennt Lemmata
gelegentlich um; bei Fehlern nach einem Update hilft meist `exact?` oder die
[Mathlib-Dokumentation](https://leanprover-community.github.io/mathlib4_docs/).

## Rückfallebene für die Live-Session

Der Branch `demo` löst die Level im Ordner `Arbeitsblatt/` nacheinander, ein Commit
pro Level (Commit-Nachricht „Demo: LevelN gelöst“). Hängt es live, springt man
einfach zum nächsten Stand:

```bash
git log --oneline demo          # ein Commit pro Level
git checkout <commit-hash>
```

Bequemer mit Tags `stufe-1` … `stufe-8`, `stufe-ausblick` (einmalig lokal anlegen):

```bash
for L in Level1 Level2 Level3 Level4 Level5 Level6 Level7 Level8 Ausblick; do
  t=$(echo "$L" | sed 's/Level/stufe-/; s/Ausblick/stufe-ausblick/')
  git tag "$t" "$(git log origin/demo --format=%h --grep="Demo: $L gelöst")"
done
git checkout stufe-6
```

## Einsatz von KI

Arbeitsblatt, Lösungen und Folien sind mit Unterstützung des KI-Assistenten
Claude (Anthropic) entstanden und vom Autor durchgesehen und überarbeitet worden.
Alle Lean-Beweise werden beim `lake build` vom Lean-Kernel vollständig geprüft;
Commits mit KI-Beteiligung sind mit `Co-Authored-By: Claude` gekennzeichnet.

## Quellen und Dank

* T. H. Gronwall: Note on the derivatives with respect to a parameter of the
  solutions of a system of differential equations. *Ann. of Math.* 20 (1919), 292–296.
* D. Willett, J. S. W. Wong: On the discrete analogues of some generalizations
  of Gronwall's inequality. *Monatsh. Math.* 69 (1965), 362–367.
  [doi:10.1007/BF01297622](https://doi.org/10.1007/BF01297622)
* D. Osele: [`Mathlib.Analysis.ODE.DiscreteGronwall`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Analysis/ODE/DiscreteGronwall.html)
  (2026) – die diskrete Gronwall-Ungleichung in Mathlib, verwendet in `Ausblick.lean`.
* [Lean](https://lean-lang.org) und [Mathlib](https://github.com/leanprover-community/mathlib4)
  (Apache 2.0).
* Der Aufbau in Levels ist angelehnt an die Lean-Spiele des
  [Lean Game Server](https://adam.math.hhu.de/) der HHU Düsseldorf.
* Zum Weiterlernen: J. Avigad, P. Massot,
  [*Mathematics in Lean*](https://leanprover-community.github.io/mathematics_in_lean/);
  Lemmasuche mit [Loogle](https://loogle.lean-lang.org) und [LeanSearch](https://leansearch.net).

Die übrigen Quellen des Vortrags (Liquid Tensor Experiment, PFR, Fermat,
Riemann-Vermutung) stehen auf der Folie „Quellen und Links“ im Anhang.

## Lizenz

Copyright 2026 Raphael Kruse, Martin-Luther-Universität Halle-Wittenberg.

* **Lean-Code** (`Arbeitsblatt/`, `Loesungen/`, `*.lean`, Projektdateien):
  [Apache License 2.0](LICENSE) – dieselbe Lizenz wie Lean und Mathlib.
* **Folien und Texte** (`folien/`, diese README):
  [Creative Commons Namensnennung 4.0 International (CC BY 4.0)](folien/LICENSE).
  Weiterverwendung und Bearbeitung sind erlaubt, sofern der Urheber genannt wird.
