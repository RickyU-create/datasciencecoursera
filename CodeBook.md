# CodeBook – Getting and Cleaning Data

## Project - Getting and Cleaning Data

## Original dataset

The data comes from the UCI Human Activity Recognition Using Smartphones dataset.

The original dataset contains measurements collected from 30 volunteers performing six different activities while wearing a smartphone on their waist.

## Data transformation

The following steps were performed in `run_analysis.R`:

1. The training and test datasets were loaded.
2. The training and test datasets were merged into one dataset.
3. Only measurements containing mean (`mean()`) and standard deviation (`std()`) were selected.
4. Activity numbers were replaced with descriptive activity names.
5. Variable names were made more readable by removing parentheses and replacing hyphens with dots.
6. The average of each measurement was calculated for each subject and activity.
7. The resulting dataset was sorted by subject and activity.

## Variables

The final dataset contains 180 rows and 68 columns.

### subject

Identifies the volunteer who performed the activity.

Values range from 1 to 30.

### activity

Describes the activity performed by the volunteer.

The six possible activities are:

- WALKING
- WALKING_UPSTAIRS
- WALKING_DOWNSTAIRS
- SITTING
- STANDING
- LAYING

### Measurement variables

The remaining 66 columns contain the average values of the selected measurements for each subject and activity.

The measurements are derived from smartphone accelerometer and gyroscope data.

The variable names describe the type of measurement:

- `tBodyAcc`: Body acceleration in the time domain
- `tGravityAcc`: Gravity acceleration in the time domain
- `tBodyGyro`: Body angular velocity in the time domain
- `fBodyAcc`: Body acceleration in the frequency domain
- `fBodyGyro`: Body angular velocity in the frequency domain
- `mean`: Mean value
- `std`: Standard deviation
- `X`, `Y`, `Z`: Measurement axis

## Final output

The final tidy dataset is saved as:

`tidy_data.txt`

Each row represents one subject performing one activity. Each measurement column contains the average of the corresponding measurement for that subject and activity.