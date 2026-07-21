# The Absorption Constraint

Replication repository for Federico Pablo-Martí, *The Absorption Constraint: Human Attention,
Consumer Value, and Direct Expenditure on Artificial Intelligence*. Working-paper version dated
21 July 2026.

The paper derives a bound on direct expenditure for AI used inside terminal human decisions and
provides a deliberately descriptive payment-to-measured-value calculation using public US survey
microdata. The empirical calculation does not identify the model's structural bound or welfare
incidence; the manuscript and audit trail state the relevant perimeter limitations.

## Repository contents

- [`absorption_constraint.pdf`](absorption_constraint.pdf): compiled working paper.
- [`absorption_constraint.tex`](absorption_constraint.tex) and
  [`references.bib`](references.bib): manuscript source and bibliography.
- [`replicate_personal_payments.ps1`](replicate_personal_payments.ps1): checksum-verified
  replication script.
- [`REPLICATION_README.md`](REPLICATION_README.md): estimator, requirements, expected outputs, and
  scope of the replication.
- [`quantification_audit.md`](quantification_audit.md): estimands, inputs, sensitivity analysis, and
  limitations.
- [`reference_audit.md`](reference_audit.md): claim-level source audit.
- [`REPLICATION_MANIFEST.txt`](REPLICATION_MANIFEST.txt): SHA-256 manifest for the research files.

## External-data policy

No third-party microdata or other externally produced source files are stored in this repository.
The replication script downloads the public Epoch AI--Ipsos respondent-level CSV directly from

`https://epoch.ai/data/ipsos_mar_2026_individual_level_data.csv`

to the operating system's temporary directory. Before analysis, it verifies the archived-file
SHA-256 recorded in the script and manifest. If the upstream file changes, the script stops instead
of silently producing estimates from a different data version. Users remain responsible for
consulting the provider's documentation and terms.

The `.gitignore` rejects common data formats and data directories as an additional safeguard.

## Reproduce the calculation

Windows PowerShell 5.1 or later and internet access are required:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\replicate_personal_payments.ps1
```

See [`REPLICATION_README.md`](REPLICATION_README.md) for the expected sample and outputs.

## Build the manuscript

A LaTeX installation containing the packages declared in the source is required:

```text
pdflatex absorption_constraint.tex
bibtex absorption_constraint
pdflatex absorption_constraint.tex
pdflatex absorption_constraint.tex
```

## Declarations

This paper has been funded through the R&D activities programme with reference
PHS-2024/PH-HUM-530 and acronym DiTeCaM-CM, granted by the Community of Madrid through the
Directorate-General for Research and Technological Innovation via Order 5694/2024.

The author declares no conflicts of interest.

Author: Federico Pablo-Martí, University of Alcalá, Spain.
[ORCID 0000-0002-0633-6985](https://orcid.org/0000-0002-0633-6985).

No licence is granted by the presence of these materials in a public repository; applicable rights
remain with their respective rights holders.
