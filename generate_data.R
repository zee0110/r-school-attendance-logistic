# Simulated NSW school attendance-benchmark dataset (illustrative, calibrated)
set.seed(7)
n <- 300
icsea <- round(rnorm(n,1000,75)); icsea <- pmin(1180,pmax(820,icsea))
remote <- sample(c("Major Cities","Inner Regional","Outer Regional","Remote"),
                 n, TRUE, prob=c(.5,.25,.18,.07))
sector <- sample(c("Government","Catholic","Independent"), n, TRUE, prob=c(.7,.18,.12))
enrol <- round(rnorm(n,450,180)); enrol<-pmax(60,enrol)
# probability of MEETING the 90% attendance benchmark rises with advantage
lp <- 0.4 + 0.0130*(icsea-1000) - ifelse(remote=="Remote",1.2,
        ifelse(remote=="Outer Regional",0.6,0)) + rnorm(n,0,0.4)
p <- 1/(1+exp(-lp))
meets <- rbinom(n,1,p)
df <- data.frame(SchoolID=1:n, Sector=sector, Remoteness=remote, ICSEA=icsea,
                 Enrolments=enrol, MeetsAttendanceBenchmark=meets)
dir.create("data",showWarnings=FALSE)
write.csv(df,"data/school_attendance.csv",row.names=FALSE)
cat("Wrote",nrow(df),"rows; benchmark met rate:",round(mean(meets)*100,1),"%\n")
print(head(df))
