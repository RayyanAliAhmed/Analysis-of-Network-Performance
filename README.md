# Mobile Network Performance Analysis

## 📊 Statistical Analysis of Mobile Network Performance

This repository contains a comprehensive statistical analysis of mobile network performance on a university campus. The project investigates factors affecting mobile data speeds and develops predictive models for network optimization.

## 📁 Project Overview

This analysis examines how various network parameters influence mobile data speeds using multiple linear regression models. The study was conducted using R for all computational work and statistical modeling.

## 🔍 Key Features

- **Statistical Modeling**: Multiple linear regression analysis to identify key drivers of mobile data speed
- **Model Comparison**: Evaluation of four candidate models using AIC, R² metrics, and ANOVA
- **Diagnostic Testing**: Comprehensive residual analysis, QQ plots, and Cook's distance for model validation
- **Nonlinear Relationships**: Exploration of quadratic terms to capture diminishing returns in network performance

## 📈 Dataset

- **Sample Size**: 200 network observations
- **Location**: University campus
- **Variables Analyzed**:
  - **Speed** (Response Variable): Achieved mobile data speed (Mbps)
  - **Signal**: Mobile signal strength (dBm)
  - **Bandwidth**: Available network bandwidth (MHz)
  - **Legacy Users**: Number of users on legacy mobile technologies (2G/3G)

## 🛠️ Models Developed

### Model A (Full Model)
```
speed = 74.5342 + 0.6377(signal) + 0.3490(bandwidth) + 0.1515(legacy_users)
```
- **R²**: 87.00%
- **Adjusted R²**: 86.80%
- **F-statistic**: 437.3 on 3 and 196 DF
- **p-value**: < 2.2e-16
- **AIC**: Not reported
- **Key Findings**:
  - Signal: Highly significant (p < 2e-16)
  - Bandwidth: Highly significant (p < 2e-16)
  - Legacy Users: Not significant (p = 0.196)
  - Full model with three predictors

### Model B (Reduced Model - Linear)
```
speed = 75.9292 + 0.6407(signal) + 0.3506(bandwidth)
```
- **R²**: 86.89%
- **Adjusted R²**: 86.76%
- **F-statistic**: 652.8 on 2 and 197 DF
- **p-value**: < 2.2e-16
- **AIC**: 1148.700
- **Key Findings**:
  - All coefficients significant (p < 2e-16)
  - Dropped legacy_users (insignificant)
  - Linear relationship between predictors and speed
  - Residuals vs Fitted plot showed curved pattern, indicating potential non-linearity

### Model C (Full Quadratic Model)
```
speed = bandwidth + I(bandwidth²) * signal
```
- **R²**: 87.95%
- **Adjusted R²**: Not reported
- **F-statistic**: Highly significant (p < 2.2e-16)
- **AIC**: Not reported
- **Key Findings**:
  - Signal: Highly significant (p < 2e-16)
  - Bandwidth: Highly significant (p < 2e-16)
  - I(bandwidth²): Not significant (p = 0.0604)
  - Interaction term: Not significant (p = 0.6679)
  - Full model with quadratic term and interaction

### Model D (Preferred Model - Quadratic)
```
speed = 72.4761 + 0.5450(bandwidth) - 0.001926(bandwidth²) + 0.6398(signal)
```
- **R²**: 88.18%
- **Adjusted R²**: Not reported
- **F-statistic**: Highly significant (p < 2.2e-16)
- **AIC**: 1130.005
- **Key Findings**:
  - All coefficients significant (p ≤ 6.87e-6)
  - Dropped interaction term (insignificant)
  - Negative quadratic term captures diminishing returns
  - Best performing model with highest R² and lowest AIC

## 📊 Model Comparison

| Model | Formula | R² | AIC | Key Feature |
|-------|---------|----|-----|-------------|
| **A** | signal + bandwidth + legacy_users | 87.00% | - | Full model with legacy users |
| **B** | signal + bandwidth | 86.89% | 1148.700 | Linear model without legacy users |
| **C** | bandwidth + I(bandwidth²) * signal | 87.95% | - | Full quadratic with interaction |
| **D** | bandwidth + I(bandwidth²) + signal | 88.18% | 1130.005 | Quadratic without interaction (BEST) |

### Why Model D is Preferred

1. **Highest R²**: 88.18% vs 86.89% for Model B
2. **Lowest AIC**: 1130.005 vs 1148.700 for Model B (difference > 2)
3. **All coefficients significant**: p ≤ 6.87e-6
4. **Better diagnostic plots**: No curved pattern in residuals vs fitted
5. **Practical interpretation**: Captures diminishing returns phenomenon

## 📊 Key Findings

1. **Signal Strength**: Positive impact on mobile data speed (+0.64 Mbps per dBm increase)
2. **Bandwidth**: Positive impact with diminishing returns:
   - Initial increases provide significant speed improvements
   - Additional increases at high levels yield smaller gains (negative quadratic coefficient: -0.001926)
3. **Legacy Users**: Found to be statistically insignificant (p = 0.196) and dropped from final model
4. **Model Performance**: Model D explains 88.18% of speed variability, outperforming all other models

## 🔧 Diagnostic Results

### Model B Diagnostics:
- **Linearity**: Slightly violated (curved pattern in residuals vs fitted)
- **Normality**: Slight right-skew, but not significant
- **Homoscedasticity**: Constant variance (homoscedastic)
- **Influential Points**: None (max Cook's distance: 0.0534)

### Model D Diagnostics:
- **Linearity**: Satisfied (no curved pattern)
- **Normality**: Slight skew at both tails, but not significant
- **Homoscedasticity**: Very mild heteroscedasticity, not enough to violate assumption
- **Influential Points**: None (max Cook's distance: 0.0567)

## 🔬 Practical Implications

### Diminishing Returns in Bandwidth
The negative quadratic term in Model D represents realistic network behavior:
- **Low to moderate bandwidth**: Significant speed improvements
- **Very high bandwidth**: Smaller marginal gains
- This phenomenon is common in mobile networks where other factors (backhaul, processing) become bottlenecks

### Network Optimization Recommendations
1. Prioritize improving signal strength (largest coefficient: 0.6398)
2. Increase bandwidth from low to moderate levels for maximum benefit
3. Consider other factors explaining remaining 11.82% variance (network congestion, distance from tower, physical interference)

## 💻 Technical Details

The analysis was performed using R with the following key operations:
- Pairwise relationship visualization
- Multiple linear regression modeling
- ANOVA for model comparison
- Residual diagnostics and influence analysis
- AIC-based model selection
- Quadratic term exploration

## 📝 Usage

To replicate this analysis:

```r
# Load the dataset
mobileData <- read.table("path/to/MobileNetwork.txt", header=TRUE)

# Fit all models
modelA <- lm(speed ~ signal + bandwidth + legacy_users, data=mobileData)
modelB <- lm(speed ~ signal + bandwidth, data=mobileData)
modelC <- lm(speed ~ bandwidth + I(bandwidth^2) * signal, data=mobileData)
modelD <- lm(speed ~ bandwidth + I(bandwidth^2) + signal, data=mobileData)

# Compare models
AIC(modelB, modelD)
anova(modelB, modelD)
summary(modelD)  # Preferred model
```

## 📚 Requirements

- R (version 3.6 or higher)
- Base R packages (stats, graphics)

## 👤 Author

Rayyan Ali Ahmed
