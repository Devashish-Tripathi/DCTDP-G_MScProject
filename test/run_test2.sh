DATASET=""
MAIN_MODEL="BUPT_Sens_Gauss_LR"
for EPSILON in 0.5; do
    # for BIN_NAME in "lfw.bin" "calfw.bin" "cplfw.bin" "agedb_30.bin" "bfw_all.bin" "bfw_males.bin" "bfw_females.bin" "bfw_asian.bin" "bfw_indian.bin" "bfw_white.bin" "bfw_black.bin" "bfw_asian_males.bin" "bfw_indian_males.bin" "bfw_white_males.bin" "bfw_black_males.bin" "bfw_asian_females.bin" "bfw_indian_females.bin" "bfw_white_females.bin" "bfw_black_females.bin"; do
    for BIN_NAME in "bfw_all.bin" "bfw_males.bin" "bfw_females.bin" "bfw_asian.bin" "bfw_indian.bin" "bfw_white.bin" "bfw_black.bin" "bfw_asian_males.bin" "bfw_indian_males.bin" "bfw_white_males.bin" "bfw_black_males.bin" "bfw_asian_females.bin" "bfw_indian_females.bin" "bfw_white_females.bin" "bfw_black_females.bin"; do
        # CKPT_PATH="/rds/projects/c/chenhp-dpface/Training_Updates/Experiments/${DATASET}_${MAIN_MODEL}_e=${EPSILON}/ckpt"
        # CKPT_PATH="/rds/projects/c/chenhp-dpface/Training_Updates/Experiments/${DATASET}_${MAIN_MODEL}/ckpt"
        # CKPT_PATH="/rds/projects/c/chenhp-dpface/Training_Updates/Experiments/BalFace_${MAIN_MODEL}_e=${EPSILON}/ckpt"
        CKPT_PATH="/rds/projects/c/chenhp-dpface/Training_Updates/${MAIN_MODEL}/ckpt"
        DATA_ROOT="/rds/projects/c/chenhp-dpface/Datasets/bins/"
        BIN_NAME="${BIN_NAME}"
        MODEL_NAME="${DATASET}_${MAIN_MODEL}_${EPSILON}"
        DATA_NAME="${BIN_NAME}"
        BATCH_SIZE=256
        RANDOM_SEED=1337
        EPSILON=${EPSILON}
        EPOCH=-1
        DELTA=1e-6
        # TOGGLES
        USE_NO_NOISE=true # keep false to mimic baseline code. true means no noise is added
        USE_NO_LOCS=true # keep false to mimic baseline code. true means no location is used
        USE_NO_DCT=false # keep false to mimic baseline code. true means no dct is used
        USE_SENSITIVITY=false # keep false to mimic baseline code. true means sensitivity is used
        USE_GAUSSIAN=false # keep false to mimic baseline code. true means use Gaussian mechanism
        SENS_PTH="/rds/projects/c/chenhp-dpface/Datasets/BUPT-CBFace-50/sensitivity.pt"
        VERBOSE=false

        if [ "$VERBOSE" = true ]; then
            EXTRA_ARGS+=(--verbose)
        fi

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


        python -W ignore -u test_dctdp.py \
        --ckpt_path $CKPT_PATH \
        --data_root $DATA_ROOT \
        --bin_name $BIN_NAME \
        --model_name $MODEL_NAME \
        --data_name $DATA_NAME \
        --batch_size $BATCH_SIZE \
        --random_seed $RANDOM_SEED \
        --epsilon $EPSILON \
        --gpu_ids 0 \
        --epoch $EPOCH \
        "${EXTRA_ARGS[@]}"
    done
done