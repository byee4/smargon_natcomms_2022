#!/bin/bash

for BED in $( ls inputs/*.bed ); do
  perl annotate_peaks_bedformat_wproxdistal_lncRNA.pl \
  ${BED} \
  hg38
done
