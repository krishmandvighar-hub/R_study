# Employee Salary Analysis Project

# Load Dataset
df <- read.csv("employee_data.csv")

# Show Dataset
print(df)

# Structure of Dataset
str(df)

# Summary Statistics
summary(df)

# Calculate Annual Salary
df$Annual_Salary <- df$Monthly_Salary * 12

# Show Updated Dataset
print(df)

# Highest Paid Employee
highest_salary <- df[which.max(df$Annual_Salary), ]
print(highest_salary)

# Average Salary
mean(df$Monthly_Salary)

# Department-wise Employee Count
table(df$Department)

# ----------------------------
# Data Visualization
# ----------------------------

# Bar Plot
barplot(df$Monthly_Salary,
        names.arg=df$Employee_Name,
        main="Employee Monthly Salary",
        col="skyblue")

# Pie Chart
pie(table(df$Department),
    main="Department Distribution")

# Histogram
hist(df$Monthly_Salary,
     main="Salary Distribution",
     col="lightgreen")

# Boxplot
boxplot(df$Monthly_Salary,
        main="Salary Boxplot",
        col="orange")