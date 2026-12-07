
# Getting and Cleaning Data - Kurs Projekt


# 1. Arbeitsverzeichnis festlegen

setwd("/Users/rickyumberg/Desktop/UCI HAR Dataset")


# 2. Aktivitätsbezeichnungen und Variablennamen einlesen

activity_labels <- read.table(
        "activity_labels.txt",
        header = FALSE
)

features <- read.table(
        "features.txt",
        header = FALSE,
        stringsAsFactors = FALSE
)


# 3. Trainingsdaten einlesen

X_train <- read.table("train/X_train.txt")
y_train <- read.table("train/y_train.txt")
subject_train <- read.table("train/subject_train.txt")


# 4. Testdaten einlesen

X_test <- read.table("test/X_test.txt")
y_test <- read.table("test/y_test.txt")
subject_test <- read.table("test/subject_test.txt")


# 5. Trainings- und Testdaten zusammenführen

X_data <- rbind(X_train, X_test)
y_data <- rbind(y_train, y_test)
subject_data <- rbind(subject_train, subject_test)


# 6. Messwerte für Mittelwert und Standardabweichung auswählen

selected_columns <- grep(
        "-mean\\(\\)|-std\\(\\)",
        features$V2
)

X_data <- X_data[, selected_columns]


# 7. Aussagekräftige Variablennamen zuweisen

names(X_data) <- features$V2[selected_columns]

names(X_data) <- gsub("\\(\\)", "", names(X_data))
names(X_data) <- gsub("-", ".", names(X_data))


# 8. Aktivitätsnummern durch Aktivitätsnamen ersetzen

activity_data <- factor(
        y_data$V1,
        levels = activity_labels$V1,
        labels = activity_labels$V2
)

table(activity_data)


# 9. Gesamten Datensatz erstellen

data <- cbind(
        subject = subject_data$V1,
        activity = activity_data,
        X_data
)

dim(data)


# 10. Mittelwerte je Versuchsperson und Aktivität berechnen

tidy_data <- aggregate(
        . ~ subject + activity,
        data = data,
        FUN = mean
)

tidy_data <- tidy_data[
        order(tidy_data$subject, tidy_data$activity),
]


# 11. Ergebnisse kontrollieren

dim(tidy_data)
head(tidy_data)

length(unique(tidy_data$subject))
table(tidy_data$activity)


# 12. Bereinigten Datensatz speichern

write.table(
        tidy_data,
        file = "tidy_data.txt",
        row.names = FALSE
)

