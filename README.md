# Pràctica RA7-01: Implantació i personalització de Moodle al núvol (GCP)

* **Mòdul:** M09 Implantació d'aplicacions web
* **Cicle:** ASIX
* **Alumne/a:** Raul Borrallo
* **Data:** 20-12-2026

## Accés al Moodle
* **URL:** https://moodle-raul.duckdns.org
* **Usuari de prova:** El moodle demana molts inicis de sessió i no em va deixar fer l'activitat 3.3

## Procés d'implantació pas a pas
<img width="1548" height="342" alt="image" src="https://github.com/user-attachments/assets/9635d5e7-ad45-4d97-9936-af3c98c62a43" />
<img width="511" height="132" alt="image" src="https://github.com/user-attachments/assets/5b4ec663-317a-4932-82b8-66baf2db64f3" />
<img width="1054" height="305" alt="image" src="https://github.com/user-attachments/assets/c52b965c-39e3-4950-a484-1e2f87712211" />
<img width="1247" height="123" alt="image" src="https://github.com/user-attachments/assets/f90555d9-20f5-4b1c-bba1-2e3362a3d6ee" />

## Estructura de directoris de Moodle (Activitat 3.1)
config.php: Arxiu de configuració de Moodle on es guarden les credencials de la base de dades, URL del lloc, etc.
admin/cli: Conté scripts per a llistes d'administració.
public/theme: Carpeta on es guarden els theme
¿Qué pasaría si moodledata estuviera dentro de public/? Doncs que qualsevol usuari té acces a les URLs privades de l'usuari.

## Problemes trobats i solucions
Molts problemes a l'inciar sessió al Moodle y més amb la compte d el'escola, no vaig tenir temps per acabar l'activitat 3.3. També problemes amb la pàgina AWS no demana verificació al numero de telèfon vaig canviar a Google Cloud per fer la tasca.

## Valoració personal
Només he après a crear màquines virtuals amb serveis de cloud, no vaig poder iniciar sessió al Moodle per lo qual no vaig poder acabar la tasca al 100%

## Temps dedicat
| Activitat | Hores aproximades |
|---|---|
| Activitat 1 (Servidor i xarxa) | 2-3 hores |
| Activitat 2 (Scripts de desplegament) | 1 hora |
| Activitat 3 (Personalització) | 1-2 hores |
| Activitat 4 i documentació | 20 minuts |****
