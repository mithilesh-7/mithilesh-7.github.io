# Mithilesh Gollapelli

**AI / ML Engineer · Computer Science PhD researcher at the University of Missouri–Columbia**

I build machine learning systems for problems where the data doesn't pin down a single
answer. Neural operators, generative posterior inference, and physics-based validation —
so a model returns a calibrated set of plausible explanations instead of one confident guess.

Three years of production ML engineering before the PhD, which is why the research is built
to be deployed.

🔗 **[mithilesh-7.github.io](https://mithilesh-7.github.io)** — portfolio, with a live
reflectivity simulation running the actual forward model my research inverts
📄 [Résumé](https://mithilesh-7.github.io/Mithilesh_Gollapelli_Resume.pdf) ·
💼 [LinkedIn](https://www.linkedin.com/in/mithilesh-gollapelli-1a177613b/) ·
✉️ mithilesh.gollapelli7@gmail.com

**Open to Summer 2027 research internships and full-time AI/ML roles.**

---

## What I'm working on

**Amortized Bayesian inversion for neutron reflectometry.** A neutron beam measures a
layered membrane but loses phase, so many structures explain nearly the same curve. A
Fourier Neural Operator encodes the measurement and a conditional normalizing flow learns
a full posterior over 16 physical parameters — R² 0.952 across 3M samples, inference in
milliseconds where classical fitting takes hours.

Around that sit three other threads: automated data-quality gating so bad measurements
never reach the model, physics-derived audits (Fisher information, van Trees floors,
do-attribution) that test whether a posterior narrows for the reasons the physics says it
should, and causal representation learning aimed at instruments that choose their own next
measurement.

## Selected work

| Project | What it is | Result |
|---|---|---|
| **SILO+** | Latent-diffusion operator for image restoration on FFHQ, frozen Stable Diffusion VAE/UNet | ~48% LPIPS gain (inpainting), ~47% (deblur) |
| **Protein disorder prediction** | Residue-level classifier fusing ESM-2 embeddings with CNN, Transformer, BiLSTM and a gated head | ROC-AUC 0.836 · MCC 0.469 |
| **Review sentiment & rating** | RoBERTa / DistilBERT, 3-class sentiment and 5-class rating | ~84% / ~80% accuracy |
| **Antibiotic resistance** | Multi-label clinical prediction, SMOTE for imbalance | LightGBM ~0.90 F1 · ~0.96 ROC-AUC |
| **Redlining's Legacy** | Master's thesis joining HOLC maps with census, EPA and crime data | +4.8% victimization risk, ~2× pollutant density |

## Papers & service

- *Amortized Bayesian Inversion of Multi-Contrast Neutron Reflectometry* — under review, **IEEE DSAA 2026**
- *What Can This Experiment Actually Determine?* — under review, **AI4S'26 workshop @ SC26**
- Posters accepted at **SciFM 2026** and **SXNS18** (Argonne National Laboratory)
- Peer reviewer, **IEEE DSAA 2026**

## Tools

`Python` `PyTorch` `TensorFlow` `SQL` `C++` · Fourier Neural Operators, normalizing flows,
flow matching, diffusion models, Transformers · Hugging Face, RoBERTa, ESM-2, RAG ·
structural causal models, do-calculus, counterfactuals · AWS SageMaker, Lambda, S3,
Docker, Linux · scikit-learn, XGBoost, LightGBM, Pandas, NumPy, SciPy# CV
