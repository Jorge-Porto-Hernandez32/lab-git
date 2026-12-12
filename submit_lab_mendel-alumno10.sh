#!/bin/bash
#SBATCH -p hpc-bio-mendel
#SBATCH -J cut
#SBATCH -D /home/alumno10/lab3/lab-git
#SBATCH -n 4

./file-cut.sh 10
