# Manuscript Outline & Checklist — dmab-discontinuation-nma

> **CLASSROOM PRACTICE RUN.** Built on 2 of 24 candidate trials (14 full texts pending, Scopus not yet searched).
> The outline is a teaching exercise in structure and reporting; its numbers are not the review's findings.

## 1. Project Info
- **Title (working):** Zoledronate transition strategies and bone turnover rebound after denosumab discontinuation: a systematic review and network meta-analysis of randomised trials (practice run)
- **Target journal (practice):** Osteoporosis International (original article); word and reference limits to confirm against the current author guidelines before writing.
- **Registration:** PROSPERO pending (protocol amended 2026-12-19 to admit quasi-randomised trials, before registration).
- **Reporting:** PRISMA 2020 + PRISMA-NMA; certainty CINeMA; RoB 2.

## 2. Key Messages
1. After stopping denosumab, the bone turnover rebound measured by serum CTX was not clearly prevented by a single zoledronate infusion at 6 months in the trials analysed so far (C02, C03).
2. Delaying zoledronate to 9 months, or until CTX rises, gave CTX levels similar to infusion at 6 months once measured at the same time after the infusion, but the arms were measured at different times since the last injection (C01, C03).
3. Lumbar spine BMD fell more with zoledronate at 6 months than with continued denosumab in the one randomised trial (C05); total hip BMD was similar (C06).
4. All CTX evidence is of very low certainty: one small trial per comparison, one of them quasi-randomised, and no untreated comparator.
5. Comparing timing strategies needs trials that fix CTX measurement to time since the last denosumab injection.

## 3. Narrative Arc
1. **Hook:** Stopping denosumab triggers a rebound in bone resorption that can cause multiple vertebral fractures.
2. **Gap:** Bisphosphonate transition is recommended, but which zoledronate schedule best suppresses the rebound is unclear, and three ongoing network meta-analyses focus on BMD and fractures rather than turnover markers.
3. **Approach:** Systematic review and network meta-analysis of randomised and quasi-randomised trials, with CTX at fixed windows after the last injection as the primary outcome.
4. **Finding:** In two trials, no zoledronate strategy clearly kept CTX at the level seen with continued denosumab, and timing made little difference after the infusion.
5. **Significance:** Bone turnover rebound appears only partly blunted by one infusion, which supports CTX-guided repeat dosing.
6. **Bottom line:** Evidence is very low certainty; trials with CTX timed from the last injection are needed.

## 4. Section Outlines

### 4.1 Abstract (~250 words, structured)
| Element | Content |
|---|---|
| Purpose | Compare zoledronate transition strategies after denosumab discontinuation on CTX rebound |
| Methods | PubMed (Scopus pending), RCTs + quasi-RCTs, ratio of means (ROM) from medians/IQR, common-effect NMA (metafor), RoB 2, CINeMA |
| Results | 472 records, 24 full texts sought, 10 assessed, 2 trials included (n=121 analysed). CTX 24-mo window: DMAB_CONT vs ZOL6 ROM 0.78 (0.59-1.05); ZOL_DELAY vs ZOL6 1.02 (0.74-1.42); indirect ZOL_DELAY vs DMAB_CONT 1.30 (0.84-2.01). LS BMD MD −2.34 pp (−4.33 to −0.34) for ZOL6 vs DMAB_CONT |
| Conclusion | Very low certainty; no strategy clearly prevents the CTX rebound; timing fixed to the last injection needed |

### 4.2 Introduction (~450 words, 3 paragraphs)
1. Denosumab offset effect and rebound vertebral fractures (cite FREEDOM post hoc analysis, PMID 36088628).
2. Zoledronate as transition therapy; uncertainty on timing (6 mo vs 9 mo vs CTX-triggered) — cite Anastasilakis 2021 (PMID 33386953) and Sølling 2023 (PMID 36543965) as examples of timing trials (cited, not yet included: full texts pending).
3. Gap and aim: existing review (PMID 42700089) pooled potent bisphosphonates vs none for fractures; ongoing NMAs (CRD420261446477, CRD420261478592, CRD420251151695) target BMD/fracture; this review targets CTX at fixed windows.

### 4.3 Methods (~900 words)
- **Eligibility:** adults stopping denosumab 60 mg q6mo; RCTs and quasi-RCTs (amendment); nodes ZOL6, ZOL_DELAY, ZOL_REPEAT, ORAL_BP, NO_TX, DMAB_CONT.
- **Search:** PubMed 2026-12-19 (472 records; Cochrane HSSS filter); Scopus pending institutional token; CENTRAL manual export planned.
- **Selection:** dual independent AI screening (kappa 0.883), third-reviewer adjudication; full-text dual AI review.
- **Extraction:** arm-level, verbatim source quote per number; time zero = last denosumab injection; windows 12 mo (39-65 wk) and 24 mo (78-117 wk), closest-to-target rule.
- **Statistics:** ROM on the log scale from medians/IQR (Wan 2014), sensitivity Luo/Wan; common-effect contrast-based NMA in metafor 4.4 (R 4.3.3); MD for BMD; RR with 0.5 correction for fractures; inconsistency not assessable (no closed loops).
- **Sensitivity:** n-weighted conversion; excluding quasi-RCTs. **Certainty:** CINeMA domains; MID ROM 1.30 (to verify).

### 4.4 Results (~800 words)
#### Study selection
472 records → 448 excluded at title/abstract → 24 full texts sought → 14 awaiting retrieval → 10 assessed → 8 excluded (single-arm or non-randomised design 4; ineligible comparator 2; ineligible population 2) → 2 included.
#### Study characteristics
Lee 2024 (Taiwan, RCT, n=101 randomised, denosumab median 2.0 y, 97-100% prior fracture, DMAB_CONT vs ZOL6); Ferrari 2026 (Switzerland, quasi-RCT, n=34 in eligible arms, denosumab mean 4.9 y, T-score > −2.0, ZOL6 vs ZOL_DELAY [9 mo and CTX-triggered]).
#### Risk of bias
Lee: some concerns (open-label, positive control); Ferrari: high (quasi-random allocation).
#### Quantitative results — one block per outcome
- **CTX, 12-mo window (primary)** — C01: ZOL_DELAY vs ZOL6 ROM 1.19 (0.81-1.75), Ferrari only; source 06_analysis/tables/practice_results.csv.
- **CTX, 24-mo window (network)** — C02, C03, C04; Figure 2 (forest), Figure 1 (network).
- **LS / TH BMD** — C05, C06 (Lee only).
- **Vertebral fracture** — C07; Ferrari zero events.
- p-values and I² not reported: one trial per comparison.
#### Subgroup analyses
Not possible (one trial per comparison); Lee reports larger LS BMD loss with ≥3 years of denosumab (narrative).
#### Sensitivity analyses
C08 (conversion method) and C09 (excluding quasi-RCT) — conclusions unchanged.
#### Publication bias
Not assessable (2 trials); ROB-MEN narrative: 14 pending reports.

### 4.5 Discussion (~1,200 words)
#### Principal findings
1. One zoledronate infusion at 6 months did not clearly hold CTX at the level of continued denosumab (C02).
2. Infusion timing (6 vs 9 months / CTX-triggered) made little difference to CTX measured at the same interval after infusion (C03).
3. Lumbar spine BMD fell more after zoledronate than with continued denosumab (C05), with no clear hip difference (C06).
#### Topic-specific interpretation
- **Time zero matters:** Ferrari reports CTX from the infusion, so the delayed arm is measured 13 weeks later after the last injection; post-infusion equivalence does not mean equal rebound exposure (Ferrari pre-Zol CTX 790-876 ng/L in delayed arms vs 88 ng/L at 6 months). Implication: future trials should report CTX from the last injection.
- **Repeat dosing:** most Ferrari participants needed ≥2 infusions under CTX-triggered re-treatment, so the estimand is a treatment policy, not a single infusion.
#### Comparison with prior work
- Shah 2026 (PMID 42700089): potent bisphosphonates vs no therapy reduced vertebral fractures (mostly observational; fracture outcome) — our CTX focus is complementary.
- Fassio 2024 meta-analysis of sequential treatment RCTs (PMID 38654732) — to compare once read.
- Ongoing NMAs (CRD420261446477, CRD420261478592, CRD420251151695) — state the difference in outcome and time-zero definition.
#### Limitations
- Study level: small trials; Ferrari quasi-randomised; open-label designs.
- Review level: practice run on 2 of 24 candidate reports; Scopus not searched; single AI extractor without dual extraction.
- Outcome level: CTX medians/IQR from skewed data converted to means; different time zero between trials.
- Statistical: one trial per comparison — no heterogeneity or inconsistency assessment; common-effect model only.
#### Implications and future research
- Clinical: (1) do not assume one infusion prevents the rebound; (2) monitor CTX after transition; (3) consider early infusion when monitoring is not feasible.
- Research: (1) RCTs of CTX-guided repeat zoledronate vs fixed single dose; (2) CTX reported at fixed intervals from the last injection; (3) individual-participant data pooling of the timing trials.
#### Conclusions
In two small trials, no zoledronate transition strategy clearly prevented the CTX rebound after denosumab discontinuation, and timing made little difference after infusion. Certainty is very low; trials with CTX timed from the last injection are needed.

## 5. Tables & Figures Plan
### Main Tables
- Table 1: Characteristics of included trials (05_extraction/extraction.csv, papers' Table 1).
- Table 2: CTX and BMD estimates with CINeMA certainty (06_analysis/tables/practice_results.csv + 08_reviews/grade_summary.csv).
- Table 3: Harms (06_analysis/tables/harms_summary.csv).
### Supplementary Tables
- S1 search strategy (02_search/round-01/queries.txt); S2 excluded full texts with reasons (04_fulltext/fulltext_decisions.csv); S3 sensitivity analyses; S4 RoB 2 (08_reviews/rob2.csv); S5 evidence profile (06_analysis/tables/evidence_profile.csv).
### Main Figures
- Figure 1: PRISMA flow (to generate). Figure 2: network graph (06_analysis/figures/network_graph.png). Figure 3: forest plot CTX 24-mo window (06_analysis/figures/forest_ctx_24mo.png).
### Supplementary Figures
- None planned for the practice run.

## 6. References Plan
lee2024 (PMID 39527056), ferrari2026 (42366269), cosman2022 (36088628), anastasilakis2021 (33386953), solling2023 (36543965), shah2026 (42700089), fassio2024 (38654732), wan2014 (method), luo2018 (method), viechtbauer2010 (metafor), nikolakopoulou2020 (CINeMA), sterne2019 (RoB 2), page2021 (PRISMA 2020), hutton2015 (PRISMA-NMA). Method references to be verified in PubMed before use.

## 7. Word Count Targets
Abstract 250 · Introduction 450 · Methods 900 · Results 800 · Discussion 1,200 · total ~3,600 (to confirm with journal limits).

## 8. Supplementary Materials Plan
Search strategies, PRISMA 2020 + PRISMA-NMA checklists, S1-S5 tables above, analysis code (06_analysis/practice_analysis.R), extraction with source quotes.

## 9. Pre-Writing Readiness Gate
### Data readiness
- [x] Extraction complete for included trials, with source quotes (A05 PASS)
- [x] Analysis outputs present (06 methods gate PASS)
### Figures readiness
- [x] Network graph and forest plot at 300 dpi
- [ ] PRISMA flow diagram (to generate in Phase 2)
### Tables readiness
- [x] Results, harms, RoB, certainty tables present
### References readiness
- [ ] BibTeX file to build from PMIDs; method references to verify
### Outline completeness
- [x] No unfilled placeholders; ≥3 principal findings; ≥2 prior works; limitations at all four levels; ≥3 clinical and ≥3 research implications
### User approval
- [ ] Awaiting user approval

## 10. Cross-Section Consistency Checks (verify after writing)
- Abstract numbers = result_claims.csv = Table 2; certainty wording matches CINeMA (very low → "may"/"uncertain" language only); PRISMA counts consistent across Abstract, Results and Figure 1; "practice run" label on title page and every table.
