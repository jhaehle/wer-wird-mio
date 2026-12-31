# Jörg’s Wer wird Millionär? Vom Pausenhof zum Hörsaal

Quizspiel im Stil der Millionen-Quizshow mit 1.380 Fragen (300 zum Einstieg aus Heimatkunde und Grundschulwissen, 560 leichte auf dem Niveau der 8. und 10. Klasse, 350 auf Abiturniveau, 170 auf Studienniveau).

- 15 Fragen bis zur Million, Fragen 1–3 zum Einstieg, 4–8 leicht, 9–12 auf Abitur-, 13–15 auf Studienniveau aus drei verschiedenen Fächern (Philosophie, Geschichte, Politikwissenschaften, Aktuelle Politik, Physik, Architektur, Elektrotechnik, Informatik)
- 3 × 50:50-Joker pro Spieler, jederzeit aufhören möglich, eine falsche Antwort und man ist mit 0 € raus
- 1 × Telefonjoker pro Spieler: Tante Berta, Onkel Günther oder Nichte Lena hinterlassen einen Tipp auf der Mailbox (Trefferquoten je Kategorie in `LEUTE` in `index.html`)
- 1 bis 6 Spieler nacheinander, keine Frage doppelt
- Wiederholungssperre pro Gerät: Eine gezeigte Frage kommt erst wieder, wenn alle ihrer Stufe dran waren, bei Frage 13–15 alle ihres Fachs (gespeichert im Browser, `localStorage`-Eintrag `wwm-gesehen`)
- Wer allein spielt, kann nach einer falschen Antwort oder nach dem Aufhören mit „Neuer Versuch?“ sofort eine neue Runde starten
- Ewige Bestenliste: Top 3 aller Spieler am Spielende (gespeichert in Supabase, Tabelle siehe `supabase_setup.sql`)
- Besucherzähler ohne Cookies: Aufrufe, Besucher pro Tag und gestartete Spiele (Supabase, siehe `supabase_besuche.sql`, Auswertung in der Ansicht `besuche_pro_tag`)
- Steuerung per Maus oder Tastatur (A–D, J = 50:50, T = Telefonjoker, S = Aufhören)

Alles steckt in `index.html` und läuft ohne Server, auch offline.

## Zweites Spiel: Vom Dummy zum unverbesserlichen Besserwisser

Eigenständiges Spiel im Ordner `besserwisser/`, erreichbar unter https://jhaehle.github.io/wer-wird-mio/besserwisser/.

- 740 Fragen zu Film & Serien, Sport, Prominenten, Zeitgeschehen und Geschichte, 60 % Deutschland, 40 % international
- Fragen 1–8 Dummy (360), 9–12 Kenner (230), 13–15 Besserwisser (150)
- Wiederholungssperre pro Gerät: 45 Spiele ohne doppelte Frage
- Eigene Bestenliste und eigener Besucherzähler, dafür einmal `besserwisser/supabase_setup.sql` in Supabase ausführen. Bis dahin zeigt das Spiel eine Bestenliste nur für das jeweilige Gerät.
