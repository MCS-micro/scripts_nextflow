#!/bin/bash
#SBATCH --job-name=nf_taxprofiler_seed
#SBATCH --output=nf-seed-stdo.output
#SBATCH --error=nf-seed-stderr.output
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
  --input '/projects/number/dados/seed_rita/samplelist_seed_final.csv' \
  --databases '/projects/number/bd/bracken_databases.csv' \
  --outdir '/projects/number/analise/seed_results' \
  --perform_shortread_qc \
  --perform_shortread_hostremoval \
  --hostremoval_reference '/projects/number/genomes/GCF_013265735.2_USDA_OmykA_1.1_genomic.fna.gz' \
  --perform_runmerging \
  --save_analysis_ready_fastqs \
  --save_runmerged_reads \
  --run_centrifuge \
  --run_kraken2 \
  --run_bracken \
  --run_diamond \
  --run_profile_standardisation
