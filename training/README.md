
This folder contains training-related files..

## File Overview

| File | Description |
| :--- | :--- |
| `calc_sensitivity.sh` | Script file for running `make_sense.py`. |
| `make_sense.py` | Scans the training dataset to compute sensitivity. |
| `model_irse_dct.py` | Frequency-domain `IR-SE` backbone that ingests block-DCT coefficients directly after `NoisyActivation` perturbation. |
| `run_train.sh` | Script launching `train.py` via `torchrun`. |
| `train.py` | Main training code. |
| `train.yaml` | Default configuration file specifying training settings. |
| `utils.py` | Contains helper functions such as BDCT block transformation, inverse DCT reconstruction, and the `NoisyActivation` module supporting both Laplacian (`noise_type='L'`) and Gaussian (`noise_type='G'`) mechanisms. |