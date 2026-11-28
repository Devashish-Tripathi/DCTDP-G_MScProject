#!/bin/bash
# other details can be changed from the yaml file

export PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION=python
# export OMP_NUM_THREADS=1

YAML_NAME="train.yaml"
EPSILON=4.0
DELTA=1e-6

# TOGGLES
USE_NO_NOISE=false # true means no noise is added
USE_NO_LOCS=true # true means no locs are used
USE_NO_DCT=false # true means no dct is used
USE_SENSITIVITY=true # true means sensitivity is used
USE_GAUSSIAN=true # true means use Gaussian mechanism
SENS_PTH="<PATH_TO_SENS>/sensitivity.pt"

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

LOG_DIR="<MODEL_ROOT>/logs"
mkdir -p "$LOG_DIR"
LOG_FILE="${LOG_DIR}/training$(date +%Y%m%d_%H%M%S).log"


python -m torch.distributed.run --nproc_per_node=2 train.py \
--yaml_name $YAML_NAME \
--eps_train $EPSILON \
"${EXTRA_ARGS[@]}" \
2>&1 | tee "$LOG_FILE"