#!/bin/bash

# Ensure the jobs directory exists
mkdir -p /data/p_02542/dekrak/data/HCPya_Matteo/HCP1200/HCP1200/$subject/T1w/$subject/surf/



MATTEO_GYRIFICATION="/data/p_02542/dekrak/scripts/Matteo_Scripts/matteo_gyrification.sh"

# File containing the list of subject IDs (one per line)
SUBJECT_LIST="/data/p_02542/dekrak/data/missing_subjects.txt"

# Process all subjects
while read -r subject; do
    echo "Submitting job for subject: $subject"


    sbatch --job-name="gyr$subject" \
           --cpus-per-task=1 \
           --mem=8G \
           --time=10:00:00 \
           --output="/data/p_02542/dekrak/data/HCPya_Matteo/HCP1200/HCP1200/$subject/T1w/$subject/surf/${subject}.out" \
           --error="/data/p_02542/dekrak/data/HCPya_Matteo/HCP1200/HCP1200/$subject/T1w/$subject/surf/${subject}.err" \
           "$MATTEO_GYRIFICATION" "$subject"
done < "$SUBJECT_LIST"



