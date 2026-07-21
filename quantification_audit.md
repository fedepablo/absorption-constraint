# Audit trail for the personal-payment calculation

Audit date: 20 July 2026.

## What is, and is not, estimated

The paper distinguishes two objects:

- `chi = matched direct payments / (matched direct payments + matched consumer surplus)` is the
  desired matched gross-revenue monetisation statistic. Products, population, geography, period, and
  payment channel must coincide. Its denominator is gross consumer value under quasi-linearity; it is
  not a welfare-incidence or producer-surplus statistic because revenue includes costs.
- `d_personal_6 = personal payments for six named services / (those payments + consumer surplus from
  AI access more broadly)` is the descriptive cross-survey ratio that can be calculated from the
  public data.

Because the consumer-surplus perimeter is broader than the payment perimeter, `d_personal_6` is not a
matched gross-monetisation statistic, even within the personal-subscription channel. Its complement is
arithmetic, not the share of a matched gross consumer-value perimeter retained as consumer surplus.
Neither object estimates the theorem's structural ceiling.

## Primary inputs

1. [Brynjolfsson et al., *What Is Generative AI Worth?*](https://digitaleconomy.stanford.edu/app/uploads/2026/04/WhatsGenAIWorth.pdf),
   Table 2: 206.29 million US adults aged 18--64 and $172.3 billion of annual consumer surplus in
   March 2026. The 115.33 million user count combines the study's population total with an external
   adoption rate; it is not a direct output of the choice experiment. The paid-access question includes
   subscriptions paid by work and does not report spending, so it is not used to construct revenue.
2. [Epoch AI--Ipsos, *Polling on AI Usage*](https://epoch.ai/data/polling): probability-based
   KnowledgePanel survey fielded 3--5 March 2026, 2,021 US adults, with public questionnaire,
   respondent-level data, weights, and a documented Taylor-linearised variance estimator.

The respondent-level CSV used for this audit contains 2,021 rows and has SHA-256
`5FD9B2CBB7D0236DADC9FBADD60E566DE6EF3ACE404F4165D2797D2F562751E8`. The replication script verifies
this checksum and stops if the upstream file changes.

The Epoch microdata are restricted to ages 18--64. Respondents claiming a paid subscription to
`BZS3_7`, the fictitious validation product, are removed. The resulting sample has 1,581 observations.
Weighted access rates, which may overlap, are:

- personally financed: 11.37%;
- employer- or school-financed: 17.54%;
- either: 25.67%.

The access calculation includes `BZS3_8`, “Other AI service.” The questionnaire does not administer
the spending follow-up `BZS4_8` to this category. Personally paying “Other” respondents are 0.68% of
the weighted analysis sample. Consequently, the spending calculation covers only the six named real
services (`BZS3_1`--`BZS3_6`) and is a subtotal, not all personal AI-subscription payments.

## Imputation and estimator

For each personally financed named service, monthly and annual responses are annualised and summed.
The residual-schedule question (`BZS5c`) is already an aggregate and is counted once per respondent.

- **Lower endpoints:** lower end of every reported interval.
- **Interval midpoints:** midpoint of every closed interval.
- **Finite-bin high coding:** upper end of every closed interval.

For “less than” a threshold, these conventions use zero, half the threshold, and the threshold. Open
top-coded intervals are assigned their lower threshold in every convention. “Not sure” is assigned
zero. None of the three scenarios is a formal upper bound.

For survey weight `w_i`, imputed annual spending `y_i(q)`, `W = sum(w_i)`, sample size `n`, and adult
population `P = 206.29m`:

`mean(q) = sum(w_i y_i(q)) / W`

`R_personal_6(q) = P * mean(q)`

The sampling variance extends Epoch's published estimator from a binary outcome to the continuous
spending outcome:

`Var(mean(q)) = [n/(n-1)] * sum([w_i * (y_i(q)-mean(q))]^2) / W^2`.

The 90% interval is `R +/- 1.645 * P * sqrt(Var(mean))`. It is conditional on the chosen imputation,
released weights, and fixed population and consumer-surplus inputs. It excludes uncertainty from WTA,
population, recall, hypothetical bias, imputation, and product coverage.

## Reproduced outputs

| Imputation | Mean/adult/year | Payments | SE | 90% sampling interval | Payment-to-measured-value ratio |
|---|---:|---:|---:|---:|---:|
| Lower endpoints | $6.53 | $1.35bn | $0.33bn | $0.81--1.88bn | 0.78% |
| Interval midpoints | $22.82 | $4.71bn | $0.67bn | $3.61--5.81bn | 2.66% |
| Finite-bin high coding | $39.10 | $8.07bn | $1.05bn | $6.34--9.80bn | 4.47% |

The ratio's arithmetic complements are 99.22%, 97.34%, and 95.53%. They are not matched
consumer-surplus shares. The public replication materials are described in
[`REPLICATION_README.md`](REPLICATION_README.md), and the script is
[`replicate_personal_payments.ps1`](replicate_personal_payments.ps1).

## Sensitivities and non-results

Assigning an illustrative $20 monthly payment to the personally paying “Other” group would add
$0.34bn. This exposes the missing-by-design category but is not a questionnaire-based imputation.

Assigning one $20 monthly account to each adult with either personal or employer-paid access gives
$12.71bn and a 6.87% mechanical payment-to-value ratio. At $40 the figures are $25.42bn and 12.86%.
These are not estimates: paid access is not a subscription count, and employer prices may be bundled
or negotiated.

The previous $14.2bn worldwide model-spending comparison was removed. Its source does not establish
that the category contains all payments in the narrower US consumer-tool channel, so it cannot supply
a one-sided upper bound.

## Structural limitation

The descriptive ratio does not identify `min(kappa,1) * Omega_max`, or
`min(kappa * eta_bar,1) * Omega_max` under the general-technology extension. A structural study needs
random price and blinded-capability variation within fixed products and tasks, the input elasticity of
effective intelligence, independently measured partition-consistent stakes, interior marginal choices,
and task-level time telemetry. A finite experiment estimates proportional sensitivity only on its
support; its maximum is a lower bound on the global supremum `kappa`, absent wider support or
defensible shape or tail restrictions.
