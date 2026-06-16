```
========== OS ==========
Linux cessa-G242-Z11-00 6.8.0-85-generic #85~22.04.1-Ubuntu SMP PREEMPT_DYNAMIC Fri Sep 19 16:18:59 UTC 2 x86_64 x86_64 x86_64 GNU/Linux
NAME="Ubuntu"
VERSION_ID="22.04"
VERSION="22.04.5 LTS (Jammy Jellyfish)"
VERSION_CODENAME=jammy
========== CPU ==========
CPU(s):                               64
Model name:                           AMD EPYC 7742 64-Core Processor
Thread(s) per core:                   1
Core(s) per socket:                   64
NUMA node0 CPU(s):                    0-63
               total        used        free      shared  buff/cache   available
Mem:           503Gi        81Gi        16Gi       739Mi       406Gi       417Gi
Swap:          2.0Gi       2.0Gi        38Mi
========== STORAGE ==========
Filesystem      Size  Used Avail Use% Mounted on
/dev/nvme1n1p3  1.8T  1.2T  491G  71% /
========== GPU ==========
Tue Jun 16 10:20:16 2026       
+---------------------------------------------------------------------------------------+
| NVIDIA-SMI 535.274.02             Driver Version: 535.274.02   CUDA Version: 12.2     |
|-----------------------------------------+----------------------+----------------------+
| GPU  Name                 Persistence-M | Bus-Id        Disp.A | Volatile Uncorr. ECC |
| Fan  Temp   Perf          Pwr:Usage/Cap |         Memory-Usage | GPU-Util  Compute M. |
|                                         |                      |               MIG M. |
|=========================================+======================+======================|
|   0  NVIDIA A100 80GB PCIe          Off | 00000000:01:00.0 Off |                    0 |
| N/A   44C    P0              69W / 300W |   3685MiB / 81920MiB |      0%      Default |
|                                         |                      |             Disabled |
+-----------------------------------------+----------------------+----------------------+
|   1  NVIDIA A100 80GB PCIe          Off | 00000000:43:00.0 Off |                    0 |
| N/A   37C    P0              44W / 300W |     26MiB / 81920MiB |      0%      Default |
|                                         |                      |             Disabled |
+-----------------------------------------+----------------------+----------------------+
|   2  NVIDIA A100 80GB PCIe          Off | 00000000:81:00.0 Off |                    0 |
| N/A   35C    P0              40W / 300W |     26MiB / 81920MiB |      0%      Default |
|                                         |                      |             Disabled |
+-----------------------------------------+----------------------+----------------------+
|   3  NVIDIA T400 4GB                Off | 00000000:82:00.0 Off |                  N/A |
| 38%   42C    P8              N/A /  31W |     13MiB /  4096MiB |      0%      Default |
|                                         |                      |                  N/A |
+-----------------------------------------+----------------------+----------------------+
|   4  NVIDIA A100 80GB PCIe          Off | 00000000:C1:00.0 Off |                    0 |
| N/A   34C    P0              44W / 300W |     26MiB / 81920MiB |      0%      Default |
|                                         |                      |             Disabled |
+-----------------------------------------+----------------------+----------------------+
                                                                                         
+---------------------------------------------------------------------------------------+
| Processes:                                                                            |
|  GPU   GI   CI        PID   Type   Process name                            GPU Memory |
|        ID   ID                                                             Usage      |
|=======================================================================================|
|    0   N/A  N/A      2566      G   /usr/lib/xorg/Xorg                            4MiB |
|    0   N/A  N/A   1258447      G   /usr/lib/xorg/Xorg                            4MiB |
|    0   N/A  N/A   1657801      C   ...essa/anaconda3/envs/iitm/bin/python     1828MiB |
|    0   N/A  N/A   4039135      C   python                                     1744MiB |
|    0   N/A  N/A   4177517      G   ...gnu/webkit2gtk-4.0/WebKitWebProcess       57MiB |
|    1   N/A  N/A      2566      G   /usr/lib/xorg/Xorg                            4MiB |
|    1   N/A  N/A   1258447      G   /usr/lib/xorg/Xorg                            4MiB |
|    2   N/A  N/A      2566      G   /usr/lib/xorg/Xorg                            4MiB |
|    2   N/A  N/A   1258447      G   /usr/lib/xorg/Xorg                            4MiB |
|    3   N/A  N/A      2566      G   /usr/lib/xorg/Xorg                            4MiB |
|    3   N/A  N/A   1258447      G   /usr/lib/xorg/Xorg                            4MiB |
|    4   N/A  N/A      2566      G   /usr/lib/xorg/Xorg                            4MiB |
|    4   N/A  N/A   1258447      G   /usr/lib/xorg/Xorg                            4MiB |
+---------------------------------------------------------------------------------------+
========== CUDA ==========
nvcc: NVIDIA (R) Cuda compiler driver
Copyright (c) 2005-2022 NVIDIA Corporation
Built on Wed_Sep_21_10:33:58_PDT_2022
Cuda compilation tools, release 11.8, V11.8.89
Build cuda_11.8.r11.8/compiler.31833905_0
========== PYTHON ==========
check_system.sh: line 20: python: command not found
========== CONDA ==========

     active environment : None
            shell level : 0
       user config file : /home/sports/.condarc
 populated config files : /opt/conda/.condarc
                          /home/sports/.condarc
          conda version : 26.1.1
    conda-build version : not installed
         python version : 3.12.11.final.0
                 solver : libmamba (default)
       virtual packages : __archspec=1=zen2
                          __conda=26.1.1=0
                          __cuda=12.2=0
                          __glibc=2.35=0
                          __linux=6.8.0=0
                          __unix=0=0
       base environment : /opt/conda  (writable)
      conda av data dir : /opt/conda/etc/conda
  conda av metadata url : None
           channel URLs : https://conda.anaconda.org/conda-forge/linux-64
                          https://conda.anaconda.org/conda-forge/noarch
                          https://repo.anaconda.com/pkgs/main/linux-64
                          https://repo.anaconda.com/pkgs/main/noarch
                          https://repo.anaconda.com/pkgs/r/linux-64
                          https://repo.anaconda.com/pkgs/r/noarch
          package cache : /opt/conda/pkgs
                          /home/sports/.conda/pkgs
       envs directories : /mnt/md0/IITM/ipcv/3DGS/code/vggsfm/miniconda/envs
                          /mnt/md0/IITM/HILCPS/Quantum_Group/miniconda/envs
                          /mnt/md0/IITM/ipcv/sujal/miniconda3/envs
                          /opt/conda/envs
                          /mnt/md0/IITM/ipcv/env_3DGS
                          /mnt/md0/IITM/ipcv/3DGS/code/vanilla-3dgs/miniconda/envs
                          /mnt/md0/IITM/ipcv/3DGS/code/HAT/miniconda/envs
                          /mnt/md0/IITM/ipcv/3DGS/code/splatsure/miniconda/envs
                          /home/sports/.conda/envs
    temporary directory : /tmp
               platform : linux-64
             user-agent : conda/26.1.1 requests/2.32.4 CPython/3.12.11 Linux/6.8.0-85-generic ubuntu/22.04.5 glibc/2.35 solver/libmamba conda-libmamba-solver/25.4.0 libmambapy/2.1.1
                UID:GID : 1001:1001
             netrc file : /home/sports/.netrc
           offline mode : False


# conda environments:
#
# * -> active
# + -> frozen
                         /home/sports/Documents/Akhil B/KLA AI Hackathon/miniconda/envs/kla_restore
                         /home/sports/Documents/Akhil B/miniconda/envs/kla_restore
                         /home/sports/miniconda/envs/hat_kla
                         /media/admin_cessa/sports/IITM/ipcv/abhijeet/ab_works/codebase/MESH2IR/miniconda/envs/mesh2ir
                         /media/admin_cessa/sports/IITM/ipcv/abhijeet/ab_works/codebase/miniconda/envs/mesh2ir
                         /mnt/md0/IITM/HILCPS/CRICKET/miniconda/envs/.badminton_env
                         /mnt/md0/IITM/HILCPS/Pranesh/.conda
                         /mnt/md0/IITM/HILCPS/Pranesh/.envs/fedexworks
                         /mnt/md0/IITM/HILCPS/Pranesh/Normal_Fine_Tuning/miniconda/envs/env
                         /mnt/md0/IITM/HILCPS/Pranesh/Tool_Use_Fine_Tuning/miniconda/envs/env
                         /mnt/md0/IITM/HILCPS/Pranesh/fedex/miniconda/envs/rag_env
                         /mnt/md0/IITM/HILCPS/Pranesh/fedex/miniconda/envs/rag_env_clean
                         /mnt/md0/IITM/HILCPS/Pranesh/fedex/miniconda/envs/rag_env_clean1
                         /mnt/md0/IITM/HILCPS/Quantum_Group/shared_envs/cirq-env
                         /mnt/md0/IITM/HILCPS/Quantum_Group/shared_envs/cudaq-env
                         /mnt/md0/IITM/HILCPS/Quantum_Group/shared_envs/pennylane-env
                         /mnt/md0/IITM/HILCPS/Quantum_Group/shared_envs/qibo-env
                         /mnt/md0/IITM/HILCPS/Quantum_Group/shared_envs/qiskit-env
                         /mnt/md0/IITM/HILCPS/Quantum_Group/shared_envs/qulacs-env
                         /mnt/md0/IITM/HILCPS/rs/miniconda
hat_env                  /mnt/md0/IITM/ipcv/3DGS/code/HAT/miniconda/envs/hat_env
splatsure                /mnt/md0/IITM/ipcv/3DGS/code/splatsure/miniconda/envs/splatsure
gaussian_splatting       /mnt/md0/IITM/ipcv/3DGS/code/vanilla-3dgs/miniconda/envs/gaussian_splatting
Gaussians4D              /mnt/md0/IITM/ipcv/3DGS/code/vggsfm/miniconda/envs/Gaussians4D
decouple_uw              /mnt/md0/IITM/ipcv/3DGS/code/vggsfm/miniconda/envs/decouple_uw
fpir_revanth_new         /mnt/md0/IITM/ipcv/3DGS/code/vggsfm/miniconda/envs/fpir_revanth_new
gs4d_uw                  /mnt/md0/IITM/ipcv/3DGS/code/vggsfm/miniconda/envs/gs4d_uw
habitat                  /mnt/md0/IITM/ipcv/3DGS/code/vggsfm/miniconda/envs/habitat
hv_foley                 /mnt/md0/IITM/ipcv/3DGS/code/vggsfm/miniconda/envs/hv_foley
last30days               /mnt/md0/IITM/ipcv/3DGS/code/vggsfm/miniconda/envs/last30days
loftr                    /mnt/md0/IITM/ipcv/3DGS/code/vggsfm/miniconda/envs/loftr
penny                    /mnt/md0/IITM/ipcv/3DGS/code/vggsfm/miniconda/envs/penny
physdecouple             /mnt/md0/IITM/ipcv/3DGS/code/vggsfm/miniconda/envs/physdecouple
prts_uw                  /mnt/md0/IITM/ipcv/3DGS/code/vggsfm/miniconda/envs/prts_uw
sceacoustics             /mnt/md0/IITM/ipcv/3DGS/code/vggsfm/miniconda/envs/sceacoustics
tune_a_video             /mnt/md0/IITM/ipcv/3DGS/code/vggsfm/miniconda/envs/tune_a_video
twa                      /mnt/md0/IITM/ipcv/3DGS/code/vggsfm/miniconda/envs/twa
v_deep                   /mnt/md0/IITM/ipcv/3DGS/code/vggsfm/miniconda/envs/v_deep
vggsfm                   /mnt/md0/IITM/ipcv/3DGS/code/vggsfm/miniconda/envs/vggsfm
vggt_env                 /mnt/md0/IITM/ipcv/3DGS/code/vggsfm/miniconda/envs/vggt_env
vp2p                     /mnt/md0/IITM/ipcv/3DGS/code/vggsfm/miniconda/envs/vp2p
                         /mnt/md0/IITM/ipcv/3DGS/envs/diff
                         /mnt/md0/IITM/ipcv/Rohith/micromamba/envs/gaussian_grouping
                         /mnt/md0/IITM/ipcv/Rohith/miniconda/envs/3studio
                         /mnt/md0/IITM/ipcv/Rohith/miniconda/envs/LucidDreamer
                         /mnt/md0/IITM/ipcv/abhijeet/ab_works/3d_audio/16kHz/unet/miniconda/envs/audio3d_copy
                         /mnt/md0/IITM/ipcv/abhijeet/ab_works/3d_audio/FPIR/miniconda/envs/fpir_revanth
                         /mnt/md0/IITM/ipcv/abhijeet/ab_works/3d_audio/miniconda/envs/ab_i2r
                         /mnt/md0/IITM/ipcv/abhijeet/ab_works/3d_audio/vocos/miniconda/envs/vocos_train
                         /mnt/md0/IITM/ipcv/abhijeet/ab_works/miniconda/envs/vocos_env
                         /mnt/md0/IITM/ipcv/abhijeet/dataset/3D-Front/3D-FRONT-SURFACE/0a25c251-7c80-4808-b609-3d6fbae9efad/LivingDiningRoom-5285/miniconda/envs/front3d
                         /mnt/md0/IITM/ipcv/abhijeet/miniconda/envs/ab_fprir
                         /mnt/md0/IITM/ipcv/abhijeet/miniconda/envs/hf
utils_env                /mnt/md0/IITM/ipcv/env_3DGS/utils_env
                         /mnt/md0/IITM/ipcv/miniconda/envs/audio3d
                         /mnt/md0/IITM/ipcv/saiteja/PhysDecouple-4DGS/.conda/envs/physdecouple
                         /mnt/md0/IITM/ipcv/sujal/baselines/DvD/miniconda/envs/dvd_env
The_pipeline_env         /mnt/md0/IITM/ipcv/sujal/miniconda3/envs/The_pipeline_env
UltraSam                 /mnt/md0/IITM/ipcv/sujal/miniconda3/envs/UltraSam
football_yolo            /mnt/md0/IITM/ipcv/sujal/miniconda3/envs/football_yolo
p2p                      /mnt/md0/IITM/ipcv/sujal/miniconda3/envs/p2p
photon                   /mnt/md0/IITM/ipcv/sujal/miniconda3/envs/photon
prep                     /mnt/md0/IITM/ipcv/sujal/miniconda3/envs/prep
runner                   /mnt/md0/IITM/ipcv/sujal/miniconda3/envs/runner
base                     /opt/conda
.conda                   /opt/conda/envs/.conda
deep                     /opt/conda/envs/deep
got                      /opt/conda/envs/got
ptp                      /opt/conda/envs/ptp
test                     /opt/conda/envs/test
venv_sc                  /opt/conda/envs/venv_sc

========== PACKAGES ==========
cuda-quantum-cu11                        0.12.0.post1
cupy-cuda11x                             13.4.1
numpy                                    2.2.6
nvidia-cuda-cupti-cu11                   11.8.87
nvidia-cuda-nvrtc-cu11                   11.8.89
nvidia-cuda-runtime-cu11                 11.8.89
sentence-transformers                    5.5.1
torch                                    2.7.1+cu118
torch-cluster                            1.6.3+pt20cu118
torch-scatter                            2.1.2+pt20cu118
torch-sparse                             0.6.18+pt20cu118
torch-spline-conv                        1.2.2+pt20cu118
torchaudio                               2.7.1+cu118
torchvision                              0.22.1+cu118
========== PYTORCH CHECK ==========
PyTorch not installed
========== SCHEDULER ==========
No SLURM
No PBS
No LSF
========== INTERNET ==========
Internet: YES
========== DONE ==========
```