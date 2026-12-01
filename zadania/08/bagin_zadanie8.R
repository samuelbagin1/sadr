#'
#' # zadanie 8
#' samuel bagin
library(readxl)
library(latex2exp)
library(viridisLite)
library(lmtest)

#'
#' # 1. vyber dat
#' $126771 \bmod 4 = 3$, preto modelujeme zataz na chladenie $Y_2$ v druhej polovici dat. cislo riadka pocitame od prveho merania pod hlavickou.
id <- 126771
id %% 4
alfa <- 0.05
vsetky <- as.data.frame(read_excel("energy_efficiency/ENB2012_data.xlsx", range = "A1:J769"))
data <- vsetky[385:768, ]
data$riadok <- 385:768
colSums(is.na(data))
unique(data[paste0("X", 1:5)])
with(data, table(X7, X8))
#' geometricke veliciny $X_1$ az $X_5$ opisuju iba 12 roznych tvarov. navyse presne plati $X_2 = X_3 + 2X_4$, preto samostatne ucinky vsetkych ploch nevieme odhadnut.
#' podiel zasklenia $0{,}25$ sa v tejto polovici vyskytuje iba pri rozdeleniach 3 az 5. pri ostatnych dvoch rozdeleniach pozorujeme iba podiel $0{,}40$.

#'
#' ## vztahy medzi velicinami
farby <- viridis(3, end = 0.8)
veliciny <- data[c("X1", "X2", "X3", "X4", "X5", "X7", "Y2")]
pairs(veliciny, pch = 16, cex = 0.45, gap = 0.4,
      col = adjustcolor(farby[2], alpha.f = 0.35), main = "tvary budov, zasklenie a chladenie")
korelacie <- cor(veliciny)
corrplot::corrplot.mixed(korelacie, lower = "number", upper = "circle",
                         tl.col = "black", number.cex = 0.8)
#' zataz na chladenie je vyssia pri vyssich budovach ($r = 0{,}92$) a nizsia pri vacsej ploche strechy ($r = -0{,}90$). vyska a plocha strechy spolu silno suvisia ($r = -0{,}97$), preto tieto parove vztahy nevyjadruju ich samostatne ucinky.
#' orientacia a rozdelenie okien maju nominalne kody, preto ich v regresii posudzujeme ako faktory.

#'
#' ## kolinearita ciselnych prediktorov
#' vlastne cisla pocitame pre vsetky ciselne prediktory. v pomocnom modeli pre vif vynechame $X_2$, kedze je presnou kombinaciou dvoch ploch.
vlastne <- eigen(korelacie[1:6, 1:6], symmetric = TRUE, only.values = TRUE)$values
vif <- car::vif(lm(Y2 ~ X1 + X3 + X4 + X5 + X7, data = data))
nastavenie <- par(mfrow = c(1, 2), mar = c(4, 4, 3, 1))
barplot(vif, col = farby[2], main = "vif po vynechani X2",
        xlab = "prediktor", ylab = "vif")
abline(h = 10, lty = 2)
plot(seq_along(vlastne), vlastne, type = "b", pch = 16, col = farby[2],
     main = "vlastne cisla", xlab = "poradie", ylab = "vlastne cislo")
abline(h = 0, lty = 2)
par(nastavenie)
#' nulove posledne vlastne cislo potvrdzuje presnu zavislost. aj po vynechani $X_2$ dosahuje vif pre plochu strechy hodnotu $211{,}94$, preto v hlavnom modeli opisujeme geometriu pomocou vysky a tvaru.

#'
#' # 2. regresny model zataze na chladenie
#' pri kazdej vyske je sest tvarov. oznacime ich podla rastucej kompaktnosti $X_1$, pricom rovnake poradove cislo pri dvoch vyskach moze mat iny ucinok.
data$vyska <- factor(data$X5)
data$tvar <- factor(ave(data$X1, data$vyska, FUN = dplyr::dense_rank))
data$orientacia <- factor(data$X6)
data$rozdelenie <- factor(data$X8)
zaklad <- lm(Y2 ~ vyska * tvar + X7 + orientacia + rozdelenie, data = data)
model <- lm(Y2 ~ vyska * (tvar + X7 + orientacia * rozdelenie), data = data)
#' model ma pre kazdu vysku vlastne rozdiely medzi tvarmi, vlastny sklon pre podiel zasklenia a vlastny efekt kombinacie orientacie a rozdelenia okien.
anova(zaklad, model)
summary(model)$fstatistic
summary(model)$r.squared
summary(model)$adj.r.squared
sqrt(mean(residuals(model)^2))
c(zaklad = sqrt(mean((residuals(zaklad) / (1 - hatvalues(zaklad)))^2)),
  model = sqrt(mean((residuals(model) / (1 - hatvalues(model)))^2)))
#' spolocny test pridanych clenov dava $F = 9{,}34$ a $p < 0{,}001$. pri predikcii vzdy jedneho vynechaneho riadka klesla chyba z $1{,}69$ na $1{,}35$ kwh/m2, preto vyberame model s interakciami.
#' v analyzovanej vzorke vysvetluje $98{,}57\,\%$ variability zataze a ma odmocninu priemernej stvorcovej chyby $1{,}16$ kwh/m2.
sklony <- coef(model)[c("X7", "vyska7:X7")]
0.15 * c(nizka = unname(sklony[1]), vysoka = sum(sklony))
#' pri rovnakom tvare, orientacii a rozdeleni okien zvysenie zasklenia z $0{,}25$ na $0{,}40$ zvysi odhad zataze o $1{,}55$ kwh/m2 pri nizkej a o $2{,}38$ kwh/m2 pri vysokej budove.

#'
#' # 3. zhoda modelu a vlastnosti rezidui
odhad <- fitted(model)
rezidua <- residuals(model)
standard <- rstandard(model)
student <- rstudent(model)
paka <- hatvalues(model)
cook <- cooks.distance(model)
bod <- farby[as.integer(data$vyska)]
plot(odhad, data$Y2, pch = 16, col = bod, main = "zhoda s meraniami",
     xlab = "odhad zataze (kwh/m2)", ylab = TeX("$Y_2$ (kwh/m2)"))
abline(0, 1, lty = 2)
legend("topleft", c("3,5 m", "7 m"), col = farby[1:2], pch = 16, bty = "n")

#'
#' ## sest diagnostickych grafov
#+ fig.width=10, fig.height=6
nastavenie <- par(mfrow = c(2, 3), mar = c(4, 4, 2, 1))
plot(odhad, rezidua, pch = 16, col = bod, main = "chyba podla odhadu",
     xlab = "odhad zataze (kwh/m2)", ylab = "reziduum (kwh/m2)")
abline(h = 0, lty = 2)
lines(lowess(odhad, rezidua), lwd = 2)
qqnorm(standard, pch = 16, col = farby[2], main = "normalny kvantilovy graf",
       xlab = "teoreticky kvantil", ylab = "standardizovane reziduum")
qqline(standard, lty = 2)
rozptyl <- sqrt(abs(standard))
plot(odhad, rozptyl, pch = 16, col = bod, main = "rozptyl podla odhadu",
     xlab = "odhad zataze (kwh/m2)", ylab = TeX("$\\sqrt{|r_i|}$"))
lines(lowess(odhad, rozptyl), lwd = 2)
plot(data$riadok, cook, type = "h", col = bod, main = "cookova vzdialenost",
     xlab = "povodny riadok", ylab = TeX("$D_i$"))
abline(h = 4 / nrow(data), lty = 2)
plot(paka, standard, pch = 16, col = bod, main = "rezidua a paka",
     xlab = TeX("$h_{ii}$"), ylab = "standardizovane reziduum")
abline(h = 0, lty = 2)
plot(paka, cook, pch = 16, col = bod, main = "vplyv a paka",
     xlab = TeX("$h_{ii}$"), ylab = TeX("$D_i$"))
abline(h = 4 / nrow(data), lty = 2)
par(nastavenie)
#' pri vyssich odhadoch zataze rastie rozptyl rezidui. zvisle skupiny v grafoch paky vznikaju preto, ze viac konfiguracii ma rovnaku paku a rozne chyby odhadu.

#'
#' ## tri typy rezidui v poradi dat
#+ fig.width=9, fig.height=6
matplot(data$riadok, cbind(rezidua, standard, student), type = "l",
        col = farby, lty = c(1, 2, 3), xlab = "povodny riadok",
        ylab = "hodnota rezidua", main = "priebeh rezidui")
abline(h = 0, lty = 2)
legend("bottom", c("povodne (kwh/m2)", "standardizovane", "externe studentizovane"),
       col = farby, lty = 1:3, horiz = TRUE, cex = 0.8, bg = "white")
#' standardizovane a externe studentizovane rezidua sa takmer prekryvaju. povodne rezidua vyjadruju chybu v kwh/m2, ostatne dve krivky ukazuju odchylky v jednotkach odhadnutej smerodajnej odchylky.
mean(rezidua)
tapply(rezidua, data$vyska, sd)
bptest(model)
shapiro.test(rezidua)
dwtest(model, alternative = "two.sided")
#' priemerny rozdiel medzi meranim a odhadom je vdaka absolutnemu clenu nulovy. smerodajna odchylka rezidui je pri vyske 3,5 m iba $0{,}37$, pri 7 m dosahuje $1{,}61$ kwh/m2, breuschov-paganov test zamieta rovnaky rozptyl ($p < 0{,}001$).
#' kvantilovy graf sa v chvostoch odchyluje od priamky a shapirov-wilkov test zamieta normalitu ($p < 0{,}001$). durbinov-watsonov test v poradi riadkov tesne zamieta nulovu autokorelaciu prveho radu ($p = 0{,}0496$), poradie simulovanych konfiguracii vsak nema casovy vyznam.

#'
#' # 4. odlahle, pakove a vplyvne body
n <- nrow(data)
p <- model$rank
hranica_t <- qt(1 - alfa / (2 * n), df.residual(model) - 1)
hranica_h <- 2 * p / n
hranica_d <- 4 / n
body <- data.frame(riadok = data$riadok, student, paka, cook)
body[abs(student) > 3, ]
body[abs(student) > hranica_t, ]
body[paka > hranica_h, ]
vplyv <- body[cook > hranica_d, ]
vplyv[order(-vplyv$cook), ]
#' iba riadok 401 ma $\lvert t_i\rvert > 3$. po bonferroniho uprave pre 384 porovnani ziadny bod neprekrocil hranicu $3{,}872$, pri nerovnakom rozptyle je tato hranica orientacna.
#' najvacsia paka $0{,}193$ je pod hranicou $2p/n = 0{,}271$. cookovu hranicu $4/n$ prekrocilo 38 bodov, najvyssiu hodnotu $D_i = 0{,}036$ ma riadok 547.

nastavenie <- par(mfrow = c(2, 1), mar = c(3.5, 4, 2, 1))
plot(data$riadok, student, pch = 16, col = bod, ylim = range(-hranica_t, hranica_t),
     main = "odlahle body", xlab = "povodny riadok", ylab = TeX("$t_i$"))
abline(h = c(-hranica_t, hranica_t), lty = 2)
plot(data$riadok, paka, pch = 16, col = bod, ylim = c(0, hranica_h),
     main = "pakove body", xlab = "povodny riadok", ylab = TeX("$h_{ii}$"))
abline(h = hranica_h, lty = 2)
par(nastavenie)

#'
#' ## spolocny graf paky, rezidua a vplyvu
oznacene <- c(which.max(abs(student)), which.max(cook))
car::influencePlot(model, scale = 6, fill.col = farby[2], id = FALSE,
                   main = "vplyv jednotlivych budov", xlab = TeX("$h_{ii}$"),
                   ylab = "externe studentizovane reziduum")
text(paka[oznacene], student[oznacene], labels = data$riadok[oznacene],
     pos = c(4, 2), offset = 1.3)
#' plocha bubliny vyjadruje cookovu vzdialenost. riadok 401 ma najvacsie absolutne studentizovane reziduum, kym riadok 547 ma vacsiu paku a po vynechani meni odhady najviac podla cookovej vzdialenosti.

#'
#' # 5. rozhodnutie o ponechani bodov
i <- which.max(cook)
data[i, c("riadok", paste0("X", 1:8), "Y2")]
kontrola <- update(model, data = data[-i, ])
max(abs(predict(kontrola, newdata = data) - odhad))
#' po skusobnom vynechani riadka 547 sa odhad zataze zmenil najviac o $0{,}75$ kwh/m2. riadok predstavuje platnu simulovanu konfiguraciu a samotne prekrocenie cookovej hranice nedoklada chybu merania, preto vo vyslednom modeli ponechavame vsetkych 384 riadkov.
#' model dobre opisuje priemernu zataz pre skumane tvary, pri vyssich budovach su vsak odhady menej presne. nerovnaky rozptyl a struktura rezidui obmedzuju spolahlivost klasickych testov a intervalov.

