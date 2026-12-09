# Oradio3 eindcontrole

Versie 8, 9 december 2026.

`eindcontrole.py` test een Oradio3 vóór levering en zet hem na een geslaagde test klaar voor de klant. Het script draait op een testcomputer (Linux, macOS of Windows met WSL) en werkt via SSH. Op de Oradio wordt niets geïnstalleerd en geen Oradio-code gewijzigd.

## Inhoud

| Bestand                             | Waarvoor                                                                                         |
| ----------------------------------- | ------------------------------------------------------------------------------------------------ |
| `eindcontrole.sh`                   | Hiermee start je de eindcontrole: controleert eerst of alles aanwezig is en start dan het script |
| `eindcontrole.py`                   | Het script dat al het werk doet                                                                  |
| `eindcontrole_config.json`          | De instellingen die afwijken van de standaard; dit bestand leest het script                      |
| `eindcontrole_config.json.template` | Alle instellingen met hun standaardwaarde                                                        |
| `Start_eindcontrole.command`        | Startknop voor macOS: dubbelklik in Finder (start `eindcontrole.sh`)                             |

Laat de bestandsnamen zoals ze zijn. Het script zoekt `eindcontrole_config.json` in zijn eigen map en schrijft de rapporten in `rapporten/` ernaast (Git negeert die map).

## Starten

```
bash eindcontrole.sh
```

Inrichten, klaarzetten, de test stap voor stap en wat te doen als het misgaat staan in de handleiding. De documentatie staat in [`Documents/Eindcontrole/`](../Documents/Eindcontrole/):

- `eindcontrole - handleiding.docx`: voor de testpersoon.
- `eindcontrole - haalbaarheid en aanpak.docx`: achtergrond: hoe elke controle werkt, de grenswaarden, alle instellingen, beperkingen, besluiten per versie en open punten.

## Bij een nieuwe Oradio-release

Werk in `eindcontrole_config.json` de goedgekeurde versie bij (`approved_versions`). Ook de lijst met onschuldige systeemmeldingen (`log_lines.system_allowed`) kan dan aanvulling nodig hebben. Een andere instelling wijzigen: kopieer hem uit de template naar `eindcontrole_config.json` en pas daar de waarde aan.
