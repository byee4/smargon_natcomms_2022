#!/bin/bash

module load ucsctools;

for BW in $(ls *.bigWig ); do
  bigWigToBedGraph ${BW} ${BW%.*}.bedGraph
done
