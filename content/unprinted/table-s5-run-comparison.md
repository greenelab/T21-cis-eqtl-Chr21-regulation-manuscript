<!-- Not printed (user, 2026-12-07): Supplementary Table S5 as it stood in
content/91.supplement.md, kept for reference. Manubot reads only
content/[0-9]*.md and build/split_content.py only content/*.md, so no build
includes this file. To print it again, put the block back at the end of the
"Supplementary tables" section and restore the Table S5 citations. The
pipeline writes the same comparison (T21-eQTL scripts/23_run_performance.R). -->

::: {style="font-size: 0.8em; break-inside: avoid; page-break-inside: avoid"}
| Covariates | Call set | Reference | Test | Deviating, detected / tested | Tested, not detected | No variant to test | Expected dosage, detected / tested | Fisher p |
|---|---|---|---|---|---|---|---|---|
| None | Octopus | GTEx | Permutation | 14 / 20 | *AF165147.1*, *BACE2*, *OLIG2*, *PAXBP1-AS1*, *RBM11*, *TEKT4P2* | *AP001610.2*, *ERG*, *ZBTB21* | 53 / 98 | 0.22 |
| Adjusted | Octopus | GTEx | Permutation | 8 / 10 | *BACE2*, *OLIG2* | *AP000282.1*, *ATP5PF*, *RUNX1* | 59 / 99 | 0.31 |
| Adjusted + PCs | Octopus | GTEx | Permutation | 8 / 10 | *BACE2*, *OLIG2* | *AP000282.1*, *ATP5PF*, *RUNX1* | 60 / 99 | 0.31 |
| Adjusted + PCs | Octopus | GTEx | tensorQTL | 8 / 10 | *BACE2*, *OLIG2* | *AP000282.1*, *ATP5PF*, *RUNX1* | 62 / 99 | 0.49 |
| Adjusted + PCs | GATK, unmasked | GTEx | Permutation | 8 / 10 | *BACE2*, *OLIG2* | *AP000282.1*, *ATP5PF*, *RUNX1* | 58 / 99 | 0.31 |
| Adjusted + PCs | GATK, unmasked | GTEx | tensorQTL | 8 / 10 | *BACE2*, *OLIG2* | *AP000282.1*, *ATP5PF*, *RUNX1* | 63 / 99 | 0.49 |
| Adjusted + PCs | GATK, GQ/DP masked | GTEx | Permutation | 7 / 10 | *ABCC13*, *BACE2*, *OLIG2* | *AP000282.1*, *ATP5PF*, *RUNX1* | 57 / 98 | 0.52 |
| Adjusted + PCs | GATK, GQ/DP masked | GTEx | tensorQTL | 7 / 10 | *ABCC13*, *BACE2*, *OLIG2* | *AP000282.1*, *ATP5PF*, *RUNX1* | 59 / 98 | 0.74 |
| Adjusted + PCs | GATK, unmasked | eQTLGen | Permutation | 8 / 11 | *ABCC13*, *OLIG2*, *RUNX1* | *AP000282.1*, *ATP5PF* | 48 / 117 | 0.057 |
| Adjusted + PCs | GATK, unmasked | eQTLGen | tensorQTL | 8 / 11 | *ABCC13*, *OLIG2*, *RUNX1* | *AP000282.1*, *ATP5PF* | 46 / 117 | 0.052 |
| Adjusted + PCs | GATK, GQ/DP masked | eQTLGen | Permutation | 8 / 11 | *ABCC13*, *OLIG2*, *RUNX1* | *AP000282.1*, *ATP5PF* | 46 / 117 | 0.052 |
| Adjusted + PCs | GATK, GQ/DP masked | eQTLGen | tensorQTL (primary) | 8 / 11 | *ABCC13*, *OLIG2*, *RUNX1* | *AP000282.1*, *ATP5PF* | 47 / 117 | 0.054 |

Table: The gene-level *cis*-eQTL test across covariate models, call sets, eQTL references (GTEx v10 whole blood, variants at p ≤ 10^−4^; eQTLGen phase I blood, significant *cis*-eQTLs), and gene-level tests (permutation, 1,000 shuffles; tensorQTL, beta-approximated from 10,000 permutations). A *cis*-eQTL is detected at q < 0.05, with the Benjamini-Hochberg procedure applied within each gene set. Fisher p compares the detection rate of the deviating genes with that of the expected-dosage genes. The unadjusted analysis has 23 deviating genes; the adjusted analyses have the same 13. {#tbl:s5-run-comparison tag="S5"}
:::
