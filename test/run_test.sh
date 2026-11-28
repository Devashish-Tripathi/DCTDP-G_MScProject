DATASET="DATA_NAME"
MAIN_MODEL="MODEL_NAME"
for EPSILON in 0.5 1.0 2.0 4.0; do
    for BIN_NAME in "bin1.bin" "bin2.bin"; do
        CKPT_PATH="<MODEL_ROOT>/ckpt"
        DATA_ROOT="<BIN_ROOT>"
        BIN_NAME="${BIN_NAME}"
        MODEL_NAME="${DATASET}_${MAIN_MODEL}_${EPSILON}"
        DATA_NAME="${BIN_NAME}"
        BATCH_SIZE=256
        RANDOM_SEED=1337
        EPSILON=${EPSILON}
        EPOCH=-1
        DELTA=1e-6
        # TOGGLES
        USE_NO_NOISE=false # true means no noise is added
        USE_NO_LOCS=true #  true means no location is used
        USE_NO_DCT=false # true means no dct is used
        USE_SENSITIVITY=true # true means sensitivity is used
        USE_GAUSSIAN=true # true means use Gaussian mechanism
        SENS_PTH="<PATH_TO_SENS>/sensitivity.pt"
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