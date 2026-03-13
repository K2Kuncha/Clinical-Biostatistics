# =========================================================================
# MODULE 2: Expression Visualization (Boxplots)
# AUTHOR: Kuncha Shashidhar
# 
# 🧬 ABOUT THE DATA:
# Format: R Dataframe
# Description: Visualizing the distribution of continuous gene expression 
#              values split by categorical patient conditions.
# 
# 🔍 REAL WORLD APPLICATION:
# Boxplots are the industry standard for visualizing differential expression, 
# allowing researchers to quickly spot median shifts and expression outliers 
# between disease and control states before running formal T-tests.
# =========================================================================

cat("\n--- Generating Comparative Boxplots ---\n")

# Ensure the plotting window is set up to display multiple plots if needed
par(mfrow=c(2,2)) # Uncomment to display 4 plots in a grid

# Boxplot for MESP1 expression
boxplot(dat$MESP1 ~ dat$Condition, 
         main = "MESP1 Expression by Condition",
         names = c("DR", "NDR"), 
         ylab = "Normalized Expression", 
         col = c("lightcoral", "lightblue"),
         pch = 19)

# Boxplot for VEGFC expression
boxplot(dat$VEGFC ~ dat$Condition, 
         main = "VEGFC Expression by Condition",
         names = c("DR", "NDR"), 
         ylab = "Normalized Expression", 
         col = c("lightcoral", "lightblue"),
         pch = 19)

# Boxplot for CD36 expression
boxplot(dat$CD36 ~ dat$Condition, 
         main = "CD36 Expression by Condition",
         names = c("DR", "NDR"), 
         ylab = "Normalized Expression", 
         col = c("lightcoral", "lightblue"),
         pch = 19)

# Reset plotting parameters
par(mfrow=c(1,1))
