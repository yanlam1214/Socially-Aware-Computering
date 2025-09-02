dataSet <- read.table("Data.csv",
                      header = T,
                      skip = 6,
                      sep = ",",
                      quote = "\"",
                      fill =T)
str(dataSet)

dataSet$popularityLevel = as.factor(dataSet$popularityLevel)
dataSet$shoppingTime = as.factor(dataSet$shoppingTime)
dataSet$acceptanceLevel = as.factor(dataSet$acceptanceLevel)
dataSet$onlineTime = as.factor(dataSet$onlineTime)

model <- aov(both ~ popularityLevel + shoppingTime + acceptanceLevel + onlineTime, data = dataSet)
summary(model)
TukeyHSD(model)
tukey.two.way

model <- aov(online_Influenced ~ popularityLevel + shoppingTime + acceptanceLevel + onlineTime, data = dataSet)
summary(model)
TukeyHSD(model)
tukey.two.way

model <- aov(real_life_Influenced ~ popularityLevel + shoppingTime + acceptanceLevel + onlineTime, data = dataSet)
summary(model)
TukeyHSD(model)
tukey.two.way

