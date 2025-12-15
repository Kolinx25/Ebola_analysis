#Loading packages----
if (!require(pacman))
  install.packages("pacman")
pacman::p_load(tidyverse, inspectdf, plotly, janitor, visdat, esquisse)

# Load data ----
ebola_sierra_leone <- read_csv("ebola_sierra_leone.csv")

# Data Exploration ----
head(ebola_sierra_leone, n = 10)
tail(ebola_sierra_leone)


#cases by districts----
district_tab <- tabyl(ebola_sierra_leone, district)
district_tab_arranged <- arrange(district_tab,-n)

write_csv(x =district_tab,
          file = "Outputs/district_tab_arranged.csv")

#visualize categorical variables----
cag_vars_plot <- show_plot(inspect_cat(ebola_sierra_leone))
cag_vars_plot
ggsave(cag_vars_plot,filename = "Outputs/Cat_plot.jpg",width = 10, height =10)



#visualize numerical variables----
num_vars_plot <- show_plot(inspect_num(ebola_sierra_leone))
num_vars_plot

# to export an output from ggplot, we use ggsave fnx----
ggsave(num_vars_plot,filename = "Outputs/Num_plot.jpg",width = 20, height =10)

# number of columns
ncol(ebola_sierra_leone)

#number of rows
nrow(ebola_sierra_leone)

#dimension(dim) shows both total rows and column
dim(ebola_sierra_leone)


#summary summarizes the data
summary(ebola_sierra_leone)

#visdat is a package that helps with the preliminary visualization of data.
#visdat makes it easy to visualize your whole data set so that you can visually identify problems.

visdat::vis_dat(ebola_sierra_leone)

#To quickly inspect your data, show plot visualizes
#This is fnx nesting
show_plot(inspect_cat(ebola_sierra_leone))
#categorical overview
ggplotly(
  show_plot(inspect_cat(ebola_sierra_leone))
)

#numerical overview
show_plot(inspect_num(ebola_sierra_leone))
ggplotly(show_plot(inspect_num(ebola_sierra_leone)))
#shortcut for assignment symbol----
#Analyzing individual variables-----
#the $ operator is used to pull out individual variables
ebola_sierra_leone$age
mean(ebola_sierra_leone$age,na.rm = TRUE) # since R can't find the mean of a NA values for a variable, u use the argument na.rm
median(ebola_sierra_leone$age, na.rm = T)
age_vec  <- ebola_sierra_leone$age

sd(age_vec, na.rm = T) 
min(age_vec,na.rm = T) # minimum age  
length(age_vec) # length of vectors

#visualizing single numerical value----
hist(age_vec)
boxplot(age_vec)

#esquisse
esquisser(ebola_sierra_leone)
# ggplot(ebola_sierra_leone) +
#   aes(x = age, y = sex, fill = sex) +
#   geom_violin(adjust = 1L) +
#   scale_fill_hue(direction = 1) +
#   labs(title = "First Plot") +
#   theme_minimal() +
#   theme(plot.title = element_text(face = "bold"))
ggplot(ebola_sierra_leone) +
  aes(x = age) +
  geom_histogram(bins = 30L, fill = "#112446") +
  theme_minimal()

#Analzyzing a categorical variables----
ebola_sierra_leone$district
print(tabyl(ebola_sierra_leone, district, sex))


#Visualizing single variables: categorical variables----
# bar plot(table(ebola_sierra_leone$district))
# esquisser(ebola_sierra_leone)
ggplot(ebola_sierra_leone) +
  aes(x = district, fill = district) +
  geom_bar() +
  scale_fill_hue(direction = 1) +
  theme_minimal()


#When was the first case reported?
min(ebola_sierra_leone$date_of_sample)
#what is the median age affected?
median(ebola_sierra_leone$age, na.rm=T)


#Had there been more cases in men or women?
table(ebola_sierra_leone$sex)
ggplot(ebola_sierra_leone) +
  aes(x = sex, fill = sex) +
  geom_bar() +
  scale_fill_hue(direction = 1) +
  theme_minimal()

#Which district had had most reported cases?
ggplot(ebola_sierra_leone) +
  aes(x = district, fill = district) +
  geom_bar() +
  scale_fill_hue(direction = 1) +
  theme_minimal()

#By the end of june 2014, was the outbreak growig or receding ?
esquisser(ebola_sierra_leone)
ggplot(ebola_sierra_leone) +
  aes(x = date_of_onset) +
  geom_histogram(bins = 30L, fill = "#112446") +
  theme_minimal()
















