#!/bin/bash

subject="$1"

export FREESURFER_HOME=/software/freesurfer/7.4.1/debian-bookworm-amd64
source $FREESURFER_HOME/SetUpFreeSurfer.sh

# Set the SUBJECTS_DIR directly to the location where the HCP data is stored
export SUBJECTS_DIR="/data/p_02542/dekrak/data/HCPya_Matteo/HCP1200/HCP1200/$subject/T1w"
mkdir -p "$SUBJECTS_DIR"

# Move to the subject's surf directory
cd "$SUBJECTS_DIR/$subject/surf"

# Run FreeSurfer local GI computation for both hemispheres
mris_compute_lgi --i lh.pial --o lh.lgi
mris_compute_lgi --i rh.pial --o rh.lgi

