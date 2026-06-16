#!/bin/bash
echo "========== OS =========="
uname -a
cat /etc/os-release | grep -E "^NAME|^VERSION"

echo "========== CPU =========="
lscpu | grep -E "Model name|CPU\(s\):|Thread|Core"
free -h

echo "========== STORAGE =========="
df -h ~

echo "========== GPU =========="
nvidia-smi 2>/dev/null || echo "No nvidia-smi found"

echo "========== CUDA =========="
nvcc --version 2>/dev/null || echo "nvcc not found"

echo "========== PYTHON =========="
python --version
which python

echo "========== CONDA =========="
conda info 2>/dev/null || echo "No conda"
conda env list 2>/dev/null

echo "========== PACKAGES =========="
pip list 2>/dev/null | grep -E "torch|tensorflow|jax|numpy|transformers|cuda"

echo "========== PYTORCH CHECK =========="
python -c "
import torch
print('PyTorch:', torch.__version__)
print('CUDA available:', torch.cuda.is_available())
print('CUDA version:', torch.version.cuda)
print('GPUs:', torch.cuda.device_count())
for i in range(torch.cuda.device_count()):
    p = torch.cuda.get_device_properties(i)
    print(f'  [{i}] {p.name} — {round(p.total_memory/1e9,2)} GB')
" 2>/dev/null || echo "PyTorch not installed"

echo "========== SCHEDULER =========="
which sbatch && sinfo 2>/dev/null || echo "No SLURM"
which qsub   2>/dev/null || echo "No PBS"
which bsub   2>/dev/null || echo "No LSF"

echo "========== INTERNET =========="
curl -s --max-time 5 https://pypi.org > /dev/null && echo "Internet: YES" || echo "Internet: NO"

echo "========== DONE =========="
