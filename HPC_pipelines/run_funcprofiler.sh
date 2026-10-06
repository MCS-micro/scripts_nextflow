#!/bin/bash
export NXF_SINGULARITY_CACHEDIR=/full/path/c.santos/singularity_cache
export NXF_HOME=/full/path/.nextflow
export NXF_OPTS='-Xms1g -Xmx4g'
export TMPDIR=/full/path/c.santos/funcprofiler_dbs/work/tmp

NXF_VER=26.04.1 nextflow run nf-core/funcprofiler \
  -r dev \
  -c '/full/path/c.santos/funcprofiler_dbs/funcprofiler_nf.config' \
  -profile singularity \
  --input '/full/path/c.santos/funcprofiler_dbs/funcprofiler_samplesheet.csv' \
  --databases '/full/path/c.santos/funcprofiler_dbs/databases.csv' \
  --outdir '/full/path/c.santos/funcprofiler_results' \
  -params-file '/full/path/c.santos/funcprofiler_dbs/params.yaml' \
  -resume
