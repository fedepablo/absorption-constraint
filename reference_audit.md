# Claim-level reference audit

Audit date: 20 July 2026.

Standard: a BibTeX record is not evidence. Each item below was checked against a publisher, issuer,
working-paper repository, released paper, questionnaire, or public microdata. The audit separates
bibliographic existence from support for the sentence in the manuscript.

## Literature references previously under review

### `agrawal2018judgment` — verified

- [AEA publisher record](https://www.aeaweb.org/articles?id=10.1257/pandp.20181022).
- Identity: Agrawal, Gans, and Goldfarb, *AEA Papers and Proceedings* 108 (2018), 58--63,
  DOI 10.1257/pandp.20181022.
- Claim support: the abstract states that prediction is combined with human judgment and that the
  need to encourage learning constrains the AI provider's ability to extract rents.

### `lehr2026price` — verified

- [NBER author version](https://www.nber.org/papers/w34424) and DOI
  [10.1016/j.jmoneco.2025.103880](https://doi.org/10.1016/j.jmoneco.2025.103880).
- Identity: Lehr and Restrepo, *Journal of Monetary Economics* 157 (2026), article 103880.
- Claim support: the paper derives pricing formulas for firms valuing profits, welfare, and labour
  market stability.

### `mastantuno2026quality` — verified as forthcoming, not yet a completed issue publication

- DOI [10.1016/j.jebo.2026.107663](https://doi.org/10.1016/j.jebo.2026.107663), with Crossref
  metadata scheduling volume 248 for August 2026; [working-paper version](https://papers.ssrn.com/sol3/papers.cfm?abstract_id=5378512).
- The manuscript and BibTeX now say “forthcoming.”
- Claim support: the abstract states that wage heterogeneity and time opportunity costs generate
  endogenous quality sorting.

### `corrao2023nonlinear` — verified

- [AEA publisher record](https://www.aeaweb.org/articles?id=10.1257/aer.20220199).
- Identity: Corrao, Flynn, and Sastry, *American Economic Review* 113(3), 836--860,
  DOI 10.1257/aer.20220199.
- Claim support: the paper derives multi-part tariffs when usage generates seller revenue and buyers
  can freely dispose of units, with an application to digital goods.

### `brynjolfsson2019choice` and `brynjolfsson2019gdpb` — verified

- [PNAS article](https://doi.org/10.1073/pnas.1815663116): Brynjolfsson, Collis, and Eggers,
  *Proceedings of the National Academy of Sciences* 116(15), 7250--7255. It develops large-scale,
  incentive-compatible choice experiments to measure welfare from digital goods.
- [NBER Working Paper 25695](https://www.nber.org/papers/w25695): Brynjolfsson, Collis, Diewert,
  Eggers, and Fox. It develops GDP-B to incorporate welfare contributions of new and free goods.
- The manuscript distinguishes that welfare-measurement contribution from a matched-perimeter gross
  revenue monetisation estimand and from the descriptive cross-survey ratio it can actually report. It does not
  claim that the absorption mechanism causes the measured wedge.

## New descriptive payment/value evidence

### `brynjolfsson2026worth` — source inputs verified in the paper

- [Released paper](https://digitaleconomy.stanford.edu/app/uploads/2026/04/WhatsGenAIWorth.pdf),
  DOI 10.2139/ssrn.6569938.
- Table 2 reports 206.29 million US adults aged 18--64 and $172.3bn annual consumer surplus for March
  2026. The 115.33 million user count combines the population input with an external adoption rate;
  it is not a direct output of the choice experiment.
- Appendix question 9 says to answer “yes” when work pays for the subscription. The paper's 25.5%
  access figure therefore cannot be interpreted as personal payment and is no longer used to impute
  revenue.

### `epoch2026polling` — questionnaire and microdata verified

- [Dataset page](https://epoch.ai/data/polling), with the public questionnaire and respondent-level
  CSV.
- Method: Epoch AI with Ipsos KnowledgePanel, a probability-based address-sampling panel; fielded
  3--5 March 2026; 2,021 US adults; Census-weighted.
- The questionnaire distinguishes personal payment from employer/school payment and records
  spending in intervals. The manuscript's calculations reproduce from the public CSV using
  `replicate_personal_payments.ps1`.
- The survey's spending follow-up is not administered to respondents selecting personally paid
  “Other AI service.” The manuscript and script now restrict spending to six named services, disclose
  the missing-by-design category (0.68% weighted), and retain it only in access rates.
- The 90% sampling intervals use Epoch's documented Taylor-linearised estimator for the unclustered,
  unstratified design, extended from a weighted proportion to the continuous spending outcome. They
  are conditional on each interval coding and exclude imputation and WTA uncertainty.

The $14.2bn Gartner comparison has been removed from the manuscript and bibliography. The Gartner
category was not shown to contain the relevant US consumer-tool payments and therefore could not be
used as an upper bound.

## Triangulation and identification

### `genaitracker2026` — live survey estimates verified

- [GenAI Adoption Tracker](https://www.genaiadoptiontracker.com/).
- The May 2026 page reports 61.8% adoption among US adults aged 18--64, 45.2% work adoption among
  employed respondents, 6.3% of work hours using generative AI, and 2.2% of work hours saved.
- The site documents eight nationally representative Real-Time Population Surveys with 40,000
  respondents in total. These are self-reports, not experimental outcomes.

### `dillon2025workpatterns` — randomised rollout verified

- [NBER Working Paper 33795](https://www.nber.org/papers/w33795), revised November 2025.
- Random access covered 66 firms and 7,137 workers. In months 4--6, 80% of treated workers used the
  tool at least once. The paper reports an ITT reduction of 1.37 weekly Outlook-session hours and an
  IV-LATE of 2.03 hours for access-induced users.
- The manuscript separates ITT from LATE and limits the task null to quantity and type measures
  observable in Microsoft 365 telemetry.

### `humlum2025effects` — linked-data design verified

- [Current NBER Working Paper 33777 PDF](https://www.nber.org/system/files/working_papers/w33777/w33777.pdf),
  revised March 2026 and retitled *Still Waters, Rapid Currents: Early Labor Market Transformation
  under Generative AI*.
- The difference-in-differences estimates using Danish survey and administrative records are precise
  nulls for earnings and recorded hours and exclude average effects above 2% after two years.
- Adoption is observational. The manuscript therefore describes task reorganisation as survey
  evidence and occupational switching as an association, not as experimentally identified effects;
  it also records that most users report reallocating saved time to other job tasks.

### `cnnic2026internet` — official Chinese source verified in Chinese

- [CNNIC official release](https://www3.cnnic.cn/n4/2026/0304/c88-11549.html), dated 5 February 2026.
- It reports 602 million people who had used a generative-AI product or service at least once in the
  previous six months at December 2025, penetration of 42.8% of the national population, and 141.7%
  growth from December 2024. The survey universe is mainland residents aged six or older.
- This is official descriptive evidence, not a spending measure, a work-hours measure, or a causal
  test. The manuscript explicitly rejects direct comparison with the US working-age/work-hours survey.

### `ni2026alibaba` — preprint and estimates verified

- [arXiv:2603.29888v1](https://arxiv.org/abs/2603.29888) and the full paper.
- Design: four-week random assignment of 5,940 new Alibaba customer-service agents, 2.56 million
  chats. All agents had less than one year of tenure.
- Table 3 and the text report ITT reductions of 8.2% in issue-identification time and 1.1% in chat
  duration, improved subjective ratings, and a near-zero, insignificant effect on the objective
  three-day retrial rate. Treated agents used suggestions in 28.7% of chats on average.
- Heterogeneity estimates are IV-LATEs scaled to full usage, not ITTs. The top-quintile quality decline
  and longer shift-away time are reported, but the latter is a multitasking proxy and not an identified
  causal mediator.
- The manuscript labels it a preprint and does not generalise one occupation into a structural bound.

### Candidate design rejected: DeepSeek price expiry

- [DeepSeek-V3 release and price announcement](https://api-docs.deepseek.com/zh-cn/news/news1226/),
  26 December 2024.
- The announcement pre-announces a 45-day promotion ending 8 February 2025. However, the price change
  coincided closely with top-up suspension and capacity constraints, used different multipliers across
  token types, and creates timing issues between cash prepayment and accrued charges.
- The design was therefore removed from the manuscript and the BibTeX entry deleted. The identification
  agenda retains only a generic statement of the conditions under which a promotional expiry could be
  useful.

## Capital-expenditure sources

### `amazon2026capex`

- [Amazon investor release](https://ir.aboutamazon.com/news-release/news-release-details/2026/Amazon-com-Announces-Fourth-Quarter-Results/default.aspx),
  5 February 2026: about $200bn “across Amazon” in 2026. The release lists AI among several uses; it
  is not AI-only capex.

### `microsoft2026capex`

- [Microsoft FY2026 Q3 call](https://www.microsoft.com/en-us/investor/events/fy-2026/earnings-fy-2026-q3),
  29 April 2026: roughly $190bn calendar-2026 capex, including about $25bn attributed to higher
  component prices.

### `alphabet2026capex`

- [Alphabet investor presentation](https://blog.google/alphabet/investor-presentation-june-2026/),
  3 June 2026: $180--190bn 2026 capex, mostly technical infrastructure, but not a harmonised AI-only
  measure.

### `meta2026capex`

- [Meta Q1 2026 results](https://investor.atmeta.com/investor-news/press-release-details/2026/Meta-Reports-First-Quarter-2026-Results/default.aspx),
  29 April 2026: $125--145bn, explicitly including principal payments on finance leases.

### `sp2026capex`

- [S&P Global Ratings CreditWeek](https://www.spglobal.com/ratings/en/regulatory/article/creditweek-will-rising-capex-test-hyperscalers-credit-strength-s101685676),
  14 May 2026: about $750bn for Alphabet, Amazon, Meta, Microsoft, and Oracle.
- This is a separate analyst estimate for five firms, not a sum of the four company disclosures and
  not an AI-only estimate.

The four disclosed company figures sum mechanically to $695--725bn. The manuscript labels that sum
illustrative because accounting definitions differ and keeps it separate from S&P's five-firm
estimate.
