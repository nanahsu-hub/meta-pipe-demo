# Evidence profile vs ZOL6

Effect measure: ROM; MID 1.3. A treatment is 'mostly indirect' when under 50% of its estimate comes from direct trials.

| Treatment | Effect (95% CI) | Direct trials | % direct | Restricted populations | Against MID | Flags |
|---|---|---|---|---|---|---|
| DMAB_CONT | 0.78 (0.59 to 1.04) | 1 | 100 |  | point estimate below MID; CI includes null | only 1 direct trial; below MID |
| ZOL_DELAY | 1.02 (0.74 to 1.42) | 1 | 100 |  | point estimate below MID; CI includes null | only 1 direct trial; below MID |

## How to use this

- **No direct trial / mostly indirect**: the estimate depends on transitivity. Consider downgrading for indirectness or intransitivity (CINeMA), and say it in the results, e.g. "68% of this estimate came from indirect comparisons and two trials compared it directly with usual care".
- **Few direct trials**: check the direct estimate alone (netsplit) and whether it agrees with the indirect one.
- **Restricted populations**: if many of a treatment's trials enrolled one population (e.g. diabetes only), its estimate may not apply to everyone; run a sensitivity analysis without them or a meta-regression on the column.
- **Below MID**: an effect that is statistically clear but smaller than patients notice. Before calling a treatment ineffective, check when it was measured (`select_timepoints.py` timing report): a fast-acting treatment measured at the end of a window can look smaller than it is.
