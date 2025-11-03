ydata profilling info checkpoint 1
# Install the library if not already installed
# !pip install ydata-profiling

from ydata_profiling import ProfileReport

# Generate profiling report
profile = ProfileReport(df, title="Diabetes Dataset Profiling Report", explorative=True)

# Save the report to an HTML file
profile.to_file("Diabetes_Profiling_Report.html")
print("Profile report generated: Diabetes_Profiling_Report.html")