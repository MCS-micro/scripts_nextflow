#!/bin/bash
#SBATCH --job-name=nf_taxprofiler_ignition_seabass
#SBATCH --output=nf-ignition_seabass-stdo.output
#SBATCH --error=nf-ignition_seabass-stderr.output
#SBATCH --partition=normal-x86
#SBATCH --account=f202415445pexf1x
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=2
#SBATCH --mem=8GB
#SBATCH --time=48:00:00
module purge
module load Nextflow/25.10.2
export NXF_SINGULARITY_CACHEDIR=/projects/F202415445PEXF1/singularity_cache
export NXF_OFFLINE=true
NXF_VER=25.10.2 nextflow run nf-core/taxprofiler \
  -r 1.2.6 \
  -c '/projects/F202415445PEXF1/taxprofiler_nf.config' \
  -profile singularity,host_removal \
  -resume \
  --input '/projects/F202415445PEXF1/dados/ignition/samplelist_seabass.csv' \
  --databases '/projects/F202415445PEXF1/bd/databases.csv' \
  --outdir '/projects/F202415445PEXF1/analise/ignition/seabass' \
  --perform_shortread_qc \
  --perform_shortread_hostremoval \
  --hostremoval_reference '/projects/F202415445PEXF1/genomes/GCF_905237075.1_dlabrax2021_genomic.fna.gz' \
  --perform_runmerging \
  --save_runmerged_reads \
  --save_analysis_ready_fastqs \
  --run_centrifuge \
  --run_kraken2 \
  --run_profile_standardisation
