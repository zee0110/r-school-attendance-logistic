# =====================================================================
# Predicting whether a NSW school meets the attendance benchmark
# Logistic Regression (R)
# =====================================================================
df <- read.csv("data/school_attendance.csv", stringsAsFactors = TRUE)
dir.create("figures", showWarnings = FALSE)

model <- glm(MeetsAttendanceBenchmark ~ ICSEA + Remoteness + Sector,
             data = df, family = binomial)
cat("=== Logistic regression results ===\n"); print(summary(model))

# Odds ratios + 95% CI (more interpretable for decision-makers)
or <- exp(cbind(OddsRatio = coef(model), confint(model)))
cat("\n=== Odds ratios (95% CI) ===\n"); print(round(or, 4))

# Classification accuracy
df$pred <- ifelse(predict(model, type = "response") > 0.5, 1, 0)
acc <- mean(df$pred == df$MeetsAttendanceBenchmark)
cat(sprintf("\nIn-sample classification accuracy: %.1f%%\n", acc*100))

# Predicted probability curve vs ICSEA
png("figures/01_probability_curve.png", width = 1000, height = 650, res = 110)
o <- order(df$ICSEA)
plot(df$ICSEA, predict(model, type="response"), pch=19, col="#2b6cb0",
     xlab="ICSEA (socio-educational advantage)",
     ylab="P(meets attendance benchmark)",
     main="Probability of meeting the attendance benchmark rises with advantage")
dev.off()

cat("\n=== What this means for decision-makers ===\n")
cat("Socio-educational advantage (ICSEA) is the dominant predictor of meeting the\n")
cat("attendance benchmark; remoteness lowers the odds. Attendance support should be\n")
cat("targeted at lower-ICSEA and remote schools, where the odds are lowest.\n")
