# spustenie z korena repozitara: Rscript cvicenia/obrazky/generovat_grafy.R
# obrazky pouzivaju rovnake data a postupy ako priklady v readme
library(ggplot2)
library(viridisLite)

farby <- viridis(6, begin = 0.12, end = 0.82)
theme_set(theme_minimal(base_size = 13))
data <- as.data.frame(readxl::read_xlsx("cvicenia/01/data/data_vyuka.xlsx"))
prijmy <- na.omit(data[c("mprij", "pohlavie", "vzdelanie")])
plat <- prijmy$mprij
cas <- c(48,55,51,62,53,58,60,50,49,57,52,61,54,56,59,53,50,58,55,53)

set.seed(2026)
hod <- sample(1:6, size = 10000, replace = TRUE)
png("cvicenia/obrazky/01_simulacia.png", width = 1600, height = 700, res = 150)
par(mfrow = c(1,2), mar = c(4,4,3,1))
barplot(prop.table(table(factor(hod, levels = 1:6))), col = farby,
        ylim = c(0,0.21), xlab = "hodnota na kocke", ylab = "relativna pocetnost",
        main = "10 000 hodov kockou")
abline(h = 1/6, lty = 2, lwd = 2)
plot(cumsum(hod == 6)/seq_along(hod), type = "l", log = "x",
     col = farby[3], xlab = "pocet hodov (logaritmicka os)",
     ylab = "podiel sestiek", main = "stabilizacia relativnej pocetnosti")
abline(h = 1/6, lty = 2)
dev.off()

png("cvicenia/obrazky/02_eda.png", width = 1800, height = 1300, res = 150)
par(mfrow = c(2,2), mar = c(4,4,3,1))
hist(plat, breaks = "Sturges", col = farby[3], border = "white",
     main = "histogram prijmov", xlab = "mesacny prijem (eur)", ylab = "pocet osob")
abline(v = mean(plat), col = farby[1], lwd = 2)
abline(v = median(plat), col = farby[6], lwd = 2, lty = 2)
legend("topright", c("priemer", "median"), col = farby[c(1,6)],
       lty = c(1,2), lwd = 2, bty = "n")
boxplot(mprij ~ pohlavie, data = prijmy, col = farby[c(2,5)],
        main = "boxplot podla pohlavia", xlab = "pohlavie", ylab = "mesacny prijem (eur)")
vioplot::vioplot(mprij ~ pohlavie, data = prijmy, col = farby[c(2,5)],
                main = "huslovy graf", xlab = "pohlavie", ylab = "mesacny prijem (eur)")
plot(ecdf(plat), col = farby[2], lwd = 2, main = "empiricka distribucna funkcia",
     xlab = "mesacny prijem (eur)", ylab = "podiel prijmov <= x", verticals = TRUE)
dev.off()

ggsave("cvicenia/obrazky/02_jitter.png",
       ggplot(prijmy, aes(factor(vzdelanie), mprij, color = factor(vzdelanie))) +
         geom_boxplot(outlier.shape = NA, width = 0.45, color = "grey45") +
         geom_jitter(size = 2.3,
                     position = position_jitter(width = 0.12, height = 0, seed = 2026)) +
         scale_color_viridis_d(begin = 0.1, end = 0.75, guide = "none") +
         labs(title = "jednotlive prijmy aj suhrn skupiny", x = "kod vzdelania",
              y = "mesacny prijem (eur)"), width = 9, height = 5, dpi = 160)

set.seed(2026)
intervaly <- matrix(NA_real_, nrow = 60, ncol = 2)
for (i in 1:60) intervaly[i,] <- stats::t.test(rnorm(30, mean = 3, sd = 1))$conf.int
pokryva <- intervaly[,1] <= 3 & intervaly[,2] >= 3
png("cvicenia/obrazky/03_intervaly.png", width = 1700, height = 1000, res = 150)
par(mfrow = c(1,2), mar = c(4,4,3,1))
is_z <- mean(cas) + c(-1,1)*qnorm(0.975)*3.8/sqrt(length(cas))
is_t <- stats::t.test(cas)$conf.int
plot(mean(cas), 1, xlim = range(c(is_z,is_t)), ylim = c(0.5,2.5), yaxt = "n",
     xlab = "priemerny cas na webe (s)", ylab = "", pch = 19,
     main = "95 % intervaly pre ten isty priemer")
points(mean(cas), 2, pch = 19)
segments(c(is_z[1],is_t[1]), 1:2, c(is_z[2],is_t[2]), 1:2, col = farby[c(2,4)], lwd = 3)
axis(2, at = 1:2, labels = c("z", "t"), las = 1)
legend("topleft", c("z: sigma znama", "t: sigma neznama"),
       col = farby[c(2,4)], lty = 1, lwd = 3, bty = "n", cex = 0.85)
plot(rowMeans(intervaly), 1:60, xlim = range(intervaly), pch = 19, cex = 0.5,
     col = ifelse(pokryva, farby[3], "#B23A48"),
     xlab = "interval pre priemer", ylab = "opakovany vyber",
     main = "60 vyberov z populacie s priemerom 3")
segments(intervaly[,1], 1:60, intervaly[,2], 1:60,
         col = ifelse(pokryva, farby[3], "#B23A48"), lwd = 1.5)
abline(v = 3, lty = 2)
dev.off()

set.seed(2026)
x <- c(2,2,3,4,5,11,3,12,15,21)
boot_priemery <- numeric(10000)
for (i in seq_along(boot_priemery)) boot_priemery[i] <- mean(sample(x, length(x), replace = TRUE))
is_boot <- quantile(boot_priemery, c(0.025,0.975))
png("cvicenia/obrazky/03_bootstrap.png", width = 1600, height = 700, res = 150)
par(mfrow = c(1,2), mar = c(4,4,3,1))
hist(x, col = farby[3], border = "white", main = "povodne merania (n = 10)",
     xlab = "hodnota merania", ylab = "pocet")
hist(boot_priemery, breaks = 40, col = farby[4], border = "white",
     main = "10 000 bootstrapovych priemerov", xlab = "priemer prevzorkovaneho vyberu", ylab = "pocet")
abline(v = is_boot, col = farby[1], lwd = 2, lty = 2)
abline(v = mean(x), col = farby[6], lwd = 2)
dev.off()

png("cvicenia/obrazky/04_testy.png", width = 1700, height = 750, res = 150)
par(mfrow = c(1,2), mar = c(4,4,3,1))
qqnorm(cas, col = farby[2], pch = 19, main = "Q-Q graf casu na webe",
       xlab = "teoreticke normalne kvantily", ylab = "pozorovane casy (s)")
qqline(cas, col = farby[5], lwd = 2)
z <- (mean(cas)-55)/(3.8/sqrt(length(cas)))
grid <- seq(-3.5,3.5,length.out = 1000)
plot(grid, dnorm(grid), type = "l", lwd = 2, xlab = "z statistika", ylab = "hustota",
     main = "obojstranny z-test: H0 priemer = 55")
polygon(c(grid[grid <= -abs(z)], -abs(z)), c(dnorm(grid[grid <= -abs(z)]),0),
        col = adjustcolor(farby[3], alpha.f = 0.5), border = NA)
polygon(c(abs(z),grid[grid >= abs(z)]), c(0,dnorm(grid[grid >= abs(z)])),
        col = adjustcolor(farby[3], alpha.f = 0.5), border = NA)
abline(v = c(-1,1)*qnorm(0.975), col = "#B23A48", lty = 2, lwd = 2)
abline(v = z, col = farby[1], lwd = 2)
legend("topright", c("kriticke hranice", "pozorovane z", "plochy = p-hodnota"),
       lty = c(2,1,1), col = c("#B23A48",farby[1],farby[3]), bty = "n", cex = 0.7)
dev.off()

pred <- c(87,61,98,90,93,74,83,72,81,75,83)
po <- c(50,45,79,90,88,65,52,79,84,61,52)
png("cvicenia/obrazky/04_pary.png", width = 1500, height = 700, res = 150)
par(mfrow = c(1,2), mar = c(4,4,3,1))
matplot(rbind(pred,po), type = "b", col = farby[3], lty = 1, pch = 19, xaxt = "n",
        xlab = "stav", ylab = "cas riesenia (s)", main = "rovnaki ziaci pred a po")
axis(1, at = 1:2, labels = c("pred", "po"))
boxplot(pred-po, col = farby[3], ylab = "pred - po (s)", main = "testujeme rozdiely v paroch")
stripchart(pred-po, method = "jitter", vertical = TRUE, add = TRUE, pch = 19, col = farby[1])
abline(h = 0, lty = 2)
dev.off()

prijmy$vzdelanie <- factor(prijmy$vzdelanie)
model <- aov(mprij ~ vzdelanie, data = prijmy)
png("cvicenia/obrazky/05_anova.png", width = 1800, height = 800, res = 150)
par(mfrow = c(1,2), mar = c(5,5,3,1))
boxplot(mprij ~ vzdelanie, data = prijmy, col = farby[c(2,3,5)],
        xlab = "kod vzdelania", ylab = "mesacny prijem (eur)", main = "tri skupiny prijmov")
plot(TukeyHSD(model), las = 1, col = farby[2])
dev.off()

png("cvicenia/obrazky/05_diagnostika.png", width = 1600, height = 750, res = 150)
par(mfrow = c(1,2), mar = c(4,4,3,1))
plot(fitted(model), residuals(model), pch = 19, col = farby[3],
     xlab = "predikovany prijem (eur)", ylab = "reziduum (eur)", main = "rezidua proti predikcii")
abline(h = 0, lty = 2)
qqnorm(residuals(model), pch = 19, col = farby[3], main = "Q-Q graf rezidui")
qqline(residuals(model), col = farby[1], lwd = 2)
dev.off()

cholesterol <- as.data.frame(readxl::read_xlsx("cvicenia/05/cholesterol.xlsx"))
png("cvicenia/obrazky/05_welch.png", width = 1300, height = 800, res = 150)
boxplot(Cholesterol ~ Dieta, data = cholesterol, col = farby[c(2,3,5)],
        xlab = "typ diety", ylab = "cholesterol (jednotka v subore neuvedena)",
        main = "porovnanie skupin s roznou variabilitou")
dev.off()

interakcie <- as.data.frame(readxl::read_xlsx("cvicenia/05/anova_interakcie.xlsx"))
interakcie$latencia <- factor(interakcie$latencia, levels = c("Nízka", "Vysoká"),
                             labels = c("nizka", "vysoka"))
interakcie$ui <- factor(interakcie$ui, levels = c("Jednoduché", "Zložité"),
                       labels = c("jednoduche", "zlozite"))
png("cvicenia/obrazky/05_interakcie.png", width = 1400, height = 850, res = 150)
interaction.plot(interakcie$latencia, interakcie$ui, interakcie$cas, fun = mean,
                 type = "b", col = farby[c(2,5)], pch = c(19,17), lwd = 3,
                 trace.label = "typ ui", xlab = "latencia siete",
                 ylab = "priemerny cas dokoncenia (s)",
                 main = "zavisi dopad latencie od rozhrania?")
dev.off()
# tyzdne 6-7: samostatne reprodukovatelne priklady z readme
farby <- viridisLite::viridis(6, begin = 0.12, end = 0.82)
pocetnosti <- c(122, 61, 98, 115, 79, 125)
prispevky <- (pocetnosti - 100)^2/100
png("cvicenia/obrazky/06_pocetnosti.png", width = 1800, height = 800, res = 150)
par(mfrow = c(1,2), mar = c(4,4,3,1))
barplot(pocetnosti, names.arg = 1:6, col = farby[3], ylim = c(0,140),
        main = "600 hodov: ocakavame 100 v kazdej triede",
        xlab = "hodnota na kocke", ylab = "pozorovany pocet")
abline(h = 100, col = farby[1], lwd = 2, lty = 2)
barplot(prispevky, names.arg = 1:6, col = farby[5],
        main = "ktore triedy prispievaju k nesuladu?",
        xlab = "hodnota na kocke", ylab = "prispevok (O - E)^2 / E")
dev.off()

set.seed(2026)
vzorka <- sort(runif(60))
n <- length(vzorka)
d_plus <- seq_len(n)/n - vzorka
d_minus <- vzorka - (seq_len(n)-1)/n
if (max(d_plus) >= max(d_minus)) {
  bod <- which.max(d_plus)
  hranica <- bod/n
} else {
  bod <- which.max(d_minus)
  hranica <- (bod-1)/n
}
png("cvicenia/obrazky/06_cdf.png", width = 1400, height = 850, res = 150)
par(mar = c(4,4,3,1))
plot(ecdf(vzorka), col = farby[3], lwd = 2, verticals = TRUE,
     main = "K-S: najvacsia zvisla vzdialenost od modelu",
     xlab = "hodnota", ylab = "podiel merani <= x", xlim = c(0,1))
curve(punif(x), add = TRUE, col = farby[1], lwd = 2, lty = 2)
segments(vzorka[bod], vzorka[bod], vzorka[bod], hranica, col = "#C44E52", lwd = 4)
legend("topleft", c("empiricka CDF", "model U(0,1)", "maximalna vzdialenost D"),
       col = c(farby[3], farby[1], "#C44E52"), lty = c(1,2,1), lwd = c(2,2,4), bty = "n")
dev.off()

set.seed(2026)
normalne <- rnorm(120)
rovnomerne <- runif(120)
exponencialne <- rexp(120)
png("cvicenia/obrazky/06_normalita.png", width = 2100, height = 800, res = 150)
par(mfrow = c(1,3), mar = c(4,4,3,1))
qqnorm(normalne, pch = 19, col = farby[3], main = "normalny vyber",
       xlab = "teoreticky normalny kvantil", ylab = "vyberovy kvantil")
qqline(normalne, lwd = 2, col = farby[1])
qqnorm(rovnomerne, pch = 19, col = farby[3], main = "rovnomerny: kratsie chvosty",
       xlab = "teoreticky normalny kvantil", ylab = "vyberovy kvantil")
qqline(rovnomerne, lwd = 2, col = farby[1])
qqnorm(exponencialne, pch = 19, col = farby[3], main = "exponencialny: asymetria",
       xlab = "teoreticky normalny kvantil", ylab = "vyberovy kvantil")
qqline(exponencialne, lwd = 2, col = farby[1])
dev.off()

rychlost <- c(7.7,7.8,8.5,7.8,7.9,9,7.5,8.2,9.3,8.1)
png("cvicenia/obrazky/07_poradie.png", width = 1800, height = 800, res = 150)
par(mfrow = c(1,2), mar = c(4,4,3,1))
plot(rychlost, type = "b", pch = 19, col = farby[3], ylim = range(rychlost),
     main = "povodne poradie merani", xlab = "den", ylab = "rychlost (km/h)")
abline(h = median(rychlost), lty = 2)
plot(sort(rychlost), type = "b", pch = 19, col = farby[5], ylim = range(rychlost),
     main = "rovnake hodnoty, umelo vytvoreny trend", xlab = "poradie po zoradeni", ylab = "rychlost (km/h)")
abline(h = median(rychlost), lty = 2)
dev.off()

pred <- c(87,61,98,90,93,74,83,72,81,75,83)
po <- c(50,45,79,90,88,65,52,79,84,61,52)
rozdiely <- pred - po
png("cvicenia/obrazky/07_rozdiely.png", width = 1400, height = 850, res = 150)
par(mar = c(4,4,3,1))
barplot(rozdiely, names.arg = seq_along(rozdiely),
        col = ifelse(rozdiely >= 0, farby[3], farby[6]),
        main = "parove rozdiely: znamienko aj velkost",
        xlab = "par merani", ylab = "pred - po (s)")
abline(h = 0, lwd = 2)
dev.off()

unava <- data.frame(hodnota = c(7,8,5,9,4,3,6,5,4,2,3,1),
                    prostredie = factor(rep(1:3,c(4,5,3))))
casy <- data.frame(cas = c(12.5,15,18.2,11.1,14.3,16.5,
                           14.1,16.2,19.5,12.8,15,17.8,
                           11.8,12.1,15.3,10.5,13,14.2),
                   algoritmus = factor(rep(c("A","B","C"),each=6)),
                   dataset = factor(rep(1:6,times=3)))
matica_casov <- xtabs(cas ~ dataset + algoritmus, data = casy)
png("cvicenia/obrazky/07_skupiny.png", width = 1800, height = 850, res = 150)
par(mfrow = c(1,2), mar = c(4,4,3,1))
boxplot(hodnota ~ prostredie, data = unava, col = farby[c(2,3,5)],
        main = "Kruskal-Wallis: nezavisle skupiny", xlab = "prostredie", ylab = "unava (skore)")
stripchart(hodnota ~ prostredie, data = unava, vertical = TRUE, add = TRUE,
           method = "overplot", pch = 19, col = farby[1])
matplot(t(matica_casov), type = "b", pch = 19, col = farby, lty = 1, xaxt = "n",
        ylim = c(10,22), main = "Friedman: merania v blokoch",
        xlab = "algoritmus", ylab = "cas spracovania (s)")
axis(1, at = 1:3, labels = c("A","B","C"))
legend("top", legend = paste("dataset",1:6), col = farby, lty = 1, pch = 19, cex = 0.7, ncol = 3, bty = "n")
dev.off()

firma1 <- c(420,560,600,490,550,570,340,480,510,460)
firma2 <- c(400,420,580,470,470,500,520,530)
set.seed(2026)
spolu <- c(firma1, firma2)
n1 <- length(firma1)
b <- 10000
pozorovany_rozdiel <- mean(firma1) - mean(firma2)
permutovane <- replicate(b, {
  index <- sample.int(length(spolu), n1)
  mean(spolu[index]) - mean(spolu[-index])
})
png("cvicenia/obrazky/07_permutacie.png", width = 1400, height = 850, res = 150)
par(mar = c(4,4,3,1))
hist(permutovane, breaks = 35, col = farby[3], border = "white",
     main = "10 000 permutacii: rozdiel priemerov za H0",
     xlab = "priemer firmy 1 - priemer firmy 2", ylab = "pocet permutacii")
abline(v = c(-1,1)*abs(pozorovany_rozdiel), col = "#C44E52", lwd = 2, lty = 2)
legend("topright", "hranice +/- pozorovany rozdiel", col = "#C44E52", lty = 2, lwd = 2, bty = "n")
dev.off()
