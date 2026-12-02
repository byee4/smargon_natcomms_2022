for FQ in $(ls *.fastq ); do
FQ
  cutadapt \
  -u -50 \
  -o trimmed/${FQ} \
trimmed/${FQ}
done
