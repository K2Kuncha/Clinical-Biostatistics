# 📊 Clinical Biostatistics: Modeling Gene Expression Data

### 🎓 Project Context: A part of my Master's Thesis Research 
This repository contains the statistical modeling framework developed during my **M.Sc. in Human Disease Genetics** thesis. In translational omics, identifying a gene is only the first step. To establish true clinical relevance, researchers must apply rigorous statistical modeling to validate whether a gene's expression significantly correlates with a patient's disease state. 

This pipeline demonstrates the transition from descriptive data summarization to formal hypothesis testing and linear regression modeling, applied directly to clinical patient data.

### 🎯 Objective
To evaluate the differential expression of target biomarkers (e.g., *MESP1*, *VEGFC*, *CD36*) across distinct clinical conditions (e.g., Disease vs. Normal) using Base R statistical packages to determine statistical significance and effect size.

### 🛠️ Core Technologies & Libraries
* **Descriptive Statistics:** `pastecs`, `psych`
* **Visualization:** Base R graphics (Boxplots)
* **Statistical Modeling:** `stats` (Base R for `t.test`, `lm`, `anova`)

### 📂 Modules Included
1. **Descriptive Statistics:** Generating comprehensive summaries (mean, median, variance, skewness) for specific patient cohorts using `stat.desc()` and `describe()`.
2. **Expression Visualization:** Constructing comparative boxplots to visually assess expression variance and median shifts between clinical conditions.
3. **Hypothesis Testing:** Executing two-sided, unpaired Student's T-tests to determine the statistical significance (p-values) of biomarker expression changes.
4. **Linear Regression:** Building and evaluating linear models (`lm`) to quantify the exact relationship between condition status and target gene expression, validated via ANOVA and confidence intervals.

### 🚀 How to Use
Clone this repository and explore the numbered R scripts sequentially to follow the statistical pipeline from raw data ingestion to final linear modeling.
