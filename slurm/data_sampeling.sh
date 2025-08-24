#!/bin/bash
#SBATCH --job-name=io500_test
#SBATCH --account=bdau-delta-cpu
#SBATCH --partition=cpu
#SBATCH --nodes=1                     
#SBATCH --ntasks=2                    # Match the ntasks in io500.sh
#SBATCH --cpus-per-task=16
#SBATCH --mem=64G
#SBATCH --time=01:00:00
#SBATCH --output=logs/slurm/io500_%j.out
#SBATCH --error=logs/slurm/io500_%j.err

# Run the modified script
./io500.sh config-custom.ini