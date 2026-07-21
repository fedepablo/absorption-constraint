# Replication package: The Absorption Constraint

Version date: 21 July 2026.

This package reproduces the personal-payment-to-measured-value calculation in Section 7.2 of
*The Absorption Constraint: Human Attention, Consumer Value, and Direct Expenditure on Artificial
Intelligence*.

## Contents

- `replicate_personal_payments.ps1`: downloads and verifies the public Epoch AI--Ipsos microdata,
  applies the documented restrictions and imputations, and prints every quantity reported in the
  manuscript.
- `quantification_audit.md`: estimands, inputs, estimator, reproduced outputs, sensitivities, and
  limitations.
- `reference_audit.md`: claim-level source verification.
- `absorption_constraint.tex` and `references.bib`: manuscript source and bibliography.
- `REPLICATION_MANIFEST.txt`: SHA-256 checksums for the versioned package files.

## Data provenance and integrity

The script downloads the public respondent-level file from:

`https://epoch.ai/data/ipsos_mar_2026_individual_level_data.csv`

The version used for the paper contains 2,021 rows and has SHA-256:

`5FD9B2CBB7D0236DADC9FBADD60E566DE6EF3ACE404F4165D2797D2F562751E8`

The script stops with an error if the downloaded file does not match this checksum. The microdata are
not redistributed in this package; users should consult the provider's page and terms. No restricted
data are used.

## Requirements and execution

The script uses only commands included with Windows PowerShell 5.1 or later and requires internet
access for the source download. From this directory, run:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\replicate_personal_payments.ps1
```

The output should report an analysis sample of 1,581 adults aged 18--64 after the stated validation
restriction; access rates of 11.37%, 17.54%, and 25.67%; and personal-payment estimates of $1.35bn,
$4.71bn, and $8.07bn under the lower, midpoint, and finite-bin-high imputations.

## Scope

The calculation is descriptive. Its payment and consumer-surplus perimeters are unmatched, so neither
the ratio nor its complement estimates welfare incidence, a matched gross-revenue monetisation share,
the structural sensitivity bound, or the aggregate stake capacity in the model. See
`quantification_audit.md` for the complete audit trail.

## Archiving

This directory is prepared for deposit as a versioned archive in Zenodo or OSF. After a persistent URL
or DOI is minted, it should be added to the paper's Data and Code Availability section and to the SSRN
record.
