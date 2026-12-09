<!-- Not printed (user, 2026-12-07): the karyotype x cell-fraction interaction
model, taken out of the paper. Every passage that used it is kept below
verbatim as it stood in content/, with its location. Manubot reads only
content/[0-9]*.md and build/split_content.py only content/*.md, so no build
includes this file. The pipeline run is T21-eQTL config/runs/adjusted_interaction.R
(results/runs/adjusted_interaction/; docs/decisions.md, "Karyotype x
composition interaction run (2026-10-06)"). To print it again, restore each
passage at its location and the Interaction column of Table S3. -->

## content/04.results.md (paragraph after Figure 2, sentence 5)

The deviations of *OLIG2* (MIM: 606386), *BACE2* (MIM: 605668), *OLIG1* (MIM: 606385), and *RUNX1* (MIM: 151385) were the most robust to the choice of covariate model (Supplement C, Figure {@fig:s3-comparison}, and Table {@tbl:s3-model-comparison}).

## content/05.discussion.md (OLIG2 paragraph, last sentence)

Its T21 effect relative to GTEx (−0.34) is within the range of matched expected-dosage eGenes in GTEx that were also not detected, and its deviation is among the most robust to the choice of covariate model (Supplement C).

## content/05.discussion.md (limitations, covariate paragraph, sentence 4)

*OLIG2* and *BACE2* deviate in all tested models.

## content/91.supplement.md, Supplement C (second paragraph)

The adjusted model assumes that each cell fraction affects expression in the same way in T21 and D21.
An interaction model, with a karyotype × cell-fraction interaction, raised the standard error of the T21 effect by a median of 1.76-fold for every HSA21 gene.
We compared effect estimates rather than significance across the three models (Table {@tbl:s3-model-comparison}).
Four genes deviated under both the adjusted and the interaction models, all lower than expected: *OLIG2*, *BACE2*, *OLIG1*, and *RUNX1*.
*OLIG2* and *BACE2* also deviated without adjustment.
*OLIG1* and *RUNX1* were lower than expected without adjustment as well, but below the magnitude cut.
Five genes kept similar estimates under the interaction model but lost significance: *YBEY*, *ADAMTS1*, *ABCC13*, *AP000282.1*, and *COL6A2*, which also fell just below the magnitude cut.
The estimates for *KCNE1* and *PCBP3* shrank by about a third.
The estimates for *CBR3* and *ATP5PF* disappeared, and neither gene deviated without adjustment, so their deviations depend on the assumption that composition relates to expression alike in both groups.
None of the six genes higher than expected deviated under the interaction model, and no gene outside the 13 began to deviate.
*OLIG1*, *OLIG2*, and *AP000282.1* lie within 60 kb of each other and their expression is correlated (Supplement D), so the four most robust genes may reflect three independent deviations.

## content/91.supplement.md, Supplementary Table S3 (with the Interaction column)

::: {style="font-size: 0.9em; break-inside: avoid; page-break-inside: avoid"}
| Gene | Direction | Unadjusted | Adjusted | Interaction |
|:--|:--|:--|:--|:--|
| *OLIG2* | Lower | **−1.19 (−1.44, −0.94)** | **−2.18 (−2.63, −1.72)** | **−2.65 (−3.43, −1.88)** |
| *BACE2* | Lower | **−0.43 (−0.56, −0.30)** | **−0.58 (−0.79, −0.36)** | **−0.89 (−1.27, −0.51)** |
| *OLIG1* | Lower | −0.36 (−0.50, −0.23) | **−0.76 (−0.99, −0.52)** | **−0.97 (−1.37, −0.56)** |
| *RUNX1* | Lower | −0.31 (−0.37, −0.26) | **−0.43 (−0.53, −0.33)** | **−0.42 (−0.60, −0.25)** |
| *YBEY* | Higher | **0.50 (0.40, 0.59)** | **0.47 (0.30, 0.64)** | 0.49 (0.18, 0.79) |
| *ADAMTS1* | Higher | 0.21 (0.02, 0.39) | **0.48 (0.22, 0.73)** | 0.51 (0.06, 0.97) |
| *ABCC13* | Higher | **1.45 (1.17, 1.73)** | **1.01 (0.49, 1.52)** | 0.83 (−0.08, 1.73) |
| *AP000282.1* | Lower | −0.27 (−0.43, −0.11) | **−0.70 (−0.99, −0.42)** | −0.87 (−1.37, −0.37) |
| *COL6A2* | Higher | **0.56 (0.41, 0.71)** | **0.42 (0.19, 0.64)** | 0.38 (−0.01, 0.77) |
| *KCNE1* | Lower | −0.38 (−0.52, −0.24) | **−0.50 (−0.72, −0.28)** | −0.36 (−0.74, 0.03) |
| *PCBP3* | Lower | **−0.43 (−0.57, −0.29)** | **−0.50 (−0.76, −0.25)** | −0.31 (−0.75, 0.14) |
| *CBR3* | Higher | 0.10 (−0.05, 0.25) | **0.53 (0.27, 0.78)** | 0.00 (−0.43, 0.44) |
| *ATP5PF* | Higher | 0.27 (0.13, 0.41) | **0.48 (0.22, 0.74)** | 0.19 (−0.24, 0.62) |

Table: Ploidy-corrected log~2~ fold change (95% CI) of the 13 deviating genes under the unadjusted, adjusted (primary), and karyotype × cell-fraction interaction models. Bold estimates deviate in that model (adjusted p < 0.01 and a fold change of at least 1.33 in either direction). Genes are ordered from the most to the least robust. {#tbl:s3-model-comparison tag="S3"}
:::

## content/91.supplement.md, Methods, Sensitivity analysis (sentences 2–4)

Additionally, we refit the adjusted model with an interaction between karyotype and each of the 19 cell fractions.
The fractions were centered, so the karyotype effect is the T21 effect at the cohort-mean composition.
The interaction terms widened the standard error of the karyotype effect by a median of 1.76-fold for HSA21 genes, so we compared effect estimates rather than significance across the models (Supplement C, Table {@tbl:s3-model-comparison}).
