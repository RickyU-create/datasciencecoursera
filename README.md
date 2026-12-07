# Getting and Cleaning Data – Kurs Projekt

Getting and Cleaning Data on Coursera.

## Project Description

The purpose of this project is to collect, clean and prepare data from the Human Activity Recognition Using Smartphones dataset.

The original dataset contains measurements collected from the accelerometers and gyroscopes of Samsung Galaxy S smartphones worn by 30 volunteers while performing six different activities.

## Files

The project contains the following files:

- `run_analysis.R` – R script that performs the data cleaning and transformation.
- `CodeBook.md` – Description of the variables and transformations.
- `tidy_data.txt` – Final tidy dataset containing the average of each selected measurement for each subject and activity.

## Analysis Steps

The R script performs the following steps:

1. Reads the training and test datasets.
2. Combines the training and test datasets into one dataset.
3. Extracts only the measurements on the mean and standard deviation for each measurement.
4. Uses descriptive activity names to name the activities.
5. Labels the dataset with descriptive variable names.
6. Creates a second, independent tidy dataset with the average of each variable for each subject and activity.
7. Saves the final dataset as `tidy_data.txt`.

## How to Run the Script

1. Download and extract the original UCI HAR Dataset.
2. Place `run_analysis.R` in the main `UCI HAR Dataset` folder.
3. Open the script in RStudio.
4. Make sure the working directory points to the main dataset folder.
5. Run the script.

The resulting file `tidy_data.txt` will be saved in the same folder.

## Final Dataset

The final tidy dataset contains:

- 180 observations (30 subjects × 6 activities)
- 68 variables (subject, activity and 66 measurement variables)

Each row represents the average of the selected measurements for one subject performing one activity.