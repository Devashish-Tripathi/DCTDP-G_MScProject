<!-- <img src="recognition/doc/logo.png" title="Logo" width="600" /> -->

WIP

## Rough Overview
Python 3.10

DCTDP modification from Tencent TFace Library.

Baseline:

**`2022.9`**: `Privacy-Preserving Face Recognition with Learnable Privacy Budgets in Frequency Domain` accepted by **ECCV2022**. 
[[paper](https://arxiv.org/abs/2207.07316)]

## License and Attribution
This repository is a modified fork of [Tencent/TFace](https://github.com/Tencent/TFace), originally released under the Apache 2.0 License. 

Modifications made for this project:
- Pruned unused tasks, backbones, and detection modules.
- Isolated and adapted the DCTDP pipeline for standalone execution.
- Updated data-loading integrations (dareblopy-dx).

See `LICENSE.txt` for the original license text and third-party notices.

# Differentially Private Frequency-Based Face Recognition (DCTDP-G)

Official implementation for the MSc thesis **"Differentially Private Frequency-Based Privacy-Preserving Face Recognition"** (University of Birmingham & IIT Madras, 2026), built upon the [Tencent/TFace](https://github.com/Tencent/TFace) framework.

This repository provides:
1. **DCTDP-G ($L_2$-Normalised Gaussian Mechanism):** Extends frequency-domain differential privacy with $L_2$-sensitivity calibration, zero-centred noise injection, and decoupled privacy-budget optimisation under $(\varepsilon, \delta)$-differential privacy.
2. **Corrected DCTDP-S (Laplacian Baseline):** Fixes frequency-channel sensitivity scaling and location-shift inconsistencies in the original BDCT perturbation pipeline.
3. **Demographic Fairness Auditing:** End-to-end verification and subgroup accuracy gap ($\Delta_g$) evaluation across standard benchmarks and Balanced Faces in the Wild (BFW).

---

## Repository Structure

```text
.
├── License.txt              # Upstream Apache 2.0 license
├── requirements.txt         # Python dependencies
├── training/                # Frequency sensitivity extraction & model training
│   ├── make_sense.py        # Computes channel-wise empirical BDCT sensitivity bounds
│   ├── model_irse_dct.py    # Frequency-domain IR-SE-50 backbone with BDCT input pipeline
│   ├── utils.py             # NoisyActivation module (Laplacian & L2-Gaussian mechanisms)
│   ├── train.py             # Distributed training entrypoint with decoupled backbone/budget LRs
│   ├── train.yaml           # Training hyperparameters and dataset/checkpoint configuration
│   ├── calc_sensitivity.sh  # Wrapper script for sensitivity extraction
│   └── run_train.sh         # Wrapper script for model training
├── test/                    # Benchmark verification & fairness evaluation
│   ├── conv_to_bin.py       # Converts aligned evaluation image pairs into binary .bin format
│   ├── test_dctdp.py        # Evaluates verification accuracy across standard & BFW benchmarks
│   ├── utils.py             # Verification pair loaders, TAR@FAR, and 10-fold cross-validation
│   └── run_test.sh          # Wrapper script for evaluation
└── torchkit/                # Core TFace backbones, TFRecord/Index parsers, heads, and hooks
InstallationCreate a Python 3.10 virtual environment and install PyTorch 1.12.1 (adjust the CUDA index URL to match your driver):Bashpython -m venv venv
source venv/bin/activate
pip install torch==1.12.1 torchvision==0.13.1 --extra-index-url [https://download.pytorch.org/whl/cu113](https://download.pytorch.org/whl/cu113)
Install remaining dependencies:Bashpip install -r requirements.txt
End-to-End WorkflowStep 1: Extract Frequency-Domain Sensitivity BoundsCompute the empirical element-wise minimum and maximum BDCT frequency bounds ($r_{\min}, r_{\max}$) across the training dataset (e.g., BUPT-CBFace-50 or BUPT-BalancedFace):Bashcd training
python make_sense.py \
    --data_root ../data/BUPT-CBFace-50 \
    --save_path ../checkpoints/sensitivity_cbface50.pt
Step 2: Train Privacy-Preserving Backbone (DCTDP-G or DCTDP-S)Configure dataset paths, backbone (IR_50), head (ArcFace), and privacy parameters in training/train.yaml, then launch training:Train DCTDP-G (Gaussian mechanism, $\varepsilon = 4.0, \delta = 10^{-6}$):Bashcd training
torchrun --nproc_per_node=1 train.py \
    --config train.yaml \
    --noise_type G \
    --budget_mean 4.0 \
    --delta 1e-6 \
    --sensitivity True \
    --sens_pth ../checkpoints/sensitivity_cbface50.pt
Train DCTDP-S (Corrected Laplacian baseline, $\varepsilon = 4.0$):Bashcd training
torchrun --nproc_per_node=1 train.py \
    --config train.yaml \
    --noise_type L \
    --budget_mean 4.0 \
    --sensitivity True \
    --sens_pth ../checkpoints/sensitivity_cbface50.pt
Step 3: Evaluate Verification & Demographic Fairness(Optional) Pack evaluation image pairs into .bin archives using test/conv_to_bin.py.Run verification across standard benchmarks (LFW, CFP-FP, AgeDB-30, CALFW, CPLFW) and BFW subgroups:Bashcd test
python test_dctdp.py \
    --checkpoint ../checkpoints/dctdp_g_eps4.pth \
    --eval_dir ../data/eval_bins \
    --noise_type G \
    --delta 1e-6 \
    --sens_pth ../checkpoints/sensitivity_cbface50.pt
Attribution & LicenseThis codebase is adapted from Tencent/TFace and original DCTDP under the Apache License 2.0 (see License.txt). All modifications and new modules are copyright (c) 2026 Devashish Tripathi.