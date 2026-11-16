#!/bin/bash
# other details can be changed from the yaml file

export PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION=python
# export OMP_NUM_THREADS=1

# LOG_FILE="${LOG_DIR}/training_nonoise$(date +%Y%m%d_%H%M%S).log"

# make different train.yaml for each run
YAML_NAME="train.yaml"
EPSILON=0.5
DELTA=1e-6

# TOGGLES
USE_NO_NOISE=false # keep false to mimic baseline code. true means no noise is added
USE_NO_LOCS=true # keep false to mimic baseline code. true means no location is used
USE_NO_DCT=false # keep false to mimic baseline code. true means no dct is used
USE_SENSITIVITY=true # keep false to mimic baseline code. true means sensitivity is used
USE_GAUSSIAN=true # keep false to mimic baseline code. true means use Gaussian mechanism
SENS_PTH="/rds/projects/c/chenhp-dpface/Datasets/BUPT-BalancedFace/sensitivity.pt"

if [ "$USE_NO_NOISE" = true ]; then
    EXTRA_ARGS+=(--no_noise)
fi

if [ "$USE_NO_LOCS" = true ]; then
    EXTRA_ARGS+=(--no_locs)
fi

if [ "$USE_NO_DCT" = true ]; then
    EXTRA_ARGS+=(--no_dct)
fi

if [ "$USE_SENSITIVITY" = true ]; then
    EXTRA_ARGS+=(--use_sensitivity --sens_pth "$SENS_PTH")
fi

if [ "$USE_GAUSSIAN" = true ]; then
    EXTRA_ARGS+=(--noise_type G --delta $DELTA)
fi

LOG_DIR="/rds/projects/c/chenhp-dpface/Training_Updates/Experiments/BalFace_DCTDP_G_e=0.5/logs"
mkdir -p "$LOG_DIR"
LOG_FILE="${LOG_DIR}/training$(date +%Y%m%d_%H%M%S).log"


python -m torch.distributed.run --nproc_per_node=2 --master_port=$((29500 + SLURM_JOB_ID % 1000)) train.py \
--yaml_name $YAML_NAME \
--eps_train $EPSILON \
"${EXTRA_ARGS[@]}" \
2>&1 | tee "$LOG_FILE"