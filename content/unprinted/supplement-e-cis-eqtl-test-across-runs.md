<!-- Not printed (user, 2026-12-07): Supplement E, the cis-eQTL test across
call sets, references, and gene-level tests, as it stood in
content/91.supplement.md, with every sentence that pointed to it or relied on
it. Manubot reads only content/[0-9]*.md and build/split_content.py only
content/*.md, so no build includes this file. Supplement F (genotype
structure) was relabeled Supplement E. To print this again, put the section
back before "Genotype structure in the within-T21 eQTL tests", relabel that
section F, and restore the sentences below. Table S5
(content/unprinted/table-s5-run-comparison.md) tabulates the same runs. -->

## content/91.supplement.md, Supplementary notes

#### Supplement E: The *cis*-eQTL test across call sets, references, and tests
The primary analysis uses the GATK joint calls with genotypes of low quality or depth masked, eQTLGen variants, and tensorQTL.
We repeated the test with the other call sets, references, and gene-level tests, and without covariate adjustment.
Across the adjusted analyses, the calls changed for three genes only: *ABCC13* was detected with GTEx variants on the Octopus and the unmasked GATK calls, but not after masking or with eQTLGen variants; *BACE2* was detected with eQTLGen variants only; and *RUNX1* could be tested with eQTLGen variants only.
At *ABCC13*, masking removed 7% to 8% of the T21 genotypes with one or two alternate copies, against 0.5% or less of the homozygous genotypes (5% to 6% of the heterozygous genotypes at the other deviating genes).
Its strongest variant with GTEx variants lost 17 participants, and its association weakened (p = 0.0004 to 0.001) exactly as much as dropping the same participants from the unmasked calls weakened it.
The two gene-level tests gave the same call for every deviating gene in every analysis.

## content/91.supplement.md, Supplement C (first sentence, as it stood)

Running the identical pipeline without covariate adjustment and without excluding mosaic participants (397 participants: 302 T21, 95 D21) identified 23 deviating genes (10 higher, 13 lower) rather than 13, and, with GTEx variants, the Octopus calls, and the permutation test, detected a *cis*-eQTL for 14 of 20 testable genes rather than 8 of 10 in the adjusted analysis with the same variants, calls, and test.

## content/91.supplement.md, Methods, Ploidy-aware variant calling (last sentence)

Results with the Octopus calls, and with an earlier release of the GATK joint calls without genotype masking, are given in Supplement E.

## content/91.supplement.md, Methods, *cis*-eQTL association testing (last sentence)

A permutation test with 1,000 shuffles of the covariate-adjusted expression gave the same call for every deviating gene (Supplement E).

## content/91.supplement.md, Methods, *cis*-eQTL comparisons (expected-dosage test, as it stood)

We applied the identical test (same variant selection, participants, covariates, and permutations) to every expected-dosage gene with a variant to test, with eQTLGen and with GTEx variants, adjusting for multiple testing across those genes.

## content/91.supplement.md, Methods, *cis*-eQTL comparisons (power simulation, as it stood)

To estimate the power of the test for each tested deviating gene, we permuted its expression across participants, added an allelic effect at its GTEx lead variant (for *RUNX1*, whose GTEx lead was not among its eQTLGen variants, at its strongest eQTLGen variant) under the three-copy model, and repeated the 1,000-permutation version of the gene-level test, 200 times for each of a grid of effect sizes.

## content/91.supplement.md, Methods, Sensitivity analysis (last sentence)

We also repeated the *cis*-eQTL test across the call sets (Octopus, and GATK joint calls with and without genotype masking), eQTL references (GTEx and eQTLGen), and gene-level tests (permutation and tensorQTL) (Supplement E).
