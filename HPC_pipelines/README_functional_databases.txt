==============================================================================
 nf-funcprofiler: FUNCTIONAL DATABASES
==============================================================================
Location   : funcprofiler_dbs/ (frontend-a)
Maintainer : c.santos
Updated    : 2026-10-06

------------------------------------------------------------------------------
 1. SUMMARY
------------------------------------------------------------------------------
 chocophlan/       ChocoPhlAn pangenomes   v201901_v31
                   -> nucleotide mapping of reads to species pangenomes
 humann_db/        MetaPhlAn index         mpa_vJan21_CHOCOPhlAnSGB_202103
                   -> taxonomic profiling, selects pangenomes to search
 uniref_internal/  UniRef90 (DIAMOND)      201901b (full)
                   -> translated search of reads unmapped to pangenomes
 utility_db/       HUMAnN utility mapping  v201901b (full)
                   -> regroup UniRef90 to GO/KO/EC/Pfam/eggNOG, add names
 rgi_db/           CARD                    v4.0.1
                   -> antimicrobial resistance detection with RGI

------------------------------------------------------------------------------
 2. DIRECTORY LAYOUT
------------------------------------------------------------------------------
 analysis_ready_fastqs/        pre-processed input reads
 chocophlan/                   ChocoPhlAn centroids
 humann_db/                    MetaPhlAn index, build scripts, logs
 rgi_db/                       CARD files
 uniref_internal/              UniRef90 DIAMOND db
 utility_db/                   HUMAnN mapping files
 work/                         Nextflow work dir
 databases.csv                 database registry
 funcprofiler_nf.config        Nextflow config
 funcprofiler_params.json      params (JSON)
 params.yaml                   params (YAML)
 funcprofiler_samplesheet.csv  sample sheet
 run_funcprofiler.sh           launch script
 funcprofiler_run.log          latest run log
 nf-funcprofiler.pid           PID of last launched run

------------------------------------------------------------------------------
 3. DATABASE DETAILS
------------------------------------------------------------------------------

 3.1 ChocoPhlAn  (chocophlan/)
 ----------------------------------------------------------------------------
 Version  : v201901_v31
 Contents : g__<Genus>.s__<species>.centroids.v201901_v31.ffn.gz (per species)
            full_chocophlan.v201901_v31.tar.gz (original archive)
 Role     : HUMAnN builds a sample-specific pangenome db from species found
            by MetaPhlAn, then maps reads with Bowtie2.
 Dir date : Jul 2 (mtime, not necessarily download date)
 Download (verify against your history):
   humann_databases --download chocophlan full /path/to/funcprofiler_dbs/
 Notes    : tarball can be removed after verifying extraction.
            TODO: file count after extraction, archive checksum.

 3.2 MetaPhlAn index  (humann_db/)
 ----------------------------------------------------------------------------
 Index    : mpa_vJan21_CHOCOPhlAnSGB_202103
 Files    : .1/.2/.3/.4.bt2l, .rev.1/.rev.2.bt2l (Bowtie2 large index)
            .pkl (marker metadata), _VINFO.csv (version info)
            mpa_latest (active index)
 Helpers  : build_mpa_index.sh, build_mpa_index_container.sh
            mpa_install.log, mpa_jan21.log, *.pid
 Role     : SGB-level taxonomic profile passed to HUMAnN.
 Dir date : Jul 14 (mtime)
 Install (verify against mpa_install.log):
   metaphlan --install --index mpa_vJan21_CHOCOPhlAnSGB_202103 \
             --bowtie2db /path/to/funcprofiler_dbs/humann_db
 Notes    : TODO: MetaPhlAn version and container image used.

 3.3 UniRef90 DIAMOND  (uniref_internal/)
 ----------------------------------------------------------------------------
 Version  : UniRef90 201901b (full)
 Files    : uniref90_201901b_full.dmnd            (used at runtime)
            uniref90_annotated_v201901b_full.tar.gz (original archive)
 Role     : translated search (DIAMOND) of unmapped reads -> UniRef90 gene
            families.
 Dir date : Jul 2 (mtime)
 Download:
   humann_databases --download uniref uniref90_diamond /path/to/funcprofiler_dbs/

 3.4 Utility mapping  (utility_db/)
 ----------------------------------------------------------------------------
 Version  : v201901b (full)
 Archive  : full_mapping_v201901b.tar.gz
 Files    :
   UniRef names : map_uniref50_name.txt.bz2, map_uniref90_name.txt.bz2
   50 <-> 90    : map_uniref50_uniref90.txt.gz
   GO           : map_go_name / map_go_uniref50 / map_go_uniref90 (.txt.gz)
   KO           : map_ko_name / map_ko_uniref50 / map_ko_uniref90 (.txt.gz)
   EC (level 4) : map_ec_name, map_level4ec_uniref50, map_level4ec_uniref90
   Pfam         : map_pfam_name / map_pfam_uniref50 / map_pfam_uniref90
   eggNOG       : map_eggnog_name / map_eggnog_uniref50 / map_eggnog_uniref90
   Taxonomy LCA : uniref50-tol-lca.dat.bz2, uniref90-tol-lca.dat.bz2
 Role     : used by humann_regroup_table / humann_rename_table.
 Dir date : Jul 3 (mtime)
 Download:
   humann_databases --download utility_mapping full /path/to/funcprofiler_dbs/

 3.5 CARD / RGI  (rgi_db/)
 ----------------------------------------------------------------------------
 Version  : CARD v4.0.1
 Key files: card.json, card_database_v4.0.1.fasta, card_database_v4.0.1_all.fasta
            nucleotide_fasta_* / protein_fasta_* for model types:
              protein_homolog, protein_variant, protein_overexpression,
              protein_knockout, rRNA_gene_variant (nucleotide only)
            aro_index.tsv, aro_categories.tsv, aro_categories_index.tsv
            shortname_antibiotics.tsv, shortname_pathogens.tsv
            PMID.tsv, snps.txt, CARD-Download-README.txt, data/
 Role     : antimicrobial resistance genes and variants.
 Dir date : Jul 1 (mtime)
 Download / load (verify):
   wget https://card.mcmaster.ca/latest/data -O card_data.tar.bz2
   tar -xvf card_data.tar.bz2 ./card.json
   rgi load --card_json card.json --local
 Notes    : RGI version must be compatible with CARD v4.0.1.

------------------------------------------------------------------------------
 4. VERSION COMPATIBILITY (keep these together)
------------------------------------------------------------------------------
 MetaPhlAn index  mpa_vJan21_CHOCOPhlAnSGB_202103  <-> HUMAnN release using vJan21
 ChocoPhlAn       v201901_v31                      <-> same HUMAnN release
 UniRef90         201901b                          <-> utility mapping v201901b
 Utility mapping  v201901b                         <-> UniRef90 201901b

------------------------------------------------------------------------------
 5. HOW THE PIPELINE FINDS THE DATABASES
------------------------------------------------------------------------------
 databases.csv           registry of db names and paths.
 funcprofiler_nf.config, funcprofiler_params.json, params.yaml
                         TODO: list the parameter for each db:
   TODO  ->  ./funcprofiler_dbs/chocophlan
   TODO  ->  ./funcprofiler_dbs/humann_db
   TODO  ->  ./funcprofiler_dbs/uniref_internal
   TODO  ->  ./funcprofiler_dbs/utility_db
   TODO  ->  ./funcprofiler_dbs/rgi_db
 Launch: ./run_funcprofiler.sh

------------------------------------------------------------------------------
 6. REPRODUCIBILITY AND MAINTENANCE
------------------------------------------------------------------------------
 Checksums of original archives:
   md5sum chocophlan/full_chocophlan.v201901_v31.tar.gz \
          uniref_internal/uniref90_annotated_v201901b_full.tar.gz \
          utility_db/full_mapping_v201901b.tar.gz > db_checksums.md5

 Disk usage        : du -sh */
 Updating a db     : download into a NEW folder, update databases.csv and the
                     params files, run a small test, then retire the old one.
 Dates             : above dates are mtimes; use mpa_install.log and
                     mpa_jan21.log for exact times.

------------------------------------------------------------------------------
 7. REFERENCES
------------------------------------------------------------------------------
 HUMAnN 3     Beghini et al., eLife 2021
 MetaPhlAn 4  Blanco-Miguez et al., Nat Biotechnol 2023
 CARD         Alcock et al., Nucleic Acids Res 2023
 UniRef       Suzek et al., Bioinformatics 2015
 DIAMOND      Buchfink et al., Nat Methods 2021


AI-assisted document using Claude Code.
