WIP

# Evaluation & Fairness Auditing (`test/`)

Contains dataset packing utilities and verification evaluation scripts for standard face benchmarks and Balanced Faces in the Wild (BFW).

## File Overview

| File | Description |
| :--- | :--- |
| `test_dctdp.py` | Main evaluation script. Loads a trained checkpoint and sensitivity tensor, applies the configured `NoisyActivation` mechanism at inference, and computes 10-fold verification accuracy across standard benchmarks as well as subgroup accuracy. |
| `conv_to_bin.py` | Converts aligned face image pairs and pair-list text files into binary `.bin` archives compatible with `test_dctdp.py`. |
| `utils.py` | Helper routines for `.bin` archive loading, embedding $L_2$-normalisation, cosine similarity scoring, and 10-fold cross-validation threshold selection. |
| `run_test.sh` | Example shell wrapper demonstrating evaluation flags for `test_dctdp.py`. |