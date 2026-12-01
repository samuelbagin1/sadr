# SADR — zadania a vypracovania

<!--
POKYNY PRE AGENTA: štýl prehľadu zadaní
Pri ďalších aktualizáciách tohto súboru zachovaj stručný a vecný prehľad:
- Píš po slovensky s diakritikou; používaj konkrétne témy a presné názvy miestnych súborov.
- Zachovaj úvodné prepojenia, tabuľku Číslo a téma / Zadanie / Riešenie / Výstup / Vstupné dáta a praktické pokyny na spustenie.
- Nový riadok zostav podľa skutočného obsahu PDF, skriptu a dát. Odkazuj iba na existujúce súbory; pri chýbajúcom riešení alebo výstupe jeho neprítomnosť jasne označ.
- Pri dátach rozlišuj lokálny súbor, dataset balíka a simuláciu. Pracovný adresár, balíky a spôsob spustenia popisuj podľa skriptu, nie podľa odhadu.
- Ak pridávaš podrobnejší opis zadania, vysvetli cieľ, dáta, použitý postup, dôvod jeho výberu a interpretáciu; odkáž na príslušnú teóriu, príklady a grafy v ostatných README.
- Výsledky neprepisuj bez overenia a dostupné vypracovanie neoznačuj automaticky za správne. Pri vysvetlení grafu uveď osi, jednotky a význam; vzorce zapisuj v LaTeXu.
- Pravidlá samotného vypracovania hľadaj v ../HOW_TO.md. Nové zadanie doplň aj do hlavného README a over všetky lokálne odkazy.
Táto poznámka je HTML komentár: v bežnom náhľade README sa nezobrazuje.
-->

[← Navigácia predmetu](../README.md) · [Prednášky](../prednasky/README.md) · [Cvičenia](../cvicenia/README.md) · [Pravidlá vypracovania](../HOW_TO.md)

Prehľad spája zadania v PDF, skripty v R, uložené výstupy a vstupné dáta.

| Číslo a téma | Zadanie | Riešenie | Výstup | Vstupné dáta |
|---|---|---|---|---|
| 1 — EDA morfológie tučniakov | [PDF](01/Zadanie1.pdf) | [R](01/Zadanie1_Bagin.R) | [HTML](01/Zadanie1_Bagin.html) | `penguins` z balíka `palmerpenguins` |
| 2 — intervaly spoľahlivosti spotreby | [PDF](02/Zadanie2.pdf) | [R](02/zadanie2_bagin.R) | [HTML](02/zadanie2_bagin.html) | [Kontajner_spotreba.xlsx](02/Kontajner_spotreba.xlsx) |
| 3 — testy parametrov modelov pretlačenia | [PDF](03/Zadanie3.pdf) | [R](03/zadanie3_bagin.R) | [HTML](03/zadanie3_bagin.html) | [Modely_pretlacenie.xlsx](03/Modely_pretlacenie.xlsx) |
| 4 — príjem, diéty a ANOVA | [PDF](04/Zadanie4.pdf) | [R](04/zadanie4_bagin.R) | [HTML](04/zadanie4_bagin.html) | [prijem.xlsx](04/prijem.xlsx), [dieta.xlsx](04/dieta.xlsx) |
| 5 — citlivosť testov normality | [PDF](05/Zadanie5.pdf) | [R](05/zadanie5_bagin.R) | [HTML](05/zadanie5_bagin.html) | simulované dáta |
| 6 — parametrické, neparametrické a permutačné testy | [PDF](06/Zadanie6.pdf) | [R](06/zadanie6_bagin.R) | [HTML](06/zadanie6_bagin.html) | simulované dáta |
| 7 — miery závislosti od priamky po parabolu | [PDF](07/Zadanie7.pdf) | [R](07/zadanie7_bagin.R) | [HTML](07/zadanie7_bagin.html) | simulované dáta |
| 8 — regresia energetickej záťaže budov | [PDF](08/Zadanie7.pdf) | [R](08/bagin_zadanie8.R) | [HTML](08/bagin_zadanie8.html) | [ENB2012_data.xlsx](08/energy_efficiency/ENB2012_data.xlsx) |

V zadaní 7 sa na tej istej simulovanej vzorke porovnáva Pearsonov, Spearmanov a Kendallov koeficient, vzdialenostná korelácia a MIC pri postupnom prechode z lineárneho vzťahu na symetrickú parabolu. [Korelačné cvičenie](../cvicenia/README.md#tyzden-8)

PDF v priečinku `08` má názov `Zadanie7.pdf` a obsahuje zadanie o energetickej účinnosti budov. Podľa zvyšku po delení ID štyrmi sa vyberá výstup (vykurovanie alebo chladenie) a polovica dát. Vypracovanie modeluje zaťaženie pri chladení v druhej polovici a analyzuje rezíduá, páku a vplyvné body. [Cvičenie z diagnostiky regresie](../cvicenia/README.md#tyzden-10)

## Spustenie

Otvorte príslušný skript v R alebo RStudio a nainštalujte balíky uvedené v jeho volaniach `library()`. Skript 7 používa okrem grafických balíkov `energy` a `minerva`. Skript 8 používa `readxl`, `latex2exp`, `viridisLite` a `lmtest`.

- Priečinky `01` a `02` obsahujú projekty RStudio. Skript 2 očakáva pracovný adresár `zadania/02`, kde je vstupný zošit.
- Skripty 3 a 4 hľadajú zošity pri skripte pri spustení cez `Rscript` alebo `source()`. Pri spúšťaní príkazov po častiach nastavte pracovný adresár na priečinok zadania.
- Skript 8 číta zošit relatívnou cestou `energy_efficiency/ENB2012_data.xlsx`. Príkaz `Rscript bagin_zadanie8.R` spustite z priečinka `zadania/08`. V RStudio nastavte ten istý pracovný adresár.

HTML otvoríte v prehliadači aj bez R. Spustenie rozsiahlejších simulácií môže trvať dlhšie.

V priečinku `02` sa nachádza aj [archív vypracovania](02/zadanie2_bagin.zip). Podrobné požiadavky a interpretáciu vždy overte v príslušnom PDF a skripte.
