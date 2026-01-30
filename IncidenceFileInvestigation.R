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

# 2025 report's incidence file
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
Deaths_Linkage <- read.xlsx("/conf/quality/srr/Active/(04) Project Reports/Annual Reports/2025/Extracts/Deaths_Linkage.xlsx",detectDates = T)
SRR_Patients_Static <- read.xlsx("/conf/quality/srr/Active/(04) Project Reports/Annual Reports/2025/Extracts/SRR_Patients_Static.xlsx",detectDates = T)



#What patients are in Deaths Full that aren't in AnalystFile2? 



Missed_Deaths_Full <- Deaths_Full %>% #Gives us all the data of those that aren't in the Analyst File
  filter(chi_formatted %notin% AnalystFile_Incidence_1$chi_formatted) %>% 
  filter(RRT.Modality %notin% c("RRT for AKI", "Recovery: RRT not required", "RRT for AKI (No recovery)")) %>% 
  filter(date1 < as.Date('2025-01-01'))

table(Missed_Deaths_Full$RRT.Modality)
table(Missed_Deaths_Full$Source)

Missed_Deaths_Full_Distinct <- Missed_Deaths_Full %>% 
  group_by(chi_formatted) %>% 
  slice(1) %>% 
  ungroup()

table(Missed_Deaths_Full_Distinct$RRT.Modality)
table(Missed_Deaths_Full_Distinct$Source)