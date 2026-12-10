 
# Multiscale Mapping of Human Hippocampal Structure: Heritability, Structural Covariance and Behavioural Associations

## This is the repository for the preprint:

Add preprint here: 

This repository contains the computational pipeline for mapping and analysing the structural features of the human hippocampus. The project evaluates the heritability of hippocampal structure, its structural covariance, and its latent connections to behavioral profiles.

## Scripts: 

### 1. Getting & preparing the data

`getting_data/run_hippunfold.sh` runs HippUnfold (Singularity container, T1w modality) on the HCP preprocessed T1w images – outputs hippocampal surfaces, subfield labels and morphometric maps per subject

`getting_data/T1w_T2w.sh` links the HCP T1w/T2w ratio images and samples them onto each subject's HippUnfold midthickness surface (`wb_command -volume-to-surface-mapping`) – outputs one vertex-wise T1w/T2w map per subject

`getting_data/matteo_gyrification.sh` computes FreeSurfer local gyrification index (`mris_compute_lgi`) for both hemispheres of one subject

`getting_data/matteo_lgi.sh` submits `matteo_gyrification.sh` as one SLURM job per subject

`getting_data/Reference_surf.ipynb` builds the group-average hippocampal midthickness surface (mean vertex positions across subjects), used as the reference surface for all plots

`getting_data/Heritability.ipynb` prepares the vertex-wise input for SOLAR (subjects × vertices, with age and sex), writes the trait header and reads the SOLAR output back into vertex-ordered heritability (h²r) and p-value arrays

### 2. Descriptive 

`Descriptive/QC.ipynb` quality control: combines the HCP QC files to identify subjects with HCP issues, missing T1w data or extreme values in thickness, surface area, gyrification, curvature and T1w/T2w – defines the final QC-passed sample

`Descriptive/Demographics.ipynb` sample characteristics: classifies subjects as MZ twins, DZ twins, non-twin siblings or singletons (genotyped zygosity), and summarises age, sex and race per group

`Descriptive/struct_dist.ipynb` hippocampal subfields (subiculum, CA1–CA4) on the native and unfolded surface, and distributions of the structural metrics (thickness, gyrification, curvature, T1w/T2w)

### 3. Main analyses

`Analysis/Mean_struct.ipynb` computes and plots the vertex-wise mean of each structural metric across subjects on the average surface

`Analysis/Heritability.ipynb` plots vertex-wise heritability (h²r) of each metric and applies FDR correction (Benjamini–Hochberg)

`Analysis/Gradients.ipynb` hippocampus–hippocampus structural covariance per metric and its principal gradients (G1, G2), plotted on the native and unfolded surface

`Analysis/RCCA.ipynb` regularised CCA linking hippocampal structure to behaviour: hippocampal and behavioural loadings averaged across 5 splits, their variability across splits, and consistency of behavioural loadings across metrics

### 4. Spatial correlations

Spatial correlations between maps are tested against spin-test null models (1000 permutations), with FDR correction.

`spatial_corr/feat_corr/Thickness_corr.ipynb` spatial correlations between the thickness maps: mean, heritability, structural covariance gradients and RCCA loadings

`spatial_corr/feat_corr/Gyrification_corr.ipynb` same as above, for gyrification

`spatial_corr/feat_corr/Curvature_corr.ipynb` same as above, for curvature

`spatial_corr/feat_corr/T1wT2w_corr.ipynb` same as above, for T1w/T2w ratio

`spatial_corr/analysis_corr/Mean_feat_corr.ipynb` spatial correlations between the mean maps of the different metrics

`spatial_corr/analysis_corr/Her_corr.ipynb` spatial correlations between the heritability maps of the different metrics

`spatial_corr/analysis_corr/Grad_corr.ipynb` spatial correlations between the structural covariance gradients (G1, G2) of the different metrics

`spatial_corr/analysis_corr/Beh_corr.ipynb` spatial correlations between the RCCA hippocampal loading maps of the different metrics
## Support

Please address any questions about the manuscript, analyses or code to [Matteo Kostner](mailto:kostneracademia@gmail.com)
