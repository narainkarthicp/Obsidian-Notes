# Black Box  DG-QFS
1. **Initial Graph Construction:** The extracted deep learning features are mapped as nodes in a graph. The initial connections (edges) between these nodes are weighted based on standard statistical correlation, filtering out obvious noise.
2. **Quantum Entanglement:** This is the **core novelty**. The features are converted into quantum states and fed into a multi-layer quantum circuit. This circuit uses gates to "entangle" the qubits, which uncovers complex, non-linear relationships between the features that classical math usually misses.
3. **Graph Refinement:** The system calculates an "entanglement score" based on the quantum circuit's output. It uses this score to dynamically update the weights of the connections in the initial graph.
4. **Feature Selection:** A metric called "eigenvector centrality" analyzes this newly updated graph to rank the importance of each feature node based on its connections. Weak connections are pruned away.
5. **To the MLP:** The top-ranked, highly informative, and non-redundant features are finally passed to the lightweight MLP to make the final prediction.

# Re-Uploading 
Re-uploading" is a specific quantum computing technique where the exact same feature data is embedded into the quantum circuit multiple times across its different layers. This repeated input allows the circuit to learn highly complex, non-linear relationships without needing extra qubits.

entanglement scores –> eigenvector centrality


My view: 
- here I feel building custom circuit for the enhancing the feature extraction, anything evolution like deep Learning stuff ?

# Understanding Methodology 

![[Assert/Pasted image 20260612142448.png]]

Raw image resized into (224x224x3) –> Mobile Net (784, 28x28x1) 

**Step 1: Input Dataset and Feature Extraction** 
- The process begins with the raw fetal ultrasound images, which belong to one of six anatomical categories.
- These raw images are fed into a pre-trained deep learning model (specifically **Mobile-Net**) to extract the initial set of "Deep Features".

**Step 2: Multi-Qubit Entanglement-Based Dynamic Graph Feature Selection**

- Those extracted "Deep Features" enter the quantum pipeline. They are mapped as nodes in a graph and converted into quantum states. The system calculates "**entanglement scores**" to dynamically update the connections between the features, and then uses "**graph centrality analysis**" to pinpoint and keep only the most informative ones. This process outputs your refined, "Optimized Feature Set".

1. **Nodes:** Each of the 784 individual features becomes a single point (node) on the graph.
2. **Connections (Edges):** The system calculates the statistical correlation (Pearson correlation) between every possible pair of those features. These are **Initial Classical 
   weight**. 
3. **Weights and Pruning:** The mathematical strength of that correlation becomes the weight of the connection between the nodes. If a connection falls below a specific threshold, it is cut away completely to remove useless noise.

**–> Still this process it's classical process** 
**Step 3: Quantum Encoding**
Now that we have the initial graph with nodes and pruned edges, the very next step is mapping those **surviving features into quantum states**. They do this using a process called "angle encoding". 

Weight are still remain the same. 

**Step 4: Quantum Re-uploading and Entanglement**
- **Data Re-uploading:** The encoded features are not just passed through once; they are embedded iteratively across multiple layers of a parameterized quantum circuit. This "re-uploading" strategy allows the model to express highly complex, nonlinear dependencies between the features.
- **Forcing Entanglement:** The system applies quantum gates (specifically CNOT or CZ gates) to link the individual qubits. This intentionally entangles them, meaning the state of one feature cannot be described independently of the others, which captures hidden, high-order relationships that classical correlation misses.

**Step 5: Dynamic Weight Update**

- **Blending the Scores:** The system takes the new "entanglement score" generated for each feature pair and mathematically blends it with that pair's original classical correlation weight.
- **The Quantum Graph:** This creates a new, updated edge weight that now captures both standard statistical correlation and hidden quantum dependencies.

**Step 6: Graph Centrality Analysis**

- **Ranking Features:** Once every edge in the graph has been updated with its quantum score, the system calculates "eigenvector centrality".
- **Global Importance:** Instead of just looking at direct connections, this metric ranks the true importance of each feature node based on the strength and importance of its neighbors.

**Step 7: Iterative Pruning**

- **Cutting the Noise:** Any edge connections that have weakened and fallen below a specific threshold are completely cut away.
- **The Loop:** This entire process (updating weights, recalculating centrality, and pruning edges) loops continuously until only the absolute most informative features remain. This final group is your "Optimized Feature Set".

**Step 8: Final Classification**

- **The Classifier:** These surviving, highly optimized features are fed into a lightweight Multi-Layer Perceptron (MLP) neural network.
- **The Prediction:** The MLP uses these refined features to make the final prediction, accurately categorizing the original ultrasound image into one of the six fetal anatomical planes.


# My simple understanding what make it different with other paper?
Once we extracted the feature from the image very next step creating graph with help of statistical method (**person correlation**), with certain theroshold we will filter node. 

Now we send this Graph to Quantum circuit by dividing the full graph, now we will be have quantum graph using **Entanglement Score**. Using **Eigenvector Centrality Calculation** we will look the important feature also discard nodes using theroshold. 

now the top 500 feature is send to MLP we get classification.


## What advantage does this feature selection help us??

This allow us to handle more feature here we have top **500** early method come with 16 feature or 128. which is not an Prominent feature 


# Limitation left 
- **Dataset Generalization:** While tested on a large dataset, the model still needs to be evaluated on multi-center and multi-device data to ensure it is fully robust and generalizes well across different hospital systems and ultrasound machines.
- **Class-Specific Weaknesses:** The model struggles slightly with a few specific anatomical planes. For instance, it is too conservative when predicting the "Femur" class, leading to lower recall (it misses some true cases). It also generates more false positives for the "Other" class and has lower recall for the "Abdomen" class.
