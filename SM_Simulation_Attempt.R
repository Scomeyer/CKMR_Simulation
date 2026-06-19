setwd("C:/Users/smeyer/OneDrive - California Department of Water Resources/Scott/CKMR Simulation")

library(ggplot2)

#Salmonid survival curve
Maturity = matrix(0,6,3)
colnames(Maturity) <- c("Age","Male","Female")
Maturity[,1] <- 0:5
Maturity[,2] <- c(0,0.1,0.5,1,1,1) #Male
Maturity[,3] <- c(0,0,0.2,0.5,1,1) #Female

Survival = matrix(0,6,3)
  colnames(Survival) <- c("Age","Male","Female")
  Survival[,1] <- 0:5
  Survival[,2] <- c(0.01,0.15,0.5,0.4,0.2,0.1) #Male
  Survival[,3] <- c(0.01,0.15,0.5,0.4,0.2,0.1) #Female

Fecundity = matrix(0,6,3)
  colnames(Fecundity) <- c("Age","Male","Female")
  Fecundity[,1] <- 0:5
  Fecundity[,2] <- c(0,0.3,0.8,1,1,1) #Male
  Fecundity[,3] <- c(0,0.01,0.7,1,1,1) #Female

Male_mat <- c(0,0.2,1,1,1) #Relative to each year
Fem_fec <- c(0,0,0.1,0.5,1,1) #Trying to represent low fecundity at younger ages then it maxes out
Survival <- c(0,0.02, 0.5, 0.7, 0.2, 0.01) # relative to each year

A = matrix(0,6,6)  
for(iage in 1:5){
  A[iage+1,iage]=Survival[iage]  #assume post-breeding census
}

A[1,]=0.5*Fem_fec*Survival

ggplot() + 
  geom_line(data=Maturity, aes(x=Age, y=Male), color='steelblue') +
  geom_line(data=Survival, aes(x=Age, y=Male), color= 'red')
