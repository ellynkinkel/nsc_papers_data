#gapfilling predawn water potential for all shrubs
#multivariate model of day (row) by shrub (column) predawn water potentials
#12 by 12 covariance matrix with common standard deviation and common correlation coefficient
#predawns predicted by mean of available values (3-6) and a multiplicative shrub random effect

library(R2OpenBUGS)
library(postjags)

#read in dataset
load("data_predawn.Rdata")

#extract response matrix
pd<-as.matrix(data_predawn[,2:13])
dim(pd)#592 by 12 matrix

#extract population mean predawn as n x 1 array
mpd<-array(dim=c(592,1), data=data_predawn$mpd)
dim(mpd)#592 by 1 array

#assemble list of data
datlist<-list(pd=pd, mpd=mpd,
              N=nrow(pd))

#load initial values
load(file="inits_predawn.Rdata")
str(saved.state)#list of initials in second element of list

#parameters to monitor
params<-c("Dsum","eps", "tau.eps", "sig.eps",
          "sd_pd", "rho_pd",
          "pd.rep")

#compile and adapt BUGS model
start<-proc.time()   
podel<-bugs(data=datlist, 
            inits=saved.state[[2]], #list of initials
            parameters.to.save=params, #parameters to monitor
            n.iter=3000, n.chains=3, n.burnin=1000, n.thin=300, 
            model.file="mod_predawn.R", #model file
            codaPkg = T, debug=F)		
end<-proc.time()
end-start

#change to coda object if codaPkg=T
codaobj<-read.bugs(podel)

#extract final iteration
newinits<-initfind(codaobj, OpenBUGS=T)#default is final iteration
newinits[[1]]
#remove non-root node variables
saved.state <- removevars(initsin = newinits, variables=c(1,2,3,6))
#check both items in list
saved.state[[1]]
saved.state[[2]]#this goes into bugs() to reinitialize
save(saved.state, file="inits_predawn.R") #for local


#check convergence
gel<-gelman.diag(codaobj, multivariate = F)
str(gel)
gel$psrf[match("Dsum[1]", row.names(gel$psrf)):match("Dsum[12]", row.names(gel$psrf)),]
gel$psrf[match("eps[1]", row.names(gel$psrf)):match("eps[12]", row.names(gel$psrf)),]
gel$psrf[match("rho_pd", row.names(gel$psrf)),]
gel$psrf[match("sd_pd", row.names(gel$psrf)),]
gel$psrf[match("sig.eps", row.names(gel$psrf)),]


#summarizing chains
sum_tab<-coda.fast(chains=3, burn.in=0, thin=1, coda=codaobj)