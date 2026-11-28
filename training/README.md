WIP

### 2. `training/README.md`

```markdown
# Training & Sensitivity Extraction (`training/`)

Contains the frequency-domain perturbation modules, sensitivity calibration script, and distributed training pipeline.

## File Overview

| File | Description |
| :--- | :--- |
| `utils.py` | Implements BDCT block transformation, inverse DCT reconstruction, and the `NoisyActivation` module supporting both Laplacian (`noise_type='L'`) and $L_2$-normalised Gaussian (`noise_type='G'`) mechanisms with learnable per-frequency privacy budgets. |
| `model_irse_dct.py` | Frequency-domain `IR-SE` backbone that ingests block-DCT coefficients directly after `NoisyActivation` perturbation. |
| `make_sense.py` | Scans the training dataset to compute empirical element-wise frequency min/max bounds and saves the resulting sensitivity tensor (`.pt`). |
| `train.py` | Main training entrypoint supporting single- and multi-GPU execution, separate learning rates for the recognition backbone and privacy budget tensor, and checkpoint persistence for noise parameters. |
| `train.yaml` | Default configuration file specifying dataset roots, input resolution, batch size, optimiser schedules, and ArcFace head settings. |
| `calc_sensitivity.sh` | Example shell wrapper for running `make_sense.py`. |
| `run_train.sh` | Example shell wrapper for launching `train.py` via `torchrun`. |