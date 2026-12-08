# Getting and Cleaning Data course project.
# Run: Rscript run_analysis.R [dataset-directory] [output-file]
# The dataset directory is downloaded from Coursera if it is missing.

data_url <- paste0(
  "https://d396qusza40orc.cloudfront.net/",
  "getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip"
)

files_required <- c(
  "features.txt", "activity_labels.txt",
  "train/X_train.txt", "train/y_train.txt", "train/subject_train.txt",
  "test/X_test.txt", "test/y_test.txt", "test/subject_test.txt"
)

prepare_input <- function(data_dir) {
  paths <- file.path(data_dir, files_required)
  if (all(file.exists(paths))) {
    return(invisible(data_dir))
  }

  archive <- tempfile(fileext = ".zip")
  unpacked <- tempfile()
  dir.create(unpacked)
  on.exit(unlink(c(archive, unpacked), recursive = TRUE), add = TRUE)
  download.file(data_url, archive, mode = "wb", quiet = TRUE)
  archive_paths <- paste0("UCI HAR Dataset/", files_required)
  unzip(archive, files = archive_paths, exdir = unpacked)

  for (i in seq_along(paths)) {
    dir.create(dirname(paths[i]), recursive = TRUE, showWarnings = FALSE)
    copied <- file.copy(file.path(unpacked, archive_paths[i]), paths[i],
                        overwrite = FALSE)
    if (!copied && !file.exists(paths[i])) {
      stop("Could not extract: ", archive_paths[i], call. = FALSE)
    }
  }
  invisible(data_dir)
}

descriptive_names <- function(labels) {
  domain <- ifelse(startsWith(labels, "t"), "time_", "frequency_")
  signal <- substring(labels, 2L)
  signal <- gsub("BodyBody", "Body", signal, fixed = TRUE)
  signal <- gsub("Acc", "Acceleration", signal, fixed = TRUE)
  signal <- gsub("Gyro", "Gyroscope", signal, fixed = TRUE)
  signal <- gsub("Mag", "Magnitude", signal, fixed = TRUE)
  signal <- gsub("std()", "standard_deviation", signal, fixed = TRUE)
  signal <- gsub("mean()", "mean", signal, fixed = TRUE)
  signal <- gsub("([a-z])([A-Z])", "\\1_\\2", signal)
  paste0(domain, tolower(gsub("-", "_", signal, fixed = TRUE)))
}

read_partition <- function(data_dir, partition, indices, names_out, n_features) {
  prefix <- file.path(data_dir, partition)
  measurements <- read.table(file.path(prefix, paste0("X_", partition, ".txt")),
                             colClasses = "numeric", comment.char = "")
  subject <- scan(file.path(prefix, paste0("subject_", partition, ".txt")),
                  what = integer(), quiet = TRUE)
  activity <- scan(file.path(prefix, paste0("y_", partition, ".txt")),
                   what = integer(), quiet = TRUE)
  if (nrow(measurements) != length(subject) ||
      nrow(measurements) != length(activity) || ncol(measurements) != n_features) {
    stop("Unexpected dimensions in partition: ", partition, call. = FALSE)
  }
  selected <- measurements[, indices, drop = FALSE]
  names(selected) <- names_out
  data.frame(subject_id = subject, activity_id = activity, selected,
             check.names = FALSE)
}

run_analysis <- function(data_dir = "UCI HAR Dataset",
                         output = "tidy_averages.txt") {
  prepare_input(data_dir)
  features <- read.table(file.path(data_dir, "features.txt"),
                         col.names = c("index", "label"),
                         colClasses = c("integer", "character"))
  activities <- read.table(file.path(data_dir, "activity_labels.txt"),
                           col.names = c("id", "label"),
                           colClasses = c("integer", "character"))
  stopifnot(identical(features$index, seq_len(nrow(features))),
            !anyDuplicated(activities$id))

  # Select the specific mean() and std() signal features, not meanFreq().
  selected <- grepl("-(mean|std)\\(\\)(-[XYZ])?$", features$label)
  indices <- features$index[selected]
  names_out <- descriptive_names(features$label[selected])
  stopifnot(length(indices) == 66L, !anyDuplicated(names_out))

  train <- read_partition(data_dir, "train", indices, names_out, nrow(features))
  test <- read_partition(data_dir, "test", indices, names_out, nrow(features))
  measurements <- rbind(train, test)
  measurements$activity <- activities$label[
    match(measurements$activity_id, activities$id)
  ]
  stopifnot(!anyNA(measurements$activity))

  # Each output row represents one participant and one observed activity.
  tidy <- aggregate(
    measurements[, names_out, drop = FALSE],
    by = measurements[, c("subject_id", "activity")],
    FUN = mean
  )
  tidy <- tidy[order(tidy$subject_id, tidy$activity), , drop = FALSE]
  rownames(tidy) <- NULL
  stopifnot(!anyDuplicated(tidy[, c("subject_id", "activity")]))

  write.table(tidy, output, sep = "\t", row.names = FALSE, quote = FALSE)
  invisible(tidy)
}

if (sys.nframe() == 0L) {
  args <- commandArgs(trailingOnly = TRUE)
  data_dir <- if (length(args) >= 1L) args[1L] else "UCI HAR Dataset"
  output <- if (length(args) >= 2L) args[2L] else "tidy_averages.txt"
  run_analysis(data_dir, output)
}
