# 1. Dynamic graph-based quantum feature selection for accurate fetal plane classification in ultrasound imaging

Goal:

Build a high-level mental model.

Do NOT read line-by-line.

## Step 1: Read Title

Questions:

- What problem domain?
    
- What task?
    

Write:

**Problem Domain:**  Fetal plane  
**Task:** Multilevel Classification 

---

## Step 2: Read Abstract

Extract:

**Problem:** classification of fetal biometric planes in ultrasound imaging
**Method:**  Dynamic Graph-Based Quantum Feature Selection (DG-QFS)
Image –> Deep learning Model –> Extracted feature –> DF-QFS –> MLP –> Result
**Claimed Advantage:**  From heigh dimensional data it capture complex features. 
**Main Result:** achieves a classification accuracy of 96.73%, significantly outperforming baseline
deep learning and conventional feature selection techniques regarding accuracy, generalization, and interpretability.

---

## Step 3: Read Figures

Questions:

- What is the pipeline?
    
- What is the input?
    
- What is the output?
    
- Which block is quantum?
    

Draw architecture in your notebook.

---

## Step 4: Read Results Tables

Questions:

- What baselines are compared?
    
- What metrics are used?
    
- Is the quantum method actually better?
    

Write:

**Classical Baselines:** PCA, Lasso, or mutual information,
**Metrics:** 
- Accuracy, precision, recall and F1-score. 
- Mutual Information (MI) is used to quantify the importance of selected features to ensure most important feature is retained. 
- Redundancy Index, for checking the duplicate features. 
**Main Results:** DG-QFS adaptively models all dependencies in the feature space through parameterized quantum circuits, resulting in higher accuracy (96.73%) and balanced precision, recall, and F1-scores across all classes

---

## Step 5: Read Conclusion

Extract:

**Strengths:** 
- DG-QFS method effectively identifies discriminative features through dynamic graph construction and quantum entanglement modeling and enhances the classification performance.  
- baseline models across multiple evaluation metrics, achieving a maximum accuracy of 96.73%.

**Limitations:**  
**Future Work:** scalable and noise-resilient quantum models for clinical applications.

---

## Step 6: Read Introduction

Identify:

**Problem:** Accurate classification of fetal anatomical planes in ultrasound scans. 
**Existing Solutions:** classical method PCA & mutual information and Deep learning model
**Gap:** Feature selection is a key process that aims to select the most relevant features from the data while eliminating the redundant ones and improving the fetal plane classification accuracy, model robustness, and solving the combinatorial problems. Some conventional feature selection methods, such as principal component analysis (PCA), filter methods, wrapper techniques, and entropy-based measures, are **limited in capturing complex, non-linear relationships among features**.
**Contribution:** multi-qubit entanglement is used to have interdependencies between features in high-dimensional data. Quantum-driven feature selection methods have shown promise in enhancing the performance of machine learning models by representing correlations more effectively than classical methods

---

# 2: Hybrid quantum-classical convolutional neural networks

## Step 1: Read Title

**Problem Domain:** Image  
**Task:** Injecting Quantum process in the Classical CNN pipeline 

---

## Step 2: Read Abstract

Extract:

**Problem:**  
**Method:** Addressing feature mapping using Hybrid QCNN
**Claimed Advantage:** It's tutorial paper how to fit Quantum computation in the classical pipeline in Classical Convolution Neural Network. 
**Main Result:**

---

## Step 3: Read Figures

Questions:

- What is the pipeline?
    
- What is the input?
    
- What is the output?
    
- Which block is quantum?
    

Draw architecture in your notebook.

---

## Step 4: Read Results Tables

Questions:

- What baselines are compared?
    
- What metrics are used?
    
- Is the quantum method actually better?
    

Write:

**Classical Baselines:**  
**Metrics:**  
**Main Results:**

---

## Step 5: Read Conclusion

Extract:

**Strengths:**  
**Limitations:**  
**Future Work:**

---

## Step 6: Read Introduction

Identify:

**Problem:**  
**Existing Solutions:**  
**Gap:**  
**Contribution:**

---

# 3 : Quantum Machine Learning 

### Abstract : 
- Quantum Computer good at figuring patterns in data, where us classical system not efficient, so we can say Quantum Computer may outperform Classical computer in Machine Learning task 

### Introduction : 
- Quantum Compute figure Pattern quite efficient compared to classical computer, when classical computer struggles even Quantum computer may do easily. 
- still we don't have Hardware to implement in real-time, we use Query complexity and gate complexity. in simple we say using the theory due limited resource. 
- QML have math that quantum computing could do efficiently linear algebra, differentiation.. like what I mean is Quantum algorithm will be fitted in the QML pipeline. this what paper state as **Quantum Machine Learning Software**. 

### Future work 
- Input data, turning classical data to quantum information sometime take cost comparative to performing the algorithm part. 
- not sure about number of gate required to perform QML. 
- to say QML have advantage we need to show benchmark again the Current state of art or heuristic methods.  

**Conclusion :** this paper speaks about the Quantum algorithm (Quantum Software) which can be used QML. 

Technical Term : 
1. 

--- 

# 4 : Challenges and opportunities in Quantum Machine Learning 

- QML have acceleration on analysis on classical data especially on  **Quantum Data**. 

- classical algorithms that are simply "**quantum-inspired**" are indeed classified as a branch of QML. 
- Even there is not full figured list of application on QML, but I'm interested in specific process **Data Analysis**. 
- Data is Quantum Mechanical then it would be easy to process in QML. *This said to be **Quantum Data** 
- Designing an Nonlinear algorithm in QML it's not straight forward. 