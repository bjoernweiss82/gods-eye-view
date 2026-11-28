# Deutsches Lernhandbuch: Cybersecurity, KI-Sicherheit und verantwortungsvolle Tests

> **Zweck:** Ein sicherer Lernpfad für Schutz, Risikoanalyse und autorisierte Sicherheitsprüfungen. Übe ausschließlich an eigenen Systemen, in ausdrücklich freigegebenen Umgebungen oder in dafür vorgesehenen Trainings-Labs. Dieses Handbuch enthält keine Exploit-Anleitungen, Schadsoftware oder Anweisungen zum unbefugten Zugriff.

## 1. Lernpfad

### Stufe 1 – Grundlagen
- Betriebssysteme, Dateien, Prozesse, Benutzerrechte und Updates verstehen.
- Netzwerke konzeptionell lernen: IP, DNS, HTTP(S), TLS, Firewall und VPN.
- Grundbegriffe üben: Vertraulichkeit, Integrität, Verfügbarkeit, Authentifizierung, Autorisierung und Protokollierung.
- Windows-Sicherheit: Microsoft Defender, Windows Firewall, BitLocker, Windows Update und sichere Konten.
- Linux-Sicherheit: Paketupdates, minimale Rechte, SSH-Grundschutz und Systemprotokolle.

### Stufe 2 – Verteidigung und sichere Entwicklung
- Bedrohungsmodell erstellen: Schutzgüter, Vertrauensgrenzen, Bedrohungen und Gegenmaßnahmen dokumentieren.
- Sichere Softwareentwicklung: Eingabevalidierung, sichere Sitzungsverwaltung, Geheimnisverwaltung, Abhängigkeiten aktualisieren und Fehler sicher behandeln.
- Protokolle und Warnmeldungen auswerten; Vorfälle dokumentieren und eskalieren.
- Backups, Wiederherstellung, Patch-Management und Mehr-Faktor-Authentifizierung praktisch erproben.
- In einer isolierten Testumgebung Schwachstellenberichte lesen und priorisieren, ohne fremde Systeme zu testen.

### Stufe 3 – Governance, Cloud und KI
- Sicherheitskontrollen an Geschäftsrisiken ausrichten; Zuständigkeiten und Ausnahmen nachvollziehbar dokumentieren.
- Cloud-Grundlagen: Identitäten und Rollen, Netzwerkgrenzen, Verschlüsselung, Audit-Protokolle und sichere Konfiguration.
- KI-Systeme absichern: Datenherkunft, Zugriffsschutz, Datenschutz, Modell- und Lieferkettenrisiken, Missbrauchsmonitoring und menschliche Aufsicht.
- Für KI-Anwendungen Bedrohungsmodelle erstellen und Tests in einer lokalen oder ausdrücklich freigegebenen Umgebung planen.

## 2. Standards und Referenzrahmen

| Referenz | Wofür sie nützlich ist |
|---|---|
| **BSI IT-Grundschutz** | Deutsche Methodik für Informationssicherheitsmanagement und passende Sicherheitsmaßnahmen. |
| **ISO/IEC 27001** | Anforderungen an ein Informationssicherheits-Managementsystem (ISMS); Zertifizierung erfolgt über zuständige Stellen. |
| **NIST Cybersecurity Framework 2.0** | Risikoorientierte Funktionen: Govern, Identify, Protect, Detect, Respond und Recover. |
| **NIST SP 800-61 Rev. 3** | Empfehlungen zur Einbettung des Incident Response in das Cybersecurity-Risikomanagement. |
| **CIS Critical Security Controls** | Priorisierte, praktische Schutzmaßnahmen für Organisationen. |
| **OWASP Top 10 / ASVS** | Webanwendungsrisiken und überprüfbare Anforderungen an Anwendungssicherheit. |
| **MITRE ATT&CK** | Wissensbasis zur Beschreibung beobachteter Angreifer-Taktiken und -Techniken; kein Zertifizierungsstandard. Nur zur Verteidigungsplanung und Erkennung verwenden. |
| **NIST AI RMF** | Freiwilliger Rahmen zum Identifizieren und Behandeln von KI-Risiken. |
| **MITRE ATLAS** | Wissensbasis für Bedrohungen gegen KI-Systeme; als defensive Ergänzung zum KI-Bedrohungsmodell nutzen. |
| **EU AI Act** | Rechtsrahmen der EU für KI. Anforderungen hängen unter anderem von Rolle, Anwendungsfall und Risikokategorie ab; bei konkreten Pflichten fachkundigen Rechtsrat einholen. |

Standards und Gesetze ändern sich. Vor einer Umsetzung immer die aktuelle Primärquelle und den konkreten Geltungsbereich prüfen.

## 3. Defensive Werkzeuge – Auswahl nach Aufgabe

Werkzeuge sind Hilfsmittel, keine Sicherheitsgarantie. Erst Scope und Freigabe klären; auf produktiven oder fremden Systemen keine Tests ohne schriftliche Autorisierung durchführen.

| Aufgabe | Beispiele | Sicherer Lernzweck |
|---|---|---|
| Systemschutz | Microsoft Defender, Windows Firewall, Microsoft Security Baselines | Schutzstatus und sichere Basiskonfiguration nachvollziehen. |
| Netzwerkbeobachtung | Wireshark | Eigene oder bereitgestellte Trainingsmitschnitte analysieren; keine fremden Kommunikationsträger erfassen. |
| Software-Abhängigkeiten | Dependabot, OSV-Scanner, `npm audit` | Bekannte Risiken in eigenen Projekten erkennen und Updates planen. Ergebnisse prüfen, nicht ungeprüft automatisieren. |
| Statische Codeanalyse | CodeQL, Semgrep, Bandit (Python) | Fehler im eigenen Quellcode finden und beheben. |
| Web-Sicherheit | OWASP ZAP im ausdrücklich autorisierten lokalen Test-Lab | Defensive Prüfung eigener Testanwendungen; keine öffentlichen Ziele scannen. |
| Inventar und Konfiguration | Microsoft Defender for Endpoint, osquery, OpenSCAP | Eigene Endgeräte und Konfigurationen transparent erfassen. |
| Protokolle und Erkennung | Microsoft Sentinel, Elastic Security, Wazuh | Eigene Testprotokolle sammeln, Warnungen nachvollziehen und Reaktionsabläufe üben. |
| Geheimnisse und Zugangsdaten | SecretScanning, Gitleaks für eigene Repositories, Passwortmanager | Versehentlich veröffentlichte Geheimnisse verhindern; echte Schlüssel bei Fund sofort rotieren. |
| KI-Governance | NIST AI RMF Playbook, MITRE ATLAS | Risiken, Kontrollen und Verantwortlichkeiten für KI-Anwendungen dokumentieren. |

Installiere Werkzeuge nur aus offiziellen Quellen. Prüfe Herausgeber, Lizenz, Integrität und Datenschutzanforderungen deiner Organisation.

## 4. Sicheres Übungslabor

- Verwende eine virtuelle Maschine oder ein eigens dafür vorgesehenes Trainings-Lab ohne produktive Daten.
- Nutze synthetische Beispieldaten und sichere Testkonten; trenne das Lab vom Heim- und Firmennetz.
- Halte Betriebssystem und Lernsoftware aktuell und erstelle einen wiederherstellbaren Snapshot.
- Definiere vor jedem Test schriftlich Zielsysteme, Zeitraum, erlaubte Methoden und Abbruchkriterien.
- Erfasse keine Zugangsdaten, personenbezogenen Daten oder fremden Netzwerkpakete.
- Beende den Test bei unerwartetem Zugriff, Datenverlust oder Auswirkungen außerhalb des freigegebenen Scopes.

## 5. Vier-Wochen-Plan

1. **Woche 1:** Grundlagen, Kontensicherheit, Updates, Firewall und Backups dokumentieren.
2. **Woche 2:** Für ein eigenes Demo-Projekt ein Bedrohungsmodell und eine kleine Sicherheits-Checkliste erstellen.
3. **Woche 3:** Abhängigkeiten und eigenen Code mit defensiven Prüfwerkzeugen untersuchen; Befunde verifizieren und beheben.
4. **Woche 4:** Einen Incident-Response-Ablauf und ein KI-Risikoregister für ein fiktives Produkt entwerfen.

## 6. Ergebnis-Checkliste

- [ ] Ich kann für jeden Test Scope, Freigabe und Abbruchbedingungen nennen.
- [ ] Ich verwende MFA, Updates, minimale Rechte und überprüfte Backups.
- [ ] Ich kann einen Befund mit Auswirkung, Beleg, Priorität und Abhilfe dokumentieren.
- [ ] Ich prüfe Risiken von Abhängigkeiten und KI-Datenflüssen.
- [ ] Ich weiß, wann ein Vorfall an zuständige Sicherheits- oder Datenschutzverantwortliche eskaliert werden muss.

## Weiterführende Primärquellen

- [BSI IT-Grundschutz](https://www.bsi.bund.de/grundschutz)
- [NIST Cybersecurity Framework](https://www.nist.gov/cyberframework)
- [NIST SP 800-61 Rev. 3](https://csrc.nist.gov/pubs/sp/800/61/r3/final)
- [ISO/IEC 27001](https://www.iso.org/standard/27001)
- [CIS Critical Security Controls](https://www.cisecurity.org/controls)
- [OWASP Top 10](https://owasp.org/www-project-top-ten/)
- [OWASP ASVS](https://owasp.org/www-project-application-security-verification-standard/)
- [MITRE ATT&CK](https://attack.mitre.org/)
- [NIST AI Risk Management Framework](https://www.nist.gov/itl/ai-risk-management-framework)
- [MITRE ATLAS](https://atlas.mitre.org/)
- [EU AI Act – Europäische Kommission](https://digital-strategy.ec.europa.eu/en/policies/regulatory-framework-ai)

---

*Lernmaterial, keine Rechtsberatung, Zertifizierung oder Genehmigung für Tests an Drittsystemen.*
