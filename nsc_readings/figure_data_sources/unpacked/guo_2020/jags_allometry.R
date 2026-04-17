#Shrub allometry model to predict stem and leaf biomass from stem diameter
#multivariate model of sample (row) by tissue (column) of dried mass (stem, leaf)
#2 by 2 precision matrix modeled with conjugate Wishart distribution
#mass is  modeled as a linearized power function
#covariate is log-transformed and centered stem diameter
#hierarchical shrub-level intercepts,  but single global slope parameter
#shrub random effects modeled with folded T priors

#hierarchical model for slope A but not intercept B
#added folded t prior for standard deviation
library('rjags')
load.module('dic')
library(postjags)

#load data
load("data_allometry.Rdata")


#covariate center the log diameters
#first log, then center on data diams (36)
data_allometry$logdiam<-log(data_allometry$diam)-mean(log(data_allometry$diam[data_allometry$type!="insitu"]))

#create the R matrix, 2 by 2, 0's outside of diagonal
R<-diag(x=0.1, 2,2)

#create list of data, log-transform the diameter and biomass data
datlist<-list(mass=cbind(log(data_allometry$stemmass), log(data_allometry$leafmass)),
               diam=data_allometry$logdiam,
               shrub=data_allometry$ShrubID,
               N=nrow(data_allometry),
               Nshrub=length(unique(data_allometry$ShrubID)),
               R=R, Aa=rep(10,2))


#load initial values
load("inits_allometry.Rdata")
str(saved.state)

#compiling model
start<-proc.time()
jm<-jags.model("mod_allometry.R", data=datlist, inits=saved.state[[2]], n.chains=3)
end<-proc.time()
end-start

#updating model (not yet saving results to coda)
start<-proc.time()
update(jm, n.iter=5000)
end<-proc.time()
end-start

#setting DIC
start<-proc.time()
outdic<-dic.samples(jm, n.iter=5000, type="pD")
end<-proc.time()
end-start

#parameters to monitor
params<-c("deviance", "Dsum", "mass.rep", 
          "A", "B", "mu.A", 
          "sig.A", "tau.A", "tau.eps.A",
          "omega", "sig", "sig2")

#run model, keep coda samples
start<-proc.time()
jm_coda<-coda.samples(jm, variable.names = params,
                      n.iter=100000, thin=20)
end<-proc.time()
end-start


#gelman
gel<-gelman.diag(jm_coda, multivariate = F)
str(gel)
gel$psrf[match("deviance", row.names(gel$psrf)),]
gel$psrf[match("Dsum", row.names(gel$psrf)),]
gel$psrf[match("A[1,1]", row.names(gel$psrf)):match("A[12,2]", row.names(gel$psrf)),]
gel$psrf[match("B[1]", row.names(gel$psrf)):match("B[2]", row.names(gel$psrf)),]
gel$psrf[match("mu.A[1]", row.names(gel$psrf)):match("mu.A[2]", row.names(gel$psrf)),]
gel$psrf[match("sig.A[1]", row.names(gel$psrf)):match("sig.A[2]", row.names(gel$psrf)),]
gel$psrf[match("sig[1]", row.names(gel$psrf)):match("sig[2]", row.names(gel$psrf)),]


#extract final iteration
newinits<-initfind(jm_coda, OpenBUGS = F)#default is final iteration
newinits[[1]]
#remove non-root node variables
saved.state <- removevars(initsin = newinits, variables=c(1,3,4,7,8,9,10)) # remove non-variable nodes
#check both items in list
saved.state[[1]]
saved.state[[2]]#this goes into jags.model() to reinitialize

#find out start and end indices i for each shrub in "insitu"
ind<-matrix(NA, ncol=2, nrow=12)
for(i in 1:12){
  ind[i,1]<-min(which(data_allometry$type=="insitu"&data_allometry$ShrubID==i))
  ind[i,2]<-max(which(data_allometry$type=="insitu"&data_allometry$ShrubID==i))
}

#Combine coda output by shrub (12 shrubs)
x<-1:12
#make list of 12 empty matrices, nrow=nrow(jm_coda[[1]]), 2 columns (stem & leaf)
A<-lapply(x, function(x) matrix(NA, nrow=nrow(jm_coda[[1]]), ncol=2))
#make list of lists, for each chain
AA<-list(A, A, A)
#empty matrix nrow(jm_coda[[1]]) rows by 24 columns
tot<-list(matrix(NA, nrow=nrow(jm_coda[[1]]), ncol=24), matrix(NA, nrow=nrow(jm_coda[[1]]), ncol=24), matrix(NA, nrow=nrow(jm_coda[[1]]), ncol=24))
#empty mcmclist
jm2<-mcmc.list()

#giant for loop to sum by shrub the predicted size
start<-proc.time()
for(k in 1:3){#number of chains
  for(i in 1:nrow(jm_coda[[k]])){#number of rows/iterations
    for(j in 1:12){#number of shrubs
      AA[[k]][[j]][i,1]<-sum(exp(jm_coda[[k]][i,match(paste0("mass.rep[", ind[j,1], ",1]"), colnames(jm_coda[[1]])):match(paste0("mass.rep[", ind[j,2], ",1]"), colnames(jm_coda[[1]]))]))
      AA[[k]][[j]][i,2]<-sum(exp(jm_coda[[k]][i,match(paste0("mass.rep[", ind[j,1], ",2]"), colnames(jm_coda[[1]])):match(paste0("mass.rep[", ind[j,2], ",2]"), colnames(jm_coda[[1]]))]))
    }
  }
}
end<-proc.time()
end-start

#combine shrub-level matrices for each chain
#empty matrix 5000 rows by 24 columns
tot<-list(matrix(NA, nrow=nrow(jm_coda[[1]]), ncol=24), matrix(NA, nrow=nrow(jm_coda[[1]]), ncol=24), matrix(NA, nrow=nrow(jm_coda[[1]]), ncol=24))
#empty mcmclist
jm2<-mcmc.list()
#generate names
cnames<-matrix(NA, nrow=2, ncol=12)
for(j in 1:12){
  cnames[1,j]<-paste0("stem[", j, "]")
  cnames[2,j]<-paste0("leaf[", j, "]")
}
cnames<-c(cnames); cnames

#for loop to add predicted sums by shrub to original mcmc
for(k in 1:3){
    tot[[k]]<-cbind(AA[[k]][[1]],AA[[k]][[2]],AA[[k]][[3]],AA[[k]][[4]],AA[[k]][[5]],AA[[k]][[6]],
                    AA[[k]][[7]],AA[[k]][[8]],AA[[k]][[9]],AA[[k]][[10]],AA[[k]][[11]],AA[[k]][[12]])
    colnames(tot[[k]])<-cnames
    jm2[[k]]<-mcmc(data=cbind(jm_coda[[k]], tot[[k]]))
}

#verify that jm2 has 24 more variables than jm_coda
nvar(jm2)-nvar(jm_coda)

#summarizing chains
sum_tab<-coda.fast(chains=3, burn.in=0, thin=1, coda=jm2)
