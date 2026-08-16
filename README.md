Trainingsplan

Eine kleine Web-App für die Übersicht, welche Übungen an welchem Wochentag trainiert werden sollen. Daten werden in einer kostenlosen Supabase-Datenbank gespeichert, sodass sie von jedem Gerät und mehreren Nutzern aus erreichbar sind.
Man erstellt ein Account, indem man ein Namen eingibt und lädt. Anschließend ist es möglich einen Trainingsplan zu erstellen mit Muskelgruppe, Satzanzahl, Wiederholungsanzahl und Gewicht.

Dateiaufbau:

| Datei | Zweck |
|---|---|
| `index.html` | Die eigentliche App (HTML/CSS/JavaScript) |
| `config.js` | Deine Supabase-Zugangsdaten |
| `schema.sql` | Datenbank-Tabelle + Berechtigungen für Supabase |
| `.gitlab-ci.yml` | Automatisches Deployment via GitLab Pages |

