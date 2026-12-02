for FQ in $(ls *.fastq ); do
  echo ${FQ};
  cutadapt \
  -u -50 \
  -o trimmed/${FQ} \
  ${FQ} > trimmed/${FQ}.metrics;
done
