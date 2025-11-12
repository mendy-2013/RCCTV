
```markdown
# RCCTV: Representative Coefficient Correlated Total Variation Regularizer

Codes for the **Representative Coefficient Correlated Total Variation (RCCTV)** regularizer,  
which encodes the newly discovered **low-rank** and **local smoothness** properties of the  
representative coefficient tensor under a **low-rank decomposition framework**.

---

## 📘 Overview
The RCCTV model provides a novel tensor regularization approach for hyperspectral and multispectral image restoration tasks.  
It leverages both **global low-rank correlation** and **local structural smoothness** by imposing total variation on representative coefficient tensors.

This repository includes MATLAB implementations of the RCCTV framework, experimental scripts, and supporting operators.

---

## 🧩 Features
- Low-rank tensor decomposition with RCCTV regularization  
- Local-smoothness preservation via spatial TV operator  
- Hyperspectral and multispectral data reconstruction examples  
- Modular MATLAB implementation for easy extension  

---

## 📂 Repository Structure

```

rcctv/
┣ PROPACk/              # Low-rank SVD toolbox
┣ prox_operators/       # Proximal operator implementations
┣ quality_assess/       # Image quality assessment metrics
┣ TV_operator/          # Total variation operator
┣ demo.m                # Main demo script
┣ demo_NLMU.m           # Alternative demo (nonlocal module)
┣ demo_RCNLM.m          # Alternative demo (correlated module)
┣ RCCTV_RPCA.m          # Main RCCTV decomposition function
┣ RCTV.m, RCNLM.m, etc. # Supporting model scripts
┣ *.mat                 # Example data
┗ README.md

````

---

## 🚀 How to Run

### Requirements
- MATLAB R2021a or later (recommended R2023a)
- No additional toolboxes required

### Quick Start
1. Clone or download this repository:
   ```bash
   git clone https://github.com/mendy-2013/rcctv.git
   cd rcctv
````

2. Open MATLAB and set the folder as your working directory.
3. Run the demo script:

   ```matlab
   >> demo
   ```
4. The reconstructed results and performance metrics will be displayed automatically.

---

## 🧠 Method Summary

Given an observed tensor **Y**, the RCCTV model solves:
[
\min_X ; |X|_* + \lambda ,\mathrm{RCCTV}(X)
]
where:

* ( |X|_* ) denotes the nuclear norm enforcing low-rankness;
* ( \mathrm{RCCTV}(X) ) encodes spatial smoothness and inter-coefficient correlations.

This formulation jointly captures **global correlations** and **local spatial regularities**, improving reconstruction accuracy across noisy or incomplete spectral data.

---

## 📈 Example Results

* Synthetic and real hyperspectral datasets (e.g., *Indian Pines*, *CAVE*)
* Metrics: PSNR, SSIM, SAM, ERGAS
* RCCTV achieves superior spectral and spatial fidelity compared with baseline low-rank models.

*(Detailed results and parameter settings can be found in the paper and demo scripts.)*

---
## 📄 Download
You can directly download the camera-ready paper and supplementary materials below:

- [📘 AAAI-26 Camera-Ready PDF](https://github.com/mendy-2013/RCCTV/raw/main/AAAI-26-Camera-Ready.pdf)
- [📕 Supplementary Material PDF](https://github.com/mendy-2013/RCCTV/raw/main/Supplementary_Material.pdf)

## 🧾 Citation

If you use this code or methodology in your research, please cite:

```bibtex
@article{Hu2025RCCTV,
  title     = {Representative Coefficient Correlated Total Variation for Low-Rank Tensor Decomposition},
  author    = {Mingdi Hu ; Hailin Wang; Shuaijiang Li; Kexin Shi;Jiangjun Peng},
  journal   = {To appear in AAAI 2026 (Main Track)},
  year      = {2026}
}
```

---

## 📫 Contact

**Author:** Mingdi Hu
**Affiliation:** Xi’an University of Posts and Telecommunications
**Email:** [humingdi2005@xupt.edu.cn](mailto:humingdi2005@xupt.edu.cn)
**GitHub:** [mendy-2013](https://github.com/mendy-2013)

---

## 🪪 License

This code is released for academic research purposes only.
For commercial use, please contact the authors for permission.

---

> © 2026 Mingdi Hu. All rights reserved.









=======
# RCCTV
MATLAB codes for the RCCTV regularizer: low-rank and locally smooth tensor modeling.
>>>>>>> 6c5e8335d1d3dc07328817e3ec2604a8e77d06a4
