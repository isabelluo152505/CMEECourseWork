# Wrangle the Pound Hill dataset using tidyverse.
# Run from the coursework project root with:
# Rscript code/data_wrang_tidy.R

# Load the data ----------------------------------------------------------
# The first rows describe the sampling design, so do not use one as a header yet.
MyData <- as.matrix(read.csv("data/pound_hill_data.csv", header = FALSE))

# The metadata file does have a header and uses semicolons as separators.
MyMetaData <- read.csv("data/pound_hill_meta_data.csv", header = TRUE, sep = ";")

# Inspect the data -------------------------------------------------------
head(MyData)
dim(MyData)
str(MyData)
head(MyMetaData)

# Swap rows and columns so that species become columns.
# The first row still contains the labels that will become column names.
MyData <- t(MyData)
head(MyData)
dim(MyData)

# The metadata says blank species counts mean observed absence.
# Therefore, replace these blanks with zero.
MyData[MyData == ""] <- 0

# Convert the raw matrix to a data frame ----------------------------------
TempData <- as.data.frame(MyData[-1, ], stringsAsFactors = FALSE)
colnames(TempData) <- MyData[1, ]
rownames(TempData) <- NULL

# Convert from wide to long form -----------------------------------------
# Use dplyr and tidyr for the tidyverse version.
library(dplyr)
library(tidyr)

# Keep the four sampling identifiers and put species names and counts
# into two columns. Each row represents one species in one quadrat.
MyWrangledData <- TempData |>
  tidyr::pivot_longer(
    cols = -c(Cultivation, Block, Plot, Quadrat),
    names_to = "Species",
    values_to = "Count"
  )

# Convert sampling identifiers to factors and counts to integers.
MyWrangledData <- MyWrangledData |>
  dplyr::mutate(
    Cultivation = as.factor(Cultivation),
    Block = as.factor(Block),
    Plot = as.factor(Plot),
    Quadrat = as.factor(Quadrat),
    Count = as.integer(Count)
  )
  
str(MyWrangledData)
head(MyWrangledData)
dim(MyWrangledData)

# Save a derived table while leaving the raw files unchanged.
dir.create("results", showWarnings = FALSE)
write.csv(MyWrangledData, "results/pound_hill_long_tidy.csv", row.names = FALSE)

# Explore the data below this line.