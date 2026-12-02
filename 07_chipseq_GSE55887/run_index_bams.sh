#!/bin/bash

for BAM in $(ls /home/bay001/projects/aaron_cas9_20190529/permanent_data/SUPPLEMENTAL_GSE55887_mapping/outputs/*.sorted.bam ); do
  samtools index ${BAM}
done
