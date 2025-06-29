#!/bin/bash

# Set the current time
current_time=$(date +"%Y_%m_%d_%H%M")

# Virtualenv and Other Dependencies
source /home/naganuma/workspace/llm/custom_bash_settings.sh
echo "PYTHON Environment: $PYTHON_PATH"
export PYTHONPATH=.
export PATH=$PYTHON_PATH:$PATH
export EXP_ROOT="/home/naganuma/workspace/llm/exp_root"

# DEBUG
IS_DEBUG_MODE="False"
IS_DDP_BASE="False"

# Wandb Config
WANDB_PROJECT_NAME="v1_ds-localsgd"
WANDB_ENTITY="hiroki11x"
WANDB_EXPNAME="benchmark_localsgd_${current_time}"

## General Settings
DATASET_NAME="roneneldan/TinyStories"
VALIDATION_INTERVAL=100
LR=0.01
BS_PER_GPU=32
GRAD_ACCU_STEP=16
OPTIMIZER="adamw"
EPOCHS=15

## GPT NEO Settings
MODEL_CONFIG_PATH="config/models/gptneo_8m.yaml"

# GPU and CPU Settings
N_GPUS=8
N_DATA_WORKERS=256

# Hyperparameter
PRECISION="16-mixed" # AMP
# PRECISION="32"

# Distributed Algorithm
ALGORITH="ddp"

# Main Python Script
SCRIPT_NAME="main.py"

# CONFIGS
ARGS="--precision ${PRECISION} \
      --num_gpus ${N_GPUS} \

      --epoch ${EPOCHS} \
      --lr ${LR} \
      --bs_per_gpu ${BS_PER_GPU} \
      --grad_accu_step ${GRAD_ACCU_STEP} \
      --algorithm ${ALGORITH} \
      --optimizer ${OPTIMIZER} \

      --dataset_name ${DATASET_NAME} \
      --num_dataload_workers ${N_DATA_WORKERS} \
      --model_config_path ${MODEL_CONFIG_PATH} \

      --is_debug_mode ${IS_DEBUG_MODE} \

      --validation_interval ${VALIDATION_INTERVAL} \

      --wandb_project ${WANDB_PROJECT_NAME} \
      --wandb_entity ${WANDB_ENTITY} \
      --wandb_expname ${WANDB_EXPNAME} \
      "

# SLURM Settings
export SLURM_JOB_NUM_NODES=1
export SLURM_NTASKS_PER_NODE=${N_GPUS}
export MASTER_ADDR="localhost"
export MASTER_PORT=12345

# COMMAND
CMD="torchrun \
    --nnodes ${SLURM_JOB_NUM_NODES} \
    --nproc-per-node ${SLURM_NTASKS_PER_NODE} \
    $SCRIPT_NAME ${ARGS} \
    "
CMD="nohup $CMD > logs/output_${current_time}.log 2>&1 &"

# Execute
pushd ../../../
eval $CMD
popd