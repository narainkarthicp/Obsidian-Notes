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

# End of First Pass

I should now be able to answer:

1. What problem is solved?
    
2. What is the classical baseline?
    
3. What is the quantum component?
    
4. What quantum advantage is claimed?
    
5. What are the results?
    
6. What are the limitations?
    

If I cannot answer these, do not continue.

Fix these first.

---