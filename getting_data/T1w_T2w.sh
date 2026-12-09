
DATA=/data/p_02542/dekrak/data
SUBJECT_LIST=${DATA}/subjectListS1200_qc.txt                     
T1WT2W_SRC=/data/p_02323/hippocampus/data/hcp_MNI_T1wT2w          
T1WT2W=${DATA}/hcp-t1wt2w                                       
HIPPUNFOLD=${DATA}/hcp-hippunfold                                  
OUT=${DATA}/hcp-t1wt2w-hippunfold                                 
HEMI=L                                                            

mkdir -p "${T1WT2W}" "${OUT}"

# link T1w/T2w images
echo "Linking T1w/T2w images"
while read -r sid; do
    [[ -z "${sid}" ]] && continue
    ln -sf "${T1WT2W_SRC}/${sid}/T1wDividedByT2w_mni.nii.gz" \
           "${T1WT2W}/sub-${sid}_T1wT2w.nii.gz"
done < "${SUBJECT_LIST}"

# volume -> surface
echo "Mapping T1w/T2w onto the hippocampal surface (hemi-${HEMI})"
n_ok=0; n_skip=0
while read -r sid; do
    [[ -z "${sid}" ]] && continue
    vol=${T1WT2W}/sub-${sid}_T1wT2w.nii.gz
    surf=${HIPPUNFOLD}/sub-${sid}/surf/sub-${sid}_hemi-${HEMI}_space-T1w_den-0p5mm_label-hipp_midthickness.surf.gii
    out=${OUT}/sub-${sid}_T1wT2w.shape.gii

    if [[ ! -e "${vol}" || ! -e "${surf}" ]]; then
        echo "  skip sub-${sid}: missing input"
        n_skip=$((n_skip + 1))
        continue
    fi

    wb_command -volume-to-surface-mapping "${vol}" "${surf}" "${out}" -trilinear
    n_ok=$((n_ok + 1))
done < "${SUBJECT_LIST}"

echo "Done: ${n_ok} subjects mapped, ${n_skip} skipped. Output in ${OUT}"
