#!/bin/bash
#PBS -N cas9-chip
#PBS -o cas9-chip.sh.out
#PBS -e cas9-chip.sh.err
#PBS -V
#PBS -l walltime=48:00:00
#PBS -l nodes=1:ppn=4
#PBS -A yeo-group
#PBS -q home
#PBS -t 1-2

# Go to the directory from which the script was called
cd $PBS_O_WORKDIR
cmd[1]="module load python3essential bowtie/1.2.2 samtools/1.6;bowtie -S /projects/ps-yeolab3/bay001/annotations/hg19/hg19_bowtie/hg19 /home/bay001/projects/aaron_cas9_20190529/permanent_data/SUPPLEMENTAL_GSE55887_mapping/inputs/GSM1347972.fastq /home/bay001/projects/aaron_cas9_20190529/permanent_data/SUPPLEMENTAL_GSE55887_mapping/outputs/GSM1347972.hg19Aligned.sam;samtools view -bS -o /home/bay001/projects/aaron_cas9_20190529/permanent_data/SUPPLEMENTAL_GSE55887_mapping/outputs/GSM1347972.hg19Aligned.bam /home/bay001/projects/aaron_cas9_20190529/permanent_data/SUPPLEMENTAL_GSE55887_mapping/outputs/GSM1347972.hg19Aligned.sam;samtools sort /home/bay001/projects/aaron_cas9_20190529/permanent_data/SUPPLEMENTAL_GSE55887_mapping/outputs/GSM1347972.hg19Aligned.bam > /home/bay001/projects/aaron_cas9_20190529/permanent_data/SUPPLEMENTAL_GSE55887_mapping/outputs/GSM1347972.hg19Aligned.sorted.bam;bedtools genomecov -bg -ibam /home/bay001/projects/aaron_cas9_20190529/permanent_data/SUPPLEMENTAL_GSE55887_mapping/outputs/GSM1347972.hg19Aligned.sorted.bam > /home/bay001/projects/aaron_cas9_20190529/permanent_data/SUPPLEMENTAL_GSE55887_mapping/outputs/GSM1347972.hg19Aligned.sorted.bedGraph"
cmd[2]="module load python3essential bowtie/1.2.2 samtools/1.6;bowtie -S /projects/ps-yeolab3/bay001/annotations/hg38/bowtie/hg38 /home/bay001/projects/aaron_cas9_20190529/permanent_data/SUPPLEMENTAL_GSE55887_mapping/inputs/GSM1347972.fastq /home/bay001/projects/aaron_cas9_20190529/permanent_data/SUPPLEMENTAL_GSE55887_mapping/outputs/GSM1347972.hg38Aligned.sam;samtools view -bS -o /home/bay001/projects/aaron_cas9_20190529/permanent_data/SUPPLEMENTAL_GSE55887_mapping/outputs/GSM1347972.hg38Aligned.bam /home/bay001/projects/aaron_cas9_20190529/permanent_data/SUPPLEMENTAL_GSE55887_mapping/outputs/GSM1347972.hg38Aligned.sam;samtools sort /home/bay001/projects/aaron_cas9_20190529/permanent_data/SUPPLEMENTAL_GSE55887_mapping/outputs/GSM1347972.hg38Aligned.bam > /home/bay001/projects/aaron_cas9_20190529/permanent_data/SUPPLEMENTAL_GSE55887_mapping/outputs/GSM1347972.hg38Aligned.sorted.bam;bedtools genomecov -bg -ibam /home/bay001/projects/aaron_cas9_20190529/permanent_data/SUPPLEMENTAL_GSE55887_mapping/outputs/GSM1347972.hg38Aligned.sorted.bam > /home/bay001/projects/aaron_cas9_20190529/permanent_data/SUPPLEMENTAL_GSE55887_mapping/outputs/GSM1347972.hg38Aligned.sorted.bedGraph"
eval ${cmd[$PBS_ARRAYID]}

