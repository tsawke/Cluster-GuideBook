#!/bin/bash
#SBATCH --job-name=check-cpu
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=1G
#SBATCH --time=00:05:00
set -eu
hostname
pwd
python3 --version
