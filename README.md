<!-- <img src="recognition/doc/logo.png" title="Logo" width="600" /> -->

# Differentially Private Frequency-Based Face Recognition (DCTDP-G)

Implementation for the MSc thesis **"Differentially Private Frequency-Based Privacy-Preserving Face Recognition"** (University of Birmingham & IIT Madras, 2026), built upon the [Tencent/TFace](https://github.com/Tencent/TFace) framework and based on the work: `Privacy-Preserving Face Recognition with Learnable Privacy Budgets in Frequency Domain` [[paper](https://arxiv.org/abs/2207.07316)]

This repository provides:
1. **DCTDP-G (Gaussian Mechanism):** Extends frequency-domain differential privacy to Gaussian mechanism.
2. **Corrected DCTDP-S (Laplacian Baseline):** Fixes frequency-channel sensitivity scaling and location-shift inconsistencies in the original BDCT perturbation pipeline.
3. **Demographic Fairness Auditing:** End-to-end verification and subgroup accuracy gap ($\Delta_g$) evaluation across standard benchmarks and Balanced Faces in the Wild (BFW).

**Author: Devashish Tripathi**

Experimentations were conducted on the University of Birmingham's BlueBEAR HPC service. Please see [http://www.birmingham.ac.uk/bear](http://www.birmingham.ac.uk/bear) for more details.

This codebase is primarily based on GitHub and can be found at the url: [https://github.com/Devashish-Tripathi/DCTDP-G_MScProject/tree/master/test](https://github.com/Devashish-Tripathi/DCTDP-G_MScProject/tree/master/test)

As per requirements, updates were also carried forward to the project GitLab repo, which can be found a the url: [https://git.cs.bham.ac.uk/projects-2025-26/dxt563](https://git.cs.bham.ac.uk/projects-2025-26/dxt563)

## License and Attribution
This repository is a modified fork of [Tencent/TFace](https://github.com/Tencent/TFace), originally released under the Apache 2.0 License. 

Modifications made for this project:
- Pruned unused tasks, backbones, and detection modules.
- Isolated and adapted the DCTDP pipeline for standalone execution.
- Updated data-loading integrations (dareblopy-dx).

See `LICENSE.txt` for the original license text and third-party notices.


## Repository Structure

```text
.
├── License.txt              
├── requirements.txt         
├── training/                
│   ├── make_sense.py        
│   ├── model_irse_dct.py    
│   ├── utils.py             
│   ├── train.py             
│   ├── train.yaml           
│   ├── calc_sensitivity.sh  
│   └── run_train.sh         
├── test/                    
│   ├── conv_to_bin.py       
│   ├── test_dctdp.py        
│   ├── utils.py             
│   └── run_test.sh          
└── torchkit/                
```

## Installation

Create a Python 3.10 virtual environment and install dependencies: 

```bash
pip install -r requirements.txt
```
The setup is verified on Python 3.10 and Linux based environments.


## End-to-End Workflow

1. **(Optional) Extract Frequency-Domain Sensitivity Bounds**: If required, compute the empirical element-wise minimum and maximum BDCT frequency bounds ($r_{\min}, r_{\max}$) across the training dataset. Make necessary changed to script calc_sensitivity.sh then from repo root:

``` bash
cd training
bash calc_sensitivity.sh
```

2. **Train Privacy-Preserving Backbone**: Configure relevant settings in training/train.yaml and training/run_train,sh, then from the repo root:

``` bash
cd training
bash run_train.sh
```

3. **(Optional) Create Evaluation bin files**: If required, modify test/conv_to_bin.py and prepare evaluation image pairs into .bin archives. From repo root:

``` bash
cd test
python conv_to_bin.py
```

4. **Evaluation**: Make necessary configuration changes to test/run_test.sh and then from repo root:

``` bash
cd test
bash run_test.sh
```