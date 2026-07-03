**Lab:** HILCPS — IIT Madras  
**Framework:** CUDA-Q 0.14.2 | cuQuantum 26.3.2  
**Date:** July 2026

---
## System Specifications

| Component   | Details                              |
| ----------- | ------------------------------------ |
| Machine     | cessa-G242-Z11-00 — Ubuntu 22.04 LTS |
| CPU         | AMD EPYC 7742 — 64 cores             |
| RAM         | 503 GB                               |
| GPU 0–3     | NVIDIA A100 80GB PCIe × 4            |
| GPU 4       | NVIDIA T400 4GB (excluded)           |
| Total VRAM  | 320 GB (4 × A100)                    |
| CUDA Driver | 535.309.01 → CUDA 12.2               |
| P2P Links   | Full mesh — all 4 A100s ✅            |
| CUDA-Q      | 0.14.2                               |
| cuQuantum   | 26.3.2                               |

---

## Master Benchmark Table

|S.No|Target|Method|Hardware|Precision|Bytes/amp|Theoretical Max|Practical Max|Memory at Max|Circuit|Time at Max|
|---|---|---|---|---|---|---|---|---|---|---|
|1|nvidia-mgpu|Statevector|4 × A100|fp64|16|34 qubits|**34 qubits**|256 GB|GHZ|43.89s|
|2|nvidia-fp64|Statevector|1 × A100|fp64|16|32 qubits|**30 qubits**|16 GB|GHZ|0.34s|
|3|nvidia-mqpu-fp64|Statevector|4 × A100 (parallel)|fp64|16|32 qubits|**30 qubits**|16 GB/GPU|GHZ|0.34s|
|4|qpp-cpu|Statevector|CPU 503 GB RAM|fp64|16|35 qubits|**31 qubits**|32 GB|GHZ|1252s|
|5|tensornet|Tensor Network|1 × A100|fp64|—|50+ qubits|**20 qubits**|—|GHZ|0.14s|
|6|tensornet|Tensor Network|1 × A100|fp64|—|200+ qubits|**200+ qubits**|—|QAOA linear|0.08s|
|7|tensornet-mps|MPS|1 × A100|fp64|—|300+ qubits|**300+ qubits**|—|QAOA linear|—|
|8|density-matrix-cpu|Density Matrix|CPU 503 GB RAM|fp64|16|17 qubits|**16 qubits**|64 GB|GHZ|1238s|
|9|stim|Stabilizer|CPU|N/A|N/A|unlimited*|**50+ qubits**|negligible|GHZ|0.04s|

> *stim unlimited for Clifford-only circuits — not universal quantum computation

---

## Notes

**Theoretical Max formula (statevector only):**

```
max_qubits = floor( log2( available_memory / bytes_per_amp ) )
```

**Why practical < theoretical:**

- cuStateVec needs ~10% working buffer on top of statevector
- GPU memory partially occupied by system processes at runtime
- mqpu does not combine GPU memory — each GPU limited to 80 GB individually

**tensornet and tensornet-mps — circuit and API matter:**

- GHZ (max entanglement) + sample() → fails beyond 20 qubits
- QAOA linear (low entanglement) + observe() → 200+ / 300+ qubits
- Key insight: observe() contracts tensor network directly without storing 2ⁿ amplitudes

**tensornet-mps:**

- Single GPU only by design — chain structure cannot be split across GPUs
- Approximate simulator — truncates singular values to keep MPS tractable
- Works well for low entanglement circuits (QAOA, VQE)

**density-matrix memory formula:**

```
memory = 4ⁿ × 16 bytes
at 16 qubits = 64 GB
at 17 qubits = 256 GB  ← exceeds RAM
```

**stim limitation:**

- Clifford gates only: H, CNOT, S, Pauli
- Cannot simulate VQE, QAOA, or general QML circuits
- Memory scales as O(n²) — no memory ceiling for Clifford circuits