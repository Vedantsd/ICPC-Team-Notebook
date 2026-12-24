# ICPC Team Reference Document

Official LaTeX Team Reference Document (TRD) prepared for the ICPC Regional Contest.

## Team Details
- **Team Name:** MinimumSpankingTree
- **College:** MIT Academy of Engineering

## Document Details
- **Language:** C++17
- **Pages:** 25 (max 25 allowed)
- **Paper Size:** A4, single-sided
- **Margins:** 2.5 cm minimum on all sides with page borders inside the margins
- **Typography:** Times New Roman (12 pt) for text, monospace (12 pt) for code snippets
- **Layout:** Maximum 2 columns per page; college name, team name, and page number on every page

## Contents
1. Setup & Template
2. Basic Techniques
3. Math & Number Theory
4. Data Structures
5. Graphs
6. Dynamic Programming & Game Theory
7. Strings
8. Geometry
9. C++ STL Quick Reference

---

## Use This Template for Your Own Team

Other teams are welcome to download and customize this notebook.

### 1. Download the Project
- **Using Git:**
  ```bash
  git clone <YOUR_REPO_URL>
  cd <REPO_FOLDER>
  ```
- **Or download ZIP:** Click **Code → Download ZIP** on GitHub and extract it.
- **Using Overleaf:** Upload the extracted files (keeping the `sections/` folder structure) into a new blank project, and set the main document to `main.tex` (XeLaTeX recommended; pdfLaTeX also works).

### 2. Update Your Team & College Name
Open **`icpc.sty`** and replace `MinimumSpankingTree` and `MITAOE` in two places:
1. **PDF metadata** (`\hypersetup`, around lines 88–92):
   ```latex
   pdftitle={ICPC Team Reference Document - YourTeamName (YourCollege)},
   pdfauthor={YourTeamName, YourCollege}
   ```
2. **Page header** (`\fancyhead[L]`, around lines 113–117):
   ```latex
   \textbf{YourCollege} \textbar\ Team: \textbf{YourTeamName}%
   ```

*(Optional)* Also update the comment header at the top of `main.tex` and `icpc.sty`.

### 3. Edit, Add, or Remove Algorithms
All content is organized into modular files under `sections/`:

| File | Contents |
|---|---|
| `sections/01_setup.tex` | Template, compile/stress script, anti-hash, complexity, checklist |
| `sections/02_basics.tex` | Search, two pointers, sliding windows, prefix sums, stack, LIS, bits |
| `sections/03_math.tex` | Modular math, CRT, Miller-Rabin, Pollard's Rho, sieve, nCr, XOR basis |
| `sections/04_ds.tex` | DSU, Fenwick, segment trees, sparse table, `pb_ds`, trie, Mo's |
| `sections/05_graphs.tex` | Shortest paths, MST, bridges, SCC, 2-SAT, Eulerian, Kuhn, LCA, Dinic |
| `sections/06_dp.tex` | Knapsack, LCS, edit distance, interval/bitmask/digit/tree DP, game theory |
| `sections/07_strings.tex` | KMP, Z-function, double hashing, Manacher, Aho-Corasick |
| `sections/08_geometry.tex` | Points, segments, lines, polygon area, convex hull, PIP, formulas |
| `sections/09_stl_ref.tex` | STL containers/algorithms, I/O, precision, interactive notes, limits |

- **Add a new snippet** inside any section using:
  ```latex
  \icpcsub{label_name}{Snippet Title}{O(complexity)}
  \begin{lstlisting}
  // Keep each line <= 66 characters so it does not wrap at 12pt
  \end{lstlisting}
  ```
- **Sync the Table of Contents** in `main.tex`: add a matching `\tocsub{label_name}{X.Y Short Title}` (or `\tocsec{sec_label}{X. Title}` for a new section) and include any new `.tex` file with `\input{sections/your_file}`. Page numbers update automatically.
- **Add/adjust section spacing** in `icpc.sty` inside `\icpcsec` (`\vspace{12pt}` sets the gap before sections 2–9).

### 4. Compile to PDF
Run one of the following (or use `Makefile` targets):
- **Tectonic:** `tectonic main.tex`
- **XeLaTeX** *(best match for Times New Roman + Consolas)*:
  ```bash
  xelatex main.tex && xelatex main.tex
  ```
- **pdfLaTeX** *(falls back to `newtxtext` + `inconsolata`)*:
  ```bash
  pdflatex main.tex && pdflatex main.tex
  ```
Run XeLaTeX/pdfLaTeX **twice** so the Table of Contents and `Page X of Y` references resolve properly.

### 5. Quick Rules Check Before Printing
- Verify your compiled `main.pdf` stays at **≤ 25 pages** (adjust comments/snippets if adding content pushes onto page 26).
- Check that no code line wraps or crosses the page border.
- Double-check your regional site's specific TRD rules (page limit, margins, font, single-sided printing).
- Print **A4**, **single-sided**, at **100% / Actual Size** (disable "Fit to page" so the 2.5 cm margins stay exact).
