# Sharp Maxwell disk backflow at full aperture

Ronak Patel · Avon Labs · Open preprint · v1.0.0 · December 13, 2026

[Read the preprint](maxwell-disk-backflow-full-aperture.pdf). MANUSCRIPT.typ includes the vector figure and compiles independently. MANUSCRIPT.md gives the text and formulas, with the profiles described in Section 1. SUMMARY.txt gives the claim and scope. SOURCES.md and SEARCH.json record the literature screen.

## Offline replay

Run from the extracted directory with Python 3.10 or later. No downloads, packages or external solvers are used in the proof.

    sha256sum -c SHA256SUMS.txt
    python3 -O -B verify.py
    python3 -O -B crosscheck.py
    python3 -O -B replay.py
    python3 -O -B arithmetic_audit.py

The first two scripts independently read pupil.json. The *.py.txt receipts are exact stdout. replay.py checks the syntax for removable checks and floating literals, runs both scripts with -I -S -O -B and compares stdout byte for byte. arithmetic_audit.py instruments division and powers with operand and result type checks for this execution, then checks for identical output. AUDIT.txt records its result.

The proof uses no guessed eigenvalues as input beyond the printed rational trial center and the trial polynomial. The 46 signed integers in pupil.json are ascending monomial coefficients before multiplying by sqrt(1−t²) and normalizing. They were found by shifting the monomial operator close to the leading value and applying inverse iteration. Neither the search method nor exploratory numerical estimates are trusted for acceptance.

## Negative controls

Each program tests exclusion starting one order too early, truncation after only 15 terms, a wrong winning sector or missing winning projector, a constant polynomial in place of the trial polynomial, a false lower bound, a false upper bound, a shifted grazing constant and the opposite sign of the finite part. Controls must reach their designated mathematical rejection. Unexpected exceptions or acceptance fail the run.

## Reading the proof

Sections 2–4 establish the analytic reduction, ordinary flux convergence, the sharp two-constraint asymptotics and stability of the taper. Sections 5–6 specify the executable finite inequalities including analytic tail and boundary error allowances. AI tools assisted with research, programming and writing. A separate AI system independently reviewed the work. This preprint has not undergone journal peer review.

The numeral 7 in the final coefficient majorant covers the order-one value 25/4. Both implementations check this envelope before computing the error. The calculations can be replayed without the parent paper or the typesetting tools. To typeset the source separately use Typst with Libertinus Serif and Liberation Sans. The PDF was built with the typst Python package 0.15.2. Every page was rendered with pdftoppm for visual inspection.

## License

The manuscript, figure, documentation and original data are licensed under CC BY 4.0. The Python code is licensed under MIT. See [LICENSE](LICENSE).
