#loading necessary libraries
install.packages("tidyverse")
library(tidyverse)

#setting data file directory
setwd("D:/SEM 4/common property resource nss 54/data nss 54/NSSO_54_Schedule_31_Common property resources, sanitation & hygiene services")

#Uploading data
#block 3
block3 <- read_delim(
  "Blocks 1,3_Identification of sample household & household characteristics.txt",
  col_names = FALSE,
  delim = '\t'
)

names(block3)
names(block3) <- c(
  "HHID",
  "Record_No",
  "Round_Schedule",
  "State_Region",
  "State",
  "Sub_sample",
  "Sub_round",
  "Flot_Number",
  "sector",
  "district_code",
  "stratum",
  "sub_stratum",
  "FSU_srl_no",
  "Vill_Blk_No",
  "Second_stratum",
  "Hhold_no",
  "Level",
  "Informant_srl_no",
  "Resp_Code",
  "Survey_Code",
  "Substitution_Code",
  "canvassing_time",
  "survey_date",
  "despatch_date",
  "additional_sheet_attached",
  "B3_q1",
  "B3_q2",
  "HH_Type",
  "B3_q3",
  "B3_q4",
  "B3_q5",
  "Wgt_SubSample",
  "Wgt_Combined"
)

block3 <- block3[c("HHID",
                   "B3_q1",
                   "B3_q2",
                   "HH_Type",
                   "B3_q3",
                   "B3_q4",
                   "B3_q5")]

#block 5
block5 <- read_delim(
  "Block 5_Drinking water.txt",
  col_names = FALSE,
  delim = '\t'
)
names(block5)
names(block5) <- c(
  "HHID",
  "Record_No",
  "Round_Schedule",
  "State_Region",
  "State",
  "Sub_sample",
  "Sub_round",
  "Flot_Number",
  "sector",
  "district_code",
  "stratum",
  "sub_stratum",
  "FSU_srl_no",
  "Vill_Blk_No",
  "Second_stratum",
  "Hhold_no",
  "Level",
  "B5_q1",
  "B5_q2",
 
  "B5_q3",
  "B5_q4",
  "B5_q5a",
  "B5_q5b",
  "B5_q5c",
  "B5_q5d",
  "B5_q5e",
  "B5_q5f",
  "B5_q5g",
  "B5_q5h",
  "B5_q5i",
  "B5_q5j",
  "B5_q5k",
  "B5_q5l",
  "B5_q6",
  "B5_q7",
  "B5_q8",
  "B5_q9a",
  "B5_q9b",
  "B5_q9c",
  "B5_q9d",
  "B5_q9e",
  "B5_q9f",
  "B5_q9g",
  "B5_q9h",
  "B5_q9i",
  "B5_q9j",
  "B5_q9k",
  "B5_q9l",
  "B5_q10",
  "Wgt_SubSample",
  "Wgt_Combined"
)

block5<-block5[c("HHID",
                 "B5_q2")]
#block 6
block6 <- read_delim(
  "Block 6_Access to and use of communication and other facilities.txt",
  delim ='\t',
  col_names = F
)
names(block6)
names(block6) <-c(
  "HHID",
  "Record_No",
  "Round_Schedule",
  "State_Region",
  "State",
  "Sub_sample",
  "Sub_round",
  "Flot_Number",
  "sector",
  "district_code",
  "stratum",
  "sub_stratum",
  "FSU_srl_no",
  "Vill_Blk_No",
  "Second_stratum",
  "Hhold_no",
  "Level",
  "B6_q1",
  "B6_q2",
  
  "B6_q3",
  "B6_q4",
  "B6_q5",
  "B6_q6",
  "B6_q7",
  "B6_q8",
  "B6_q9",
  "B6_q10",
  "B6_q11",
  "B6_q12",
  "B6_q13"
  
)

block6 <-block6[c("HHID",
                  "B6_q5")]
#block 8
block8 <- read_delim(
  "Block 8_Use of land resources in last 365 days.txt",
  col_names= F,
  delim='\t'
)
names(block8)
names(block8)<- c(
  "HHID",
  "Record_No",
  "Round_Schedule",
  "State_Region",
  "State",
  "Sub_sample",
  "Sub_round",
  "Flot_Number",
  "sector",
  "district_code",
  "stratum",
  "sub_stratum",
  "FSU_srl_no",
  "Vill_Blk_No",
  "Second_stratum",
  "Hhold_no",
  "Level",
  "B8_q1",
  "B8_q2",

  "B8_q3",
  "B8_q4",
  "B8_q5",
  "B8_q6",
  "B8_q7",
  "B8_q8",
  "B8_q9",
  "B8_q10",
  "Wgt_SubSample",
  "Wgt_Combined"
  
)

#block8 <-block8[c("HHID",
                  )]
#block 10
block10<-read_delim(
  "Block 10_Average collection, consumption and sale of fuelwood and fodder.txt",
  delim="\t",
  col_names=F
)
names(block10)
names(block10)<-c(
  "HHID",
  "Record_No",
  "Round_Schedule",
  "State_Region",
  "State",
  "Sub_sample",
  "Sub_round",
  "Flot_Number",
  "sector",
  "district_code",
  "stratum",
  "sub_stratum",
  "FSU_srl_no",
  "Vill_Blk_No",
  "Second_stratum",
  "Hhold_no",
  "Level",
  "B10_q1",
  "B10_q2",
 
  "B10_q3",
  "B10_q4",
  "B10_q5",
  "B10_q6",
  "B10_q7",
  "Wgt_SubSample",
  "Wgt_Combined"
  
)

block10<-block10[c("HHID",
                   "B10_q1",
                   "B10_q3")]
#block 11
block11<-read_delim(
  "Block 11_Collection of selected items from common land and forest land during last 365 days.txt",
  delim="\t",
  col_names=F
)
names(block11)
names(block11)<-c(
  "HHID",
  "Record_No",
  "Round_Schedule",
  "State_Region",
  "State",
  "Sub_sample",
  "Sub_round",
  "Flot_Number",
  "sector",
  "district_code",
  "stratum",
  "sub_stratum",
  "FSU_srl_no",
  "Vill_Blk_No",
  "Second_stratum",
  "Hhold_no",
  "Level",
  "B11_q1",
  "B11_q2",

  "B11_q3",
  "B11_q4",
  "B11_q5",
  "Wgt_SubSample",
  "Wgt_Combined"
  
)

block11<-block11[c("HHID",
                   "B11_q1",
                   "B11_q3")]
#block 12 and 13
block12<-read_delim(
  "Blocks 12, 13_General information on uses of common land resources and on cultivation by the household.txt",
  delim="\t",
  col_names=F
)
names(block12)
names(block12)<- c(
  "HHID",
  "Record_No",
  "Round_Schedule",
  "State_Region",
  "State",
  "Sub_sample",
  "Sub_round",
  "Flot_Number",
  "sector",
  "district_code",
  "stratum",
  "sub_stratum",
  "FSU_srl_no",
  "Vill_Blk_No",
  "Second_stratum",
  "Hhold_no",
  "Level",
  "B12_q1",
  "B12_q2",

  "B12_q3a",
  "B12_q3b",
  "B12_q4",
  "B12_q5",
  "B12_q6",
  "B12_q7",
  "B12_q8",
  "B13_q1_1",
  "B13_q1_2",
  "B13_q1_3",
  "B13_q2",
  "B13_q3",
  "B13_q4",
  "B13_q5",
  "B13_q6",
  "B13_q7",
  "B13_q8",
  "B13_q9",
  "B13_q10",
  "B13_q11",

  "B13_q12",
  "B13_q13",
  "B13_q14",
  "Wgt_SubSample",
  "Wgt_Combined"
  
)

block12<- block12[c("HHID",
                    "B12_q1",
                    "B12_q2",
                    "B12_q3a",
                    "B12_q4",
                    "B12_q5",
                    "B12_q7",
                    "B12_q8",
                    "B13_q1_3",
                    "B13_q7")]
