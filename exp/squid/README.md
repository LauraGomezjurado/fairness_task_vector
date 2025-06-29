# SQUID SCRIPTS

## スクリプト書き方
```
#!/bin/bash
#------- qsub option -----------
#PBS -q DBG  #バッチリクエストを投入するキュー名の指定
#PBS --group=K2508  #所属するグループ名
#PBS -m b #バッチリクエスト実行開始時にメールを送信
#PBS -l gpunum_job=1 # GPU数
#PBS -l elapstim_req=00:10:00  #ジョブの最大実行時間

```

バッチリクエストは基本的には以下を使う
- DBG: デバッグ用(制限時間10分)
- SQUID: 本実装用

## ジョブを投げる
SFT

```sh
qsub sft.sh
```

LoRA

```sh
qsub lora.sh
```

Task Addtion

```sh
qsub task_addition.sh
```

## WANDB Sync
```sh
chmod +x sync_wandb.sh
./sync_wandb.sh
```