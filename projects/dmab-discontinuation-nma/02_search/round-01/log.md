# Search log — round-01 (2026-12-19)

| Database | Status | Records | Notes |
|---|---|---|---|
| PubMed | complete | 472 | query in `queries.txt` [pubmed]; Cochrane HSSS RCT filter; 8/8 known sentinel trials retrieved |
| Scopus | BLOCKED | — | key reaches api.elsevier.com but returns AUTHENTICATION_ERROR "Requestor configuration settings insufficient" — needs institutional access (Insttoken or institution network) |
| Cochrane CENTRAL | not run | — | manual export by a person (licence bars automated/AI access); import with `import_export.py --source central` |
| ClinicalTrials.gov / ICTRP | not run | — | to do |

Sentinel trials checked: 32534221, 33386953, 33813753, 33978745, 34568375, 42366269, 36543965, 42786015.

## Dedupe and abstract enrichment (2026-12-19)
- `results.bib` = PubMed only (Scopus pending institutional token). `dedupe.bib`: 472 → 472 (0 collisions).
- `enrich_abstracts.py`: 471/472 with abstract (pubmed 465, openalex 6, unavailable 1) → `03_screening/enriched.csv`.
- **Proceeding to Stage 03 on PubMed only, by user decision.** Scopus must be searched, merged and the new
  records screened (round-02) before submission; PubMed + Scopus is the pipeline minimum.
