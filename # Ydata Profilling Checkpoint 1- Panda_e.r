#   ydata Profilling Checkpoint 1- Panda_exploration.py
# Import required libraries
import pandas as pd
import numpy as np

# Load the dataset (replace the path with your local file if needed)
df = pd.read_csv("https://raw.githubusercontent.com/plotly/datasets/master/diabetes.csv")

# Display the first 10 rows
print("---- First 10 Rows ----")
print(df.head(10))

# Display general information about the dataset
print("\n---- Dataset Info ----")
print(df.info())

# Check for missing values (count of NaN)
print("\n---- Missing Values ----")
print(df.isnull().sum())

# Check for zeros in critical columns (since zeros may represent missing data)
zero_counts = (df == 0).sum()
print("\n---- Columns Containing Zeros ----")
print(zero_counts)

# Display descriptive statistics for all columns
print("\n---- Descriptive Statistics ----")
print(df.describe())

# Replace zeros with NaN for relevant columns
cols_with_zeros = ["Glucose", "BloodPressure", "SkinThickness", "Insulin", "BMI"]
df[cols_with_zeros] = df[cols_with_zeros].replace(0, np.nan)

# Verify missing values after replacement
print("\n---- Missing Values After Replacing Zeros ----")
print(df.isnull().sum())