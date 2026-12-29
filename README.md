# How recruitment changes the apparent frequency of an MRI sign

Can a finding appear more common even when nobody's scan changes? In this worked example, all 160 positive scans stay in the sample. Keeping only half of the 160 negative scans raises the observed frequency from **50.0% to 66.7%**.

![Selection scenarios with 160 positive scans retained](preview.svg)

## Why this matters

In a review of neuronal intranuclear inclusion disease (NIID), one question is whether a distinctive sign on diffusion-weighted MRI influenced which cases entered a study. This example isolates that selection effect using four fictional sites. It operates on counts, without processing images or estimating clinical diagnostic accuracy.

## Run the example

With base R installed, run both commands from the repository root.

```sh
Rscript tests/check.R
Rscript run.R
```

The first command checks known answers and invalid inputs. The second writes three CSV files and a PDF chart to `results/`. The preview above is a static illustration of four scenarios. The PDF plots the full sequence of retention fractions.

## Three checks on the denominator

| Question | Calculation | Worked example |
| --- | --- | --- |
| What if negative scans enter less often? | Divide positives by positives plus the retained fraction of negatives. | Retaining 25% of negatives gives 160 / 200 = 80%. |
| What if a report omits the finding? | Assign all 80 unknowns first to negative, then to positive, using all 400 records. | The possible range is 40–60%. These are extreme assumptions, not a confidence interval. |
| Does one site drive the estimate? | Recalculate the assessed proportion after omitting each site in turn. | Estimates range from 43.3% to 56.7%. |

[Input counts](data/cohorts.csv) have one row per site. Positive and negative are explicit assessments. Unreported records stay out of the assessed denominator. The analysis combines counts across sites, so larger sites carry more weight.

## Explore a change

In a local copy, increase site A's unreported count from 20 to 60. Predict which outputs will change before rerunning `run.R`. The selection curve stays fixed because assessed counts are unchanged. The bounds widen. Restore the original CSV before running the fixed-example tests again.

## Scope and credits

Shervin Shoureshi contributed the research context from undergraduate work on NIID literature screening, data extraction and imaging synthesis. ChatGPT generated the standalone R implementation, synthetic counts, checks, illustration and documentation. This educational project uses no patient records, unpublished results or source articles. Its numbers are illustrative and do not estimate NIID prevalence, sensitivity or specificity.
