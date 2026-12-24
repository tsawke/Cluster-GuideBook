#!/bin/bash
#SBATCH --job-name=check-gpu
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=1G
#SBATCH --time=00:05:00
#SBATCH --gres=gpu:1
set -eu
hostname
pwd
nvidia-smi -L
