# Getting and Cleaning Data Course Project

This project reshapes the UCI Human Activity Recognition Using Smartphones data into one row per subject and activity. Each measurement column contains the mean of an original mean() or std() feature over the windows available for that subject and activity.

## Files

- `run_analysis.R` reads, merges, labels and aggregates the source data using base R.
- `CodeBook.md` documents the variables, measurement units and transformations.
- `tidy_averages.txt` is the generated tab-separated dataset with a header and without row names.

## Reproduce the result

Run `Rscript run_analysis.R` from the repository root. The script downloads the official course archive and extracts the eight required files into `UCI HAR Dataset` when needed. If you have an extracted copy, pass its directory as the first argument. An optional second argument sets the output file.

Open the result in R with `read.delim("tidy_averages.txt", check.names = FALSE)`. The official dataset gives 180 rows, one for each observed subject–activity pair, and 68 columns: two identifiers and 66 numeric averages. The rows are ordered by subject and then activity.

Source: [Coursera project data](https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip) and [UCI dataset documentation](https://archive.ics.uci.edu/dataset/240/human+activity+recognition+using+smartphones).
