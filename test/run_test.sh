MAIN_MODEL="Laplacian_BF"
# for EPSILON in 0.5 1.0 2.0 4.0; do
for EPSILON in 0.5; do
    for BIN_NAME in "lfw.bin" "agedb_30.bin" "calfw.bin" "cplfw.bin"; do
    # for BIN_NAME in "calfw.bin" "cplfw.bin"; do
        # CKPT_PATH="/rds/projects/c/chenhp-dpface/Training_Updates/Experiments/CB_DCTDP_G_e=${EPSILON}/ckpt"
        CKPT_PATH="/rds/projects/c/chenhp-dpface/Training_Updates/BalFace_Check/ckpt"
        DATA_ROOT="/rds/projects/c/chenhp-dpface/Datasets/bins/"
        BIN_NAME="${BIN_NAME}"
        MODEL_NAME="${MAIN_MODEL}_${EPSILON}"
        DATA_NAME="${BIN_NAME}"
        BATCH_SIZE=256
        RANDOM_SEED=1337
        EPSILON=${EPSILON}
        EPOCH=-1
        DELTA=1e-6
        # TOGGLES
        USE_NO_NOISE=false # keep false to mimic baseline code. true means no noise is added
        USE_NO_LOCS=true # keep false to mimic baseline code. true means no location is used
        USE_SENSITIVITY=true # keep false to mimic baseline code. true means sensitivity is used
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

        if [ "$USE_SENSITIVITY" = true ]; then
            EXTRA_ARGS+=(--use_sensitivity --sens_pth "$SENS_PTH")
        fi

        if [ "$USE_GAUSSIAN" = true ]; then
            EXTRA_ARGS+=(--noise_type G --delta $DELTA)
        fi


        python -u test_dctdp.py \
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