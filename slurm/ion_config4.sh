#!/bin/bash
#SBATCH --job-name=io500_ion_config4
#SBATCH --account=bdau-delta-cpu
#SBATCH --partition=cpu
#SBATCH --nodes=1                     
#SBATCH --ntasks=8                    
#SBATCH --cpus-per-task=1             
#SBATCH --mem=16G                     
#SBATCH --time=02:30:00               
#SBATCH --output=logs/slurm/io500_config4_%j.out
#SBATCH --error=logs/slurm/io500_config4_%j.err

# Load system modules
module load gcc/11.4.0
module load openmpi/4.1.6

# Suppress warnings
export OMPI_MCA_opal_cuda_support=0
export CUDA_VISIBLE_DEVICES=""
export OMPI_MCA_orte_base_help_aggregate=1

# Clear any existing datafiles to start fresh
rm -rf ./datafiles/io500 2>/dev/null

# Run IO500
echo "Running IO500 Config 4: Random Small I/O (IOR-Hard)"
echo "Start time: $(date)"
./io500.sh configs_ion/config-ion-4_Random_Small.ini
echo "End time: $(date)"