for BG in $(ls *.bedGraph ); do
  sort -k1,1 -k2,2n ${BG} > ${BG%.*}.sorted.bg
  bedGraphToBigWig ${BG%.*}.sorted.bg hg38.chrom.sizes ${BG%.*}.bw;
done
