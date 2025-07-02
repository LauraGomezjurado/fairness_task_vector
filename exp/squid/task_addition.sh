#!/bin/bash
#------- qsub option -----------
#PBS -q SQUID            #バッチリクエストを投入するキュー名の指定
#PBS --group=K2508      #所属するグループ名
#PBS -m b                #バッチリクエスト実行開始時にメールを送信
#PBS -l gpunum_job=1
#PBS -l elapstim_req=05:00:00   #ジョブの最大実行時間の要求値  1時間の例

# ======== Module, Virtualenv and Other Dependencies ======
# プロジェクトルートディレクトリを変数として設定
ROOT_DIR="/sqfs/home/u6c686/workspace/fairness_distilbert"
source ${ROOT_DIR}/exp/env/squid_env.sh
echo "PYTHON Environment: $PYTHON_PATH"
export PYTHONPATH=${ROOT_DIR}
export PATH=$PYTHON_PATH:$PATH

# ======== WANDB ========
export WANDB_API_KEY="7ff2b95cd90e0744a1d5408aaff9de4703d8478d" # <--- Insert KOTARO'S WANDB API key here

#========== ★ ここに“固定値”を書く ==========
METHOD="task_vector"
OUTPUT_DIR="/sqfs/work/K2508/u6c686/fairness"
SAMPLE_FRAC="1"
EPOCHS="5"
SEED="42"
GROUP_TYPE="race"

#========== 実行ディレクトリ ==========
cd "${ROOT_DIR}"

#========== Python 実行 ==========
python3 -m src.main \
    --method             "$METHOD" \
    --output_dir         "$OUTPUT_DIR" \
    --sample_frac        "$SAMPLE_FRAC" \
    --epochs             "$EPOCHS" \
    --seed               "$SEED" \
    --group_type         "$GROUP_TYPE" \




