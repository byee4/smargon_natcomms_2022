# smargon_natcomms_2022

Code by B. Yee for:

Smargon AA, Madrigal AA, Yee BA, Dong KD, Mueller JR, Yeo GW.
**Crosstalk between CRISPR-Cas9 and the human transcriptome.**
*Nature Communications* 13, 1113 (2022). https://doi.org/10.1038/s41467-022-28719-5

## Data

- eCLIP of V5- and 3xFLAG-tagged dSpCas9 in HEK 293T: **GEO GSE167466** (SRA SRP307994, BioProject PRJNA704689).
  12 samples (V5: 1N/1P/2N/2P/8P/9P; FLAG: 4N/4P/6N/6P/11P/12P), processed bigWigs plus four IDR peak BED files.
- Published datasets re-analyzed here: Cas9 ChIP-seq **GSE55887** (Kuscu et al.), GUIDE-seq **SRA SRP050338**
  (Tsai et al.), and C-to-U editing calls from Supplementary Tables 11–13 of Grünewald et al. (2019).

## Contents

| File | Description | Feeds |
|---|---|---|
| `01_eclip_processing/ECLIP_cc_cas9-V5_vs_input_1_and_2.yml` | eCLIP pipeline manifest (v0.4.0, hg38, GENCODE v29 STAR index) for the V5 run (dataset `CC_200228`), IP vs size-matched input | GEO bigWigs GSM5105583 (1N), GSM5105584 (1P), GSM5105585 (2N), GSM5105586 (2P) (confirmed by md5) |
| `01_eclip_processing/ECLIP_cc_cas9-V5_vs_pcDNA_1_and_2.yml` | V5 run, IP vs pcDNA control | GEO bigWigs GSM5105588 (9P) (confirmed by md5) |
| `01_eclip_processing/ECLIP_cc_cas9-V5_vs_pcDNA_1_and_3.yml` | V5 run, IP vs pcDNA control (replicate-1 pair only after removing the unpublished 3P pair) | GEO bigWigs GSM5105587 (8P) (confirmed by md5) |
| `01_eclip_processing/ECLIP_cc_cas9-FLAG_V5_vs_input.yaml`, `..._pcDNA.yaml` | eCLIP pipeline manifests for the FLAG run (dataset `CC_200130`) | GEO bigWigs GSM5105589–GSM5105594 (confirmed by md5) |
| `02_idr/cas9_V5_vs_input_IDR.yaml`, `cas9_V5_vs_pcDNA_IDR.yaml` | IDR pipeline manifests (v0.0.6) for the V5 peak sets | `GSE167466_1P_vs_1N.vs.2P_vs_2N.bed`, `GSE167466_1P_vs_8P.vs.2P_vs_9P.bed` (confirmed by md5) |
| `02_idr/4P_IP_vs_4N_input_IDR_6P_IP_vs_6N_input.yaml`, `4P_IP_vs_11P_input_IDR_6P_IP_vs_12P_input.yaml` | IDR manifests for the FLAG peak sets; a later (Feb 2021) re-run of the comparisons whose BEDs were deposited | FLAG GEO BED files (probable; see note below) |
| `02_idr/compare_two_bedfiles.ipynb` | Reciprocal 50% overlap comparison of the Feb-2021 IDR re-run against the earlier run whose BEDs went to GEO (99.8–99.9% agreement) | evidence for the two FLAG manifests above |
| `03_annotate_peaks/run_annotation.sh` | Runs the lab peak-annotation script (hg38) over every `inputs/*.bed`; at run time (Mar 2020) `inputs/` held the four deposited IDR BEDs plus an undeposited 14P/15P comparison | Fig. 1d gene-region assignment; Supplementary Data 2 |
| `04_peak_intersection/intersect_reproducible_peaks.ipynb` | Intersects the four IDR peak sets (50% reciprocal, stranded) | **478 reproducible peaks** across 381 genes (Fig. 1a,c; Supplementary Data 1) |
| `05_tpm_background/run_featurecounts.sh` | featureCounts (GENCODE v29, `-s 1 -t transcript`) over every `inputs/*.bam` (size-matched inputs); run twice with different BAMs in `inputs/` (see note) | per-gene counts for the TPM background |
| `05_tpm_background/tpm.ipynb` | Counts → RPKM → TPM, filter mean TPM ≥ 1, writes gene lists and `tpm.tsv` | TPM > 1 cohorts used in Fig. 1d, Fig. 3b and Supplementary Fig. 9; GO background (probable; see note) |
| `06_gene_ontology/plot_panther_enrichment.ipynb` | Plots the PANTHER over-representation output (biological process) | Supplementary Fig. 1 (probable) |
| `06_gene_ontology/GO_analysis.ipynb` | In-house hypergeometric GO enrichment, compared against the PANTHER result | cross-check only, not a published panel |
| `07_chipseq_GSE55887/generate_bowtie_cmds.ipynb`, `cas9-chip.sh`, `run_index_bams.sh` | bowtie 1.2.2 mapping of GSE55887 ChIP-seq FASTQs, BAM sorting and unnormalized `bedtools genomecov` bedGraphs. `generate_bowtie_cmds.ipynb` generates and submits the job script; `cas9-chip.sh` is its last-saved instance, for a single sample (GSM1347972) | Supplementary Fig. 9 |
| `07_chipseq_GSE55887/run_makebigwigfiles.sh`, `run_bigwigtobedgraph.sh` | bedGraph ⇄ bigWig conversion of mapped and of GEO-supplied coverage tracks | Supplementary Fig. 9 |
| `07_chipseq_GSE55887/run_featureCounts.sh` | featureCounts over the mapped ChIP-seq BAMs (GENCODE v29, unstranded, gene level) | Supplementary Fig. 9 |
| `07_chipseq_GSE55887/correlate_created_bedgraphs_with_GEO.ipynb` | `bigWigCorrelate` of locally mapped coverage against the GEO tracks | mapping QC |
| `08_guideseq_SRP050338/manual_pipeline.ipynb` | GUIDE-seq read alignment with BWA 0.7.17 to hg38 using the tsailabSJ `guideseq` modules, then off-target site identification | Supplementary Fig. 8 |
| `08_guideseq_SRP050338/run_cutadapt.sh`, `rnaseq.yaml` | adapter trimming and an alternative STAR alignment of the same FASTQs | Supplementary Fig. 8 (supporting) |
| `08_guideseq_SRP050338/run_binReads.sh`, `barcode-run_cutadapt.sh` | GUIDE-seq demultiplexing: bins the trimmed SRP050338 reads by p5/p7 barcode, then trims the demultiplexed FASTQs (`-u -50`). Drivers only; they call the third-party GUIDEseq scripts `binReads.sh` (which runs `getBarcode.pl` and `getUsedBarcodes.R`), from the same package as `getUmi.pl`, none of which are included | Supplementary Fig. 8 (supporting) |
| `09_methods_checks/Check_fig3a.ipynb` | Re-implements the Methods for C-to-U edit sites per gene from Grünewald Supplementary Tables 11–13 (GENCODE v29), eCLIP vs non-eCLIP genes | Fig. 3a (probable) |
| `09_methods_checks/Check_fig3b.ipynb` | Re-implements the maximum single-base ChIP-seq coverage per gene (RPM scaling, 10^6 / mapped reads, applied here) and the TPM comparison | Fig. 3b / Supplementary Fig. 9 (probable) |

## Tools and versions

- eCLIP pipeline 0.4.0 (`wf_get_peaks_scatter_se_nostats`), IDR pipeline 0.0.6
  (`wf_full_IDR_pipeline_2inputs_scatter`); both from https://github.com/YeoLab. Methods cite "version 0.4.0".
- STAR index `star_2_4_0i_gencode29_sjdb`, hg38 (GRCh38), GENCODE v29 annotation.
- bowtie 1.2.2, samtools 1.6, bedtools (`bedtools genomecov`), UCSC `bedGraphToBigWig`/`bigWigToBedGraph`/`bigWigCorrelate`,
  BWA 0.7.17, cutadapt, featureCounts (subread), PANTHER (web).
- Python 3.6 notebooks run under the lab `python3essential` environment
  (pandas, numpy, pybedtools, pysam, pyBigWig, gffutils, matplotlib, seaborn, tqdm, matplotlib-venn).
  Methods state "Python 3.7.7 and MATLAB 2019b"; the notebooks here were executed under Python 3.6.

## Co-author analyses (not included)

- **Aaron Smargon** — all MATLAB analyses and most figure generation: the GU-loop:5nt-stem RNAplfold model and its
  Monte Carlo simulations (Fig. 2d), the RNAfold/RNApvmin structure work (Fig. 2b, Supplementary Fig. 7), the Fig. 3a/3b/3c
  plots and Monte Carlo edit-distance simulations, the Enache et al. L1000 stress-gene analysis (Supplementary Fig. 3),
  and the Fig. 1c enrichment scatter. **Not found** — no code files are present in the readable co-author storage
  (the readable co-author storage contains only data: ChIP-seq bigWigs, GUIDE-seq FASTQs and editing BED files).
- **Eric Van Nostrand** — lab peak-annotation script used by `03_annotate_peaks/run_annotation.sh`
  (`eric_vannostrand/annotate_peaks_bedformat_wproxdistal_lncRNA.pl`, git-ignored symlink; it hard-codes paths under
  another user's home directory, so it is not tracked here).
- GO enrichment itself was run on the PANTHER website; only the plotting of its output is included.

## Notes

- Paths in these files refer to TSCC storage and are kept as they were run.
- Notebook outputs were cleared and execution counts reset; code is otherwise unmodified.
- `intersect_reproducible_peaks.ipynb` was named `Untitled.ipynb` in the project folder;
  `plot_panther_enrichment.ipynb` was `viz.ipynb`.
- **Unpublished samples.** The first commit contains the eCLIP/IDR manifests exactly as run. A V5 replicate 3
  (`3P_IP`/`3N_input`) and an unrelated hTERT eCLIP were processed alongside the published samples but were not
  deposited; the second commit removes those manifests and sample blocks. `ECLIP_cc_cas9-V5_vs_pcDNA_1_and_3.yml`
  was later restored as run (it produced the deposited 8P bigWigs) and its 3P pair removed in a following commit;
  its companion `..._input_1_and_3.yml` was restored and then removed because none of its outputs were deposited.
- **V5 bigWigs per GSM.** The V5 samples were run in several pairwise manifests, and each run writes its own
  bigWigs (md5s differ between runs). The deposited files match: GSM5105583–GSM5105586 (1N, 1P, 2N, 2P) →
  `ECLIP_cc_cas9-V5_vs_input_1_and_2.yml`; GSM5105587 (8P) → `ECLIP_cc_cas9-V5_vs_pcDNA_1_and_3.yml`;
  GSM5105588 (9P) → `ECLIP_cc_cas9-V5_vs_pcDNA_1_and_2.yml`. FLAG GSM5105589–GSM5105592 (4N, 4P, 6N, 6P) →
  `ECLIP_cc_cas9-FLAG_V5_vs_input.yaml`; GSM5105593–GSM5105594 (11P, 12P) → `ECLIP_cc_cas9-FLAG_V5_vs_pcDNA.yaml`.
- **FLAG IDR (probable).** The FLAG BED files on GEO are byte-identical (md5) to IDR outputs saved on 2020-03-17,
  i.e. they came from an earlier IDR run whose manifest no longer exists. The FLAG IDR manifests here re-ran the
  same comparisons later (Feb 2021); `compare_two_bedfiles.ipynb` shows the two runs agree on 99.8–99.9% of peaks.
- **TPM background.** The Methods describe the background as genes with average TPM > 1 across size-matched inputs
  1N, 4N, 6N and 2N. `run_featurecounts.sh` globs `inputs/*.bam` and was run twice: first (Aug 24, 2021) over
  1N, 3N, 4N and 6N, then (Aug 26, 2021) over 1N, 4N, 6N and 2N. `tpm.ipynb` reads the first (1N/3N/4N/6N)
  counts table, which gives the published background (16,249 genes, of which PANTHER mapped 11,405 — the
  background size quoted in the Methods). The Methods list 1N/4N/6N/2N instead; recomputing from that table gives
  16,215 genes. The notebook is kept as the TPM code with this discrepancy noted.
- **ChIP-seq.** The Methods state hg38; `cas9-chip.sh` as saved contains both an hg19 and an hg38 bowtie command,
  and the downstream featureCounts/notebooks use the hg38 BAMs. `bedtools genomecov` output is raw read coverage
  (unnormalized); reads-per-million scaling is applied in `09_methods_checks/Check_fig3b.ipynb`.
- `call_hotspots.ipynb` (GUIDE-seq cut-site calling) exists in the project folder but was modified after publication,
  so it is not included.
