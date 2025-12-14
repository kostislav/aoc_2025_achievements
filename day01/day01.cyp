banik pyco

tryda Ostrava {
    rynek(chachar[] soubor) {
        toz cyslo vysledek1 = 0 pyco
        toz cyslo vysledek2 = 0 pyco
        toz cyslo cyfernyk = 50 pyco

        toz Citac citac = zrob Citac() pyco
        citac.otevr(zrob Dryst(soubor)) pyco

        toz Dryst radka = citac.citajRadku() pyco
        rubat (radka != chuj) {
            toz chachar kam = radka.chacharNa(0) pyco
            toz cyslo gps = 1 pyco
            toz cyslo oKolik = 0 pyco
            rubat (gps < radka.dylka) {
                oKolik = 10 * oKolik + radka.chacharNa(gps) - '0' pyco
                gps = gps + 1 pyco
            }
            kaj (kam == 'L') {
                rubat (okolik > 0) {
                    cyfernyk = cyfernyk - 1 pyco
                    kaj (cyfernyk == 0) {
                        vysledek2 = vysledek2 + 1 pyco
                    } kajtez (cyfernyk == -1) {
                        cyfernyk = 99 pyco
                    }
                    oKolik = oKolik - 1 pyco
                }
            } boinak {
                rubat (okolik > 0) {
                    cyfernyk = cyfernyk + 1 pyco
                    kaj (cyfernyk == 100) {
                        vysledek2 = vysledek2 + 1 pyco
                        cyfernyk = 0 pyco
                    }
                    oKolik = oKolik - 1 pyco
                }
            }

            kaj (cyfernyk == 0) {
                vysledek1 = vysledek1 + 1 pyco
            }

            radka = citac.citajRadku() pyco
        }
        citac.zavr() pyco

        Konzola.pravit("part1: ".pridaj(zrob CysloCele(vysledek1).naDryst())) pyco
        Konzola.pravit("part2: ".pridaj(zrob CysloCele(vysledek2).naDryst())) pyco
    }
}

fajront pyco