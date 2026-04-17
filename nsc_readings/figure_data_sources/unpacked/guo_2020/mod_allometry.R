model{
  for(i in 1:N){
    #mass is the response variable, a matrix of i rows, 2 columns (stem and leaf)
    mass[i,1:2] ~ dmnorm(mu[i, 1:2], omega[1:2, 1:2])
    mass.rep[i, 1:2] ~ dmnorm(mu[i, 1:2], omega[1:2, 1:2])
    for(j in 1:2){#j is either 1=stem or 2=leaf
      #A is the intercept, matrix of 12 rows by 2 columns
      #B is the slope, vector of 2 columns 
      mu[i, j] <- A[shrub[i], j]+B[j]*diam[i]
      
      #Part of the calculation of the posterior predictive loss	
      Sqdiff[i,j] <- pow(mass.rep[i,j] - mass[i,j],2)
    }
    Sqdiff2[i]<-sum(Sqdiff[i,])
  }
  
  #hierachical normal prior draw from shrub level intercept parameter
  #to population level intercept parameter
  for(k in 1:Nshrub){
    for(j in 1:2){#j is either 1=stem or 2=leaf
      A[k,j] ~ dnorm(mu.A[j], tau.A[j])
    }
  }
  
  #root node priors for population level parameters
  for(j in 1:2){#j is either 1=stem or 2=leaf
    mu.A[j] ~ dnorm(0, 0.0001)
    B[j] ~ dnorm(0, 0.0001)
    tau.eps.A[j] ~ dt(0, Ba[j], 2)
    sig.A[j] <- abs(tau.eps.A[j])
    tau.A[j] <- pow(sig.A[j], -2)
    #params for folded t, set as data
    Ba[j] <- 1/(Aa[j]*Aa[j])
  }
  
  #prior for universal precision matrix omega
  #use wishart distribution
  omega[1:2, 1:2] ~ dwish(R[1:2, 1:2], 2)
  #convert into standard deviations
  sig2[1:2, 1:2] <- inverse(omega[1:2, 1:2])#variance matrix
  for(i in 1:2){
    sig[i]<-sqrt(sig2[i,i])#std dev for stem and leaf mass, sqrt of diagonal of variance matrix
    }
  
  #Posterior predictive loss is the posterior mean of Dsum, must monitor Dsum
  Dsum <- sum(Sqdiff2[])
}