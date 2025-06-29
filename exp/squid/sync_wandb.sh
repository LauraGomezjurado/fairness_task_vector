# ======== Modules ========
module load BasePy
module --force switch python3/3.6 python3/3.11
module load BaseGCC
module load cuda
module load cudnn

echo "module list"
module list

# ======== Venv Environment ========
PYTHON_PATH="/sqfs/work/K2508/u6c686/env/fairness_distilbert/bin"
export PYTHON_PATH

WANDB_LOG_PATH="/sqfs/home/u6c686/workspace/fairness_distilbert/cache/wandb"

# Sync Weights and Biases

TRIAL_ID_ARRAY=()
count=0
pushd $WANDB_LOG_PATH

pushd wandb
for var in `ls -1 | grep offline`; do
  echo $var
  TRIAL_ID_ARRAY+=($var)
  count=$((count += 1))
done
popd

echo "Num of Evaluate Trials: $count"

for ((i = 0; i < ${#TRIAL_ID_ARRAY[@]}; i++)) {
    echo $i
    echo ${TRIAL_ID_ARRAY[i]}

    # Syncronization
    eval "wandb sync wandb/${TRIAL_ID_ARRAY[i]}"
    mv wandb/${TRIAL_ID_ARRAY[i]} wandb/synced_logs
}

echo "Num of Evaluate Trials: $count"
popd