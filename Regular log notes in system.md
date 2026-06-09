# 6 June (working on paper)

### my doubt 

**1. when Presenting paper to professor, what I have to do?**

| Question                   | Must Know |
| -------------------------- | --------- |
| Problem?                   | Yes       |
| Classical baseline?        | Yes       |
| Quantum replacement?       | Yes       |
| Claimed quantum advantage? | Yes       |
| Evidence for advantage?    | Yes       |
| Hardware or simulator?     | Yes       |
| Limitations?               | Yes       |
| My assessment?             | Yes       |
**2. I'm a beginner in both ML and Quantum. My professor is much stronger than me. How deep do I need to go before discussing a paper?** 

**Level 1** — Understand the task
Before anything quantum-related, answer:

- What is the input?
- What is the output?
- What problem are they solving?

# 7 June 

### Creating Implementation plan 

### Step 1 : Preprocessing 
**Dataset :** BrestMINIST
- saved path "/mnt/md0/IITM/HILCPS/Quantum_Group/Narain/Tumour/BreastMNIST Dataset"
- still it's standard dataset it's already split. 
```
.
├── breastmnist_test_images.csv
├── breastmnist_test_labels.csv
├── breastmnist_train_images.csv
├── breastmnist_train_labels.csv
├── breastmnist_val_images.csv
└── breastmnist_val_labels.csv
```

- Load the 546 training images from your CSV file and parallel load the label for 546 then map Malignant to 0 and Benign to 1. processed the same process for the test and validation set of csv 
- Reshape them into (1, 28, 28) tensors becoz grayscale image and move them to your GPU if you are using one.
- **Crucial step:** Normalize all pixel values from to a range of [-1, 1], check the pixel rage before doing it .
- A 100 Gpu 
- This csv already extracted required details from the image. 

### Step 2: Feature Extraction 

#### 1. The Shared Classical CNN Backbone (Feature Extractor)

This module processes the 28×28 normalized grayscale images into a 2048-dimensional vector.

- **Block 1:**
    - **Conv2D:** Input channels = 1, Output filters = 32, Kernel size = 3×3, **Padding = 1**.
    - **BatchNorm2D** & **ReLU** activation.
    - **Conv2D:** Input = 32, Output = 32, Kernel = 3×3, **Padding = 1**.
    - **BatchNorm2D** & **ReLU** activation.
    - **MaxPool2D:** Shrinks the spatial dimensions from **28×28 down to 14×14**.
    - **Dropout:** Rate = **0.3**.
- **Block 2:**
    - **Conv2D:** Input = 32, Output = 64, Kernel = 3×3, **Padding = 1**.
    - **BatchNorm2D** & **ReLU** activation.
    - **Conv2D:** Input = 64, Output = 64, Kernel = 3×3, **Padding = 1**.
    - **BatchNorm2D** & **ReLU** activation.
    - **MaxPool2D:** Shrinks the spatial dimensions from **14×14 down to 7×7**.
    - **Dropout:** Rate = **0.3**.
- **Block 3:**
    - **Conv2D:** Input = 64, Output = 128, Kernel = 3×3, **Padding = 1**.
    - **BatchNorm2D** & **ReLU** activation.
    - **Conv2D:** Input = 128, Output = 128, Kernel = 3×3, **Padding = 1**.
    - **BatchNorm2D** & **ReLU** activation.
    - **Dropout:** Rate = **0.3**.
- **Final Output Processing:**
    - **AdaptiveAvgPool2D:** Explicitly forces the feature map output size to **4×4**.
    - **Flatten:** Flattens the 128 feature maps of size 4×4 into a **2048-dimensional** feature vector ($128 \times 4 \times 4$).

#### 2. The Two Parallel Preprocessors

These fully connected networks compress the 2048 features for the quantum circuits and enforce strict mathematical boundaries.

- **Quantum Preprocessor 1 (For Amplitude Encoding):**
    - **Linear (Dense) Layer:** Input = 2048, Output = 512.
    - **LayerNorm** + **ReLU** + **Dropout** (Rate = 0.3).
    - **Linear (Dense) Layer:** Input = 512, Output = **16**.
    - **Tanh Activation:** This final step is crucial to squeeze the 16 features into the **[-1, 1] range** required by the quantum amplitude circuit.
- **Quantum Preprocessor 2 (For Angle Encoding):**
    - **Linear (Dense) Layer:** Input = 2048, Output = 128.
    - **LayerNorm** + **ReLU** + **Dropout** (Rate = 0.3).
    - **Linear (Dense) Layer:** Input = 128, Output = **4**.
    - **Tanh Activation:** Squeezes the 4 features into the **[-1, 1] range** to represent valid rotation angles.
- PennyLane’s default.qubit statevector simulator with backpropagation did by author, but can I use gpu acclearated ?

### 3. 1 Quantum Feature Fusion

This step combines the outputs of the two quantum circuits, expands them, and pre-processes them before mixing them with the classical data.

- **Initial Concatenation:** Concatenate the 4 features from Amplitude Encoding and 6 features from Angle Encoding → **10 features**.
- **Linear Projection:** Pass the 10 features through a Linear layer (with bias) → **128 features**.
- **Quantum Feature Processing :**
    - Apply **LayerNorm** to the 128 features.
    - Apply **ReLU** activation.
    - Apply **Dropout** (the paper implies standard regularization here, likely the same 0.3 rate used earlier).
- **Hybrid Concatenation:** Concatenate these 128 processed quantum features with the original 2048 classical CNN features → **2176 combined hybrid features**.
### 3.2 Final Fully Connected Classifier

This network takes the combined 2176 features and makes the final prediction.

- **Sequential Linear Layers:**
    - Linear: Input = **2176**, Output = **512**.
    - Linear: Input = **512**, Output = **256**.
    - Linear: Input = **256**, Output = **128**.
    - Linear: Input = **128**, Output = **2** (logits for Benign and Malignant).
- **Output Activation:** Use **Softmax** on the final 2 logits to convert them into class probabilities.
    - _(PyTorch Implementation Note: If you are using PyTorch's_ _nn.CrossEntropyLoss_ _during your training loop, it automatically applies Softmax internally. Therefore, you should output the raw logits during training, and only apply_ _nn.Softmax_ _manually when testing or evaluating probabilities)._

### 4. Training Loop & Optimization Setup

To match the experimental setup identically, you must configure your PyTorch training loop with these specific hyperparameters:

- **Batch Size:** 16.
- **Optimizer:** **AdamW**, initialized with a base learning rate of **0.001**.
- **Learning Rate Scheduler:** **OneCycleLR** scheduler using a maximum learning rate of **0.002** and a cosine annealing strategy to dynamically adjust the learning rate during training.
- **Loss Function:** Binary Cross-Entropy Loss, modified with a **label smoothing factor of 0.1**.
- **Gradient Management:** Implement **Gradient Clipping** with a maximum norm of **1.0** to stabilize the training process.
- **Early Stopping:** Monitor the validation accuracy. If it does not improve for **25 epochs**, halt training and save the checkpoint with the highest validation accuracy. Maximum total epochs should be capped at 80.
- **quantum circuit weights must be uniformly initialized in the range of** [−π/6,π/6]