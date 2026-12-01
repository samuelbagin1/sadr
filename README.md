# SADR — Štatistická analýza dát v R

<!--
POKYNY PRE AGENTA: údržba hlavného README
Pri ďalších aktualizáciách tohto súboru dodrž nasledujúci redakčný štýl:
- Píš po slovensky s diakritikou, jasne a vecne pre študenta; používaj krátke vysvetlenia a konkrétne názvy tém.
- Zachovaj úlohu rozcestníka: úvod, hlavná navigácia, týždne, odkazy podľa potreby, zadania a spôsob učenia.
- Každý nový týždeň stručne opíš a prepoj s existujúcou teóriou, videami, cvičením a PDF; podrobné vysvetlenia patria do príslušných README.
- Číslovanie a obsah odvodzuj z miestnych podkladov. Nevymýšľaj chýbajúcu prednášku, skript, výsledok ani dátum overenia.
- Pri doplnení materiálov aktualizuj súvisiace prehľady a tabuľky; zachovaj existujúce relatívne odkazy a kotvy.
- Vzorce v Markdown súboroch zapisuj v LaTeXu. Príklady a grafy prepájaj s podrobným vysvetlením ich významu.
- Pred dokončením over existenciu cieľov lokálnych odkazov vrátane obrázkov a kotiev. O overení píš iba v rozsahu skutočne vykonaných kontrol.
Táto poznámka je HTML komentár: v bežnom náhľade README sa nezobrazuje.
-->

Študijné materiály, vysvetlenia a praktické príklady k dostupným materiálom predmetu.

## Hlavná navigácia

1. **[Prednášky — vysvetlená teória, vzorce a videá](prednasky/README.md)**: pravdepodobnosť, štatistické testy, ANOVA, korelácia a regresia.
2. **[Cvičenia — grafy, testy a kód v R](cvicenia/README.md)**: na čo sú postupy dobré, ako a prečo ich použiť, ako čítať výsledky; s lokálnymi obrázkami.
3. **[Zadania](zadania/README.md)**: pôvodné zadania a existujúce vypracovania.
4. **[HOW_TO.md](HOW_TO.md)**: pravidlá a zaužívaný štýl vypracovania zadaní v tomto repozitári.

## Navigácia podľa týždňov

1. **Pravdepodobnosť a základy R** — experimenty, udalosti, pravdepodobnostný priestor, náhodné premenné, rozdelenia a momenty; v R objekty, import a simulácia kocky.
   [Teória a videá](prednasky/README.md#tyzden-1) · [Cvičenie a obrázok](cvicenia/README.md#tyzden-1) · [Prednáška PDF](prednasky/sadr_1.pdf)
2. **Opisná štatistika a EDA** — typy premenných, početnosti, priemery, kvantily, variabilita a tvar dát; histogram, boxplot, husľový graf, jitter a empirická CDF.
   [Teória a videá](prednasky/README.md#tyzden-2) · [Cvičenie, R a obrázky](cvicenia/README.md#tyzden-2) · [Prednáška PDF](prednasky/sadr_2.pdf)
3. **Odhady a intervaly spoľahlivosti** — bodové odhady, momentová metóda, MLE, najmenšie štvorce, intervaly priemeru a rozptylu, bootstrap a pokrytie intervalov.
   [Teória a videá](prednasky/README.md#tyzden-3) · [Cvičenie, R a obrázky](cvicenia/README.md#tyzden-3) · [Prednáška PDF](prednasky/sadr_3.pdf)
4. **Testovanie hypotéz** — hypotézy, p-hodnota, chyby a sila; normalita, z-test, t-test, rozptyl a párové merania.
   [Teória a videá](prednasky/README.md#tyzden-4) · [Cvičenie, R a obrázky](cvicenia/README.md#tyzden-4) · [Prednáška PDF](prednasky/sadr_4.pdf)
5. **Nezávislé výbery a ANOVA** — F-test a Welchov t-test, porovnanie viacerých skupín, Bartlett/Levene, post-hoc testy, miery efektu, rezíduá a dvojfaktorové interakcie.
   [Teória a videá](prednasky/README.md#tyzden-5) · [Cvičenie, R a obrázky](cvicenia/README.md#tyzden-5) · [Prednáška PDF](prednasky/sadr_5.pdf)

6. **Testy dobrej zhody** — Pearsonov a Kolmogorovov–Smirnovov test, testy normality a ich predpoklady.
   [Teória](prednasky/README.md#tyzden-6) · [Cvičenie](cvicenia/README.md#tyzden-6) · [Prednáška PDF](prednasky/sadr_6.pdf)
7. **Neparametrické metódy** — testy náhodnosti a porovnania bez parametrického modelu.
   [Cvičenie](cvicenia/README.md#tyzden-7) · [Cvičenie PDF](cvicenia/07/SADR7.pdf)
8. **Korelačná analýza** — združené rozdelenie, kovariancia, Pearsonov, Spearmanov a Kendallov koeficient, vzdialenostná korelácia a MIC.
   [Teória a videá](prednasky/README.md#tyzden-8) · [Cvičenie a kód v R](cvicenia/README.md#tyzden-8) · [Prednáška PDF](prednasky/sadr_8.pdf)
9. **Lineárna regresia** — najmenšie štvorce, interpretácia koeficientov, kvalita modelu, intervaly a transformácie.
   [Teória a videá](prednasky/README.md#tyzden-9) · [Ukážka v R podľa prednášky](cvicenia/README.md#tyzden-9) · [Prednáška PDF](prednasky/sadr_9.pdf)
10. **Diagnostika regresie** — multikolinearita, výber prediktorov, regularizácia, rezíduá, páka a vplyvné pozorovania.
    [Teória a videá](prednasky/README.md#tyzden-10) · [Cvičenie a ukážky v R](cvicenia/README.md#tyzden-10) · [Prednáška PDF](prednasky/sadr_10.pdf)

Číslovanie vychádza z poradia prednášok a cvičení. Druhé cvičenie je uložené v `cvicenia/01/SADR2.*`. Prednáška 4 vysvetľuje aj nezávislé výbery, ktoré sa precvičujú v týždni 5.

## Rýchle odkazy podľa potreby

| Potrebujem | Kam prejsť |
|---|---|
| Vybrať správny test | [Rozhodovacia tabuľka](cvicenia/README.md#vyber-testu) |
| Spustiť príklady v R | [Pracovný adresár a balíky](cvicenia/README.md#spustenie) |
| Pochopiť histogram, boxplot a ďalšie grafy | [EDA s obrázkami](cvicenia/README.md#tyzden-2) |
| Pochopiť neistotu odhadu a bootstrap | [Intervaly a bootstrap](cvicenia/README.md#tyzden-3) |
| Správne interpretovať test a p-hodnotu | [Testovanie hypotéz](prednasky/README.md#tyzden-4) |
| Porovnať skupiny a interpretovať interakciu | [ANOVA v praxi](cvicenia/README.md#tyzden-5) |
| Vybrať mieru korelácie podľa tvaru dát | [Korelačná analýza v R](cvicenia/README.md#tyzden-8) |
| Odhadnúť hodnotu a zostaviť predikčný interval | [Lineárna regresia v R](cvicenia/README.md#tyzden-9) |
| Skontrolovať rezíduá a vplyvné pozorovania | [Diagnostika regresie v R](cvicenia/README.md#tyzden-10) |
| Precvičiť staršie otázky a súhrnné údaje | [Doplnkové pracovné listy](cvicenia/README.md#doplnky) |
| Znova vygenerovať obrázky | [Postup a R skript](cvicenia/README.md#obrazky) |

## Zadania a existujúce riešenia

| Zadanie | Zadanie PDF | Riešenie v R | Výstup HTML |
|---|---|---|---|
| 1 | [Zadanie1.pdf](zadania/01/Zadanie1.pdf) | [Zadanie1_Bagin.R](zadania/01/Zadanie1_Bagin.R) | [Zadanie1_Bagin.html](zadania/01/Zadanie1_Bagin.html) |
| 2 | [Zadanie2.pdf](zadania/02/Zadanie2.pdf) | [zadanie2_bagin.R](zadania/02/zadanie2_bagin.R) | [zadanie2_bagin.html](zadania/02/zadanie2_bagin.html) |
| 3 | [Zadanie3.pdf](zadania/03/Zadanie3.pdf) | [zadanie3_bagin.R](zadania/03/zadanie3_bagin.R) | [zadanie3_bagin.html](zadania/03/zadanie3_bagin.html) |
| 4 | [Zadanie4.pdf](zadania/04/Zadanie4.pdf) | [zadanie4_bagin.R](zadania/04/zadanie4_bagin.R) | [zadanie4_bagin.html](zadania/04/zadanie4_bagin.html) |
| 5 | [Zadanie5.pdf](zadania/05/Zadanie5.pdf) | [zadanie5_bagin.R](zadania/05/zadanie5_bagin.R) | [zadanie5_bagin.html](zadania/05/zadanie5_bagin.html) |
| 6 | [Zadanie6.pdf](zadania/06/Zadanie6.pdf) | [zadanie6_bagin.R](zadania/06/zadanie6_bagin.R) | [zadanie6_bagin.html](zadania/06/zadanie6_bagin.html) |
| 7 | [Zadanie7.pdf](zadania/07/Zadanie7.pdf) | [zadanie7_bagin.R](zadania/07/zadanie7_bagin.R) | [zadanie7_bagin.html](zadania/07/zadanie7_bagin.html) |
| 8 | [Energetická účinnosť budov (PDF)](zadania/08/Zadanie7.pdf) | [bagin_zadanie8.R](zadania/08/bagin_zadanie8.R) | [bagin_zadanie8.html](zadania/08/bagin_zadanie8.html) |

Témy, vstupné dáta a pokyny na spustenie sú v [prehľade zadaní](zadania/README.md).

## Staršia skúška

Skúška z januára 2026 obsahuje úlohy z opisnej štatistiky, intervalov a testov, ANOVA, korelácie, lineárnej aj logistickej regresie. [Zadanie skúšky (PDF)](Skuska_minulyrok/SADRskuska.pdf) · [Dáta (XLSX)](Skuska_minulyrok/EduData.xlsx) · [Popis premenných (DOCX)](Skuska_minulyrok/EduData.docx)

## Ako sa z materiálov učiť

Prejdi si dostupnú teóriu, potom spusti príklad v cvičeniach a vysvetli si graf aj záver vlastnými slovami. Videá v prednáškach sú priradené k témam a sú prevažne v angličtine. Pri teste vždy rozlišuj praktickú otázku, predpoklady, rozhodnutie a veľkosť rozdielu.

Matematika v README používa LaTeX a potrebuje náhľad s podporou matematických vzorcov, napríklad GitHub. Ukážky v README cvičení používajú relatívne cesty **z koreňa repozitára**. Pracovný adresár pre odovzdané skripty závisí od [konkrétneho zadania](zadania/README.md#spustenie).

## Grafy

Prehľad zahŕňa grafy z prednášok aj súvisiace príklady z cvičení. Pri každom obrázku je kód na vykreslenie. Doplnené ukážky uvádzajú slajd alebo cvičenie, z ktorého vychádzajú. Bloky spúšťaj z koreňa repozitára. Použité balíky sú uvedené v kóde.

[Pravdepodobnosť](#pravdepodobnosť) · [EDA](#opisná-štatistika-a-eda) · [Odhady](#odhady-a-bootstrap) · [Testovanie](#testovanie-hypotéz) · [ANOVA](#anova-a-porovnanie-skupín) · [Dobrá zhoda](#testy-dobrej-zhody) · [Korelácia](#korelačná-analýza) · [Regresia](#lineárna-regresia) · [Diagnostika](#diagnostika-regresie)

### Pravdepodobnosť

[Prednáška 1](prednasky/sadr_1.pdf#page=24) · [Cvičenie 1](cvicenia/README.md#tyzden-1)

#### Stĺpcový graf a vývoj relatívnej početnosti

Naľavo je podiel jednotlivých hodnôt kocky, napravo vývoj podielu šestiek. Čiarkovaná čiara je teoretická hodnota. [Generátor grafov cvičení](cvicenia/obrazky/generovat_grafy.R)

![Stĺpcový graf a vývoj relatívnej početnosti](cvicenia/obrazky/01_simulacia.png)

<details>
<summary>Kód v R</summary>

```r
farby <- viridisLite::viridis(6, begin = 0.12, end = 0.82)
set.seed(2026)
hod <- sample(1:6, size = 10000, replace = TRUE)
nastavenie <- par(mfrow = c(1,2), mar = c(4,4,3,1))
barplot(prop.table(table(factor(hod, levels = 1:6))), col = farby,
        ylim = c(0,0.21), xlab = "hodnota na kocke", ylab = "relativna pocetnost",
        main = "10 000 hodov kockou")
abline(h = 1/6, lty = 2, lwd = 2)
plot(cumsum(hod == 6)/seq_along(hod), type = "l", log = "x",
     col = farby[3], xlab = "pocet hodov (logaritmicka os)",
     ylab = "podiel sestiek", main = "stabilizacia relativnej pocetnosti")
abline(h = 1/6, lty = 2)
par(nastavenie)
```

</details>

#### Pravdepodobnostná funkcia, hustota a teoretická CDF

Diskrétny graf zobrazuje pravdepodobnosti maxima dvoch kociek. Pri spojitom rovnomernom rozdelení je hustota na intervale konštantná a CDF ukazuje, ako sa pravdepodobnosť nahromadí po hranicu na osi x. [Doplnená ukážka podľa prednášky 1](prednasky/sadr_1.pdf#page=24) · [Graf CDF v cvičení 6](cvicenia/README.md#tyzden-6)

![Pravdepodobnostná funkcia, hustota a teoretická CDF](cvicenia/obrazky/01_rozdelenia.png)

<details>
<summary>Kód v R</summary>

```r
farby <- viridisLite::viridis(6, begin = 0.12, end = 0.82)
nastavenie <- par(mfrow = c(1, 3), mar = c(4, 4, 3, 1))
k <- 1:6
barplot((2*k - 1)/36, names.arg = k, col = farby[3],
        xlab = "maximum dvoch kociek", ylab = "P(X = k)", main = "pravdepodobnost")
curve(dunif(x), from = -0.2, to = 1.2, col = farby[3], lwd = 2,
      xlab = "x", ylab = "hustota", main = "hustota U(0, 1)")
curve(punif(x), from = -0.2, to = 1.2, col = farby[3], lwd = 2,
      xlab = "x", ylab = "P(X <= x)", main = "CDF U(0, 1)")
par(nastavenie)
```

</details>

### Opisná štatistika a EDA

[Prednáška 2](prednasky/sadr_2.pdf#page=23) · [Cvičenie 2](cvicenia/README.md#tyzden-2)

#### Histogram, boxplot, husľový graf a empirická CDF

Štyri pohľady na príjmy. Histogram zobrazuje počet osôb v intervaloch, boxplot kvartily, husľový graf odhad hustoty a empirická CDF podiel príjmov pod zadanou hranicou. [Generátor grafov cvičení](cvicenia/obrazky/generovat_grafy.R)

![Histogram, boxplot, husľový graf a empirická CDF](cvicenia/obrazky/02_eda.png)

<details>
<summary>Kód v R</summary>

```r
farby <- viridisLite::viridis(6, begin = 0.12, end = 0.82)
data <- as.data.frame(readxl::read_xlsx("cvicenia/01/data/data_vyuka.xlsx"))
prijmy <- na.omit(data[c("mprij", "pohlavie", "vzdelanie")])
plat <- prijmy$mprij
nastavenie <- par(mfrow = c(2,2), mar = c(4,4,3,1))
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
par(nastavenie)
```

</details>

#### Jitter a skupinový boxplot

Vodorovný posun odkrýva prekrývajúce sa body v každej skupine vzdelania. Zvislá poloha stále zodpovedá príjmu. [Generátor grafov cvičení](cvicenia/obrazky/generovat_grafy.R)

![Jitter a skupinový boxplot](cvicenia/obrazky/02_jitter.png)

<details>
<summary>Kód v R</summary>

```r
data <- as.data.frame(readxl::read_xlsx("cvicenia/01/data/data_vyuka.xlsx"))
prijmy <- na.omit(data[c("mprij", "pohlavie", "vzdelanie")])
plat <- prijmy$mprij
library(ggplot2)

graf <- ggplot(prijmy, aes(factor(vzdelanie), mprij, color = factor(vzdelanie))) +
  geom_boxplot(outlier.shape = NA, width = 0.45, color = "grey45") +
  geom_jitter(size = 2.3,
              position = position_jitter(width = 0.12, height = 0, seed = 2026)) +
  scale_color_viridis_d(begin = 0.1, end = 0.75, guide = "none") +
  labs(title = "jednotlive prijmy aj suhrn skupiny", x = "kod vzdelania",
       y = "mesacny prijem (eur)") +
  theme_minimal(base_size = 13)
print(graf)
```

</details>

#### Panelové boxploty podľa skupiny

Každý panel zobrazuje inú skupinu pohlavia a na spoločnej stupnici porovnáva príjmy podľa vzdelania. [Variant z prednášky 2](prednasky/sadr_2.pdf#page=23) na [dátach cvičenia 2](cvicenia/README.md#tyzden-2)

![Panelové boxploty podľa skupiny](cvicenia/obrazky/02_panelove_boxploty.png)

<details>
<summary>Kód v R</summary>

```r
data <- as.data.frame(readxl::read_xlsx("cvicenia/01/data/data_vyuka.xlsx"))
prijmy <- na.omit(data[c("mprij", "pohlavie", "vzdelanie")])
plat <- prijmy$mprij
prijmy$skupina <- factor(prijmy$pohlavie)
graf <- lattice::bwplot(mprij ~ factor(vzdelanie) | skupina, data = prijmy,
                        layout = c(2, 1), xlab = "kod vzdelania",
                        ylab = "mesacny prijem (eur)")
print(graf)
```

</details>

#### Hustoty pri rôznej šikmosti a špicatosti

Vľavo je vidieť, na ktorej strane má rozdelenie dlhší chvost. Vpravo majú rozdelenia rovnaký priemer aj rozptyl, ale odlišné chvosty. Špicatosť závisí od štvrtého momentu a nedá sa určiť iba z výšky vrcholu. [Doplnené krivky podľa prednášky 2](prednasky/sadr_2.pdf#page=21) · [Vykreslenie hustoty v cvičení 4](cvicenia/04/SADR4.R)

![Hustoty rozdelení s odlišnou šikmosťou a špicatosťou](cvicenia/obrazky/02_tvar_hustoty.png)

<details>
<summary>Kód v R</summary>

```r
farby <- viridisLite::viridis(6, begin = 0.12, end = 0.82)
nastavenie <- par(mfrow = c(1, 2), mar = c(4, 4, 3, 1))
curve(dnorm(x), -5, 5, ylim = c(0, 0.5), main = "sikmost",
      xlab = "x", ylab = "hustota", col = farby[1], lwd = 2)
curve(2*dgamma(4 + 2*x, shape = 4), add = TRUE, col = farby[3], lwd = 2, lty = 2)
curve(2*dgamma(4 - 2*x, shape = 4), add = TRUE, col = farby[5], lwd = 2, lty = 3)
legend("topright", c("symetria", "kladna sikmost", "zaporna sikmost"),
       col = farby[c(1, 3, 5)], lty = 1:3, lwd = 2, bty = "n", cex = 0.8)
curve(dnorm(x), -5, 5, ylim = c(0, 0.57), main = "spicatost",
      xlab = "x", ylab = "hustota", col = farby[1], lwd = 2)
curve(dunif(x, -sqrt(3), sqrt(3)), add = TRUE, col = farby[3], lwd = 2, lty = 2)
curve(dt(x / sqrt(3/5), df = 5) / sqrt(3/5), add = TRUE,
      col = farby[5], lwd = 2, lty = 3)
legend("topright", c("normalne", "rovnomerne", "Studentovo t"),
       col = farby[c(1, 3, 5)], lty = 1:3, lwd = 2, bty = "n", cex = 0.8)
par(nastavenie)
```

</details>

### Odhady a bootstrap

[Prednáška 3](prednasky/sadr_3.pdf#page=11) · [Cvičenie 3](cvicenia/README.md#tyzden-3)

#### Intervalový graf a pokrytie pri opakovaných výberoch

Úsečky sú intervaly spoľahlivosti. Vpravo je každý riadok jeden simulovaný výber a červená označuje intervaly, ktoré nepokrývajú skutočný priemer 3. [Generátor grafov cvičení](cvicenia/obrazky/generovat_grafy.R)

![Intervalový graf a pokrytie pri opakovaných výberoch](cvicenia/obrazky/03_intervaly.png)

<details>
<summary>Kód v R</summary>

```r
farby <- viridisLite::viridis(6, begin = 0.12, end = 0.82)
cas <- c(48,55,51,62,53,58,60,50,49,57,52,61,54,56,59,53,50,58,55,53)
set.seed(2026)
intervaly <- matrix(NA_real_, nrow = 60, ncol = 2)
for (i in 1:60) intervaly[i,] <- stats::t.test(rnorm(30, mean = 3, sd = 1))$conf.int
pokryva <- intervaly[,1] <= 3 & intervaly[,2] >= 3
nastavenie <- par(mfrow = c(1,2), mar = c(4,4,3,1))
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
par(nastavenie)
```

</details>

#### Histogram bootstrapových odhadov

Vľavo je pôvodná vzorka, vpravo rozdelenie priemerov prevzorkovaných výberov. Prerušované čiary označujú hranice percentilového intervalu. [Generátor grafov cvičení](cvicenia/obrazky/generovat_grafy.R)

![Histogram bootstrapových odhadov](cvicenia/obrazky/03_bootstrap.png)

<details>
<summary>Kód v R</summary>

```r
farby <- viridisLite::viridis(6, begin = 0.12, end = 0.82)
set.seed(2026)
x <- c(2,2,3,4,5,11,3,12,15,21)
boot_priemery <- numeric(10000)
for (i in seq_along(boot_priemery)) boot_priemery[i] <- mean(sample(x, length(x), replace = TRUE))
is_boot <- quantile(boot_priemery, c(0.025,0.975))
nastavenie <- par(mfrow = c(1,2), mar = c(4,4,3,1))
hist(x, col = farby[3], border = "white", main = "povodne merania (n = 10)",
     xlab = "hodnota merania", ylab = "pocet")
hist(boot_priemery, breaks = 40, col = farby[4], border = "white",
     main = "10 000 bootstrapovych priemerov", xlab = "priemer prevzorkovaneho vyberu", ylab = "pocet")
abline(v = is_boot, col = farby[1], lwd = 2, lty = 2)
abline(v = mean(x), col = farby[6], lwd = 2)
par(nastavenie)
```

</details>

### Testovanie hypotéz

[Prednáška 4](prednasky/sadr_4.pdf#page=12) · [Cvičenie 4](cvicenia/README.md#tyzden-4)

#### Normálny Q-Q graf a chvosty z-testu

Q-Q graf porovnáva pozorované časy s normálnymi kvantilmi. Vyfarbené chvosty pod hustotou predstavujú obojstrannú p-hodnotu. [Generátor grafov cvičení](cvicenia/obrazky/generovat_grafy.R)

![Normálny Q-Q graf a chvosty z-testu](cvicenia/obrazky/04_testy.png)

<details>
<summary>Kód v R</summary>

```r
farby <- viridisLite::viridis(6, begin = 0.12, end = 0.82)
cas <- c(48,55,51,62,53,58,60,50,49,57,52,61,54,56,59,53,50,58,55,53)
nastavenie <- par(mfrow = c(1,2), mar = c(4,4,3,1))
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
par(nastavenie)
```

</details>

#### Hustoty normálneho, Studentovho, chí-kvadrát a F-rozdelenia

Výška krivky je hustota. Tvar Studentovho, chí-kvadrát a F-rozdelenia závisí od stupňov voľnosti. [Doplnená ukážka podľa grafov v prednáškach 3](prednasky/sadr_3.pdf#page=15) [a 4](prednasky/sadr_4.pdf#page=24) s vykreslením kriviek z [cvičenia 4](cvicenia/04/SADR4.R)

![Hustoty normálneho, Studentovho, chí-kvadrát a F-rozdelenia](cvicenia/obrazky/04_hustoty_testov.png)

<details>
<summary>Kód v R</summary>

```r
farby <- viridisLite::viridis(6, begin = 0.12, end = 0.82)
nastavenie <- par(mfrow = c(2, 2), mar = c(4, 4, 3, 1))
curve(dnorm(x), -4, 4, main = "standardne normalne rozdelenie",
      xlab = "z", ylab = "hustota", col = farby[3], lwd = 2)
curve(dt(x, df = 5), -4, 4, main = "Studentovo t (5 stupnov volnosti)",
      xlab = "t", ylab = "hustota", col = farby[3], lwd = 2)
curve(dchisq(x, df = 6), 0, 22, main = "chi-kvadrat (6 stupnov volnosti)",
      xlab = "x", ylab = "hustota", col = farby[3], lwd = 2)
curve(df(x, df1 = 4, df2 = 10), 0, 6, ylim = c(0, 0.9),
      main = "F-rozdelenie", xlab = "F", ylab = "hustota", col = farby[3], lwd = 2)
curve(df(x, df1 = 10, df2 = 20), add = TRUE, col = farby[5], lwd = 2, lty = 2)
legend("topright", c("F(4, 10)", "F(10, 20)"), col = farby[c(3, 5)],
       lwd = 2, lty = 1:2, bty = "n")
par(nastavenie)
```

</details>

#### Párový graf pred a po a boxplot rozdielov

Každá čiara pripája dve merania toho istého žiaka. Boxplot a body zachytávajú rozdiely v sekundách. [Generátor grafov cvičení](cvicenia/obrazky/generovat_grafy.R)

![Párový graf pred a po a boxplot rozdielov](cvicenia/obrazky/04_pary.png)

<details>
<summary>Kód v R</summary>

```r
farby <- viridisLite::viridis(6, begin = 0.12, end = 0.82)
pred <- c(87,61,98,90,93,74,83,72,81,75,83)
po <- c(50,45,79,90,88,65,52,79,84,61,52)
nastavenie <- par(mfrow = c(1,2), mar = c(4,4,3,1))
matplot(rbind(pred,po), type = "b", col = farby[3], lty = 1, pch = 19, xaxt = "n",
        xlab = "stav", ylab = "cas riesenia (s)", main = "rovnaki ziaci pred a po")
axis(1, at = 1:2, labels = c("pred", "po"))
boxplot(pred-po, col = farby[3], ylab = "pred - po (s)", main = "testujeme rozdiely v paroch")
stripchart(pred-po, method = "jitter", vertical = TRUE, add = TRUE, pch = 19, col = farby[1])
abline(h = 0, lty = 2)
par(nastavenie)
```

</details>

### ANOVA a porovnanie skupín

[Prednáška 5](prednasky/sadr_5.pdf#page=20) · [Cvičenie 5](cvicenia/README.md#tyzden-5)

#### Skupinový boxplot a Tukeyho intervaly

Boxploty ukazujú príjmy podľa vzdelania. Tukeyho graf zobrazuje intervaly pre rozdiely priemerov medzi dvojicami skupín. [Generátor grafov cvičení](cvicenia/obrazky/generovat_grafy.R)

![Skupinový boxplot a Tukeyho intervaly](cvicenia/obrazky/05_anova.png)

<details>
<summary>Kód v R</summary>

```r
farby <- viridisLite::viridis(6, begin = 0.12, end = 0.82)
data <- as.data.frame(readxl::read_xlsx("cvicenia/01/data/data_vyuka.xlsx"))
prijmy <- na.omit(data[c("mprij", "pohlavie", "vzdelanie")])
plat <- prijmy$mprij
prijmy$vzdelanie <- factor(prijmy$vzdelanie)
model <- aov(mprij ~ vzdelanie, data = prijmy)
nastavenie <- par(mfrow = c(1,2), mar = c(5,5,3,1))
boxplot(mprij ~ vzdelanie, data = prijmy, col = farby[c(2,3,5)],
        xlab = "kod vzdelania", ylab = "mesacny prijem (eur)", main = "tri skupiny prijmov")
plot(TukeyHSD(model), las = 1, col = farby[2])
par(nastavenie)
```

</details>

#### Husľové grafy, priemery a ich intervaly

Šírka huslí vyjadruje hustotu príjmov. Body a úsečky zobrazujú skupinové priemery a 95 % t-intervaly. [Kombinácia grafov z cvičenia 2](cvicenia/README.md#tyzden-2) [a cvičenia 3](cvicenia/README.md#tyzden-3) podľa [prednášky 5](prednasky/sadr_5.pdf#page=20)

![Husľové grafy, priemery a ich intervaly](cvicenia/obrazky/05_skupinove_intervaly.png)

<details>
<summary>Kód v R</summary>

```r
farby <- viridisLite::viridis(6, begin = 0.12, end = 0.82)
data <- as.data.frame(readxl::read_xlsx("cvicenia/01/data/data_vyuka.xlsx"))
prijmy <- na.omit(data[c("mprij", "pohlavie", "vzdelanie")])
plat <- prijmy$mprij
prijmy$vzdelanie <- factor(prijmy$vzdelanie)
skupiny <- split(prijmy$mprij, prijmy$vzdelanie)
priemery <- vapply(skupiny, mean, numeric(1))
intervaly <- vapply(skupiny, function(x) t.test(x)$conf.int, numeric(2))
vioplot::vioplot(mprij ~ vzdelanie, data = prijmy, col = farby[c(4, 5, 6)],
                 drawRect = FALSE, xlab = "kod vzdelania",
                 ylab = "mesacny prijem (eur)")
pozicie <- seq_along(priemery)
arrows(pozicie, intervaly[1, ], pozicie, intervaly[2, ],
       angle = 90, code = 3, length = 0.08, lwd = 2)
points(pozicie, priemery, pch = 21, bg = "white")
```

</details>

#### Boxploty skupín s odlišným rozptylom

Boxploty cholesterolu umožňujú porovnať polohu a variabilitu v diétnych skupinách. [Generátor grafov cvičení](cvicenia/obrazky/generovat_grafy.R)

![Boxploty skupín s odlišným rozptylom](cvicenia/obrazky/05_welch.png)

<details>
<summary>Kód v R</summary>

```r
farby <- viridisLite::viridis(6, begin = 0.12, end = 0.82)
cholesterol <- as.data.frame(readxl::read_xlsx("cvicenia/05/cholesterol.xlsx"))
boxplot(Cholesterol ~ Dieta, data = cholesterol, col = farby[c(2,3,5)],
        xlab = "typ diety", ylab = "cholesterol (jednotka v subore neuvedena)",
        main = "porovnanie skupin s roznou variabilitou")
```

</details>

#### Interakčný graf

Body sú skupinové priemery. Sklony čiar ukazujú, ako sa rozdiel medzi latenciami mení podľa typu rozhrania. [Generátor grafov cvičení](cvicenia/obrazky/generovat_grafy.R)

![Interakčný graf](cvicenia/obrazky/05_interakcie.png)

<details>
<summary>Kód v R</summary>

```r
farby <- viridisLite::viridis(6, begin = 0.12, end = 0.82)
interakcie <- as.data.frame(readxl::read_xlsx("cvicenia/05/anova_interakcie.xlsx"))
interakcie$latencia <- factor(interakcie$latencia, levels = c("Nízka", "Vysoká"),
                             labels = c("nizka", "vysoka"))
interakcie$ui <- factor(interakcie$ui, levels = c("Jednoduché", "Zložité"),
                       labels = c("jednoduche", "zlozite"))
interaction.plot(interakcie$latencia, interakcie$ui, interakcie$cas, fun = mean,
                 type = "b", col = farby[c(2,5)], pch = c(19,17), lwd = 3,
                 trace.label = "typ ui", xlab = "latencia siete",
                 ylab = "priemerny cas dokoncenia (s)",
                 main = "zavisi dopad latencie od rozhrania?")
```

</details>

#### Rezíduá ANOVA oproti odhadom a ich Q-Q graf

Prvý panel zobrazuje odchýlky od odhadnutých skupinových priemerov. Druhý porovnáva kvantily rezíduí s normálnymi kvantilmi. [Generátor grafov cvičení](cvicenia/obrazky/generovat_grafy.R)

![Rezíduá ANOVA oproti odhadom a ich Q-Q graf](cvicenia/obrazky/05_diagnostika.png)

<details>
<summary>Kód v R</summary>

```r
farby <- viridisLite::viridis(6, begin = 0.12, end = 0.82)
data <- as.data.frame(readxl::read_xlsx("cvicenia/01/data/data_vyuka.xlsx"))
prijmy <- na.omit(data[c("mprij", "pohlavie", "vzdelanie")])
plat <- prijmy$mprij
prijmy$vzdelanie <- factor(prijmy$vzdelanie)
model <- aov(mprij ~ vzdelanie, data = prijmy)
nastavenie <- par(mfrow = c(1,2), mar = c(4,4,3,1))
plot(fitted(model), residuals(model), pch = 19, col = farby[3],
     xlab = "predikovany prijem (eur)", ylab = "reziduum (eur)", main = "rezidua proti predikcii")
abline(h = 0, lty = 2)
qqnorm(residuals(model), pch = 19, col = farby[3], main = "Q-Q graf rezidui")
qqline(residuals(model), col = farby[1], lwd = 2)
par(nastavenie)
```

</details>

### Testy dobrej zhody

[Prednáška 6](prednasky/sadr_6.pdf#page=22) · [Cvičenie 6](cvicenia/README.md#tyzden-6)

#### Pozorované a očakávané početnosti

Čiarkovaná čiara označuje očakávaných 100 hodov v každej triede. Stĺpce vpravo sú príspevky tried k chí-kvadrát štatistike. [Generátor grafov cvičení](cvicenia/obrazky/generovat_grafy.R)

![Pozorované a očakávané početnosti](cvicenia/obrazky/06_pocetnosti.png)

<details>
<summary>Kód v R</summary>

```r
farby <- viridisLite::viridis(6, begin = 0.12, end = 0.82)
pocetnosti <- c(122, 61, 98, 115, 79, 125)
prispevky <- (pocetnosti - 100)^2/100
nastavenie <- par(mfrow = c(1,2), mar = c(4,4,3,1))
barplot(pocetnosti, names.arg = 1:6, col = farby[3], ylim = c(0,140),
        main = "600 hodov: ocakavame 100 v kazdej triede",
        xlab = "hodnota na kocke", ylab = "pozorovany pocet")
abline(h = 100, col = farby[1], lwd = 2, lty = 2)
barplot(prispevky, names.arg = 1:6, col = farby[5],
        main = "ktore triedy prispievaju k nesuladu?",
        xlab = "hodnota na kocke", ylab = "prispevok (O - E)^2 / E")
par(nastavenie)
```

</details>

#### Empirická a teoretická CDF pri K–S teste

Červená úsečka označuje najväčšiu zvislú vzdialenosť empirickej CDF od teoretickej CDF. [Generátor grafov cvičení](cvicenia/obrazky/generovat_grafy.R)

![Empirická a teoretická CDF pri K–S teste](cvicenia/obrazky/06_cdf.png)

<details>
<summary>Kód v R</summary>

```r
farby <- viridisLite::viridis(6, begin = 0.12, end = 0.82)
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
par(mar = c(4,4,3,1))
plot(ecdf(vzorka), col = farby[3], lwd = 2, verticals = TRUE,
     main = "K-S: najvacsia zvisla vzdialenost od modelu",
     xlab = "hodnota", ylab = "podiel merani <= x", xlim = c(0,1))
curve(punif(x), add = TRUE, col = farby[1], lwd = 2, lty = 2)
segments(vzorka[bod], vzorka[bod], vzorka[bod], hranica, col = "#C44E52", lwd = 4)
legend("topleft", c("empiricka CDF", "model U(0,1)", "maximalna vzdialenost D"),
       col = c(farby[3], farby[1], "#C44E52"), lty = c(1,2,1), lwd = c(2,2,4), bty = "n")
```

</details>

#### Q-Q grafy pri diagnostike rozdelenia

Rovnomerný výber má oproti normálnemu kratšie chvosty a exponenciálny výber vybočuje v dôsledku asymetrie. [Generátor grafov cvičení](cvicenia/obrazky/generovat_grafy.R)

![Q-Q grafy pri diagnostike rozdelenia](cvicenia/obrazky/06_normalita.png)

<details>
<summary>Kód v R</summary>

```r
farby <- viridisLite::viridis(6, begin = 0.12, end = 0.82)
set.seed(2026)
normalne <- rnorm(120)
rovnomerne <- runif(120)
exponencialne <- rexp(120)
nastavenie <- par(mfrow = c(1,3), mar = c(4,4,3,1))
qqnorm(normalne, pch = 19, col = farby[3], main = "normalny vyber",
       xlab = "teoreticky normalny kvantil", ylab = "vyberovy kvantil")
qqline(normalne, lwd = 2, col = farby[1])
qqnorm(rovnomerne, pch = 19, col = farby[3], main = "rovnomerny: kratsie chvosty",
       xlab = "teoreticky normalny kvantil", ylab = "vyberovy kvantil")
qqline(rovnomerne, lwd = 2, col = farby[1])
qqnorm(exponencialne, pch = 19, col = farby[3], main = "exponencialny: asymetria",
       xlab = "teoreticky normalny kvantil", ylab = "vyberovy kvantil")
qqline(exponencialne, lwd = 2, col = farby[1])
par(nastavenie)
```

</details>

#### Histogram s modelovou hustotou a súhrn dobrej zhody

EnvStats vykreslí histogram s exponenciálnou hustotou, empirickú a modelovú CDF, Q-Q graf a výsledok testu. Parameter sa odhaduje z tých istých životností, takže štandardná p-hodnota K–S testu je v tomto príklade konzervatívna. [Dáta z cvičenia 6](cvicenia/06/SADR6.R) · [Grafy EnvStats v prednáške](prednasky/sadr_6.pdf#page=24)

![Histogram s modelovou hustotou a súhrn dobrej zhody](cvicenia/obrazky/06_suhrn_zhody.png)

<details>
<summary>Kód v R</summary>

```r
zivotnost <- c(4996, 976, 294, 7302, 2420, 1006, 7654, 2973, 320, 3169,
                3994, 3989, 2689, 2215, 391, 4966, 1959, 9167, 5365, 2377)
vysledok <- EnvStats::gofTest(zivotnost, distribution = "exp", test = "ks")
plot(vysledok, plot.type = "Summary")
```

</details>

#### Histogram s dvoma hustotami a odchýlky CDF

Naľavo histogram životností porovnáva normálnu a lognormálnu hustotu. V strede je pri simulovanej vzorke vyfarbený rozdiel medzi empirickou a teoretickou CDF. Vpravo vidno bodové príspevky k štatistikám Craméra–von Misesa a Andersona–Darlinga. Druhá miera váži odchýlky na krajoch CDF silnejšie. [Doplnené ukážky podľa prednášky 6](prednasky/sadr_6.pdf#page=20) · [Životnosti z cvičenia 6](cvicenia/06/SADR6.R) · [Empirická CDF v R](cvicenia/README.md#tyzden-6)

![Histogram s dvoma modelovými hustotami, rozdiel CDF a porovnanie bodových príspevkov](cvicenia/obrazky/06_odchylky_cdf.png)

<details>
<summary>Kód v R</summary>

```r
farby <- viridisLite::viridis(6, begin = 0.12, end = 0.82)
zivotnost <- c(4996, 976, 294, 7302, 2420, 1006, 7654, 2973, 320, 3169,
                3994, 3989, 2689, 2215, 391, 4966, 1959, 9167, 5365, 2377)
nastavenie <- par(mfrow = c(1, 3), mar = c(4, 4.5, 3, 1))
hist(zivotnost, probability = TRUE, ylim = c(0, 0.00031), col = farby[5],
     main = "histogram a hustoty", xlab = "zivotnost", ylab = "hustota")
curve(dnorm(x, mean(zivotnost), sd(zivotnost)), add = TRUE, col = farby[1], lwd = 2)
curve(dlnorm(x, mean(log(zivotnost)), sd(log(zivotnost))), add = TRUE,
      col = "firebrick", lwd = 2, lty = 2)
legend("topright", c("normalna", "lognormalna"), col = c(farby[1], "firebrick"),
       lty = 1:2, lwd = 2, bty = "n", cex = 0.8)

set.seed(2026)
vzorka <- rexp(120) - 1
p <- ppoints(400)
q <- qnorm(p)
empiricka <- ecdf(vzorka)
odchylka <- empiricka(q) - p
plot(empiricka, xlim = range(q), verticals = TRUE, do.points = FALSE,
     xlab = "x", ylab = "F(x)", col = farby[3], main = "odchylka dvoch CDF")
polygon(c(q, rev(q)), c(empiricka(q), rev(p)), border = NA,
        col = adjustcolor(farby[3], alpha.f = 0.28))
curve(pnorm(x), add = TRUE, col = farby[1], lty = 2, lwd = 2)

nesulad <- odchylka^2
vazeny <- nesulad / (p*(1-p))
plot(p, vazeny, type = "l", col = "firebrick", lwd = 2,
     main = "vazenie odchylok", xlab = "teoreticka CDF", ylab = "bodovy prispevok")
lines(p, nesulad, col = farby[1], lwd = 2)
legend("topright", c("Anderson-Darling", "Cramer-von Mises"),
       col = c("firebrick", farby[1]), lty = 1, lwd = 2, bty = "n", cex = 0.8)
par(nastavenie)
```

</details>

### Korelačná analýza

[Prednáška 8](prednasky/sadr_8.pdf#page=5) · [Cvičenie 8](cvicenia/README.md#tyzden-8)

#### Plocha združenej hustoty a distribučnej funkcie

Obe plochy používajú nezávislé štandardné normálne veličiny. Združená CDF rastie smerom k pravému hornému rohu, kde zahŕňa veľkú časť pravdepodobnosti. [Doplnená ukážka podľa obrázkov z prednášky 8](prednasky/sadr_8.pdf#page=5)

![Plocha združenej hustoty a distribučnej funkcie](cvicenia/obrazky/08_zdruzene_rozdelenie.png)

<details>
<summary>Kód v R</summary>

```r
farby <- viridisLite::viridis(6, begin = 0.12, end = 0.82)
os <- seq(-3, 3, length.out = 45)
hustota <- outer(dnorm(os), dnorm(os))
distribucia <- outer(pnorm(os), pnorm(os))
nastavenie <- par(mfrow = c(1, 2), mar = c(2, 2, 3, 1))
persp(os, os, hustota, xlab = "x", ylab = "y", zlab = "hustota",
      main = "zdruzena hustota", theta = 35, phi = 24, col = farby[5], ticktype = "detailed")
persp(os, os, distribucia, xlab = "x", ylab = "y", zlab = "F(x, y)",
      main = "zdruzena CDF", theta = 35, phi = 24, col = farby[5], ticktype = "detailed")
par(nastavenie)
```

</details>

#### Bodový graf s regresnou priamkou a koreláciou

Každý bod je dvojica veľkosti súboru v MB a času spracovania v ms. Pás ukazuje bodovú neistotu odhadu priemernej odpovede. [Príkaz ggscatter z cvičenia 8](cvicenia/08/SADR8.R#L33)

![Bodový graf s regresnou priamkou a koreláciou](cvicenia/obrazky/08_bodovy_graf.png)

<details>
<summary>Kód v R</summary>

```r
x <- c(1, 2, 4, 5, 8)
y <- c(10, 12, 15, 18, 25)
data1 <- data.frame(x, y)
graf <- ggpubr::ggscatter(data1, x = "x", y = "y", add = "reg.line",
                         conf.int = TRUE, cor.coef = TRUE, cor.method = "pearson",
                         xlab = "velkost (MB)", ylab = "cas (ms)")
print(graf)
```

</details>

#### Bodové grafy rôznych typov závislosti

Bodové oblaky ukazujú nezávislosť, lineárny vzťah a nemonotónnu parabolu. Tvar posledného grafu je viditeľný aj pri slabej Pearsonovej korelácii. [Príklady z cvičenia 8](cvicenia/08/SADR8.R#L52)

![Bodové grafy rôznych typov závislosti](cvicenia/obrazky/08_tvary_zavislosti.png)

<details>
<summary>Kód v R</summary>

```r
farby <- viridisLite::viridis(6, begin = 0.12, end = 0.82)
set.seed(2026)
x_nez <- rnorm(100, 2, 4)
y_nez <- rnorm(100, 1, 1)
x_lin <- 1:100 + x_nez
y_lin <- 2 + 3*x_lin + rnorm(100, 2, 9)
x_nelin <- runif(200, -10, 10)
y_nelin <- x_nelin^2 + rnorm(200, 0, 5)
nastavenie <- par(mfrow = c(1, 3), mar = c(4, 4, 3, 1))
plot(x_nez, y_nez, pch = 19, col = farby[3], xlab = "x", ylab = "y",
     main = "nezavisle data")
plot(x_lin, y_lin, pch = 19, col = farby[3], xlab = "x", ylab = "y",
     main = "linearny vztah")
plot(x_nelin, y_nelin, pch = 19, col = farby[3], xlab = "x", ylab = "y",
     main = "parabola")
par(nastavenie)
```

</details>

#### Korelačná matica s kruhmi a hodnotami

Farba kruhu vyjadruje znamienko a veľkosť jeho plochy silu korelácie. Dolný trojuholník uvádza koeficienty. [Príkaz corrplot.mixed z cvičenia 10](cvicenia/10/SADR10.html) na [dátach z prednášky 8](prednasky/sadr_8.pdf#page=31)

![Korelačná matica s kruhmi a hodnotami](cvicenia/obrazky/08_korelogram.png)

<details>
<summary>Kód v R</summary>

```r
auta <- mtcars[c("mpg", "disp", "hp", "wt", "qsec")]
corrplot::corrplot.mixed(cor(auta), upper = "circle", lower = "number",
                        tl.pos = "lt", tl.col = "black")
```

</details>

#### Matica bodových grafov pairs

Každý panel mimo diagonály zobrazuje jednu dvojicu premenných, preto sa dá skontrolovať viac vzťahov naraz. [Príkaz pairs z cvičenia 10](cvicenia/10/SADR10.html) na [dátach z prednášky 8](prednasky/sadr_8.pdf#page=32)

![Matica bodových grafov pairs](cvicenia/obrazky/08_pairs.png)

<details>
<summary>Kód v R</summary>

```r
auta <- mtcars[c("mpg", "disp", "hp", "wt")]
pairs(auta, pch = 16, col = "darkblue")
```

</details>

#### Rozšírená matica typu ggpairs

V hornom trojuholníku sú korelácie, v dolnom bodové grafy a na diagonále odhady hustoty. Prvý variant používa funkciu z prednášky pri dostupnom balíku GGally. Základný variant vykreslí tie isté typy panelov. [Prednáška 8](prednasky/sadr_8.pdf#page=33) · [Doplnenie matice z cvičenia 10](cvicenia/10/SADR10.html)

![Rozšírená matica typu ggpairs](cvicenia/obrazky/08_ggpairs.png)

<details>
<summary>Kód v R</summary>

```r
auta <- mtcars[c("mpg", "disp", "hp")]
if (requireNamespace("GGally", quietly = TRUE)) {
  print(GGally::ggpairs(auta))
} else {
  pairs(auta, pch = 16, col = "steelblue", label.pos = 0.88,
        upper.panel = function(x, y, ...) {
          hranice <- par("usr")
          par(usr = c(0, 1, 0, 1))
          text(0.5, 0.5, sprintf("r = %.2f", cor(x, y)), cex = 1.4)
          par(usr = hranice)
        },
        diag.panel = function(x, ...) {
          hranice <- par("usr")
          par(usr = c(hranice[1:2], 0, 1))
          hustota <- density(x, from = hranice[1], to = hranice[2])
          lines(hustota$x, hustota$y / max(hustota$y) * 0.7,
                col = "steelblue", lwd = 2)
          par(usr = hranice)
        })
}
```

</details>

### Lineárna regresia

[Prednáška 9](prednasky/sadr_9.pdf#page=16) · [Cvičenie 9](cvicenia/README.md#tyzden-9)

#### Regresná priamka a pásy pre priemer a predikciu

Plná čiara je odhad priemerného času spracovania. Modrá označuje bodové intervaly pre priemer a červená predikčné intervaly pre jeden nový beh. [Kód z cvičenia 9](cvicenia/README.md#tyzden-9)

![Regresná priamka a pásy pre priemer a predikciu](cvicenia/obrazky/09_regresne_pasy.png)

<details>
<summary>Kód v R</summary>

```r
merania <- data.frame(velkost = c(1, 2, 4, 5, 8),
                      cas = c(10, 12, 15, 18, 25))
model <- lm(cas ~ velkost, data = merania)
mriezka <- data.frame(velkost = seq(1, 8, length.out = 100))
pre_priemer <- predict(model, mriezka, interval = "confidence")
pre_bezanie <- predict(model, mriezka, interval = "prediction")
plot(cas ~ velkost, data = merania, pch = 19, ylim = range(pre_bezanie),
     xlab = "velkost (MB)", ylab = "cas (ms)")
abline(model)
matlines(mriezka$velkost, pre_priemer[, c("lwr", "upr")],
         lty = 2, col = "steelblue")
matlines(mriezka$velkost, pre_bezanie[, c("lwr", "upr")],
         lty = 3, col = "firebrick")
legend("topleft", c("priemer", "novy beh"), lty = c(2, 3),
       col = c("steelblue", "firebrick"), bty = "n")
```

</details>

#### Časový graf viacerých veličín

Tri čiary ukazujú vývoj ozónu, teploty a vetra v júli v dátach airquality. Veličiny sú štandardizované na spoločnú os. Ide o ilustračný príklad rovnakého typu grafu, aký je na slajde o londýnskom smogu. [Graf londýnskeho smogu v prednáške 9](prednasky/sadr_9.pdf#page=22) · [Príkaz matplot z cvičenia 10](cvicenia/10/SADR10.html#analyza-rezidui)

![Časový graf viacerých veličín](cvicenia/obrazky/09_casovy_graf.png)

<details>
<summary>Kód v R</summary>

```r
farby <- viridisLite::viridis(6, begin = 0.12, end = 0.82)
jul <- subset(airquality, Month == 7)
merania <- scale(jul[c("Ozone", "Temp", "Wind")])
matplot(jul$Day, merania, type = "b", lty = 1, pch = c(16, 17, 15),
        col = farby[c(1, 3, 5)], xlab = "julovy den", ylab = "standardizovana hodnota")
legend("topleft", c("ozon", "teplota", "vietor"), lty = 1, pch = c(16, 17, 15),
       col = farby[c(1, 3, 5)], bty = "n")
```

</details>

### Diagnostika regresie

[Prednáška 10](prednasky/sadr_10.pdf#page=28) · [Cvičenie 10](cvicenia/README.md#tyzden-10)

#### Šesť diagnostických grafov lineárneho modelu

Panely zobrazujú rezíduá proti odhadom, normálny Q-Q, Scale–Location, Cookovu vzdialenosť podľa riadka, rezíduá proti páke a Cookovu vzdialenosť proti upravenej páke. [Príkaz plot s which = 1:6 z exportu cvičenia 10](cvicenia/10/SADR10.html#analyza-rezidui) na [modeli pre budovy](cvicenia/README.md#tyzden-10)

![Šesť diagnostických grafov lineárneho modelu](cvicenia/obrazky/10_regresna_diagnostika.png)

<details>
<summary>Kód v R</summary>

```r
budovy <- as.data.frame(readxl::read_excel(
  "zadania/08/energy_efficiency/ENB2012_data.xlsx", range = "A1:J769"
))
budovy <- budovy[385:768, ]
budovy$orientacia <- factor(budovy$X6)
budovy$rozlozenie <- factor(budovy$X8)
regresia <- lm(Y2 ~ X5 + X7 + orientacia + rozlozenie, data = budovy)
nastavenie <- par(mfrow = c(2, 3), mar = c(4.5, 4.5, 3, 1))
plot(regresia, which = 1:6)
par(nastavenie)
```

</details>

#### Rezíduá proti prediktoru

Boxploty porovnávajú chyby modelu podľa výšky budovy. Širšie rozdelenie ukazuje väčšie chyby odhadu pre danú výšku. [Doplnený boxplot z cvičenia](cvicenia/README.md#tyzden-2) pre [model budov](cvicenia/README.md#tyzden-10)

![Rezíduá proti prediktoru](cvicenia/obrazky/10_rezidua_prediktor.png)

<details>
<summary>Kód v R</summary>

```r
farby <- viridisLite::viridis(6, begin = 0.12, end = 0.82)
budovy <- as.data.frame(readxl::read_excel(
  "zadania/08/energy_efficiency/ENB2012_data.xlsx", range = "A1:J769"
))
budovy <- budovy[385:768, ]
budovy$orientacia <- factor(budovy$X6)
budovy$rozlozenie <- factor(budovy$X8)
regresia <- lm(Y2 ~ X5 + X7 + orientacia + rozlozenie, data = budovy)
boxplot(residuals(regresia) ~ budovy$X5, col = farby[c(3, 5)],
        xlab = "vyska budovy (m)", ylab = "reziduum (kWh/m2)")
abline(h = 0, lty = 2)
```

</details>

#### Rezíduá v poradí pozorovaní a ACF

Prvý panel zobrazuje surové rezíduá v kWh/m² a dva prepočítané druhy rezíduí bez jednotiek. ACF sa pri simulovaných konfiguráciách budov vzťahuje na poradie riadkov v tabuľke. [Kód matplot z cvičenia 10](cvicenia/10/SADR10.html#analyza-rezidui) · [Doplnený ACF graf podľa prednášky 10](prednasky/sadr_10.pdf#page=16)

![Rezíduá v poradí pozorovaní a ACF](cvicenia/obrazky/10_rezidua_acf.png)

<details>
<summary>Kód v R</summary>

```r
farby <- viridisLite::viridis(6, begin = 0.12, end = 0.82)
budovy <- as.data.frame(readxl::read_excel(
  "zadania/08/energy_efficiency/ENB2012_data.xlsx", range = "A1:J769"
))
budovy <- budovy[385:768, ]
budovy$orientacia <- factor(budovy$X6)
budovy$rozlozenie <- factor(budovy$X8)
regresia <- lm(Y2 ~ X5 + X7 + orientacia + rozlozenie, data = budovy)
rr <- residuals(regresia)
rs <- rstandard(regresia)
rss <- rstudent(regresia)
nastavenie <- par(mfrow = c(1, 2), mar = c(4, 4, 3, 1))
matplot(seq_along(rr), cbind(rr, rs, rss), type = "l", lty = c(1, 2, 3),
        col = farby[c(1, 3, 5)], xlab = "poradie riadka", ylab = "hodnota rezidua",
        main = "rezidua v poradi pozorovani")
abline(h = 0, lty = 3)
legend("bottomleft", c("surove", "standardizovane", "studentizovane"),
       col = farby[c(1, 3, 5)], lty = c(1, 2, 3), bty = "n", cex = 0.8)
acf(rr, main = "ACF rezidui podla poradia")
par(nastavenie)
```

</details>

#### Cookova vzdialenosť, páka a bublinový graf vplyvu

Naľavo je Cookova vzdialenosť proti pôvodnej páke. Napravo poloha bodu vyjadruje páku a studentizované rezíduum, veľkosť bubliny vyjadruje vplyv. [Kód pre páku a Cookovu vzdialenosť z cvičenia 10](cvicenia/README.md#tyzden-10) · [Bublinový graf v exporte cvičenia 10](cvicenia/10/SADR10.html#vplyvne-body-regresie)

![Cookova vzdialenosť, páka a bublinový graf vplyvu](cvicenia/obrazky/10_vplyvne_body.png)

<details>
<summary>Kód v R</summary>

```r
farby <- viridisLite::viridis(6, begin = 0.12, end = 0.82)
budovy <- as.data.frame(readxl::read_excel(
  "zadania/08/energy_efficiency/ENB2012_data.xlsx", range = "A1:J769"
))
budovy <- budovy[385:768, ]
budovy$orientacia <- factor(budovy$X6)
budovy$rozlozenie <- factor(budovy$X8)
regresia <- lm(Y2 ~ X5 + X7 + orientacia + rozlozenie, data = budovy)
paka <- hatvalues(regresia)
cook <- cooks.distance(regresia)
nastavenie <- par(mfrow = c(1, 2), mar = c(4, 4, 3, 1))
plot(paka, cook, pch = 19, col = farby[3], xlab = "paka", ylab = "Cookova vzdialenost",
     main = "Cookova vzdialenost proti pake")
abline(h = 4/nobs(regresia), lty = 2)
car::influencePlot(regresia, id = FALSE, scale = 5, xlab = "paka",
                   ylab = "studentizovane reziduum", fill.col = farby[3])
par(nastavenie)
```

</details>
