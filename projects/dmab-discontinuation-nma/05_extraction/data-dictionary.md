# Data dictionary — 05_extraction/extraction.csv (arm-level, long format)

| Column | Meaning |
|---|---|
| study_id / record_id / pmid | Trial label; screening RecordID; PubMed ID |
| arm_label / node | Arm as reported; network node (pico.yaml) |
| arm_n | Participants contributing to the outcome (see notes for assumptions) |
| outcome / unit | CTX (ng/L), P1NP (ng/mL), LS/TH BMD % change, vertebral_fracture (patients) |
| timepoint_label | Time point as reported |
| weeks_since_last_dmab | Time since the last denosumab injection (protocol time zero), in weeks |
| window | Protocol window (12mo: 39-65 wk, 24mo: 78-117 wk); blank = not assignable |
| stat_type | median_iqr or events |
| median, q1, q3 | Median and interquartile range |
| events | Patients with the event |
| source_locator / source_quote | Where in the paper, and the verbatim text or table row |
| notes | Conversions and assumptions |
