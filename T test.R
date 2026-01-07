
install.packages("psych")
library(psych)

rate <- read.csv("ttest-a.csv", header = TRUE)
rate
describe(rate)

#hmean -> hypothesised mean
my.t.test <- function(x, hmean) {
  t <- (mean(x) - hmean) / (sd(x)/sqrt(length(x)))
  return(t)
}

my.t.test(rate$Open.rate, 0.4)
