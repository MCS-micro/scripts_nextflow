# MAPAfish - Scripts

Last modified: 2026_09_18

Inside this folder are scripts containing the full code (quarto document, using R) of nf-core taxprofiler and funcprofiler results analysis.
The file name convection: date_project-name_analysis.qmd
Downstream analysis:
1. Settings
2. Data Normalization and Filtering
2.1 Taxonomy composition bar plot
2.2 Normalization
3. Diversity Analysis
3.1 Alpha Diversity
3.2 Beta Diversity
4. Diff. Abundance Analysis
-> Heatmap
-> Volcano plot
5. Functionality
5.1 RGI CARD
->Venn
-> Heatmap
5.2 Humann3
-> Extract KEGG numbers
-> Heatmap
--> DESeq2
-> Top n pathways bar plot


Numbers can change across scripts


Other scripts, containing "resume" are code to pre-downstream analysis (mainly Krona plots and quality check/first look plots) 

1. Settings/Packages
2. Krona
3. Host removal number of reads
-> circular plot
-> pie chart
-> donut plot
4. Bar plot host DNA + Microbial DNA
-> two plots funnel (horizontally and withouth background)

Note: to run this script, you willl need generated .RData

## License & Usage
© 2026 Carolina Santos. All Rights Reserved.
This repository is shared for viewing purposes only. No part of this code or analysis may be copied, modified, distributed, or used without explicit written permission from the author.
