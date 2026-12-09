
PROJECT=/data/p_02542/dekrak
DATA=${PROJECT}/data
SIF=${PROJECT}/scripts/khanlab_hippunfold_latest.sif

SUBJECT_LIST=${DATA}/subjectListS1200_qc.txt                         
HCP_SRC=/data/p_02323/hippocampus/data/hcp-structural-preprocessed   # source HCP data (datalad)
BIDS_IN=${DATA}/hcp-structural-preprocessed                          # input for HippUnfold
OUT=${DATA}/hcp-hippunfold                                           # HippUnfold output

# Singularity and HippUnfold caches / bind paths
export SINGULARITY_CACHEDIR=${PROJECT}/.cache/singularity
export SINGULARITY_BINDPATH=${PROJECT}/:${PROJECT}/
export HIPPUNFOLD_CACHE_DIR=${PROJECT}/.cache/hippunfold/
 
 
# run HippUnfold

SUBJECTS=$(grep -v '^\s*$' "${SUBJECT_LIST}" | tr '\n' ' ')

echo "Running HippUnfold on $(wc -w <<< "${SUBJECTS}") subjects..."
cd "${DATA}"
singularity run -e "${SIF}" \
    "${BIDS_IN}" "${OUT}" participant -p \
    --modality T1w \
    --cores all \
    --participant-label ${SUBJECTS}

echo "Done. Output in ${OUT}"
