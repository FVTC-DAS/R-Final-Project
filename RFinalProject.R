# ----------------- Bike Sharing Analysis Script -----------------
# Programming in R – Final Project: Bike Sharing Analysis
#
# Name: ______________________
# Date: ______________________
#
# ----------------- INSTRUCTIONS  ----------------- 
# - Work in this script only
# - Run your code often as you go.
# - Complete ALL TODOs and write your interpretations in comments
#   where indicated with Answer:.
# - Plots: this script is set up so you can save ggplots to PNG files
#   in the "plots/" folder. Commit those PNGs to GitHub so your
#   instructor can see your visualizations.
#
#  To save a plot, use the ggsave command:
#  Example, assuming your plot is stored as g8_plot:
#   ggsave("plots/Q8_yourname.png", plot = g8_plot, width = 6, height = 4)
#
# DATA SOURCE
# UCI Machine Learning Repository – Bike Sharing Dataset (day.csv)
# Daily bike rental counts for Capital Bikeshare in 2011–2012, with
# weather variables and calendar information.


# install required libraries here (comment line after running)
# install.packages("tidyverse")

library(tidyverse)

# Create folders if they don't exist
if (!dir.exists("data-raw")) dir.create("data-raw")
if (!dir.exists("plots")) dir.create("plots")



# ----------------- EXERCISES -----------------


# ----------------- DATA WRANGLING -----------------


# 1. After loading day.csv, use the head(), summary(), or any other
#    useful functions to explore the dataset and get an overview of
#    its structure.

# TODO:
# bike <- read_csv("data-raw/day.csv")



# 2. Recode the season variable to be a factor with meaningful level
#    names. Note that the codebook is wrong. The codes should be:
#    1 - winter, 2 - spring, 3 - summer, 4 - fall.
#    Use fall as the baseline level.

#TODO:  Code here



# 3. Recode the binary variables holiday and workingday to be factors
#    with levels no (0) and yes (1), with no as the baseline level.

#TODO:  Code here

# 4. Recode the yr variable to be a factor with levels 2011 and 2012,
#    with 2011 as the baseline level.

#TODO:  Code here

# 5. Recode the weathersit variable as 1 - clear, 2 - mist,
#    3 - light precipitation, and 4 - heavy precipitation,
#    with clear as the baseline.

#TODO:  Code here


# 6. In this dataset, some variables were scaled (normalized) to be
#    between 0 and 1 by dividing the raw values by the maximum possible
#    value for each variable. To calculate the raw values, multiply the
#    scaled values in the dataset by their corresponding maximum raw
#    values, as specified in the codebook:
#    • Temperature (temp): Multiply by 41°C to get raw temperature values.
#    • Feeling Temperature (atemp): Multiply by 50°C to get raw feeling
#      temperature values.
#    • Humidity (hum): Multiply by 100% to get raw humidity as a percentage.
#    • Windspeed (windspeed): Multiply by 67 km/h to get raw windspeed values.
#    Calculate raw temperature, feeling temperature, humidity, and windspeed
#    using the information above. Instead of writing over the existing
#    variables, create new ones with concise but informative names.

#TODO:  Code here



# 7. Check that the sum of casual and registered adds up to cnt for
#    each record. Hint: One way of doing this is to create a new column
#    that takes on the value TRUE if they add up and FALSE if not, and
#    then checking if all values in that column are TRUEs.

#TODO:  Code here

# ----------------- EXPLORATORY DATA ANALYSIS -----------------


# 8. Recreate the visualization at plots/Q8Sample.png and interpret it in context
#    of the data. Hint: You will need to use one of the variables you
#    created above. The temperature plotted is the feeling temperature.

#TODO:  Code here


# 9. Create a visualization displaying the relationship between bike
#    rentals and season. Interpret the plot in context of the data.
#    Be sure to include labels and titles to make your visualization
#    more informative and visually appealing. Use color if appropriate.

#TODO:  Code here


# ----------------- MODELING -----------------

# 10. Fit a linear model predicting total daily bike rentals from
#     daily temperature. Write the linear model, interpret the slope
#     and the intercept in context of the data, and determine and
#     interpret the R2.

#TODO:  Code here
#
#
# In your written answer, include:
# - The model equation.
# - Interpretation of slope and intercept.
# - R-squared and what it means in context.


# 11. Fit another linear model predicting total daily bike rentals from
#     daily feeling temperature. Write the linear model, interpret the
#     slope and the intercept in context of the data, and determine and
#     interpret the R2. Is temperature or feeling temperature a better
#     predictor of bike rentals? Explain your reasoning.

#TODO:  Code here
#

# In your written answer, compare:
# - R-squared of both models.
# - Which predictor seems better and why.


# 12. Fit a model predicting total daily bike rentals from season, year,
#     whether the day is holiday or not, whether the day is a workingday
#     or not, the weather category, temperature, feeling temperature,
#     humidity, and windspeed, as well as the interaction between feeling
#     temperature and holiday. Record adjusted R2 of the model.

#TODO:  Code here
#
# Record the adjusted R-squared in your written answer.


# 13. Using your fitted multiple regression model, write the two regression
#     equations: one for non-holidays and one for holidays. Clearly identify
#     the intercept and the slope for feeling temperature in each equation.
#     Are the slopes mathematically the same or different? Explain how the
#     interaction between feeling temperature and holiday affects these
#     equations.
#
# Hint: Use the interaction structure from model_full to write two separate
#       equations (one for holiday = "no", one for holiday = "yes").
#
# TODO:
# - Use the coefficients from summary(model_full).
# - Write the two equations in your written response.
# - State whether the slopes are the same or different and explain why.


# 14. Interpret the effect of feeling temperature on total daily bike rentals
#     in context. Interpret the slope for non-holidays and the slope for
#     holidays. Explain what the difference in slopes implies about
#     bike-riding behavior. Comment on whether this difference is
#     statistically meaningful.
#
# TODO:
# - Use the atemp coefficient and the holiday interaction coefficient.
# - Write both interpretations in complete sentences.
# - Include a brief comment on statistical significance.


# 15. Interpret the intercept of the full model in context. Clearly describe
#     the baseline day defined by the reference categories and the zero-values
#     of the predictors. Then explain how the predicted baseline changes on
#     holidays.
#
# TODO:
# - Use the intercept from summary(model_full).
# - List the reference categories for all factor variables.
# - Explain what the intercept represents on non-holidays and on holidays.


# 16. According to this model, holding everything else constant, in which
#     season does the model predict total daily bike rentals to be highest
#     and in which season does the model predict the lowest?
#
# TODO:
# - Use the season coefficients from model_full.
# - Identify the highest and lowest seasons relative to the baseline.
# - Answer in the written section.




# ------------Written Responses (Questions 8–16) -----------------------
# Write your interpretations here as comments.


# 8. Interpretation of the feeling-temperature visualization:
# Answer:

# 9. Interpretation of the rentals-by-season visualization:
# Answer:

# 10. Model with temperature: equation, slope, intercept, R2:
# Answer:

# 11. Model with feeling temperature and comparison of predictors:
# Answer:

# 12. Adjusted R2 of the full model and what it means:
# Answer:

# 13. Regression equations for non-holidays vs holidays (interaction structure):
# Answer:

# 14. Interpretation of feeling temperature slopes for non-holidays and holidays:
# Answer:

# 15. Interpretation of the intercept and baseline day (and holiday shift):
# Answer:

# 16. Predicted highest and lowest seasons based on season coefficients:
# Answer:


