# %%
set.seed(123) # voor reproduceerbaarheid

# Aantal blokken (vaardigheidsniveaus) en behandelingen (interfaces)
blocks <- 1:5
treatments <- 1:3

# %%
# Creëer een data frame met randomisatie
randomization <- data.frame(
  Block = rep(blocks, each = length(treatments)),
  Treatment = unlist(lapply(1:length(blocks), function(x) sample(treatments)))
)

randomization

# %%
# Inlezen van dataset
search <- read.table("search.txt", header = TRUE)

# %%
# Boxplots van zoektijd per interface
boxplot(
  search$Time ~ search$Interface,
  main = "Zoektijd per Interface",
  xlab = "Interface",
  ylab = "Tijd (sec)"
)

# %%
# Boxplots per vaardigheid en interface met ggplot2
library(ggplot2)
ggplot(search, aes(x = factor(Interface), y = Time, fill = factor(Skill))) +
  geom_boxplot() +
  labs(title = "Zoektijd per Interface en Vaardigheidsniveau")
