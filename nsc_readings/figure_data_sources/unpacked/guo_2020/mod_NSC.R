model{
  for(i in 1:N){#N is number of observations
    nsc[i,1:4] ~ dmnorm(mu[i,1:4], omega[1:4,1:4])
    nsc.rep[i,1:4] ~ dmnorm(mu[i, 1:4], omega[1:4,1:4])
    
    #regression of mu
    for(j in 1:4){#for each of 4 NSC traits
      mu[i,j]<- B[1,j]+ 
      B[2,j]*pd[i]+
      B[3,j]*dPDant[i,j]+
      B[4,j]*maxT[i]+ 
      B[5,j]*pmaxTant[i,j]+
      B[6,j]*pd[i]*dPDant[i,j]+
      B[7,j]*pd[i]*maxT[i]+
      B[8,j]*pd[i]*pmaxTant[i,j]+
      B[9,j]*dPDant[i,j]*maxT[i]+
      B[10,j]*dPDant[i,j]*pmaxTant[i,j]+
      B[11,j]*maxT[i]*pmaxTant[i,j]+
      eps[S[i],j]#shrub random effect
      
      #calculating antecedent variable, sum across all t time steps
      dPDant[i,j] <- sum(dPDantTemp[i,1:10,j])
      pmaxTant[i,j] <- sum(pmaxTTemp[i,1:7,j])

      #residuals
      #raw
      r[i,j] <- nsc[i,j]-mu[i,j]

    }
    
    #temporary antecedent variables; multiply each covariate timestep by weight
    for(t in 1:10){#10 time steps, daily
      for(j in 1:4){
        dPDantTemp[i,t,j] <- dPD[i,t]*deltaA[t,j]}}
    for(t in 1:7){#7 time steps,3-day averages
      for(j in 1:4){#4 NSC traits
        pmaxTTemp[i,t,j] <- pmaxT[i,t]*deltaB[t,j]}}

    
    #Part of the calculation of the posterior predictive loss	
    for(j in 1:4){#4 NSC traits
      Sqdiff[i, j] <- pow(nsc.rep[i, j] - nsc[i, j],2)
    }
  }
  
  #sum of all deltas
  for(j in 1:4){#4 NSC traits
    sumA[j] <- sum(deltaA[,j])
    sumB[j] <- sum(deltaB[,j])
  }
  
  
  #Employing "delta trick" to prevent model crashing from dirichlet priors
  for(t in 1:10){#10 time steps for dPD
    for(j in 1:4){#4 NSC traits
    wA[t,j] <- deltaA[t,j]/sumA[j]
    deltaA[t,j] ~ dgamma(alphaA[t,j],1)
    }}
  for(t in 1:7){#7 time steps for pmaxT, 3-day averages
    for(j in 1:4){#4 NSC traits
      wB[t,j] <- deltaB[t,j]/sumB[j]
      deltaB[t,j] ~ dgamma(alphaB[t,j],1)
    }}
  

  #root nodes
  #diffuse normal prior for parameters
  for(k in 1:11){#11 regression parameters
    for(j in 1:4){#4 NSC traits
      B[k,j] ~ dnorm(0, 0.001)
    }
  }
  
  #identifiable regression parameters
  #add mean.eps when k=1 (intercept), multiply by sum for antecedent variables
  for(j in 1:4){#4 NSC traits
    Bstar[1,j]<-B[1,j]+mean.eps[j]
    Bstar[2,j]<-B[2,j]
    Bstar[3,j]<-B[3,j]*sumA[j]
    Bstar[4,j]<-B[4,j]
    Bstar[5,j]<-B[5,j]*sumB[j]
    Bstar[6,j]<-B[6,j]*sumA[j]
    Bstar[7,j]<-B[7,j]
    Bstar[8,j]<-B[8,j]*sumB[j]
    Bstar[9,j]<-B[9,j]*sumA[j]
    Bstar[10,j]<-B[10,j]*sumA[j]*sumB[j]
    Bstar[11,j]<-B[11,j]*sumB[j]
  }

  #shrub-level random effects
  for(s in 1:12){#12 individual shrubs
    for(j in 1:4){#4 NSC traits
      #non-identifiable random effects
      eps[s,j] ~ dnorm(0, tau.eps[j])
      #idenifiable random effects
      Estar[s,j] <- eps[s,j]-mean.eps[j]
    }
  }
  
  #params for folded t, set as data
  Bb <- 1/(Ab*Ab) #Ab set as data, relatively large standard deviation
  
  for(j in 1:4){#4 NSC traits
    #folded-t prior for random-effect precision
    tau.Eps[j] ~ dt(0,Bb,2)
    sig.eps[j] <- abs(tau.Eps[j])
    tau.eps[j] <- pow(sig.eps[j], -2)
    
    #calculate and monitor posterior mean of average Eps value for each response column
    mean.eps[j]<-mean(eps[1:12,j])
    
    #Posterior predictive loss is the posterior mean of Dsum, must monitor Dsum
    Dsum[j] <- sum(Sqdiff[,j])
  }
  
  
  #paramterize precision matrices with wishart distributions
  omega[1:4, 1:4] ~ dwish(R[1:4,1:4], 5)
  #variance-covariance matrix
  Sig2[1:4, 1:4] <- inverse(omega[1:4, 1:4])
  #extracting the standard deviations
  for(i in 1:4){
    Sig[i]<-sqrt(Sig2[i,i])#std dev of each trait
  }
  #calculating the correlation between traits
  for(i in 2:4){
    for(j in 1:(i-1)){
      Rho[i,j]<-Sig2[i,j]/(sqrt(Sig2[i,i])*sqrt(Sig2[j,j]))
    }
  }
}