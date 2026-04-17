#NSC modelled with predawn water potential and maximum air temperature
#multivariate model of sample (row) by tissue (column) of NSC (leaf sugar, leaf starch, stem sugar, stem starch)
#4 by 4 precision matrix modeled with conjugate Wishart distribution
#NSC predicted by linear regression of 4 covariates and their 2-way interactions
#covariates are: predawn water potential, maximum air temperature, antecedent delta predawn water potential, and antecedent maximum air temperature
#antecedent delta predawn water potential: dPD = PD[d] - PD[d-1], daily time step over 10 days (Tlag = 10)
#antecedent maximum air temprature: 3-day average of maximum daily air temperature, 3 day time step over 3 weeks (Tlag = 7)
#shrub random effects modeled with folded T priors, reparameterization by sweeping to distinguish from intercepts

library(R2OpenBUGS)
library(postjags)

#load data
load("data_NSC.Rdata")

#number of rows in ls
N<-nrow(data_NSC)
#shrub id
S<-data_NSC$shrubid
#response matrix
nsc_mat<-cbind(data_NSC[,match("l_ss",colnames(data_NSC))], 
               data_NSC[,match("l_st", colnames(data_NSC))],
               data_NSC[,match("s_ss", colnames(data_NSC))],
               data_NSC[,match("s_st", colnames(data_NSC))])

#create parameters used to construct antecedent weights
#for dPD, 1 day ago up to 10 days week ago, for 4 responses
alphaA <- matrix(rep(1, 4*10), ncol=4)
#for pmaxT, 3 day averages, total of 3 weeks, for 4 responses
alphaB <- matrix(rep(1, 4*7), ncol=4)
#create the R matrix, 4 by 4, 0's outside of diagonal
R<-diag(x=1, 4,4)

#center and scale non-antecedent covariate vectors
#predawn water potential
pd <-as.vector(scale(data_NSC$pd_0, center=T, scale=T))
#maximum air temperature
maxT <- as.vector(scale(data_NSC$maxT_0, center=T, scale=T))

#center and scale antecedent covariate matrices
#write function for matrix
scale.m<-function(x, m, sd){(x-m)/sd}

#first create matrixes
#antecedent delta predawn water potential
dPD.mat=as.matrix(data_NSC[,which(colnames(data_NSC)=="delpd_1"):which(colnames(data_NSC)=="delpd_10")])
#antecedent maximum air temperature
pmaxT.mat=as.matrix(data_NSC[, which(colnames(data_NSC)=="pmaxT_1"):which(colnames(data_NSC)=="pmaxT_7")])

#then scale matrixes
#antecedent delta predawn water potential
dPD<-scale.m(dPD.mat, mean(dPD.mat), sd(dPD.mat))
#antecedent maximum air temperature
pmaxT<-scale.m(pmaxT.mat, mean(pmaxT.mat), sd(pmaxT.mat))


#assembling data list
datlist<-list(N=N, S=S,
              nsc=nsc_mat,
              pd=pd,
              dPD=dPD,
              maxT=maxT,
              pmaxT=pmaxT,
              alphaA=alphaA, alphaB=alphaB,
              Ab=10, R=R)

#load initial values
load(file="inits_NSC.Rdata")


#parameters to monitor
params<-c("deviance", "Dsum", "nsc.rep","r",
          "Bstar", "B", "wA", "wB",
          "tau.Eps", "Sig", "Rho", "Estar","omega",
          "deltaA", "deltaB")

##compile and adapt BUGS model
start<-proc.time()
podel<-bugs(data=datlist, 
            inits=saved.state[[2]], #list of initials
            parameters.to.save=params, #parameters to monitor
            n.iter=50000, n.chains=3, n.burnin=1000, n.thin=5,
            model.file="mod_NSC.R", #model file
            codaPkg = T, debug=F)
end<-proc.time()
end-start

#change to coda object if codaPkg=T
codaobj<-read.bugs(podel)

#extract final iteration
newinits<-initfind(codaobj, OpenBUGS = T)#default is final iteration
newinits[[1]]
#remove non-root node variables
saved.state <- removevars(initsin = newinits, variables=c(2:6,9,11,13:14)) # remove non-variable nodes
#check both items in list
saved.state[[1]]
saved.state[[2]]#this goes into jags.model() to reinitialize

#check convergence
gel<-gelman.diag(codaobj, multivariate = F)
str(gel)
gel$psrf[match("Dsum[1]", row.names(gel$psrf)):match("Dsum[4]", row.names(gel$psrf)),]
#}
#check Bstar [regression parameter, nsc trait]
bstars<-matrix(NA, ncol=4, nrow=11)
for(i in 1:11){
  for(j in 1:4){
    bstars[i,j]<-paste0("Bstar[", i, ",", j, "]")
  }
}
gel$psrf[match(bstars[,1], row.names(gel$psrf)),]
gel$psrf[match(bstars[,2], row.names(gel$psrf)),]
gel$psrf[match(bstars[,3], row.names(gel$psrf)),]
gel$psrf[match(bstars[,4], row.names(gel$psrf)),]

#check wA, PD [time step, nsc trait]
wAs<-matrix(NA, ncol=4, nrow=10)
for(i in 1:10){
  for(j in 1:4){
    wAs[i,j]<-paste0("wA[", i, ",", j, "]")
  }
}
gel$psrf[match(wAs[,1], row.names(gel$psrf)),]
gel$psrf[match(wAs[,2], row.names(gel$psrf)),]
gel$psrf[match(wAs[,3], row.names(gel$psrf)),]
gel$psrf[match(wAs[,4], row.names(gel$psrf)),]

#check wB, pmaxT [time step, nsc trait]
wBs<-matrix(NA, ncol=4, nrow=10)
for(i in 1:10){
  for(j in 1:4){
    wBs[i,j]<-paste0("wB[", i, ",", j, "]")
  }
}
gel$psrf[match(wBs[,1], row.names(gel$psrf)),]
gel$psrf[match(wBs[,2], row.names(gel$psrf)),]
gel$psrf[match(wBs[,3], row.names(gel$psrf)),]
gel$psrf[match(wBs[,4], row.names(gel$psrf)),]

#check wC, pmaxT [time step, nsc trait]
wCs<-matrix(NA, ncol=4, nrow=7)
for(i in 1:7){
  for(j in 1:4){
    wCs[i,j]<-paste0("wC[", i, ",", j, "]")
  }
}
gel$psrf[match(wCs[,1], row.names(gel$psrf)),]
gel$psrf[match(wCs[,2], row.names(gel$psrf)),]
gel$psrf[match(wCs[,3], row.names(gel$psrf)),]
gel$psrf[match(wCs[,4], row.names(gel$psrf)),]


#Random effects [shrub, nsc trait]
Estars<-matrix(NA, ncol=4, nrow=12)
for(i in 1:12){
  for(j in 1:4){
    Estars[i,j]<-paste0("Estar[", i, ",", j, "]")
  }
}
gel$psrf[match(Estars[,1], row.names(gel$psrf)),]
gel$psrf[match(Estars[,2], row.names(gel$psrf)),]
gel$psrf[match(Estars[,3], row.names(gel$psrf)),]
gel$psrf[match(Estars[,4], row.names(gel$psrf)),]
#Sig, or standard deviation for each trait
gel$psrf[match("Sig[1]", row.names(gel$psrf)):match("Sig[4]", row.names(gel$psrf)),]
#Rho, or correlation coefficient between each pair of traits
gel$psrf[match("Rho[4,1]", row.names(gel$psrf)):match("Rho[4,3]", row.names(gel$psrf)),]
gel$psrf[match("Rho[3,1]", row.names(gel$psrf)):match("Rho[3,2]", row.names(gel$psrf)),]
gel$psrf[match("Rho[2,1]", row.names(gel$psrf)),]

#Omega (precision matrix)
gel$psrf[match("omega[1,1]", row.names(gel$psrf)):match("omega[4,4]", row.names(gel$psrf)),]


#summarizing chains
sum_tab<-coda.fast(chains=3, burn.in=0, thin=1, coda=codaobj)