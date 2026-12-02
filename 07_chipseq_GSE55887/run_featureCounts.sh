featureCounts \
-a /projects/ps-yeolab3/bay001/annotations/hg38/gencode_v29/gencode.v29.annotation.gtf \
-s 0 \
-t gene \
-o counts.txt \
*.sorted.bam
