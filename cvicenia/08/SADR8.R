#' # Korelacna analyza


library(latexpdf)
#' testujeme algoritmus na spracovanie obrazu. chceme zistit, ci existuje korelacia
#' medzi velkostou vstupneho suboru (x) a casom potrebny na vypocet (y)
x <- c(1, 2, 4, 5, 8)
y <- c(10, 12, 15, 18, 25)

#' jednorozmerne
c(mean(x), mean(y))
c(var(x), var(y))

#' # miery linearnej zavislosti
#' ratame kovarianciu, kym ju ale neznormujeme
#' tak cislo nevieme interpretovat, ak cov=0 su nekorelovane
#' ak pridame predpoklad normality, potom poviem, ze su nezavisle
plot(x,y, type='b', col='blue', pch=16, xlab = 'velkost', ylab = 'cas')
cov(x,y)
#' normujeme, teda kovarianciu delime $\sqrt{D(x)*D(y)}$
#' vysledkom je cislo medzi -1 a 1, zratali sme Pearsonov korelacny koeficient $\rho$
#' - nevyhody: silne citlivy na vybocujuce hodnoty
#' vyzaduje homogenitu suboru, odhaluje iba linearne zavislosti
cor(x, y)

#' prikaz umoznuje ratat aj ine koeficienty, Spearmanovo $\rho$ zalozene na porovnani poradi
#' kendalovo $\tau$ zalozene na pocitani suhlasnych a nesuhlasnych parov
#' nie su citlive na odlahle hodnoty, odhaluje monotonne zavislosti
cor(x, y, method = 'kendall')
cor(x,y, method = 'spearman')
#' este zobrazenie priamky s korelacnym koeficientom a p-hodnotou pre test nulovosti korelacneho koef

data1 <- data.frame(x, y)
library(ggplot2)
library(ggpubr)
ggscatter(data1, x='x', y='y', add='reg.line', conf.int=T, cor.coef=T, cor.method = 'pearson')
#' p-hodnota je pre test nulovosti korelacneho koef., ak testujeme Pearsonov, tak 
#' musime overit normalitu dvojrozmerneho vektora

library(mvnormtest)
data <- rbind(x,y)
mshapiro.test(data)
#' kedze p-hodnota > 0.05, nezamietame hypotezu o normalite
#' mozeme testovat nulovost korelacneho koef.
#' $$ H_0 \quad \rho = 0 \qquad H_1 \rho\neq 0 $$
cor.test(x, y)
#' zamietame hypotezu o nulovosti korel. koef.
cor.test(x, y, method = 'kendall')


#'
#'# simulacie dat a vypocty korelacnych koeficientov
#' simulujeme data nezavisle, linearne zavisle
#' nelinearne zavisle a pocitame korelacne koeficienty
#' 
#' nezavisle
x_nez <- rnorm(100, 2, 4)
y_nez <- rnorm(100, 1, 1)
cor(x_nez, y_nez)
cor(x_nez, y_nez, method = 'kendall')
cor(x_nez, y_nez, method = 'spearman')
plot(x_nez, y_nez, col = 'blue', pch = 16, main = 'nezavisle data')

#' pridame este miery pre ine ako linearne zavislosti
library(minerva)
mine(x_nez, y_nez)
mine(x_nez, y_nez)$MIC
library(energy)
dcor(x_nez, y_nez)
#' pri malych az stredne velkych vzorkach aj pre cisto nahodne
#' data hodnota medzi 0.15-0.25

dcor.test(x_nez, y_nez, R=1000)


#' # linearna zavislost
x_lin <- 1:100+x_nez
y_lin <- 2+3*x_lin+rnorm(100, 2, 9)
plot(x_lin, y_lin, col = 'blue', pch=16, main = 'zavisle data')
cor(x_lin, y_lin)
cor(x_lin, y_lin, method = 'kendall')
mine(x_lin, y_lin)$MIC

#' zvykne sa odpocitat korelacny koeficient v abs hodnote, aby sme zistili
#' ci je zavislost linearna (rozdiel 0)
mine(x_lin, y_lin)$MIC-abs(cor(x_lin, y_lin))
#' podobnu ulohu ma MIC-R2
mine(x_lin, y_lin)$`MIC-R2`
dcor(x_lin, y_lin)

#'
#' # zlozitejsie zavislosti
n <- 200
x_nelin <- runif(n, -10, 10)
y_nelin <- x_nelin^2+rnornm(n, 0, 5)
plot(x_nelin, y_nelin, pch=16, col='orange')
cor(x_nelin, y_nelin)
cor(x_nelin, y_nelin, method = 'spearman')
cor(x_nelin, y_nelin, method = 'kednall')
mine(x_nelin, y_nelin)$MIC