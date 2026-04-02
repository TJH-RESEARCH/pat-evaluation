library(here)       # For relative paths
library(brms)       # Bayesian modeling
library(tidybayes)  # For post-processing
library(cmdstanr)   # MCMC sampling
library(lavaan)     # Internal consistency
library(dagitty)    # Specifying & Analyzing DAGs
library(ggdag)      # Drawing DAGs
library(ggtext)     # Fonts for graphs 
library(showtext)   # To display fonts 
library(posterior)  # Extract posterior draws
library(bayestestR) # Summarizing posteriors
library(MASS)       # To simulate multivariate normal distributions
library(tidyverse)  # Data wrangling
library(conflicted) # to resolve conflicted functions

# Resolve conflicts:
conflicts_prefer(
  dplyr::select,
  dplyr::filter,
  dplyr::lag,
  posterior::match,
  posterior::mad,
  posterior::sd,
  posterior::var,
  brms::ar,
  brms::rstudent_t,
  brms::dstudent_t,
  brms::pstudent_t,
  brms::qstudent_t)



# Import Data  -----------------------------------------------------------------
source(here("R/import.R"))


# Config -----------------------------------------------------------------------
## Set the theme for graphs
source(here("R/theme.R"))


# Causal Modeling --------------------------------------------------------------
## Create a DAG to model the causal system
source(here("R/dag-causal.R"))

## Given inability to identify causality, model a DAG for an adjusted association
source(here("R/dag-assoc.R"))


# Descriptive Stats ------------------------------------------------------------


# Prepare Data -----------------------------------------------------------------
## Standardize the continuous variables and center the binary variables
source(here("R/prepare-data.R"))


# Set Priors --------------------------------------------------------------
## Specify Priors
source(here("R/set-priors.R"))

## Fit Prior
source(here("R/fit-prior.R"))

# Test the model with simulated data -------------------------------------------
## Simulate Data
source(here("R/simulate-data.R"))

## Fit the stan model to the simulated data
source(here("R/fit-simulation.R"))

## Inspect if results recover simulation inputs


# Prior Predictive Check -------------------------------------------------------
source(here("R/prior-predictive-check.R"))


# Fit the model to the real data -----------------------------------------------
source(here("R/fit.R"))


# Check model diagnostics ------------------------------------------------------
source(here("R/diagnostics.R")) # add trace rank plots, output


# Posterior Predictive Check ---------------------------------------------------
source(here("R/posterior-predictive-check.R")) # add outputs


# Summarize Posterior -----------------------------------------------------
source(here("R/summarize-posterior.R"))


# Plot Posterior ----------------------------------------------------------
source(here("R/plot-posterior.R"))


