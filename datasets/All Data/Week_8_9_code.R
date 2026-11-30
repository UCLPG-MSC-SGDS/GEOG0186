# Working through the Week 8's code

# installation
install.packages("openair")
install.packages("openairmaps")
install.packages("lubridate")

# library activation
library("openair")
library("openairmaps")
library("lubridate")

# view list of all points
all_airpollution_aurn <- importMeta(source = "aurn", all = TRUE)
# view data frame
View(all_airpollution_aurn)

# map of all air pollution monitors
networkMap(source = "aurn", 
  control = "site_type", 
  year = 2026
)

# prints the year from computer system as string/character
format(Sys.Date(), "%Y")
as.integer(format(Sys.Date(), "%Y"))

# map of all air pollution monitors
networkMap(
  source = "aurn", 
  control = "site_type", 
  year = as.integer(format(Sys.Date(), "%Y"))
)

# extract the measures NO2, NOX, PM2.5 and PM.10
air_KC1 <- importAURN(
	site = "KC1", 
	year = as.integer(format(Sys.Date(), "%Y")), 
	data_type = "daily", 
	pollutant = c("no2", "nox", "pm2.5", "pm10")
)

# show the first 10 rows
head(air_KC1, n = 10)
# formatting dates
air_KC1$date_formatted <- as.Date(air_KC1$date, format = "%Y-%m-%d")
# class() confirms if the column is a date formate
class(air_KC1$date_formatted)

# pull lowest date
min(air_KC1$date_formatted)
# pull most recent date
max(air_KC1$date_formatted)

# extract the dates first
start_date <- min(air_KC1$date_formatted)
end_date <- max(air_KC1$date_formatted)

# generate time series plot
plot(
  air_KC1$no2 ~ air_KC1$date_formatted,
  type = "l",
  lwd = 1.5,
  main = "AURN: London North Kensington [Code: KC1]",
  ylab = "NO2 [PPB, Daily Average]",
  xlab = paste0("Date [", format(start_date), " to ", format(end_date), "]"),
  ylim = c(0, 70),
  bty = "L",
  xaxt = "n"
)

axis.Date(
  side = 1,
  at = seq(start_date, end_date, by = "month"),
  format = "%Y-%m-%d",
  cex.axis = 0.9
)

# descriptive statistics of NO2 overall
summary(air_KC1$no2, na.rm = TRUE)
sd(air_KC1$no2, na.rm = TRUE)

# descriptive statistics for NO2 quarterly
air_KC1$quarters <- quarters(air_KC1$date_formatted)
tapply(air_KC1$no2, air_KC1$quarters, mean, na.rm = TRUE)
tapply(air_KC1$no2, air_KC1$quarters, sd, na.rm = TRUE)

# descriptive statistics for NO2 monthly
air_KC1$months <- substr(air_KC1$date, 6, 7)
tapply(air_KC1$no2, air_KC1$months, mean, na.rm = TRUE)
tapply(air_KC1$no2, air_KC1$months, sd, na.rm = TRUE)

# show are correlation plot
plot(air_KC1$no2, air_KC1$pm2.5,
	xlab = "Daily Average NO2 (ppb)", 
	ylab = "Daily Average PM2.5 (μg/m³)",
	main = "Scatterplot: NO2 versus  PM2.5 [Code: KC1]",
	bty = "L",
	pch = 16,
	las = 1,
)

# correlation test
cor.test(diff(air_KC1$no2), diff(air_KC1$pm2.5))

corr_output <- cor.test(diff(air_KC1$no2), diff(air_KC1$pm2.5))
corr_estimate <- corr_output$estimate
corr_pvalue <- corr_output$p.value

corr_estimate
corr_pvalue

# regression model
modelfit <- lm(diff(air_KC1$pm2.5) ~ diff(air_KC1$no2))
summary(modelfit)

# extract only the estimates
intercept <- round(modelfit$coefficients[1], 4)
no2_coef <- round(modelfit$coefficients[2], 4)

# use modelfit object to extract diagnostic values
model_summary <- summary(modelfit)
# P-values for the intercept
intercept_pvalue <- coef(model_summary)[, "Pr(>|t|)"][1]
# P-values for the NO₂ slope
no2_coef_pvalue <- coef(model_summary)[, "Pr(>|t|)"][2]
# Adjusted R-squared
r2_adjusted <- model_summary$adj.r.squared

round(intercept_pvalue, 3)
no2_coef_pvalue
round(r2_adjusted, 4)

# Working through the Week 9's code

air_data_ttest <- importAURN(
    site = c("KC1", "LOFS"), 
    year = as.integer(format(Sys.Date(), "%Y")), # instead of hardcoding 2026 we ask it to the year we are in
    data_type = "daily", 
    pollutant = "pm2.5"
    )

# print mean pm2.5 for KC1 and LOFS
tapply(air_data_ttest$pm2.5, air_data_ttest$code, mean, na.rm = TRUE)
# print standard deviation pm2.5 for KC1 and LOFS
tapply(air_data_ttest$pm2.5, air_data_ttest$code, sd, na.rm = TRUE)
# print boxplot showing pm2.5's distribution (ie Median, IQR, max and min) for KC1 and LOFS
boxplot(air_data_ttest$pm2.5 ~ air_data_ttest$code, ylab = "Daily Average PM2.5 (μg/m³)", xlab = "AURN Location", outline = FALSE)

# print mean pm2.5 for KC1 and LOFS
mean_result <- tapply(air_data_ttest$pm2.5, air_data_ttest$code, mean, na.rm = TRUE)
# print standard deviation pm2.5 for KC1 and LOFS
sd_result <- tapply(air_data_ttest$pm2.5, air_data_ttest$code, sd, na.rm = TRUE)
mean_result[1]
mean_result[2]

t.test(
  air_data_ttest$pm2.5[air_data_ttest$code == "KC1"], 
  air_data_ttest$pm2.5[air_data_ttest$code == "LOFS"], 
  paired = FALSE
)

ttest_result <- t.test(
  air_data_ttest$pm2.5[air_data_ttest$code == "KC1"], 
  air_data_ttest$pm2.5[air_data_ttest$code == "LOFS"], 
  paired = FALSE
)

mean_result <- tapply(air_data_ttest$pm2.5, air_data_ttest$code, mean, na.rm = TRUE)
mean_result[1]
mean_result[2]

diff_mean <- mean_result[2] - mean_result[1]
ttest_pvalue <- format.pval(ttest_result$p.value)

# use .qmd file and render into website with quarto_render() call
quarto_render()
