#'
#' # zadanie 7
#' samuel bagin
library(ggplot2)
library(viridisLite)
library(latex2exp)
library(energy)
library(minerva)

#'
#' # 1. generovanie dat
#' generujeme $N = 400$ nezavislych pozorovani $X \sim U(-3,3)$ a od nich nezavisly sum $\varepsilon \sim \mathcal{N}(0,0{,}4^2)$ so seedom mojho $ID = 126771$.
#' pre vsetky hodnoty $\alpha \in \{0, 0{,}1, \ldots, 1\}$ pouzijeme rovnake $X$ aj $\varepsilon$, aby zmeny vysledkov vyjadrovali vplyv parametra.
#' $$Y = (1 - \alpha)X + \alpha\left(X^2 - \overline{X^2}\right) + \varepsilon, \qquad \overline{X^2} = \frac{1}{N}\sum_{i=1}^{N}X_i^2.$$
ID <- 126771
set.seed(ID)
n <- 400
x <- runif(n, min = -3, max = 3)
epsilon <- rnorm(n, mean = 0, sd = 0.4)
alfy <- seq(0, 1, by = 0.1)
farby <- viridis(5, begin = 0.05, end = 0.8)

#'
#' # 2. miery korelacie a zavislosti
#' pearsonov $r_P$ zachytava linearnu zavislost, spearmanov $r_S$ a kendallov $\tau$ monotonnu zavislost, vsetky nadobudaju hodnoty od $-1$ do $1$.
#' vzdialenostna korelacia $\mathrm{dCor}$ a $\mathrm{MIC}$ zachytavaju aj nemonotonne vztahy a nadobudaju hodnoty od $0$ do $1$, neurcuju vsak smer zavislosti.
#' o nezavislosti svedci nulova populacna $\mathrm{dCor}$, vyberova hodnota vsak moze byt kladna aj pri nezavislych datach.
koeficienty <- data.frame(alfa = alfy, pearson = NA_real_, spearman = NA_real_,
                         kendall = NA_real_, dcor = NA_real_, mic = NA_real_)
vzorky <- vector("list", length(alfy))

for (i in seq_along(alfy)) {
  alfa <- alfy[i]
  y <- (1 - alfa) * x + alfa * (x^2 - mean(x^2)) + epsilon
  vzorky[[i]] <- data.frame(alfa = alfa, x = x, y = y)
  koeficienty$pearson[i] <- cor(x, y)
  koeficienty$spearman[i] <- cor(x, y, method = "spearman")
  koeficienty$kendall[i] <- cor(x, y, method = "kendall")
  koeficienty$dcor[i] <- dcor(x, y)
  koeficienty$mic[i] <- mine(x, y)$MIC
}

data <- do.call(rbind, vzorky)
round(koeficienty, 4)
#' pri $\alpha = 0$ dosahuje pearsonov koeficient $0{,}9767$, spearmanov $0{,}9774$ a kendallov $0{,}8643$, co zodpoveda silnemu rastucemu linearnemu vztahu so sumom.
#' pri $\alpha = 1$ klesnu na $-0{,}0136$, $0{,}0063$ a $0{,}0101$, ale $\mathrm{dCor} = 0{,}4830$ a $\mathrm{MIC} = 0{,}9950$ stale zachytavaju zavislost.

#'
#' # 3. mriezka bodovych grafov
popisy <- setNames(as.character(TeX(paste0("$\\alpha = ", format(alfy, nsmall = 1), "$"))),
                   as.character(alfy))

ggplot(data, aes(x, y)) +
  geom_point(color = farby[2], alpha = 0.5, size = 0.9) +
  facet_wrap(~ alfa, ncol = 4,
             labeller = as_labeller(popisy, default = label_parsed)) +
  theme_minimal() +
  labs(title = "prechod od priamky k parabole",
       subtitle = TeX("rovnake $X$ a $\\epsilon$ vo vsetkych paneloch"),
       x = TeX("$X$"), y = TeX("$Y$"))
#' s rastucim $\alpha$ sa priamka meni na parabolu, pri $\alpha = 1$ je vztah symetricky okolo $X = 0$.
#' centrovanie $X^2 - \overline{X^2}$ iba posuva hodnoty zvislo, nemeni tvar vztahu ani vypocitane miery zavislosti.

#'
#' # 4. vyvoj koeficientov
krivky <- reshape(koeficienty, varying = 2:6, v.names = "hodnota",
                  timevar = "miera", times = names(koeficienty)[2:6],
                  direction = "long")
krivky$miera <- factor(krivky$miera, levels = names(koeficienty)[2:6])
nazvy <- unname(TeX(c("pearsonov $r_P$", "spearmanov $r_S$", "kendallov $\\tau$",
                      "dcor", "mic")))

ggplot(krivky, aes(alfa, hodnota, color = miera, linetype = miera)) +
  geom_hline(yintercept = 0, color = "grey65", linetype = 3) +
  geom_line(linewidth = 0.8) +
  geom_point(size = 1.8) +
  scale_color_manual(values = farby, labels = nazvy) +
  scale_linetype_manual(values = c("solid", "dashed", "dotdash", "longdash", "twodash"),
                        labels = nazvy) +
  scale_x_continuous(breaks = alfy) +
  scale_y_continuous(breaks = seq(-1, 1, by = 0.2)) +
  theme_minimal() +
  theme(legend.position = "bottom") +
  guides(color = guide_legend(nrow = 2), linetype = guide_legend(nrow = 2)) +
  labs(title = "vyvoj mier pri zmene tvaru zavislosti",
       x = TeX("$\\alpha$"), y = "hodnota koeficientu",
       color = "miera", linetype = "miera")
#' pearsonov, spearmanov aj kendallov koeficient postupne klesaju k nule, pretoze klesajuca a rastuca vetva paraboly vyrovnavaju linearny aj poradovy vztah.
#' $\mathrm{dCor}$ zostava kladna a $\mathrm{MIC}$ po minime pri $\alpha = 0{,}3$ opat rastie, pretoze nemonotonna zavislost pretrvava a kvadraticka zlozka oproti pevnemu sumu zosilnieva.
#' miery maju rozdielnu kalibraciu, preto vyssie cislo jednej miery automaticky neznamena, ze je lepsia nez ostatne.

#'
#' # zaver
#' takmer nulova klasicka korelacia pri symetrickej parabole neznamena nezavislost, ale chybajuci celkovy linearny alebo monotonny trend.
#' bodove grafy spolu s $\mathrm{dCor}$ a $\mathrm{MIC}$ odhaluju zavislost, ktoru samotne klasicke koeficienty nedokazu vystizne opisat.
