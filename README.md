# Pràctica RA7-01: Implantació i personalització de Moodle al núvol (GCP)

* **Mòdul:** M09 Implantació d'aplicacions web
* **Cicle:** ASIX
* **Alumne/a:** Raul Borrallo
* **Data:** 20-12-2026

## Accés al Moodle
* **URL:** https://moodle-raul.duckdns.org
* **Usuari de prova (alumne):** `alumne1` / `[Contrasenya]`

## Procés d'implantació pas a pas


## Estructura de directoris de Moodle (Activitat 3.1)
*(Copia l'explicació de `public/`, `config.php`, `moodledata`, `admin/cli`, `public/theme`, carpetes de connectors i el risc de posar `moodledata` dins de `public/`.)*

## Taula de personalitzacions
| Canvi realitzat | Per què s'ha fet | Fitxers / Opcions tocades | Com s'ha comprovat |
|---|---|---|---|
| Tema fill `elmeucentre` | Adaptar la imatge corporativa del centre | `theme/elmeucentre/*` | Visible a professor/alumne després de purgar la memòria cau |
| Plugin [Nom del plugin] | Millorar el seguiment / organització del curs | Administració → Extensions | Activat i provat en un curs de prova |
| Cadenes d'idioma | Adaptar la terminologia al centre | Personalització de l'idioma (`ca`) | Comprovat a la pantalla d'accés i navegació |

## Problemes trobats i solucions
* *(Descriu breument qualsevol error trobat durant el desplegament i com l'has resolt.)*

## Valoració personal
* *(Què t'ha costat més, què has après i què milloraries.)*

## Temps dedicat
| Activitat | Hores aproximades |
|---|---|
| Activitat 1 (Servidor i xarxa) | 2 h |
| Activitat 2 (Scripts de desplegament) | 5 h |
| Activitat 3 (Personalització) | 4 h |
| Activitat 4 i documentació | 1 h |****
