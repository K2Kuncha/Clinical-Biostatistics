# =========================================================================
# MODULE 3: Hypothesis Testing (Student's T-Tests)
# AUTHOR: Kuncha Shashidhar
# 
# 🧬 ABOUT THE DATA:
# Format: R Dataframe
# Description: Applying inferential statistics to the normalized gene 
#              expression matrices. 
# 
# 🔍 REAL WORLD APPLICATION:
# A two-sided, unpaired T-test determines if the difference in mean 
# gene expression between the disease cohort and the normal cohort is 
# statistically significant (p-value < 0.05), rather than due to random chance.
# =========================================================================

cat("\n--- Executing Two-Sided Unpaired T-Tests ---\n")

# Testing significance of biomarker expression between DR and NDR conditions:

t.test(dat$MESP1 ~ dat$Condition, alternative = "two.sided", paired = FALSE)
t.test(dat$VEGFC ~ dat$Condition, alternative = "two.sided", paired = FALSE)
t.test(dat$PGF ~ dat$Condition, alternative = "two.sided", paired = FALSE)
t.test(dat$LY6G6D ~ dat$Condition, alternative = "two.sided", paired = FALSE)
t.test(dat$NOS3 ~ dat$Condition, alternative = "two.sided", paired = FALSE)
t.test(dat$RAC1 ~ dat$Condition, alternative = "two.sided", paired = FALSE)
t.test(dat$LINC01556 ~ dat$Condition, alternative = "two.sided", paired = FALSE)
t.test(dat$CD36 ~ dat$Condition, alternative = "two.sided", paired = FALSE)

cat("T-Tests completed. Evaluate p-values to determine significance.\n")
