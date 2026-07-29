**Project:** Quantum Data Encoding Methods for High-Dimensional (image) Classical Data Classification **Goal:** Compare encoding methods (angle, amplitude, basis, re-uploading, hybrid) across qubit counts and datasets.

---

## 1. Research Questions (fixed reference — do not edit)

1. Does changing the number of qubits improve classification performance?
2. Does changing the quantum encoding method improve performance?
3. Does combining multiple encoding methods improve performance?
4. Best trade-off: accuracy vs. computational complexity vs. circuit depth vs. training time vs. scalability vs. information preservation?

---

## 2. Fixed Setup (control variables — update only if you deliberately change the protocol, and note the date)

| Setting                 | Value                                 |
| ----------------------- | ------------------------------------- |
| CNN backbone            | CNNBackbone (3 blocks → 2048-d)       |
| Classifier head         | e.g. QuantumOnlyClassifier (128→32→2) |
| Optimizer               | e.g. Adam                             |
| Learning rate           | e.g. 1e-3                             |
| Batch size              | 16                                    |
| Epochs / early stopping | e.g. 50 epochs, patience 10           |
| Seeds used              | e.g. 0, 1, 2, 3, 4                    |
| Train/val/test split    | e.g. 70/15/15, fixed indices          |
| Simulator / device      | e.g. lightning.gpu, complex64         |
| Diff method             | e.g. adjoint                          |

_(Fill this in once, keep it as the "control group" reference. If it changes mid-project, log the change in section 5.)_

---

## 3. Run Log

One row per run. Copy the template row, fill in, append to bottom (don't reorder — keep chronological).

| Date    | Run ID | Dataset     | Encoding | N Qubits | Seed | Accuracy | F1  | AUC | Circuit Depth | Params (Q) | Params (C) | Train Time/Epoch (s) | Converged? | Notes |
| ------- | ------ | ----------- | -------- | -------- | ---- | -------- | --- | --- | ------------- | ---------- | ---------- | -------------------- | ---------- | ----- |
| July 21 | run001 | BreastMNIST | amp      | 4        | 0    |          |     |     |               |            |            |                      | Y/N        |       |
### Experiment 1: (July 21)
* BrestMNIST dataset
* qubit count :  4 
* Architecture : 2048 -> 16 -> 4x3 -> 128 -> 2
* Result : 
		- Till fold 1 there where no issue 
	 ===============================================================================================
	  Model                | Train Acc | Val Acc | Train Loss | Val Loss | Recall | Precision |     F1
     ===============================================================================================
	  Hybrid Fold 1        |    0.7284 |  0.7261 |     0.6156 |   0.6173 | 0.5000 |    0.3631 | 0.4207
	 ===============================================================================================
		- after that 
- Result saved : /mnt/md0/IITM/HILCPS/Quantum_Group/Narain/Tumour/extended_amplitude/brestmnist/11_qubit_checkpoint/log_print.txt

---

## 4. Summary Tables (fill in after each batch of runs — mean ± std across seeds)

### 4.1 Accuracy vs Qubit Count (per encoding)

|Encoding|4 qubits|8 qubits|12 qubits|16 qubits|20 qubits|30 qubits|
|---|---|---|---|---|---|---|
|Basis|||||||
|Angle|||||||
|Amplitude|||||||
|Re-uploading|||||||
|Hybrid (combined)|||||||

_(cell format: `mean ± std`)_

### 4.2 Trade-off Summary (best config per encoding)

|Encoding|Best N Qubits|Best Accuracy|Circuit Depth|Train Time/Epoch|Stability (runs converged / total)|
|---|---|---|---|---|---|
|Basis||||||
|Angle||||||
|Amplitude||||||
|Re-uploading||||||
|Hybrid||||||

### 4.3 Cross-Dataset Check

|Encoding|BreastMNIST Accuracy|PneumoniaMNIST Accuracy|Consistent?|
|---|---|---|---|
|||||

---

## 5. Protocol Changes / Deviations Log

Use this whenever you change something in Section 2 mid-project, or deviate from the planned run order. This is important for reproducibility — future-you (or examiners) will ask "wait, why does this run look different?"

|Date|What changed|Why|Runs affected|
|---|---|---|---|
|YYYY-MM-DD|e.g. lowered LR from 1e-2 to 1e-3|NaN divergence at epoch 4+|run012 onward|

---

## 6. Failure/Instability Notes

Track NaN/divergence issues explicitly — these are findings, not just bugs, for the trade-off question (Q4).

|Date|Run ID|Encoding|Qubits|Symptom|Root Cause (if found)|Fix Applied|
|---|---|---|---|---|---|---|
|||||e.g. NaN norm in AmplitudeEmbedding|||

---

## 7. Open Questions / Ideas for Later

- [ ] e.g. Try data re-uploading with 2 layers vs 4 layers
- [ ] e.g. Check if hybrid fusion benefits from weighting amp vs angle branch differently

---

## 8. Conclusions (fill in at the end)

**Q1 (qubit count):**

**Q2 (encoding method):**

**Q3 (combined encoding):**

**Q4 (best trade-off):**