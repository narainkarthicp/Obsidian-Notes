
# nvidia-smi

```
========== OS ==========
Linux hilcps-pc 6.17.0-35-generic #35~24.04.1-Ubuntu SMP PREEMPT_DYNAMIC Tue May 26 19:30:42 UTC 2 x86_64 x86_64 x86_64 GNU/Linux
NAME="Ubuntu"
VERSION_ID="24.04"
VERSION="24.04.4 LTS (Noble Numbat)"
VERSION_CODENAME=noble
========== CPU ==========
CPU(s):                                  16
Model name:                              Intel(R) Core(TM) i7-10700K CPU @ 3.80GHz
Thread(s) per core:                      2
Core(s) per socket:                      8
NUMA node0 CPU(s):                       0-15
               total        used        free      shared  buff/cache   available
Mem:            31Gi       4.6Gi        18Gi       262Mi       8.5Gi        26Gi
Swap:          8.0Gi          0B       8.0Gi
========== STORAGE ==========
Filesystem      Size  Used Avail Use% Mounted on
/dev/nvme0n1p2  228G   80G  136G  38% /
========== GPU ==========
Tue Jun 16 10:18:30 2026       
+-----------------------------------------------------------------------------------------+
| NVIDIA-SMI 580.159.03             Driver Version: 580.159.03     CUDA Version: 13.0     |
+-----------------------------------------+------------------------+----------------------+
| GPU  Name                 Persistence-M | Bus-Id          Disp.A | Volatile Uncorr. ECC |
| Fan  Temp   Perf          Pwr:Usage/Cap |           Memory-Usage | GPU-Util  Compute M. |
|                                         |                        |               MIG M. |
|=========================================+========================+======================|
|   0  NVIDIA GeForce RTX 3070 Ti     Off |   00000000:01:00.0  On |                  N/A |
|  0%   42C    P8             14W /  290W |     684MiB /   8192MiB |      6%      Default |
|                                         |                        |                  N/A |
+-----------------------------------------+------------------------+----------------------+

+-----------------------------------------------------------------------------------------+
| Processes:                                                                              |
|  GPU   GI   CI              PID   Type   Process name                        GPU Memory |
|        ID   ID                                                               Usage      |
|=========================================================================================|
|    0   N/A  N/A            2682      G   /usr/bin/gnome-shell                    178MiB |
|    0   N/A  N/A            2795      G   /usr/bin/Xwayland                         3MiB |
|    0   N/A  N/A            3783      G   /usr/bin/gnome-clocks                    12MiB |
|    0   N/A  N/A            4774      G   .../teamviewer/tv_bin/TeamViewer          3MiB |
|    0   N/A  N/A           85471    C+G   ...rack-uuid=3190708988185955192        100MiB |
|    0   N/A  N/A           86802      G   /usr/share/code/code                     96MiB |
|    0   N/A  N/A           87205      G   /usr/bin/nautilus                        25MiB |
|    0   N/A  N/A           88801      G   /opt/Obsidian/obsidian                   67MiB |
+-----------------------------------------------------------------------------------------+
========== CUDA ==========
nvcc not found
========== PYTHON ==========
check_system.sh: line 20: python: command not found
========== CONDA ==========

     active environment : None
            shell level : 0
       user config file : /home/hilcps/.condarc
 populated config files : /home/hilcps/anaconda3/.condarc
                          /home/hilcps/.condarc
          conda version : 25.11.0
    conda-build version : 25.11.1
         python version : 3.13.9.final.0
                 solver : libmamba (default)
       virtual packages : __archspec=1=skylake
                          __conda=25.11.0=0
                          __cuda=13.0=0
                          __glibc=2.39=0
                          __linux=6.17.0=0
                          __unix=0=0
       base environment : /home/hilcps/anaconda3  (writable)
      conda av data dir : /home/hilcps/anaconda3/etc/conda
  conda av metadata url : None
           channel URLs : https://repo.anaconda.com/pkgs/main/linux-64
                          https://repo.anaconda.com/pkgs/main/noarch
                          https://repo.anaconda.com/pkgs/r/linux-64
                          https://repo.anaconda.com/pkgs/r/noarch
          package cache : /home/hilcps/anaconda3/pkgs
                          /home/hilcps/.conda/pkgs
       envs directories : /home/hilcps/anaconda3/envs
                          /home/hilcps/.conda/envs
               platform : linux-64
             user-agent : conda/25.11.0 requests/2.32.5 CPython/3.13.9 Linux/6.17.0-35-generic ubuntu/24.04.4 glibc/2.39 solver/libmamba conda-libmamba-solver/25.11.0 libmambapy/2.3.2 aau/0.7.5 c/. s/. e/.
                UID:GID : 1000:1000
             netrc file : None
           offline mode : False


# conda environments:
#
# * -> active
# + -> frozen
base                     /home/hilcps/anaconda3
d_samp                   /home/hilcps/anaconda3/envs/d_samp
pen_qc_svm               /home/hilcps/anaconda3/envs/pen_qc_svm
q_qiskit                 /home/hilcps/anaconda3/envs/q_qiskit
sampled_reach            /home/hilcps/anaconda3/envs/sampled_reach

========== PACKAGES ==========
numpy                                2.4.6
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
