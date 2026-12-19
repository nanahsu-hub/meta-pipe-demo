# Extraction log — CLASSROOM PRACTICE RUN (2 of 24 candidate reports)

**Status:** preliminary practice extraction on the 2 trials included so far (14 full texts still pending).
Results are for teaching the pipeline only and must not be read as the review's findings.

- Extractor: AI (single extractor, verified against the full text by exact-quote matching). The protocol's
  dual independent extraction has NOT been done for this practice run.
- Sources: PubMed Central full text (JATS XML → `04_fulltext/text/<pmid>.txt`). Supplements not available.

## Conversions and assumptions
1. Lee 2024 CTX reported in ng/mL → ×1000 to ng/L (Ferrari reports ng/L).
2. Lee 2024 time point: outcomes "1 year after randomisation"; zoledronate was given 6 months after the last
   denosumab dose, i.e. at randomisation → ~18 months (78 weeks) after the last injection → protocol 24-mo window.
   No CTX value at 12 months after the last injection is reported in the text (only in Figure 3, not extractable).
3. Ferrari 2026 time points are "months after first Zol": 6M group 6/12 mo post-Zol = 52/78 weeks after the last
   injection; 9M group = 65/91 weeks. Window 24mo tie (9M: 91 vs 117 weeks, both 13 weeks from target 104):
   the 12-month post-Zol value (91 wk) was chosen so both Ferrari arms have the same post-Zol interval.
4. Ferrari OBS arm (Zol when CTX > 644 ng/L or BMD loss ≥5%; first Zol 1.1-26.2 months post-baseline) maps to
   node ZOL_DELAY but has no fixed time since the last injection → excluded from time-point analyses.
5. Ferrari self-allocated OBS-BPs arm not extracted (excluded by the quasi-randomisation amendment).
6. Arm sizes: Lee ZOL = 73 completers (stated); Lee group A = 25 (randomised; completers not stated);
   Ferrari = allocated n (drop-outs not attributed to arms).
7. Medians/IQR → means/SDs for ratio-of-means pooling (Wan et al. 2014: mean ≈ (q1+m+q3)/3, SD ≈ (q3−q1)/1.35),
   done in 06_analysis; CTX distributions are skewed, so this is an approximation (sensitivity: ratio of medians).
8. Lee vertebral fractures: "Three vertebral fractures … in group ZOL" read as 3 patients.
9. Not extractable from text: Ferrari BMD IQRs and arm-level acute-phase reactions (flu-like syndrome 34.1% of all
   patients, not by arm); Lee acute-phase reactions not reported.

## Network for this practice run
DMAB_CONT —(Lee 2024)— ZOL6 —(Ferrari 2026)— ZOL_DELAY. No NO_TX arm in either trial, so the protocol reference
(NO_TX) is absent; ZOL6 is used as the reference node for this run.
