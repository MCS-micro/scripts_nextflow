#!/bin/bash
#SBATCH --job-name=nf_taxprofiler_ignition_trout
#SBATCH --output=nf-ignition_trout-stdo.output
#SBATCH --error=nf-ignition_trout-stderr.output
#SBATCH --partition=normal-x86
#SBATCH --account=numberx
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=2
#SBATCH --mem=8GB
#SBATCH --time=48:00:00
module purge
module load Nextflow/25.10.2
export NXF_SINGULARITY_CACHEDIR=/projects/number/singularity_cache
export NXF_OFFLINE=true
NXF_VER=25.10.2 nextflow run nf-core/taxprofiler \
  -r 1.2.6 \
  -c '/projects/number/taxprofiler_nf.config' \
  -profile singularity,host_removal \
  -resume \
  --input '/projects/number/dados/ignition/samplelist_trout.csv' \
  --databases '/projects/number/bd/databases.csv' \
  --outdir '/projects/number/analise/ignition/rainbow_trout' \
  --perform_shortread_qc \
  --perform_shortread_hostremoval \
  --hostremoval_reference '/projects/number/genomes/GCF_013265735.2_USDA_OmykA_1.1_genomic.fna.gz' \
  --perform_runmerging \
  --save_runmerged_reads \
  --save_analysis_ready_fastqs \
  --run_centrifuge \
  --run_kraken2 \
  --run_profile_standardisation
