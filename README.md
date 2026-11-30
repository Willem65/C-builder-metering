# C-builder-metering

MambaNet-meterprogramma voor de D&R Axum. Het programma meldt zich via UDP-poort 34848 bij de Axum-engine aan als MambaNet-node en toont de metering:

- 32 kleine stereo-meters, een per module (objecten 1096–1159)
- de meters PROG, SUB, DUMP en CRM (objecten 1024/1025, 1029/1030, 1034/1035 en 1037/1038)
- 8 redlights (objecten 1041–1048)

## Direct gebruiken

De map **`Werkend`** bevat een kant-en-klare versie:

- `ProjectMeters.exe`: losstaande build, heeft geen C++Builder-runtime (`vcl280.bpl`, `rtl280.bpl`, `borlndmm.dll`, `cc32c280mt.dll`) meer nodig
- `mbn.dll`: de MambaNet-bibliotheek
- `ipsetting.txt`: het IP-adres van de Axum-engine, en `Axum=1 Axite=2` (gebruik 2)

Kopieer de drie bestanden naar een map, zet het juiste IP-adres in `ipsetting.txt`, start `ProjectMeters.exe` en klik op de verbind-knop. Voeg daarna de node "Metering Test Node" toe in de surface-configuratie van de Axum.

## Zelf bouwen

Hiervoor heb je C++Builder 11 (RAD Studio 22.0) nodig. Voer `build.bat` uit; dat bouwt via msbuild een losstaande Release-exe naar `Win32\Release\ProjectMeters.exe`, zonder runtime packages en zonder dynamische RTL. Na het bouwen zet `build.bat` met `embed-manifest.ps1` het Windows-manifest (`app.manifest`) in de exe. De opdrachtregel-build van C++Builder slaat dat over, en zonder manifest tekent Windows de oude, blokkerige stijl (gesegmenteerde meterbalkjes in plaats van doorlopende).

## Wijziging (november 2026)

- De oude Debug-exe in `Win32\Debug` start niet meer zonder exact dezelfde versie van de C++Builder-runtime.
- `mSetActuatorData.cpp` laadde `MeeteringForm.h` uit een oude projectmap; dat is nu `MeteringForm.h`.
