### Traffic Flow

- **Problem:** Optimizing vehicle flow at heavily congested intersections with mixed traffic, including scenarios with imbalanced traffic flow across different directions.
- **Approach:** The problem is formulated as a **QUBO** model and solved using the **dimod** solver.
- **Contribution:** This is a (PoC) study that demonstrates the approach on a simple traffic intersection scenario and discusses the potential for **quantum advantage** when scaling to larger and more complex traffic intersections.

### Quantum Advantage in Machine Learning Pipelines 

**1. Core thesis:** QML is presented as _targeted augmentation_, not a wholesale replacement for classical ML — quantum components are inserted at specific bottleneck stages (feature extraction, kernels, classification, optimization) within otherwise hybrid classical-quantum pipelines.

**2. Where quantum enters the pipeline (per Table 1):** Six integration points are mapped — encoding/feature mapping (angle/amplitude encoding, data re-uploading), feature extraction (QCNN, DQFE, QAE), kernel computation (fidelity-based QSVM kernels), classification (VQC, hybrid QNN heads), optimization (quantum annealing, QAOA), clustering (quantum k-means/spectral clustering), and boosting (QBoost via QUBO).

**3. Key mechanisms:** Quantum advantage stems from exponentially large Hilbert spaces enabling kernel similarity computations that are classically intractable for deep circuits; QCNN achieves O(log n) trainable parameters via entanglement + pooling (useful for annotation-scarce data); quantum annealing/QAOA exploit tunnelling to escape local optima in NP-hard combinatorial (QUBO/Ising) problems.

**4. Application domains (per Table 2):** Seven domains are mapped to techniques — satellite image classification (QCNN/QSVM/DQFE), anomaly detection (QAE, one-class QSVM), fraud detection (QSVM/VQC, addressing class imbalance), network intrusion detection (QSVM/QAE/VQC), cybersecurity optimization (annealing/QAOA for firewall placement, attack graph hardening), medical imaging (QCNN/DQFE), and drug discovery (VQE for molecular Hamiltonians).

**5. Conclusion/research frontier:** The paper closes by noting the open-source/NISQ hardware ecosystem is mature enough for experimental validation, and frames the open research question as empirical — quantifying _where and by how much_ quantum methods outperform strong classical baselines under realistic constraints, rather than asserting general superiority.

### Quantum Oracle Sketching 

**1. Core thesis:** This paper addresses the end-to-end data-loading bottleneck in QML — even if a quantum advantage exists in theory, it's moot if loading classical data into the quantum computer (or reading out results) is itself expensive. They claim a solution that closes this gap with a _provable, exponential_ (not just theoretical) advantage.

**2. Proposed method:** "Quantum oracle sketching" combined with classical shadows — a small quantum computer (polylogarithmic in dataset size, under 60 qubits for million-point datasets) processes classical data **streamed one sample at a time**, with no QRAM and no need to ever store the full dataset in quantum memory.

**3. Four-stage pipeline:** (1) stream classical samples, each read once then discarded → (2) quantum oracle sketching applies a phase rotation per sample, building a virtual oracle coherently → (3) a quantum algorithm (QSVT) processes the oracle into a small quantum state (~poly(log N) qubits) → (4) interferometric classical shadows extract a compact, reusable classical model that runs on ordinary hardware forever, with no further quantum involvement.

**4. Proven advantage (not just heuristic):** For tasks like large-scale classification and dimension reduction, they prove a small quantum computer can solve the task while any classical computer matching that accuracy must be exponentially larger — and even classical computers that _are_ exponentially larger but not quite large enough still need superpolynomially more samples/time.

**5. Experimental validation:** Tested on two real datasets — single-cell RNA sequencing (PBMC immune cells, classifying T cells vs. B cells; ~20,000 gene features per cell) and IMDb movie review sentiment analysis (binary classification + dimension reduction) — showing 4–6 orders of magnitude size/memory reduction using fewer than 60 logical qubits. Code is available on GitHub.

### Music Success Prediction 

**1. Core thesis:** This document proposes a hybrid classical-quantum framework for predicting music/song commercial success, structured as a progression from classical baselines through multimodal deep learning to a speculative quantum-augmented layer — with quantum components handling specific computationally intense sub-tasks rather than replacing the pipeline.

**2. Feature taxonomy:** Features are split by lifecycle availability — pre-release (low/high-level audio descriptors like tempo/danceability/valence, NLP/LLM-based lyrical sentiment analysis, artist career trajectory metadata, and social virality signals like TikTok share velocity) versus early post-release trajectory features (skip rate, save rate, playlist adds within 4–24 hours), with the latter only usable for sustained-success models, not strict pre-release prediction.

**3. Classical modeling baseline:** A progression from a classical ML baseline (XGBoost/Random Forest on Spotify audio features, reportedly up to 88% accuracy on Billboard success) through Hit Song Science models (e.g., HSP-TL using triplet-loss ranking) to multimodal deep learning (e.g., GAMENet fusing audio, lyrics, and metadata, claiming ~12% accuracy improvement over baselines).

**4. Quantum frontier (five proposed applications):** Quantum annealing for QUBO-based feature selection; Quantum k-NN + Grover's Search for "hit twin" similarity search (explicitly flagged as bottlenecked by the lack of commercial-scale QRAM); QNLP via DisCoCat models for compositional lyric meaning; PQC-based quantum generative models for "what-if" hit simulation; and quantum Bayesian inference for calibrated uncertainty estimation on high-stakes prediction decisions.

**5. Proposed hybrid pipeline & grounding:** A four-step practical pipeline (classical data collection → quantum feature selection → quantum embedding/similarity search → classical fusion and final prediction) is sketched, and the quantum claims are anchored to two cited papers (one 2026 EPJ Web of Conferences paper on cold-start/continuation in music systems, one 2022 Springer book chapter on QNLP for musical intelligence).