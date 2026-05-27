print("hello")
setwd("E:/students/kris/R_study")
getwd()
# Student Performance Analysis
# Load CSV File
df <- read.csv("student_data.csv")

# Show Dataset
print(df)

# Structure
str(df)

# Summary
summary(df)

# Create Average Column
df$Average <- (df$Math + df$Science + df$English)/3

# Show Updated Data
print(df)

# Find Topper
topper <- df[which.max(df$Average), ]
print(topper)

# Average Attendance
mean(df$Attendance)

# Bar Plot
barplot(df$Average,
        names.arg=df$Name,
        main="Average Marks",
        col="skyblue")

# Pie Chart
pie(df$Attendance,
    labels=df$Name,
    main="Attendance Distribution")

# Histogram
hist(df$Math,
     main="Math Marks Distribution",
     col="lightgreen")