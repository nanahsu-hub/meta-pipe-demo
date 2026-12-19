# Decision Log — dmab-discontinuation-nma

## 2026-12-19 — Project start
- Topic imported from topic sheet row NMA-058 (sheet status VERIFIED_CLEAR, checked 2026-12-09).
- Preliminary analysis type: `nma_candidate` (5 transition regimens + control). Confirm at the screening gate.
- Stage 00 competitor scan: candidates file written (`competitor-scan/candidates.yaml`). Scan NOT yet run:
  PubMed (eutils.ncbi.nlm.nih.gov), PROSPERO (www.crd.york.ac.uk), INPLASY (inplasy.com) and OSF (api.osf.io)
  are blocked by this cloud session's network. Decision = UNKNOWN until the scan runs. No protocol writing before GO.
- Key-trial date for ZOLARMAB is a placeholder; verify against PubMed before relying on the "equivalent review" check.

## 2026-12-19 — Stage 00 competitor scan result: HOLD (manual decision)
- Network opened (PubMed, PROSPERO, INPLASY, OSF); all three registry positive controls OK.
- Tool decision: PENDING_REVIEW (open: CRD420261478592, CRD420251151695 — PROSPERO API returns titles only).
- Manual PROSPERO full-text search ("denosumab" AND "network meta-analysis") found a direct competitor the tool's
  title-based query missed (its title names no drug):
  - **CRD420261446477** (2026, Ongoing) — "Comparative effectiveness of denosumab continuation and post-denosumab
    treatment strategies for osteoporosis: a systematic review and network meta-analysis" → **overlap**.
- Further related ongoing/completed reviews: CRD420261539133 (sequential antiresorptive after Dmab, RCT MA),
  CRD420251166058 (sequential antiresorptive after Dmab, fracture), CRD420261420172 (completed, pharmacologic
  management after Dmab discontinuation), CRD420261478592, CRD420251151695; published PMID 42700089 (2026-09, pairwise).
- **Decision: HOLD_OR_REJECT.** Do not write the protocol as planned. Options: re-scope to a question the overlapping
  NMA does not cover, or drop NMA-058 and pick another topic.

## 2026-12-19 — Re-scope to zoledronate strategies × bone turnover (CTX), then re-scan
- Protocol drafts written for the re-scoped question (pico.yaml, eligibility.md, outcomes.md, search-plan.md);
  `make check-stage STAGE=01`: methods gate pass.
- PROSPERO: no registration with CTX/BTM as the primary outcome of a zoledronate-strategy comparison.
- Field-level PROSPERO probes of the two records left open:
  - **CRD420261478592** (2026, Ongoing): network meta-analysis; interventions bisphosphonates + romosozumab;
    "bone turnover markers" in the review question and outcomes; no "timing" term → **overlap** (BTM outcome).
  - **CRD420251151695** (2025, Ongoing): network meta-analysis; zoledronate, alendronate, romosozumab, timing;
    BMD + fracture; no BTM terms → **overlap** (zoledronate timing).
- Together with CRD420261446477 (NMA, bisphosphonate timing/dose, BMD + fracture), three ongoing NMAs cover this
  network. The re-scoped niche is only "zoledronate timing × CTX as primary outcome".
- **Tool decision: HOLD_OR_REJECT.** Recommendation to the user: drop NMA-058; at most a narrow pairwise/
  dose-timing analysis of ZOL RCTs with CTX as primary, accepting high reviewer-overlap risk.

## 2026-12-19 — User decision: proceed with the narrowed scope
- User accepted the overlap risk (CRD420261446477, CRD420261478592, CRD420251151695) and chose to continue.
- Scope: zoledronate strategies after denosumab, CTX at 12 months as primary outcome; RCTs only.
- Analysis type stays `nma_candidate`; pairwise (ZOL vs comparator, with timing as subgroup/meta-regression) is the
  pre-specified fallback if the network is disconnected at the screening gate.
- Discussion must state how this review differs from the three ongoing NMAs.

## 2026-12-19 — Stage 03 title/abstract screening (PubMed round-01)
- Dual AI review (claude backend, 2 independent passes): 472 records, agreement 98.5%, **kappa 0.883**.
- 7 disagreements and 5 agreed-"maybe" reviews/protocols adjudicated by a third (AI) reviewer under the protocol
  (reviews and protocols excluded, listed for reference-list checking). Final: **24 to full text**, 448 excluded.
- Reference lists to hand-search: PMIDs 43208028, 42700089, 43140585, 38654732, 37016189, 32492050.
- Stage assertions: 03 PASS; 02 FAIL by design until Scopus is run via run_multi_db_search.py + search_audit.py.

## 2026-12-19 — Stage 04b full-text screening, batch 1 (10 PMC full texts)
- 10 full texts from PubMed Central (JATS XML → text, tables kept); 14 PDFs pending (8 open access, 6 library).
- ai_screen.py extended: reads .txt/.md full texts directly; manifest retrieval_status=pending defers a record
  (not screened, not counted as not-retrieved).
- Dual AI full-text review: 1 include (39527056 Lee 2024 DST RCT), 8 excluded (4 after third-reviewer code
  adjudication: S1/P1), 1 pending: **42366269 Ferrari 2026** — labelled randomised but allocation was
  "sequential allocation 1:1:1 according to the enrollment sequence" (quasi-randomised) plus a self-allocated
  OBS-BPs group. Awaiting user decision on quasi-randomised trials (protocol not yet registered, so an amendment
  is still prospective).
- Note: CARD sub-study (41143157) excluded C1 (alendronate vs raloxifene; raloxifene is not a node). The main CARD
  papers (37798320, 39112628) will likely fail the same rule → the ORAL_BP node may have no eligible trial.

## 2026-12-19 — Protocol amendment: quasi-randomised trials (user decision)
- Before registration: quasi-randomised trials are eligible. Only quasi-randomly allocated arms are used;
  self-selected arms excluded. RoB 2 domain 1 = high; pre-specified sensitivity analysis excluding them.
- Trigger: 42366269 Ferrari 2026 (6M / 9M / OBS arms by enrolment sequence) → **included** (OBS-BPs arm excluded).
- Updated: eligibility.md, pico.yaml (study_types.include, analysis_plan.timepoints.sensitivity_analyses).
- Full-text includes so far: 39527056 (Lee 2024), 42366269 (Ferrari 2026).

## 2026-12-19 — CLASSROOM PRACTICE RUN: Stages 05-08 on 2 trials (user request)
- User asked to continue past Stage 04 with the 2 included trials for teaching; 14 full texts still pending.
- Stage 05: single AI extractor, every number quoted verbatim and machine-checked against the text
  (dual extraction NOT done). Assertions 05 PASS.
- Stage 06: R 4.3.3 + metafor 4.4 (Ubuntu packages; netmeta/meta not available offline from CRAN). ROM from
  median/IQR (Wan 2014; sensitivity Luo/Wan). Line network DMAB_CONT-ZOL6-ZOL_DELAY, reference ZOL6 (NO_TX absent).
  Methods gate 06 PASS (evidence profile + harms table).
- Stage 08: RoB 2 (single AI reviewer) and CINeMA-style certainty: all CTX comparisons very low. Assertions 08 PASS.
- All outputs are labelled PRACTICE RUN and are not the review's findings.
