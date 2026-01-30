library(stringr)
library(foreign)
library(dplyr)
library(lubridate)
library(odbc)
library(readxl)
library(tidyr)
library(openxlsx)
library(haven)
library(survival)
library(zoo)
library(flextable)
library(ggnewscale)
library(scales)
library(phsmethods)
library(purrr)


`%notin%` <- Negate(`%in%`)

# 2022 report's incidence file
AnalystFile_Incidence_1 <- read.xlsx("/conf/quality/srr/Active/(04) Project Reports/Annual Reports/2025/Merged Extracts/AnalystFile_Incidence.xlsx", detectDates = TRUE)
#filter(is.na(Gender)) %>% 
#mutate(check_chi = phsmethods::chi_check(chi_formatted)) %>%


table(AnalystFile_Incidence_1$Gender1,useNA = "always")
# Pseudonymised --------------Gender1# Pseudonymised -----------------------------------------

# SRR numbers are incomplete, particularly for recent years, a new random ID is generated, 
# it is consistent across both events and incidence data to allow comparison

# First, call in incidence file and create ID
AnalystFile_Incidence_2 <- AnalystFile_Incidence_1 %>% 
  group_by(chi_formatted) %>%
  mutate(row_id=cur_group_id()) %>%
  ungroup()

rm(AnalystFile_Incidence_1)

Deaths_Full <- read.xlsx("/conf/quality/srr/Active/(04) Project Reports/Annual Reports/2025/Extracts/Deaths_Full.xlsx",detectDates = T)


#What patients are in Deaths Full that aren't in AnalystFile2? 

Distinct_CHIs <- Deaths_Full %>% 
  distinct(chi_formatted)

Missed_Deaths_Full <- Deaths_Full %>% 
  filter(chi_formatted %notin% AnalystFile_Incidence_2$chi_formatted)
