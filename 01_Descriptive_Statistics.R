# =========================================================================
# MODULE 1: Descriptive Clinical Statistics
# AUTHOR: Kuncha Shashidhar
# 
# 🧬 ABOUT THE DATA:
# Format: .csv (Comma-Separated Values)
# Description: A clinical dataset (e.g., DRGenedata.csv) containing normalized 
#              expression values for target genes alongside patient phenotype/
#              condition labels (e.g., "DR" vs "NDR").
# 
# 🔍 REAL WORLD APPLICATION:
# Before running predictive models, a bioinformatician must summarize the 
# data to check for normal distribution, outliers, and variance within 
# specific patient cohorts.
# =========================================================================

# Load required statistical libraries
library(pastecs) 
library(psych)   

cat("\n--- Phase 1: Loading and Summarizing Clinical Data ---\n")

# To run locally, point to your clinical dataset
dat <- read.csv("path/to/DRGenedata.csv")

# Quick structure and base summary
str(dat)
head(dat)
summary(dat)

cat("\n--- Phase 2: Advanced Descriptive Statistics ---\n")

# Generate detailed statistics (skewness, kurtosis, standard error)
stat.desc(dat) 
describe(dat)  

cat("\n--- Phase 3: Cohort-Specific Subsetting ---\n")

# Subsetting expression data specifically for the "DR" patient cohort
DR1 <- subset(dat$MESP1, dat$Condition == "DR")
DR2 <- subset(dat$VEGFC, dat$Condition == "DR")
DR3 <- subset(dat$PGF, dat$Condition == "DR")
DR4 <- subset(dat$LY6G6D, dat$Condition == "DR")
DR5 <- subset(dat$NOS3, dat$Condition == "DR")
DR6 <- subset(dat$RAC1, dat$Condition == "DR")
DR7 <- subset(dat$LINC01556, dat$Condition == "DR")
DR8 <- subset(dat$CD36, dat$Condition == "DR")

# Combine the subsetted data into a new cohort-specific dataframe
DR_dat <- data.frame(DR1, DR2, DR3, DR4, DR5, DR6, DR7, DR8)
colnames(DR_dat) <- c("MESP1", "VEGFC", "PGF", "LY6G6D", "NOS3", "RAC1", "LINC01556", "CD36")

# Generate and export a statistical summary report for this specific cohort
write.csv(as.matrix(summary(DR_dat)), file = "DR_Cohort_Summary.csv")
stat.desc(DR_dat)
