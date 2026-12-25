# Spatial Regression of Technology Coping Among SMEs in Nairobi

Do small and medium enterprises (SMEs) cope better with technology when the businesses around them are skilled, and not only when they are skilled themselves? This project answers that with spatial regression on survey data from **1,010 SMEs in Nairobi, Kenya**, each with a GPS location.

A standard regression (OLS) treats every firm as independent. Here the residuals of that model turn out to be spatially clustered, so spatial models are used. They let a firm's outcome depend on its **five nearest neighbours**. The main model is the **Spatial Durbin Error Model (SDEM)**, compared against OLS, SAR, SEM and the Spatial Durbin Model (SDM).

## Data

- **Outcome:** `Cop_With_Tech`, a composite score (1–5) for how well an SME copes with technology.
- **Predictors (10):**
  - own-firm skill scores (1–5): access to technology, ICT competency, openness, interdisciplinary work, training, and digital skills;
  - collaboration, finance barrier and government barrier (0/1);
  - firm size, as `log(1 + employees)`.
- **Spatial weights:** row-standardised k-nearest neighbours with k = 5. A distance band was tested but rejected: it gave each firm an average of 338 neighbours, which is far from "local".

The survey data are **not included** in this repository; see [`data/README.md`](data/README.md).

## Approach

1. **OLS baseline.** Moran's I on the residuals = 0.076 (p < 0.001), so the residuals are spatially dependent.
2. **Lagrange multiplier tests.** Both lag and error dependence are present. In the robust tests, only lag dependence stays significant.
3. **Spatial models.** SAR, SEM, SDM and SDEM, all estimated by maximum likelihood.
4. **Model choice.** Likelihood-ratio tests for the nested pairs (SDEM vs SEM, SDM vs SAR), AIC, and Moran's I on each model's residuals.

The SDEM is defined by

```
y = Xβ + WXθ + u,    u = λWu + ε
```

- **β**: a firm's own effects.
- **θ**: spillovers from its neighbours' average characteristics. These reach one hop only.
- **λ**: unmeasured local conditions shared with neighbours.

## Results

| Model | AIC | Log-lik | Pseudo-R² | Spatial parameter |
|---|---|---|---|---|
| OLS  | 926.26 | −451.13 | 0.658 | – |
| SAR  | 908.59 | −441.30 | 0.665 | ρ = 0.130 |
| SDM  | 910.78 | −432.39 | 0.672 | ρ = 0.150 |
| SEM  | 912.92 | −443.46 | 0.665 | λ = 0.194 |
| SDEM | 911.51 | −432.75 | 0.671 | λ = 0.146 |

- **Spatial structure matters, but modestly.** Every spatial model improves on OLS by 13–18 AIC points and removes the residual autocorrelation (SDEM residual Moran's I p = 0.50). The spatial models sit within about 4 AIC points of each other, and the SAR is the most parsimonious.
- **Neighbour spillovers are jointly significant in the SDEM.** The test against the SEM gives LR = 21.42 on 10 df (p = 0.018). The matching test of the SDM against the SAR is borderline (p = 0.058).
- **A firm's own skills drive coping most.** The biggest own effects are:
  - interdisciplinary work (β = 0.210);
  - digital skills (0.207);
  - training (0.200);
  - ICT competency (0.152);
  - openness (0.095).
- **Skilled neighbours help.** Neighbours' ICT competency (θ = 0.181) and training (θ = 0.169) are linked to higher coping, holding a firm's own levels fixed. Neighbours' access to technology has a negative coefficient (θ = −0.171), possibly reflecting competition.
- **Not significant:** finance barriers, government barriers and collaboration.

**Limitations.**

- The data are cross-sectional, so these are associations, not causal effects.
- The results depend on the choice of weights matrix (k = 5 forms 32 disconnected clusters of firms).
- The heteroskedasticity test is borderline (Breusch-Pagan p ≈ 0.05).

## Repository structure

```
├── README.md
├── install_packages.R
├── analysis/
│   ├── 01_sdem_analysis.Rmd             # main analysis: SDEM + comparison with OLS, SAR, SEM, SDM
│   ├── 02_sdm_analysis.Rmd              # SDM analysis, incl. weights-matrix choice
│   └── 03_sdem_manski_extension.Rmd     # SDEM read through Manski's peer-effects framework
├── reports/
│   ├── sdem_analysis_report.pdf         # rendered output of the SDEM analysis
│   └── sdm_analysis_report.pdf          # rendered output of the SDM analysis
├── slides/
│   ├── SDEM_presentation.pptx
│   └── SDM_presentation.pptx
├── notes/
│   └── spatial_regression_notes.pdf     # summary of OLS, SAR, SEM, SLX, SDM, SDEM and weight matrices
└── data/
    └── README.md                        # data not included
```

## How to run

1. Install R (≥ 4.2) and run `source("install_packages.R")`.
2. Place `Cleaned_Mapping_Data.xlsx` in `data/`.
3. Open any file in `analysis/` and knit it to HTML (RStudio: **Knit**, or `rmarkdown::render("analysis/01_sdem_analysis.Rmd")`).

## Team

Group project for the Statistical Modelling course at USIU-Africa (March 2026), by a team of four.

- **Hana Hailemariam Gashaw**: SDEM model (`01_sdem_analysis.Rmd`) and its comparison with the other models
- **Snit**: SDM model (`02_sdm_analysis.Rmd`) and its comparison with the other models
- **Merhawit**: Manski peer-effects extension (`03_sdem_manski_extension.Rmd`)
- **Vivian**: OLS baseline

Model choices were discussed and agreed as a group.
