# Code book

## Dataset and observation unit

The source is Human Activity Recognition Using Smartphones, UCI dataset 240, as distributed in the Coursera project archive. It contains measurements derived from smartphone accelerometer and gyroscope signals for 30 volunteers engaged in six activities. The source distributes 10,299 windows across training and test files. The output has 180 rows and 68 columns. Each row represents one observed combination of participant and activity.

## Identifiers

| Column | Meaning | Type or values |
|---|---|---|
| `subject_id` | Study participant identifier retained from the source | Integer, 1–30 |
| `activity` | Activity label matched using `activity_labels.txt` | WALKING, WALKING_UPSTAIRS, WALKING_DOWNSTAIRS, SITTING, STANDING, LAYING |

## Measurement columns

All 66 measurement columns are numeric. Each value is the arithmetic mean, over the available windows for that subject and activity, of the indicated source feature. The source features were normalized to the interval [−1, 1] and are reported on that normalized, unitless scale. A column with `standard_deviation` in its name is the average of a source standard-deviation feature across windows, not the standard deviation across windows.

The `time_` and `frequency_` prefixes distinguish the source’s time-domain and frequency-domain features. `body` and `gravity` follow the signal component labels used by the source. Jerk and magnitude identify the derived signal in the original feature catalog. Axis suffixes `_x`, `_y` and `_z` identify individual axes. Features without an axis suffix describe a scalar signal.

| Output column | Original feature |
|---|---|
| `time_body_acceleration_mean_x` | `tBodyAcc-mean()-X` |
| `time_body_acceleration_mean_y` | `tBodyAcc-mean()-Y` |
| `time_body_acceleration_mean_z` | `tBodyAcc-mean()-Z` |
| `time_body_acceleration_standard_deviation_x` | `tBodyAcc-std()-X` |
| `time_body_acceleration_standard_deviation_y` | `tBodyAcc-std()-Y` |
| `time_body_acceleration_standard_deviation_z` | `tBodyAcc-std()-Z` |
| `time_gravity_acceleration_mean_x` | `tGravityAcc-mean()-X` |
| `time_gravity_acceleration_mean_y` | `tGravityAcc-mean()-Y` |
| `time_gravity_acceleration_mean_z` | `tGravityAcc-mean()-Z` |
| `time_gravity_acceleration_standard_deviation_x` | `tGravityAcc-std()-X` |
| `time_gravity_acceleration_standard_deviation_y` | `tGravityAcc-std()-Y` |
| `time_gravity_acceleration_standard_deviation_z` | `tGravityAcc-std()-Z` |
| `time_body_acceleration_jerk_mean_x` | `tBodyAccJerk-mean()-X` |
| `time_body_acceleration_jerk_mean_y` | `tBodyAccJerk-mean()-Y` |
| `time_body_acceleration_jerk_mean_z` | `tBodyAccJerk-mean()-Z` |
| `time_body_acceleration_jerk_standard_deviation_x` | `tBodyAccJerk-std()-X` |
| `time_body_acceleration_jerk_standard_deviation_y` | `tBodyAccJerk-std()-Y` |
| `time_body_acceleration_jerk_standard_deviation_z` | `tBodyAccJerk-std()-Z` |
| `time_body_gyroscope_mean_x` | `tBodyGyro-mean()-X` |
| `time_body_gyroscope_mean_y` | `tBodyGyro-mean()-Y` |
| `time_body_gyroscope_mean_z` | `tBodyGyro-mean()-Z` |
| `time_body_gyroscope_standard_deviation_x` | `tBodyGyro-std()-X` |
| `time_body_gyroscope_standard_deviation_y` | `tBodyGyro-std()-Y` |
| `time_body_gyroscope_standard_deviation_z` | `tBodyGyro-std()-Z` |
| `time_body_gyroscope_jerk_mean_x` | `tBodyGyroJerk-mean()-X` |
| `time_body_gyroscope_jerk_mean_y` | `tBodyGyroJerk-mean()-Y` |
| `time_body_gyroscope_jerk_mean_z` | `tBodyGyroJerk-mean()-Z` |
| `time_body_gyroscope_jerk_standard_deviation_x` | `tBodyGyroJerk-std()-X` |
| `time_body_gyroscope_jerk_standard_deviation_y` | `tBodyGyroJerk-std()-Y` |
| `time_body_gyroscope_jerk_standard_deviation_z` | `tBodyGyroJerk-std()-Z` |
| `time_body_acceleration_magnitude_mean` | `tBodyAccMag-mean()` |
| `time_body_acceleration_magnitude_standard_deviation` | `tBodyAccMag-std()` |
| `time_gravity_acceleration_magnitude_mean` | `tGravityAccMag-mean()` |
| `time_gravity_acceleration_magnitude_standard_deviation` | `tGravityAccMag-std()` |
| `time_body_acceleration_jerk_magnitude_mean` | `tBodyAccJerkMag-mean()` |
| `time_body_acceleration_jerk_magnitude_standard_deviation` | `tBodyAccJerkMag-std()` |
| `time_body_gyroscope_magnitude_mean` | `tBodyGyroMag-mean()` |
| `time_body_gyroscope_magnitude_standard_deviation` | `tBodyGyroMag-std()` |
| `time_body_gyroscope_jerk_magnitude_mean` | `tBodyGyroJerkMag-mean()` |
| `time_body_gyroscope_jerk_magnitude_standard_deviation` | `tBodyGyroJerkMag-std()` |
| `frequency_body_acceleration_mean_x` | `fBodyAcc-mean()-X` |
| `frequency_body_acceleration_mean_y` | `fBodyAcc-mean()-Y` |
| `frequency_body_acceleration_mean_z` | `fBodyAcc-mean()-Z` |
| `frequency_body_acceleration_standard_deviation_x` | `fBodyAcc-std()-X` |
| `frequency_body_acceleration_standard_deviation_y` | `fBodyAcc-std()-Y` |
| `frequency_body_acceleration_standard_deviation_z` | `fBodyAcc-std()-Z` |
| `frequency_body_acceleration_jerk_mean_x` | `fBodyAccJerk-mean()-X` |
| `frequency_body_acceleration_jerk_mean_y` | `fBodyAccJerk-mean()-Y` |
| `frequency_body_acceleration_jerk_mean_z` | `fBodyAccJerk-mean()-Z` |
| `frequency_body_acceleration_jerk_standard_deviation_x` | `fBodyAccJerk-std()-X` |
| `frequency_body_acceleration_jerk_standard_deviation_y` | `fBodyAccJerk-std()-Y` |
| `frequency_body_acceleration_jerk_standard_deviation_z` | `fBodyAccJerk-std()-Z` |
| `frequency_body_gyroscope_mean_x` | `fBodyGyro-mean()-X` |
| `frequency_body_gyroscope_mean_y` | `fBodyGyro-mean()-Y` |
| `frequency_body_gyroscope_mean_z` | `fBodyGyro-mean()-Z` |
| `frequency_body_gyroscope_standard_deviation_x` | `fBodyGyro-std()-X` |
| `frequency_body_gyroscope_standard_deviation_y` | `fBodyGyro-std()-Y` |
| `frequency_body_gyroscope_standard_deviation_z` | `fBodyGyro-std()-Z` |
| `frequency_body_acceleration_magnitude_mean` | `fBodyAccMag-mean()` |
| `frequency_body_acceleration_magnitude_standard_deviation` | `fBodyAccMag-std()` |
| `frequency_body_acceleration_jerk_magnitude_mean` | `fBodyBodyAccJerkMag-mean()` |
| `frequency_body_acceleration_jerk_magnitude_standard_deviation` | `fBodyBodyAccJerkMag-std()` |
| `frequency_body_gyroscope_magnitude_mean` | `fBodyBodyGyroMag-mean()` |
| `frequency_body_gyroscope_magnitude_standard_deviation` | `fBodyBodyGyroMag-std()` |
| `frequency_body_gyroscope_jerk_magnitude_mean` | `fBodyBodyGyroJerkMag-mean()` |
| `frequency_body_gyroscope_jerk_magnitude_standard_deviation` | `fBodyBodyGyroJerkMag-std()` |

## Transformations

1. Read the feature catalog and choose columns ending in `-mean()` or `-std()`, with an optional X, Y or Z axis. Features such as `meanFreq()` and angle variables are outside this selection.
2. Read the measurements, subject IDs and activity IDs for each partition. Check that the input dimensions match before combining aligned rows.
3. Stack the two partitions. Match activity IDs to the official labels and rename the columns according to the mapping above.
4. Calculate each measurement column's arithmetic mean grouped by `subject_id` and `activity`. The source inputs used for this analysis have no missing measurements.
5. Sort by subject and activity. Export with a tab delimiter and header, without row names.

Source documentation: [UCI Human Activity Recognition Using Smartphones](https://archive.ics.uci.edu/dataset/240/human+activity+recognition+using+smartphones).
