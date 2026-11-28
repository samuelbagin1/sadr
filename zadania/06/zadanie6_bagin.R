#'
#' # zadanie 6
#' samuel bagin
library(ggplot2)
library(viridisLite)
library(latex2exp)

alfa <- 0.05
opakovania <- 500
permutacie <- 10000
posuny <- c(0, 0.5)
farby <- viridis(3, end = 0.8)

#'
#' # 1. scenare a metodika
#' porovnavame tri metody pri $\alpha = 0{,}05$ v $r = 500$ nezavislych opakovaniach pre kazdy scenar a ulohu, kazdy permutacny test pouziva $b = 10\,000$ nahodnych transformacii.
#' pri $\delta = 0$ sledujeme spravanie pri nulovom posune a pri $\delta = 0{,}5$ schopnost odhalit posun, pricom v dvojvyberovej ulohe ma kazda skupina velkost $n$.
#' v jednom opakovani dostanu vsetky metody rovnake data a oba posuny pouzivaju tie iste zakladne vzorky, preto ich vysledky nie su navzajom nezavisle.

scenare <- data.frame(
  scenar = c("normalne", "sikme_male", "sikme_velke", "kontaminovane"),
  n = c(10, 12, 250, 40),
  typ = c("normalne", "exponencialne", "exponencialne", "kontaminovane")
)
print(scenare, row.names = FALSE)

#' zakladne rozdelenia su $z \sim \mathcal{n}(0,1)$, $z = e - 1$ pre $e \sim \mathrm{exp}(1)$ a $z \sim 0{,}95\mathcal{n}(0,1) + 0{,}05\mathcal{n}(0,10^2)$, vsetky maju strednu hodnotu $0$.
#' kontaminacia je symetricka a nezavisla medzi pozorovaniami: pri $n = 40$ ocakavame $2$ kontaminovane hodnoty, skutocny pocet je nahodny a uvedieme ho pre prve vzorky.
#' jednovyberovo generujeme $x_i = z_i + \delta$, dvojvyberovo nezavisle $x_i = z_i + \delta$ a $y_j = z'_j$, takze nenulovy posun nemenime s velkostou vzorky.

generuj <- function(n, typ) {
  kontaminacia <- rep(FALSE, n)
  x <- switch(typ,
    normalne = rnorm(n),
    exponencialne = rexp(n, rate = 1) - 1,
    kontaminovane = {
      kontaminacia <- runif(n) < 0.05
      rnorm(n, sd = ifelse(kontaminacia, 10, 1))
    }
  )
  list(x = x, pocet_kontaminovanych = sum(kontaminacia))
}

#' exponencialne rozdelenie ma po centrovani priemer $0$, ale median $\log(2) - 1 \approx -0{,}307$ a pseudomedian $q_{0{,}5}(\mathrm{gamma}(2,1))/2 - 1 \approx -0{,}161$.
#' preto jednovyberove testy pri sikmosti nemusia testovat tu istu charakteristiku a vyssi podiel zamietnuti wilcoxonovho testu pri $\delta = 0$ nemozno oznacit za silu ani priamo za chybu testu priemeru.
#' pri dvojvyberovom nulovom posune su cele rozdelenia zhodne, takze spolocna nulova situacia plati pre vsetky tri metody.
print(c(median_exponencialne = log(2) - 1,
        pseudomedian_exponencialne = qgamma(0.5, shape = 2, rate = 1) / 2 - 1,
        rozptyl_kontaminovane = 0.95 + 0.05 * 10^2))

#'
#' # 2. hypotezy a testy
#'
#' ## parametricke testy
#' jednovyberovo testujeme $H_0: \mu = 0$ proti $H_1: \mu \ne 0$, dvojvyberovo $H_0: \mu_x = \mu_y$ proti $H_1: \mu_x \ne \mu_y$.
#' statistiky su $t_1 = \bar{x}/(s_x/\sqrt{n_x})$ a $t_2 = (\bar{x} - \bar{y})/\sqrt{s_x^2/n_x + s_y^2/n_y}$, pouzijeme obojstranny jednovyberovy a welchov dvojvyberovy t-test.
#' presna jednovyberova kalibracia vyzaduje normalitu, pri velkych vzorkach pomaha centralna limitna veta a welchov test navyse nevyzaduje rovnost rozptylov.

#'
#' ## neparametricke testy
#' jednovyberovy wilcoxonov test ma $H_0$: rozdelenie je symetricke okolo $0$, proti $H_1$: v modeli symetrickeho posunu je centrum odlisne od $0$, statistika je $v = \sum_i r_i\mathbf{1}\{x_i > 0\}$, kde $r_i$ je poradie $|x_i|$.
#' dvojvyberovy mann-whitneyho test pouziva $H_0: f_x = f_y$ proti $H_1: f_x \ne f_y$ v modeli posunu, so statistikou $u = \sum_i\sum_j\mathbf{1}\{x_i > y_j\}$, rozdiel medianov interpretujeme iba pri rovnakom tvare rozdeleni.
#' pri $n < 50$ pouzijeme presne rozdelenie, pri $n = 250$ normalnu aproximaciu s korekciou spojitosti, poradove testy nepotrebuju normalitu, jednovyberovy vsak stale vyzaduje symetriu.

#'
#' ## permutacne testy
#' sign-flipping pouziva $H_0$: rozdelenie je symetricke okolo $0$, proti $H_1$: jeho centrum je v modeli posunu nenulove, nahodne menime znamienka rozdielov od $0$ a sledujeme $t_{sf} = |\bar{x}|$.
#' dvojvyberovo pouzivame $H_0: f_x = f_y$ proti $H_1$: rozdelenia sa lisia posunom, nahodne premiesavame skupinove oznacenia a sledujeme $t_p = |\bar{x} - \bar{y}|$.
#' prvy test je konecnovyberovo platny pri symetrii a nezavislych znamenkach, druhy pri vymenitelnosti pozorovani medzi skupinami, samotna rovnost priemerov pri rozdielnych rozdeleniach na presnost permutacneho testu nestaci.

#' pre obe metody pocitame $\hat{p} = (1 + \sum_{j=1}^{b}\mathbf{1}\{t_j^* \ge t_{obs}\})/(b + 1)$ a $H_0$ zamietame pri $p < \alpha$.
#' korekcia zabranuje nulovej odhadnutej $p$-hodnote, jej minimum je $1/10001$ a priblizna simulacna chyba pri $p = 0{,}05$ je $\sqrt{0{,}05\cdot0{,}95/10000} \approx 0{,}00218$.
#' aj ked pri malom vybere existuje menej nez $10\,000$ roznych konfiguracii znamenok, podla zadania ich nahodne vzorkujeme s opakovanim.

sign_flipping <- function(x, b = permutacie) {
  n <- length(x)
  znamenka <- matrix(sample(c(-1, 1), n * b, replace = TRUE), nrow = n)
  t_obs <- abs(sum(x))
  t_perm <- abs(drop(crossprod(x, znamenka)))
  tolerancia <- 1e-12 * max(1, t_obs)
  (1 + sum(t_perm >= t_obs - tolerancia)) / (b + 1)
}

permutacny_dvoj <- function(x, y, b = permutacie) {
  n_x <- length(x)
  n_y <- length(y)
  z <- c(x, y)
  sucet <- sum(z)
  t_obs <- abs(mean(x) - mean(y))
  t_perm <- replicate(b, {
    index <- sample.int(length(z), n_x, replace = FALSE)
    sucet_x <- sum(z[index])
    abs(sucet_x / n_x - (sucet - sucet_x) / n_y)
  })
  tolerancia <- 1e-12 * max(1, t_obs)
  (1 + sum(t_perm >= t_obs - tolerancia)) / (b + 1)
}

testy_jeden <- function(x) {
  c(t = t.test(x, mu = 0, alternative = "two.sided")$p.value,
    wilcoxon = wilcox.test(x, mu = 0, alternative = "two.sided",
                          exact = length(x) < 50, correct = TRUE)$p.value,
    permutacny = sign_flipping(x))
}

testy_dva <- function(x, y) {
  c(t = t.test(x, y, mu = 0, alternative = "two.sided", var.equal = FALSE)$p.value,
    wilcoxon = wilcox.test(x, y, mu = 0, alternative = "two.sided",
                          exact = max(length(x), length(y)) < 50, correct = TRUE)$p.value,
    permutacny = permutacny_dvoj(x, y))
}

#'
#' # 3. generovanie a diagnostika dat
set.seed(2026)
vzorky <- setNames(lapply(seq_len(nrow(scenare)), function(i) {
  replicate(opakovania, list(
    jeden = generuj(scenare$n[i], scenare$typ[i]),
    x = generuj(scenare$n[i], scenare$typ[i]),
    y = generuj(scenare$n[i], scenare$typ[i])
  ), simplify = FALSE)
}), scenare$scenar)

prve_data <- do.call(rbind, lapply(scenare$scenar, function(scenar) {
  do.call(rbind, lapply(c("jeden", "x", "y"), function(skupina) {
    data.frame(scenar = scenar, skupina = skupina,
               hodnota = vzorky[[scenar]][[1]][[skupina]]$x)
  }))
}))
prve_data$scenar <- factor(prve_data$scenar, levels = scenare$scenar)

popis <- do.call(rbind, lapply(scenare$scenar, function(scenar) {
  do.call(rbind, lapply(c("jeden", "x", "y"), function(skupina) {
    vzorka <- vzorky[[scenar]][[1]][[skupina]]
    x <- vzorka$x
    m2 <- mean((x - mean(x))^2)
    data.frame(scenar = scenar, skupina = skupina, n = length(x),
               priemer = mean(x), median = median(x), sd = sd(x),
               sikmost = mean((x - mean(x))^3) / m2^(3 / 2),
               kontaminovane = vzorka$pocet_kontaminovanych,
               p_shapiro = shapiro.test(x)$p.value)
  }))
}))
print(popis, row.names = FALSE)

popisy_scenarov <- setNames(as.character(TeX(c(
  "normalne, $n = 10$", "sikme, $n = 12$", "sikme, $n = 250$",
  "kontaminacia $5\\%$, $n = 40$"
))), scenare$scenar)
panely <- as_labeller(popisy_scenarov, default = label_parsed)
jeden_data <- subset(prve_data, skupina == "jeden")
dva_data <- subset(prve_data, skupina != "jeden")

print(ggplot(jeden_data, aes(hodnota)) +
        geom_histogram(bins = 15, fill = farby[2], color = "white") +
        geom_vline(xintercept = 0, linetype = 2, color = farby[1]) +
        facet_wrap(~ scenar, scales = "free", labeller = panely) +
        theme_minimal() +
        labs(title = "prve jednovyberove vzorky pri nulovom posune",
             x = TeX("hodnota $x$"), y = "pocetnost"))

print(ggplot(jeden_data, aes(sample = hodnota)) +
        stat_qq(color = farby[1]) + stat_qq_line(color = farby[3]) +
        facet_wrap(~ scenar, scales = "free", labeller = panely) +
        theme_minimal() +
        labs(title = "normalne q-q grafy prvych jednovyberovych vzoriek",
             x = "teoreticke normalne kvantily", y = "vyberove kvantily"))

print(ggplot(dva_data, aes(skupina, hodnota, fill = skupina)) +
        geom_boxplot(outlier.shape = NA, alpha = 0.6) +
        geom_point(position = position_jitter(width = 0.1, height = 0, seed = 2026),
                   alpha = 0.55, size = 1) +
        facet_wrap(~ scenar, scales = "free_y", labeller = panely) +
        scale_fill_manual(values = farby[c(1, 3)], guide = "none") +
        theme_minimal() + labs(title = "prve dvojvyberove vzorky pri nulovom posune",
                               x = "skupina", y = "hodnota"))

#' histogramy a q-q grafy ukazuju tvar rozdeleni, tabulka navyse uvadza vyberovu sikmost a skutocny pocet kontaminovanych hodnot.
#' shapirov test ma $H_0$: normalne rozdelenie, a $H_1$: nenormalne rozdelenie, jeho $p$-hodnota je iba doplnkova diagnostika a pri malom vybere normalitu nedokazuje.
#' metody nemenime podla vysledku testu normality, pretoze cielom je porovnat ich pri rovnakych podmienkach aj pri poruseni predpokladov.

#'
#' # 4. opakovane testovanie a dosiahnute p-hodnoty
set.seed(2027)
vysledky <- vector("list", nrow(scenare) * opakovania * length(posuny) * 2)
riadok <- 0
for (scenar in scenare$scenar) {
  message("simulacia: ", scenar)
  for (i in seq_len(opakovania)) {
    vzorka <- vzorky[[scenar]][[i]]
    for (delta in posuny) {
      p_jeden <- testy_jeden(vzorka$jeden$x + delta)
      p_dva <- testy_dva(vzorka$x$x + delta, vzorka$y$x)
      for (uloha in c("jednovyberova", "dvojvyberova")) {
        p <- if (uloha == "jednovyberova") p_jeden else p_dva
        riadok <- riadok + 1
        vysledky[[riadok]] <- data.frame(
          scenar = scenar, n = scenare$n[match(scenar, scenare$scenar)],
          uloha = uloha, delta = delta, opakovanie = i,
          test = names(p), p = unname(p)
        )
      }
    }
  }
}
vysledky <- do.call(rbind, vysledky)
vysledky$scenar <- factor(vysledky$scenar, levels = scenare$scenar)
vysledky$uloha <- factor(vysledky$uloha, levels = c("jednovyberova", "dvojvyberova"))
vysledky$test <- factor(vysledky$test, levels = c("t", "wilcoxon", "permutacny"))
vysledky$zamietnutie <- vysledky$p < alfa
rownames(vysledky) <- NULL

stopifnot(nrow(vysledky) == 4 * 2 * 2 * 3 * opakovania,
          !anyNA(vysledky), all(vysledky$p >= 0 & vysledky$p <= 1),
          all(vysledky$p[vysledky$test == "permutacny"] >= 1 / (permutacie + 1)))

prve_p <- subset(vysledky, opakovanie == 1,
                 select = c(scenar, n, uloha, delta, test, p, zamietnutie))
print(prve_p, row.names = FALSE, digits = 5)

prve_p$posun <- factor(prve_p$delta, levels = posuny)
print(ggplot(prve_p, aes(test, p, color = posun)) +
        geom_hline(yintercept = alfa, linetype = 2, color = "grey40") +
        geom_point(position = position_dodge(width = 0.4), size = 2) +
        facet_grid(uloha ~ scenar, labeller = labeller(scenar = panely)) +
        scale_color_manual(values = farby[c(1, 3)],
                           labels = TeX(c("$\\delta = 0$", "$\\delta = 0.5$"))) +
        scale_y_continuous(limits = c(0, 1)) + theme_minimal() +
        theme(axis.text.x = element_text(angle = 35, hjust = 1), legend.position = "bottom") +
        labs(title = TeX("$p$-hodnoty prveho opakovania"),
             subtitle = TeX("prerusovana ciara: $\\alpha = 0.05$"),
             x = "test", y = TeX("$p$-hodnota"), color = "posun"))

#' tabulka obsahuje vsetky dosiahnute $p$-hodnoty prveho opakovania a rozhodnutia, dalsie opakovania zostavaju ulozene v podrobnej tabulke.
#' jednotliva $p$-hodnota nevyjadruje pravdepodobnost pravdivosti $H_0$, numericka nula z asymptotickeho vypoctu znamena zaokruhlenie velmi malej $p$-hodnoty.
#' preto metody porovnavame aj podla rozdelenia $p$-hodnot a podielu zamietnuti vo vsetkych opakovaniach, nie iba podla najmensieho vysledku.

#'
#' # 5. frekvencie zamietnuti a neistota simulacie
#' odhadujeme $\hat{\pi} = r^{-1}\sum_{i=1}^{r}\mathbf{1}\{p_i < \alpha\}$ a uvadzame wilsonov $95\%$ interval pre binomicky podiel zamietnuti.
#' pri $r = 500$ je priblizna standardna chyba podielu okolo $0{,}05$ rovna $0{,}0097$ a maximalne dosahuje $0{,}0224$, preto male rozdiely medzi metodami nemusia byt presvedcive.
#' pri $\delta = 0{,}5$ ide o empiricku silu len tam, kde plati prislusny model testu, pri jednovyberovych sikmych datach poradovu a sign-flipping metodu hodnotime ako spravanie pri porusenych predpokladoch.

wilson <- function(k, n) {
  z <- qnorm(0.975)
  p <- k / n
  menovatel <- 1 + z^2 / n
  stred <- (p + z^2 / (2 * n)) / menovatel
  chyba <- z * sqrt(p * (1 - p) / n + z^2 / (4 * n^2)) / menovatel
  c(dolna = max(0, stred - chyba), horna = min(1, stred + chyba))
}

kluce <- c("scenar", "n", "uloha", "delta", "test")
skupiny <- split(vysledky, vysledky[c("scenar", "uloha", "delta", "test")], drop = TRUE)
suhrn <- do.call(rbind, lapply(skupiny, function(data) {
  k <- sum(data$zamietnutie)
  pocet <- nrow(data)
  interval <- wilson(k, pocet)
  data.frame(data[1, kluce], pocet = pocet, zamietnutia = k,
             podiel = k / pocet, chyba = sqrt((k / pocet) * (1 - k / pocet) / pocet),
             dolna = interval[1], horna = interval[2],
             p_q10 = unname(quantile(data$p, 0.1)),
             p_median = median(data$p), p_q90 = unname(quantile(data$p, 0.9)))
}))
suhrn <- suhrn[order(suhrn$uloha, suhrn$delta, suhrn$scenar, suhrn$test), ]
rownames(suhrn) <- NULL
print(suhrn, row.names = FALSE, digits = 4)

suhrn$podmienka <- factor(suhrn$delta, levels = posuny,
                          labels = c("nulovy posun", "nenulovy posun"))
print(ggplot(suhrn, aes(test, podiel, ymin = dolna, ymax = horna, color = test)) +
        geom_hline(yintercept = alfa, linetype = 2, color = "grey40") +
        geom_pointrange() +
        facet_grid(uloha + podmienka ~ scenar, labeller = labeller(scenar = panely)) +
        scale_color_manual(values = farby, guide = "none") +
        scale_y_continuous(limits = c(0, 1), breaks = seq(0, 1, 0.25)) +
        theme_minimal() + theme(axis.text.x = element_text(angle = 35, hjust = 1)) +
        labs(title = TeX("podiely zamietnuti a $95\\%$ wilsonove intervaly"),
             subtitle = TeX("nulovy posun: $\\delta = 0$, nenulovy posun: $\\delta = 0.5$"),
             x = "test", y = TeX("podiel zamietnuti $\\hat{\\pi}$")))

vysledky$posun <- factor(vysledky$delta, levels = posuny)
print(ggplot(vysledky, aes(p, color = test)) +
        stat_ecdf(geom = "step", linewidth = 0.6) +
        geom_abline(slope = 1, intercept = 0, linetype = 3, color = "grey50") +
        geom_vline(xintercept = alfa, linetype = 2, color = "grey40") +
        facet_grid(uloha + posun ~ scenar, labeller = labeller(scenar = panely,
          posun = as_labeller(setNames(as.character(TeX(c("$\\delta = 0$", "$\\delta = 0.5$"))),
                                       as.character(posuny)), default = label_parsed))) +
        scale_color_manual(values = farby) + theme_minimal() +
        theme(legend.position = "bottom") +
        labs(title = TeX("empiricke distribucne funkcie $p$-hodnot"),
             x = TeX("$p$-hodnota"), y = "kumulativny podiel", color = "test"))

#' pri spojitom spravne kalibrovanom teste pod $H_0$ ocakavame priblizne rovnomerne $p$-hodnoty, teda distribucnu funkciu blizku diagonale, presne poradove testy mozu byt pre diskretnost konzervativne.
#' pri nenulovom posune sa vacsia cast $p$-hodnot sustreduje pri nule a vyska krivky pri $\alpha = 0{,}05$ zodpoveda podielu zamietnuti.
#' krivka nad diagonalou pri nulovom priemere nemusi znamenat lepsi test: pri jednovyberovej sikmosti moze odrazat prave porusenie symetrie alebo odlisnu testovanu charakteristiku.

#'
#' # 6. vyhodnotenie scenarov
#' nasledujuce tabulky uvadzaju podiely zamietnuti, mediany $p$-hodnot a intervaly pre jednotlive ulohy a posuny.
#' numericke vysledky platia pre zvolene rozdelenia, velkosti vzoriek, posun a nahodne semena. bez korekcie na viacnasobne testovanie odhadujeme kazdy vopred urceny test samostatne pri $\alpha = 0{,}05$.

for (scenar in scenare$scenar) {
  cat("\n", scenar, "\n")
  print(subset(suhrn, suhrn$scenar == scenar,
               select = c(uloha, delta, test, podiel, dolna, horna, p_median)),
        row.names = FALSE, digits = 4)
}

#'
#' ## normalne rozdelenie, $n = 10$
#' v prvom jednovyberovom opakovani pri $\delta = 0$ dostavame $p_t = 0{,}06218$, $p_w = 0{,}08398$ a $p_{sf} = 0{,}04680$, takze iba sign-flipping zamieta, hoci normalita aj symetria platia.
#' pri $\delta = 0{,}5$ su sily v poradi t-test, wilcoxon, permutacny test jednovyberovo $31{,}4\%$, $30{,}0\%$, $30{,}2\%$ a dvojvyberovo $14{,}4\%$, $13{,}0\%$, $15{,}4\%$.
#' t-test vyuziva normalny model a vsetky metody tu davaju podobne vysledky v ramci neistoty simulacie, ale najma dvojvyberova sila je mala, preto nezamietnutie $H_0$ nedokazuje rovnost.

#'
#' ## silne sikme rozdelenie, $n = 12$
#' pri nulovom priemere jednovyberovy t-test zamieta v $9{,}4\%$ opakovani, wilcoxon v $8{,}6\%$ a sign-flipping v $9{,}2\%$, t-test nema presnu normalnu kalibraciu a ostatne dve metody nemaju splnenu symetriu.
#' dvojvyberovo su pri nulovom posune rozdelenia zhodne a pri $\delta = 0{,}5$ dosahuju t-test, mann-whitneyho a permutacny test sily $24{,}6\%$, $35{,}2\%$ a $26{,}6\%$, takze poradova metoda je tu citlivejsia na exponencialny posun.
#' v prvom dvojvyberovom opakovani pri nenulovom posune su $p_t = 0{,}05228$, $p_w = 0{,}00232$ a $p_p = 0{,}04730$: t-test tesne nezamieta, permutacny tesne zamieta a mann-whitneyho vysledok je vyraznejsi, co ukazuje zavislost rozhodnutia od metody aj vzorky.

#'
#' ## rovnake sikme rozdelenie, $n = 250$
#' pri $\delta = 0$ jednovyberovy t-test aj sign-flipping zamietaju v $5{,}0\%$ opakovani, ale wilcoxon v $76{,}2\%$, pretoze vycentrovane exponencialne rozdelenie ma nenulovy pseudomedian a nesplna symetriu.
#' rozdiel vidno uz v prvom opakovani: $p_t = 0{,}09522$, $p_{sf} = 0{,}09439$, ale $p_w = 0{,}00034$, vacsie $n$ pomaha t-testu cez centralnu limitnu vetu a sign-flippingu asymptoticky, neodstrani vsak nesulad jednovyberovych hypotez.
#' pri $\delta = 0{,}5$ vsetky metody v oboch ulohach zamietli vo vsetkych $500$ opakovaniach, co pri platnych predpokladoch znamena odhad sily $100\%$, nie zaruku pre kazdu buducu vzorku ani dokaz platnosti testu priemeru pri jednovyberovom wilcoxonovi.

#'
#' ## kontaminacia $5\%$, $n = 40$
#' pri $\delta = 0{,}5$ su sily v poradi t-test, wilcoxon, permutacny test jednovyberovo $43{,}6\%$, $77{,}0\%$, $49{,}4\%$ a dvojvyberovo $20{,}4\%$, $49{,}8\%$, $25{,}2\%$, preto su poradove testy pri tejto zmesi najcitlivejsie.
#' pri nulovom posune jednovyberovy t-test zamieta iba v $1{,}8\%$ opakovani oproti $3{,}2\%$ pri oboch dalsich metodach, symetria zostava zachovana, ale rozptyl $5{,}95$ a odlahle hodnoty zhorsuju normalnu aproximaciu a citlivost t-testu pri tomto $n$.
#' poradia obmedzuju vplyv velkosti extremov, kym permutacie s priemerom tuto odolnost automaticky neziskavaju, a vysledky platia pre symetricku zmes s nahodnym poctom kontaminovanych hodnot, nie pre kazdy sposob kontaminacie.

#'
#' # zaver
#' normalita pri malych vzorkach podporuje t-test, sikmost vyzaduje rozlisit jednovyberove a dvojvyberove predpoklady a vacsi vyber zlepsuje spravanie testov priemeru pri konecnom rozptyle.
#' pri odlahlych hodnotach mozu byt poradove testy citlivejsie na posun centra, kym permutacia sama osebe nerobi statistiku odolnou ani neodstranuje poziadavku symetrie ci vymenitelnosti.
#' najlepsi test preto volime podla testovanej charakteristiky, predpokladov, empirickej chybovosti a sily spolu s neistotou simulacie, nie iba podla jednej dosiahnutej $p$-hodnoty.
