# ExamHelper Package
# Statistics & Big Data Exam Helper Functions

#' Show VIF formula and interpretation
#' @export
vif_help <- function() {
  cat("=== VIF (Variance Inflation Factor) ===\n\n")
  cat("Formula: VIF = 1 / (1 - R²)\n\n")
  cat("Interpretation:\n")
  cat("  VIF > 10  → Serious collinearity problem\n")
  cat("  VIF > 5   → Investigate further\n")
  cat("  VIF < 5   → Generally OK\n\n")
  cat("Usage in R:\n")
  cat("  library(car)\n")
  cat("  vif(your_model)\n\n")
  cat("Consequences of collinearity:\n")
  cat("  ✓ Estimators become UNSTABLE\n")
  cat("  ✓ Estimators become INEFFICIENT\n")
  cat("  ✗ NOT biased, NOT inconsistent\n")
}

#' Show hypothesis testing decision rules
#' @export
test_decision <- function() {
  cat("=== Hypothesis Testing Decision Rules ===\n\n")
  cat("If p-value < α  → REJECT H₀ (result IS significant)\n")
  cat("If p-value ≥ α  → FAIL TO REJECT H₀ (result NOT significant)\n\n")
  cat("Remember: SMALLER p-value = MORE significant!\n\n")
  cat("Common α levels:\n")
  cat("  α = 0.05 (most common, 95% confidence)\n")
  cat("  α = 0.01 (more stringent, 99% confidence)\n")
}

#' Show paired vs independent test guide
#' @export
paired_or_independent <- function() {
  cat("=== Paired vs Independent Samples ===\n\n")
  cat("PAIRED (same subjects measured twice):\n")
  cat("  • Before/After on same subjects\n")
  cat("  • Year 1 vs Year 2 for same students\n")
  cat("  • t.test(X, Y, paired = TRUE)\n\n")
  cat("INDEPENDENT (different subjects):\n")
  cat("  • This year vs last year (different students)\n")
  cat("  • Treatment group vs control group\n")
  cat("  • t.test(X, Y) or t.test(X, Y, var.equal = TRUE)\n")
}

#' Show key definitions
#' @export
key_definitions <- function() {
  cat("=== Key Statistical Definitions ===\n\n")
  cat("Significance (α):\n")
  cat("  Probability of Type I error (rejecting true H₀)\n")
  cat("  Usually 0.05\n\n")
  cat("Confidence:\n")
  cat("  = 1 - α\n")
  cat("  Probability true parameter in confidence interval\n\n")
  cat("Power:\n")
  cat("  = 1 - β\n")
  cat("  Probability of correctly rejecting false H₀\n\n")
  cat("P-value:\n")
  cat("  Probability of results this extreme if H₀ true\n")
}

#' Show common R commands for Part 1
#' @export
part1_commands <- function() {
  cat("=== Part 1 Essential R Commands ===\n\n")
  cat("# Basics\n")
  cat("boxplot(X)\n")
  cat("rnorm(n=1000, mean=0, sd=sqrt(0.5))  # sd NOT variance!\n")
  cat("cor(data[, c('var1', 'var2')])\n")
  cat("table(X, Y)\n")
  cat("library(moments); skewness(X)\n\n")
  cat("# Tests\n")
  cat("t.test(X, Y)                    # independent\n")
  cat("t.test(X, Y, paired=TRUE)       # paired\n")
  cat("t.test(X, Y, var.equal=TRUE)    # equal variances\n")
  cat("aov(Y ~ group, data=iris)       # ANOVA (3+ groups)\n\n")
  cat("# Regression\n")
  cat("lm(Y ~ X1 + X2, data=mydata)\n")
  cat("library(car); vif(model)        # check collinearity\n")
}

#' Show PCA essentials
#' @export
pca_help <- function() {
  cat("=== PCA Essentials ===\n\n")
  cat("When: Numerical data, reduce dimensions\n")
  cat("Function: prcomp(data, scale.=TRUE)\n")
  cat("Library: base R or FactoMineR\n\n")
  cat("Key Facts:\n")
  cat("  • Mean eigenvalue (normed) = 1\n")
  cat("  • Number of eigenvalues = number of variables\n")
  cat("  • High eigenvalue = explains large variance\n")
  cat("  • Components are UNCORRELATED\n")
  cat("  • MUST scale if different units!\n\n")
  cat("Commands:\n")
  cat("  scaled <- scale(data)\n")
  cat("  pca <- prcomp(scaled)\n")
  cat("  summary(pca)  # variance explained\n")
  cat("  library(factoextra); fviz_eig(pca)  # scree plot\n")
}

#' Show Correspondence Analysis essentials
#' @export
ca_help <- function() {
  cat("=== Correspondence Analysis (CA) ===\n\n")
  cat("When: Categorical data, contingency tables\n")
  cat("Function: CA(table) or ca(table)\n")
  cat("Library: FactoMineR or ca\n\n")
  cat("Key Facts:\n")
  cat("  • For CATEGORICAL data (vs PCA for numerical)\n")
  cat("  • Proximity in plot = strong association\n")
  cat("  • Chi-square tests significance\n\n")
  cat("Commands:\n")
  cat("  library(FactoMineR)\n")
  cat("  ca_result <- CA(my_table)\n")
  cat("  ca_result$row$coord   # row scores\n")
  cat("  ca_result$col$coord   # column scores\n")
  cat("  chisq.test(my_table)  # test significance\n")
}

#' Show clustering essentials
#' @export
clustering_help <- function() {
  cat("=== Clustering Essentials ===\n\n")
  cat("K-MEANS:\n")
  cat("  When: Know number of clusters\n")
  cat("  set.seed(123)  # ALWAYS for reproducibility!\n")
  cat("  kmeans(data, centers=3)\n")
  cat("  Limitations: needs K, no categorical, sensitive to outliers\n\n")
  cat("HIERARCHICAL:\n")
  cat("  When: Don't know K, want dendrogram\n")
  cat("  hc <- hclust(dist(data), method='complete')\n")
  cat("  plot(hc)  # dendrogram\n")
  cat("  cutree(hc, k=3)  # cut into 3 clusters\n\n")
  cat("Linkage methods: single, complete, average (all common)\n")
  cat("Distance: Euclidean (most common), Manhattan, correlation\n")
}

#' Show classification essentials
#' @export
classification_help <- function() {
  cat("=== Classification ===\n\n")
  cat("When: Have labeled data, predict categories\n")
  cat("Type: SUPERVISED learning\n\n")
  cat("Algorithms for binary:\n")
  cat("  • Logistic Regression\n")
  cat("  • Decision Trees\n")
  cat("  • LDA\n")
  cat("  (NOT K-means - that's clustering!)\n\n")
  cat("Evaluation metric: ACCURACY\n")
  cat("  (NOT R², MAE, or Silhouette)\n\n")
  cat("vs Clustering:\n")
  cat("  Classification = supervised (has labels)\n")
  cat("  Clustering = unsupervised (no labels)\n")
}

#' Show method selection guide
#' @export
which_method <- function() {
  cat("=== Which Method to Use? ===\n\n")
  cat("NUMERICAL + reduce dimensions\n")
  cat("  → PCA\n\n")
  cat("CATEGORICAL + associations\n")
  cat("  → Correspondence Analysis (CA)\n\n")
  cat("NUMERICAL + group (no labels)\n")
  cat("  → Clustering\n")
  cat("     • Know K → K-means\n")
  cat("     • Don't know K → Hierarchical\n\n")
  cat("LABELED DATA + predict\n")
  cat("  → Classification (supervised)\n")
}

#' Show all critical formulas
#' @export
formulas <- function() {
  cat("=== Critical Formulas ===\n\n")
  cat("VIF = 1/(1-R²)\n\n")
  cat("Test statistic (known σ):\n")
  cat("  z = (x̄ - μ₀)/(σ/√n)\n\n")
  cat("Normed PCA:\n")
  cat("  • Mean eigenvalue = 1\n")
  cat("  • Sum of eigenvalues = p (# variables)\n")
  cat("  • Number of eigenvalues = p\n\n")
  cat("Power & Confidence:\n")
  cat("  • Confidence = 1 - α\n")
  cat("  • Power = 1 - β\n")
}

#' Show common exam traps
#' @export
exam_traps <- function() {
  cat("=== CRITICAL EXAM TRAPS - DON'T FALL FOR THESE! ===\n\n")
  cat("1. rnorm() uses SD not VARIANCE!\n")
  cat("   ✗ rnorm(100, 0, 0.5) when variance=0.5\n")
  cat("   ✓ rnorm(100, 0, sqrt(0.5))\n\n")
  cat("2. SMALLER p-value = MORE significant\n")
  cat("   (not larger!)\n\n")
  cat("3. VIF > 10 = problem (not VIF > 1)\n\n")
  cat("4. Last year vs this year = INDEPENDENT\n")
  cat("   (not paired - different students!)\n\n")
  cat("5. Mean eigenvalue (normed PCA) = 1\n")
  cat("   (not 0, not 2!)\n\n")
  cat("6. Classification = supervised\n")
  cat("   Clustering = unsupervised\n\n")
  cat("7. PCA = numerical, CA = categorical\n")
  cat("   (don't mix them up!)\n\n")
  cat("8. ALWAYS set.seed() before K-means!\n")
}

#' Quick reference for all libraries
#' @export
libraries_needed <- function() {
  cat("=== Essential Libraries ===\n\n")
  cat("library(FactoMineR)   # PCA, CA, MCA\n")
  cat("library(factoextra)   # Visualization\n")
  cat("library(ca)           # Alternative for CA\n")
  cat("library(car)          # VIF, diagnostics\n")
  cat("library(carData)      # Datasets\n")
  cat("library(moments)      # Skewness\n")
}

#' Show multiple choice answers
#' @export
quick_answers <- function() {
  cat("=== Quick Multiple Choice Answers ===\n\n")
  cat("PCA stands for? → Principal Component Analysis\n")
  cat("PCA goal? → Reduce dimensionality preserving variance\n")
  cat("PCA function? → prcomp()\n")
  cat("Scree plot purpose? → Display eigenvalues\n")
  cat("Choose components? → Examine scree plot\n")
  cat("CA for? → Categorical data in contingency tables\n")
  cat("Chi-square role? → Assess significance\n")
  cat("Clustering goal? → Group similar data points\n")
  cat("K-means function? → kmeans()\n")
  cat("Classification goal? → Assign labels\n")
  cat("Binary classification? → Logistic, Trees, LDA\n")
  cat("Classification metric? → Accuracy\n")
  cat("High eigenvalue? → Explains large variance\n")
  cat("Loadings? → Correlation with components\n")
  cat("Set seed why? → Reproducibility\n")
  cat("Linkage methods? → All (single, complete, average)\n")
  cat("Optimal K? → All (elbow, silhouette, WSS)\n")
  cat("Don't scale PCA? → Larger scales dominate\n")
  cat("Distance metric? → Euclidean (most common)\n")
  cat("Dendrogram? → Tree diagram of clusters\n")
}

#' Complete cheat sheet
#' @export
cheat_sheet <- function() {
  cat("\n")
  cat("╔══════════════════════════════════════════════════════════╗\n")
  cat("║         STATISTICS & BIG DATA EXAM CHEAT SHEET          ║\n")
  cat("╚══════════════════════════════════════════════════════════╝\n\n")
  
  cat("AVAILABLE HELP FUNCTIONS:\n")
  cat("  vif_help()              - VIF formula & interpretation\n")
  cat("  test_decision()         - Hypothesis testing rules\n")
  cat("  paired_or_independent() - When to use each test\n")
  cat("  key_definitions()       - α, power, confidence, p-value\n")
  cat("  part1_commands()        - Essential R commands Part 1\n")
  cat("  pca_help()              - PCA essentials\n")
  cat("  ca_help()               - Correspondence Analysis\n")
  cat("  clustering_help()       - K-means & hierarchical\n")
  cat("  classification_help()   - Classification basics\n")
  cat("  which_method()          - Method selection guide\n")
  cat("  formulas()              - All critical formulas\n")
  cat("  exam_traps()            - Common mistakes to avoid\n")
  cat("  libraries_needed()      - Libraries to load\n")
  cat("  quick_answers()         - Multiple choice answers\n\n")
  
  cat("QUICK FORMULAS:\n")
  cat("  VIF = 1/(1-R²)\n")
  cat("  Mean eigenvalue (normed PCA) = 1\n")
  cat("  Confidence = 1 - α\n")
  cat("  Power = 1 - β\n\n")
  
  cat("CRITICAL REMINDERS:\n")
  cat("  ✓ rnorm() uses SD not variance!\n")
  cat("  ✓ Smaller p-value = MORE significant\n")
  cat("  ✓ VIF > 10 = collinearity problem\n")
  cat("  ✓ Same subjects twice = PAIRED\n")
  cat("  ✓ PCA = numerical, CA = categorical\n")
  cat("  ✓ set.seed() before K-means\n\n")
  
  cat("Type any function name above for detailed help!\n")
}

# Auto-display cheat sheet when package loads
.onAttach <- function(libname, pkgname) {
  cheat_sheet()
}
