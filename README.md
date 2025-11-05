📘 README.md — XENO Dispatch
🆘 Beschreibung

Dieses Resource-Paket bietet ein komplettes Notruf- und Dispatch-System für deinen FiveM-Server mit ESX.
Spieler können Notrufe an Polizei, Rettungsdienst oder Feuerwehr senden – entweder über den Chat-Befehl oder eine grafische HTML/NUI-Oberfläche (911-UI).
Empfangende Jobs bekommen Benachrichtigungen + Blip auf der Karte, der nach kurzer Zeit automatisch verschwindet.

📦 Funktionen

/dispatch <job> <nachricht> – Textbasierter Notruf-Befehl

NUI 911-UI mit Auswahlmenü, Textfeld und Buttons

Automatisches Erstellen temporärer Blips auf der Karte

ESX-Integration für Job-Erkennung

SQL-Log-Tabelle (dispatch_calls) für gespeicherte Notrufe

Konfigurierbare Dauer, Farben, Sounds und Chatformat

Einfach erweiterbar (z. B. GPS, Prioritäten, Call-Accept-Buttons)

🗂️ Installation

Dateien kopieren
Lade den gesamten Ordner esx_emergency_dispatch in deinen Server-Ordner:

resources/[esx]/xeno_dispatch


Dateistruktur prüfen

xeno_dispatch/
├── fxmanifest.lua
├── config.lua
├── server.lua
├── client.lua
├── dispatch.sql
└── html/
    ├── index.html
    ├── style.css
    └── script.js


In der server.cfg aktivieren

start xeno_dispatch


SQL importieren
Importiere die Datei dispatch.sql in deine ESX-Datenbank (z. B. über phpMyAdmin oder HeidiSQL).
Es wird die Tabelle dispatch_calls erstellt, um Notrufe zu speichern.

Server neustarten

💬 Verwendung
📱 Chat-Befehl:
/dispatch <job> <nachricht>


Beispiel:

/dispatch police Schusswechsel in der Innenstadt!
/dispatch ambulance Verletzter bei der Bank!


Erlaubte Jobs (voreingestellt):

'police', 'ambulance', 'fire'


(konfigurierbar in config.lua)

🖥️ NUI (HTML-Interface)

Öffne die 911-Oberfläche mit:

/open911


Wähle Job (Polizei, Ambulanz, Feuerwehr)

Gib eine Nachricht ein und drücke Senden

→ Dein Notruf wird direkt an die jeweilige Dienststelle gesendet.

⚙️ Konfiguration (config.lua)
Einstellung	Beschreibung
Config.DispatchJobs	Liste der Jobs, die Dispatch-Nachrichten empfangen
Config.BlipDuration	Sichtbarkeitsdauer der Einsatz-Blips in Sekunden
Config.Blip.sprite	Blip-Symbol (Standard: 161, kreisender Punkt)
Config.Blip.color	Farbe (Standard: 3, blau)
Config.Notify	ESX.ShowNotification aktivieren
Config.ChatPrefix	Textpräfix im Chat
🧠 Datenbank

Die Tabelle dispatch_calls speichert:

Spalte	Beschreibung
id	Automatische ID
sender_identifier	Steam- oder Lizenz-Identifier
sender_name	Name des Spielers
job_target	Zieljob (police/ambulance/fire)
message	Notruftext
x/y/z	Koordinaten des Senders
timestamp	Zeitpunkt
accepted_by	Wer den Einsatz angenommen hat (optional)

📌 Hinweis: Aktuell werden Dispatches nicht automatisch gespeichert.
Wenn du das möchtest, kann der Server-Code um ein SQL-Insert erweitert werden.

🧩 NUI / HTML Hinweise

Dateien liegen im Unterordner /html/

Wird in fxmanifest.lua automatisch eingebunden:

ui_page 'html/index.html'
files { 'html/index.html', 'html/style.css', 'html/script.js' }


Kommunikation läuft über RegisterNUICallback in client.lua:

send → ruft ed:serverSend auf

close → schließt die NUI

🔧 Erweiterungsideen

✅ Einsatzannahme-System (accept/decline Buttons)

✅ Automatische Speicherung in MySQL

✅ Blip-Farben & Icons je nach Priorität

✅ 911 Call History (Liste vergangener Einsätze)

✅ GPS-Auto-Routing zum Einsatzort

✅ Soundeffekte bei eingehenden Dispatches

✅ Integration mit ESX Police/EMS MDT

❗ Fehlerbehebung
Problem	Ursache / Lösung
/dispatch funktioniert nicht	Prüfe, ob es_extended läuft & Resource korrekt gestartet ist
Keine Benachrichtigung	Config.Notify aktivieren oder Chat prüfen
Blips verschwinden zu schnell	Erhöhe Config.BlipDuration
NUI öffnet sich nicht	Falscher Befehl – /open911 nutzen
SQL-Tabelle fehlt	dispatch.sql importieren
📜 Credits

Autor: Xeno Modding
Framework: ESX
Kompatibel mit: FiveM / GTA V (Build ≥ Cerulean)
Version: v1.1.0

❤️ Lizenz

Dieses Script darf frei angepasst, erweitert und in privaten Serverprojekten genutzt werden.
