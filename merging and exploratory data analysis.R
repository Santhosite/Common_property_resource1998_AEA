#merging the datasets and exploratoy analysis:
dim(block3)
dim(block5)
dim(block6)
dim(block10)
dim(block11)
dim(block12)

# Check if HHID is unique in block3
any(duplicated(block5$HHID))

# Check if HHID is unique in block5
any(duplicated(block12$HHID))

block35 <- merge(block3, block5, by = "HHID", all = F)
block356 <- merge(block35, block6, by = "HHID", all =F)
block3560 <- merge(block356, block10,by = "HHID", all =F)
block35601 <- merge(block3560, block11, by = "HHID",all =F)
block356012 <-merge(block35601, block12,by = "HHID", all =F)

dim(block356012)
names(block356012)
length(names(block356012))

mstr_data <- block356012
#rm(list=c("block35","block356","block3560","block35601","block356012"))

names(mstr_data) <- c("HHID",
                      "Household_Size",
                      "Household_Type",
                      "Sectorwise_HH_type",
                      "Social_Group",
                      "Industry",
                      "Occupation",
                      "distance_water_source",
                      "reads_newspaper",
                      "serial_no_sources",
                      "collection_value",
                      "serial_no_produce",
                      "value_produce_collected",
                      "purpose_fuelwood_used",
                      "possessed_any_livestock",
                      "membership_forest_mngmnt_pncht",
                      "HH_tree_patta",
                      "villagers_timber_rights",
                      "SC_HH_allowed_CPRs",
                      "has_any_prevented_CPRs",
                      "total_land_owned",
                      "HH_own_tubewell"
                      
)

mstr_data <- na.omit(mstr_data)
dim(mstr_data)
names(mstr_data)

install.packages("skimr")
library(skimr)
skim(mstr_data)

install.packages("summarytools")
library(summarytools)
dfSummary(mstr_data) %>% view()

install.packages("vtable")
library(vtable)
# Generates a clean HTML table in your RStudio Viewer
sumtable(mstr_data)

install.packages("gtsummary")
library(gtsummary)
# Creates a concise summary table of your key research variables
mstr_data %>%
  select(                      Household_Type,
                               Sectorwise_HH_type,
                               Social_Group,
                               Industry,
                               Occupation,
                               distance_water_source,
                               reads_newspaper,
                               serial_no_sources,
                               collection_value ,
                               serial_no_produce,
                               value_produce_collected,
                               purpose_fuelwood_used,
                               possessed_any_livestock,
                               membership_forest_mngmnt_pncht,
                               HH_tree_patta,
                               villagers_timber_rights,
                               SC_HH_allowed_CPRs,
                               has_any_prevented_CPRs,
                               total_land_owned,
                               HH_own_tubewell
  ) %>% 
  tbl_summary()
