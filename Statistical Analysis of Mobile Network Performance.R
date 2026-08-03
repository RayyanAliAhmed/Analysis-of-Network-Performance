mobileData=read.table("C:/Users/engri/Downloads/MobileNetwork.txt", header=TRUE)
pairs(~speed+signal+bandwidth+legacy_users, data = mobileData,  main = "Pairwise Relationships Between Mobile Network Variables",
      lower.panel = function(x, y) {
        points(x, y)
        abline(lm(y ~ x), col = "red",lwd=1.5)      #adds the line of best fit or whtev
      },
      upper.panel = function(x, y) {
        points(x, y)
        abline(lm(y ~ x), col = "red",lwd=1.5)
      })

modelA=lm(speed~signal+bandwidth+legacy_users,data=mobileData)     #model1
summary(modelA)
summary.aov(modelA)
par(mfrow=c(2,2))
plot(modelA, which=1:4)
modelB=lm(speed~signal+bandwidth,data=mobileData)        #model2
summary(modelB)
summary.aov(modelB)
par(mfrow=c(2,2))
plot(modelB, which=1:4, main="plot of modelB")
cooksmodelB=cooks.distance(modelB)
cooksmodelB[75]
modelBwithout75=lm(speed~signal+bandwidth,data=mobileData,subset=-75)  #removing the one observation to see its effect
coef(modelB)
coef(modelBwithout75)
modelC=lm(speed~bandwidth+I(bandwidth^2)*signal,data=mobileData)       #model c
summary(modelC)
summary.aov(modelC)
modelD=lm(speed~bandwidth+I(bandwidth^2)+signal,data=mobileData)       #model D
summary(modelD)
summary.aov(modelD)
par(mfrow=c(2,2))
plot(modelD, which=1:4, main="plot of modelD")
cooksmodelD=cooks.distance(modelD)
cooksmodelD[186]
modelDwithout186=lm(speed~bandwidth+I(bandwidth^2)+signal,data=mobileData,subset=-186)     #removing the one observation to see its effect
coef(modelD)
coef(modelDwithout186)
summary(modelB)
summary(modelD)
AIC(modelB, modelD)
anova(modelB, modelD)
