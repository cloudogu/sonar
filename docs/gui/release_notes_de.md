# Release Notes

Im Folgenden finden Sie die Release Notes für das SonarQube-Dogu. 

Technische Details zu einem Release finden Sie im zugehörigen [Changelog](https://docs.cloudogu.com/de/ecosystem/operations-manual/dogus/sonarqube/changelog).

## [Unreleased]

## [v26.9.0-1] - 2026-12-02
### Changed
- Das Dogu bietet nun die SonarQube Version v26.9.0 an. Die Release Notes finden Sie [hier](https://docs.sonarsource.com/sonarqube-community-build/server-update-and-maintenance/release-notes).
- Ein Upgrade auf diese Version ist nur von SonarQube v25.12 oder neuer aus möglich. 

### Fixed
- Plugins werden beim Upgrade von SonarQube v25.x auf v26.x wieder aktualisiert.
- Plugins, die von den Dogu-Versionen v26.2.0-1 bis v26.2.0-3 nicht aktualisiert wurden, werden mit dieser Version aktualisiert.
- Upgrades schlagen nicht mehr fehl, wenn SonarQube zu Beginn des Upgrades noch startet.
- Ein fehlgeschlagenes Upgrade hinterlässt keine temporären Administrator-Konten mehr in SonarQube.

## [v26.2.0-3] - 2026-11-25
### Fixed
- SonarQube startete nicht, wenn der Proxy aktiviert, aber proxy/no_proxy_hosts nicht gesetzt war. Der Fehler trat seit Version v25.12.0-15 auf.

## [v26.2.0-2] - 2026-11-23
### Security
- Sicherheitslücke [CVE-2026-114938](https://nvd.nist.gov/vuln/detail/CVE-2026-114938) (Java4Shell) geschlossen

## [v26.2.0-1] - 2026-11-05
### Changed
- Das Dogu bietet nun die SonarQube Version v26.2.0 an. Die Release Notes finden Sie [hier](https://docs.sonarsource.com/sonarqube-community-build/server-update-and-maintenance/release-notes).
  - SonarQube v26 unterstützt PostgreSQL 13 nicht mehr. Das PostgreSQL-Dogu wird daher in Version v14.12-1 oder neuer benötigt.
  - Ein Upgrade auf diese Version ist nur von SonarQube v25.x aus möglich.
  - Aufgrund eines bekannten Fehlers ist ein direktes Upgrade von SonarQube v25.x auf v26.5 oder neuer nicht möglich. Führen Sie zuerst ein Upgrade auf diese Version (v26.2.0) durch.

### Fixed
- Ein Upgrade von Dogu-Version v25.1.0-5 oder älter schlägt nicht mehr aufgrund des veralteten CAS-Plugins fehl, das den Start von SonarQube verhindert hat.

## [v25.12.0-17] - 2026-10-07
### Fixed
- SonarQube for IDE (SonarLint) konnte sich nicht mehr mit einem Benutzer-Token mit SonarQube verbinden. Die Verbindung funktioniert nun wieder.

## [v25.12.0-16] - 2026-09-22
### Security
- Dieses Release schließt eine Sicherheitslücke in doguctl, das über das Basis-Image eingebunden wird [CVE-2026-56854](https://avd.aquasec.com/nvd/2026/cve-2026-56854/)

## [v25.12.0-15] - 2026-09-21
### Fixed
- Ausgehende Verbindungen des SonarQube-Dogus wurden auch dann über den Proxy geleitet, wenn der Zielhost in proxy/no_proxy_hosts eingetragen war. Dadurch schlug u. a. die Jenkins-Benachrichtigung nach einer Analyse fehl.
  - Die FQDN der Instanz wird nun immer von der Proxy-Nutzung ausgenommen.

## [v25.12.0-14] - 2026-09-01
### Changed
- Die Dokumentation veralteter Versionen wurde entfernt. Referenzen auf Classic-CES wurden durch MN-CES ersetzt.

## [v25.12.0-13] - 2026-08-14
### Fixed
- Es wurde ein Fehler behoben in dem Werte für globale Proxykonfigurationen aus zwei unterschiedlichen Schlüsseln bezogen wurden. Nun wird nur noch ein Schlüssel verwendet. Nähere Informationen bietet das Changelog.

## [v25.12.0-12] - 2026-07-29
### Behoben
- Um das Community-Branch-Plugin nutzen zu können, wurde das SonarQube-Frontend angepasst
  - In der Footer-Leiste erscheint nun die Meldung "This application is based on SonarQube™ but is not an official version provided by SonarSource Sàrl." wenn das Plugin verwendet wird

## [v25.12.0-11] - 2026-07-01
### Hinzugefügt
- Konfiguration `health_timeout_seconds`, um den Wartemechanismus bei langen Migrationen zu konfigurieren.

## [v25.12.0-10] - 2026-05-06
### Verändert
- Sonar verwendet jetzt den konfigurierten CES-Proxy für Update-Center-Aufrufe

## [v25.12.0-9] - 2026-04-23
### Behoben
* Die Willkommen-Tour wurde deaktiviert, da sie Probleme mit dem Warp-Menü verursacht hat.

### Geändert 
* Wir haben nur technische Änderungen vorgenommen. Näheres finden Sie in den Changelogs.

## [v25.12.0-8] - 2026-04-02
### Behoben
* Dieses Release repariert die initiale Konfiguration des Mail-Servers.

## [v25.12.0-7] - 2026-04-01
### Hinzugefügt
- Konfiguration `remove_product_news`, um das Produktneuigkeiten-Widget auszublenden und die damit einhergehenden Internetaufrufe zu entfernen.

## [v25.12.0-6] - 2026-03-25
### Behoben
* this release fixes plugin upgrades and startup problems when a new version of the CommunityBranch-plugin is installed.
* Dieses Releast behebt die Aktualisierung von Plugins und Startprobleme beim Installieren einer neuen Version des CommunityBranchPlugins.

## [v25.12.0-5] - 2026-02-18
### Behoben
- Dieses Releast behebt einen potentiellen Fehler bei der Verwendung von doguctl im Multinode-Umfeld

## [v25.12.0-4] - 2026-02-13
### Security
- Dieses Release schließt eine kritische Sicherheitslücke in der Go-Compiler-Standardbibliothek [CVE-2025-68121](https://avd.aquasec.com/nvd/2025/cve-2025-68121/)

## [v25.12.0-3] - 2026-01-29

### Security
- [#159] Sicherheitslücke geschlossen [cve-2025-15467](https://avd.aquasec.com/nvd/2025/cve-2025-15467/)

## [v25.12.0-2] - 2026-01-15
### Behoben
* Bugfix für die Erzeugung mehrere temporärer Admin-User, die nicht gelöscht werden

## [v25.12.0-1] - 2025-12-29
### Geändert
* Das Dogu bietet nun die SonarQube Version 25.12.0.117093 an. Die Release Notes finden Sie [hier](https://docs.sonarsource.com/sonarqube-community-build/server-update-and-maintenance/release-notes).

## [v25.7.0-1] - 2025-11-18
### Geändert
* Das Dogu bietet nun die SonarQube Version 25.7.0.110598 an. Die Release Notes finden Sie [hier](https://docs.sonarsource.com/sonarqube-community-build/server-update-and-maintenance/release-notes).

## [v25.10.0-1] - 2025-11-12
### Geändert
* Das Dogu bietet nun die SonarQube-Version 2025.10 (LTS) an. Die Release Notes von SonarQube finden Sie [hier](https://docs.sonarsource.com/sonarqube-community-build/server-update-and-maintenance/release-notes#latest-release-25.10.0.114319).
* Bugfix für die Navigation im Browser obwohl der User bereits abgemeldet ist. 
* Dieses Release behebt Fehler für SonarQube-Scans mit Maven (ohne Community-Branch-Plugin).
> **Hinweis:** Version **v25.10.0-1** wurde depubliziert und ist nicht mehr verfügbar.

## [v25.1.0-6] - 2025-10-22
* Eine Validierung wurde hinzugefügt, mit der nur Upgrades von Version 9 zu 25 möglich sind.
* Das Sonar-CAS-Plugin wurde durch eine neue Authentifizierungsmethode ersetzt.
* Das Teilen von Telemetriedaten mit SonarSource wurde aus Sicherheitsgründen deaktiviert.

## [v25.1.0-5] - 2025-05-13
* Wir haben nur technische Änderungen vorgenommen. Näheres finden Sie in den Changelogs.

## [v25.1.0-4] - 2025-04-29

### Changed
- Die Verwendung von Speicher und CPU wurden für die Kubernetes-Multinode-Umgebung optimiert.

## [v25.1.0-3] - 2025-04-16
* Dieses Release fügt die Möglichkeit hinzu Quality Profiles über eine externe URL zu beziehen.

## [v25.1.0-2] - 2025-03-27
* Dieses Release behebt Berechtigungsprobleme, wenn das Dogu im CES Multinode-Kontext ausgeführt wird. Hier werden u. U. Projektberechtigungen für die voreingestellte Admingruppe aktiviert.

## [v25.1.0-1] - 2025-03-04
* Das Dogu bietet nun die SonarQube-Version 2025.1 (LTS) an. Die Release Notes von SonarQube finden Sie [hier](https://docs.sonarsource.com/sonarqube-server/2025.1/server-upgrade-and-maintenance/release-notes-and-notices/release-notes/).
  Eine Liste der im aktuellen Major-release enthaltenen Verbesserungen findet sich [hier](https://sonarsource.atlassian.net/issues/?jql=project%20%3D%2010139%20AND%20fixVersion%20%3D%2015952%20AND%20issuetype%20%21%3D%20Task)

## [v9.9.8-2] - 2025-02-12
* Wir haben nur technische Änderungen vorgenommen. Näheres finden Sie in den Changelogs.

## [v9.9.8-1] - 2025-01-13
* Das Dogu bietet nun die SonarQube-Version 9.9.8 an. Die Release Notes von SonarQube finden Sie [hier](https://docs.sonarsource.com/sonarqube-server/9.9/setup-and-upgrade/release-upgrade-notes/).
Eine Liste der im aktuellen Patch-release enthaltenen Verbesserungen findet sich [hier](https://sonarsource.atlassian.net/issues/?jql=project%20%3D%2010139%20AND%20fixVersion%20%3D%2016011%20AND%20issuetype%20%21%3D%20Task)

## 9.9.7-1
* Das Dogu bietet nun die SonarQube-Version 9.9.7 an. Die Release Notes von SonarQube finden Sie [hier](https://docs.sonarsource.com/sonarqube-server/9.9/setup-and-upgrade/release-upgrade-notes/).
Eine Liste der im aktuellen Patch-release enthaltenen Verbesserungen findet sich [hier](https://sonarsource.atlassian.net/issues/?jql=project%20%3D%2010139%20AND%20fixVersion%20%3D%2015864%20AND%20issuetype%20%21%3D%20Task)

## 9.9.5-5
Wir haben nur technische Änderungen vorgenommen. Näheres finden Sie in den Changelogs.

## 9.9.5-4
- Die Cloudogu-eigenen Quellen werden von der MIT-Lizenz auf die AGPL-3.0-only relizensiert.

## 9.9.5-3
* Behebung von kritischem CVE-2024-41110 in Bibliotheksabhängigkeiten. Diese Schwachstelle konnte jedoch nicht aktiv ausgenutzt werden.

## 9.9.5-2
Wir haben nur technische Änderungen vorgenommen. Näheres finden Sie in den Changelogs.

## 9.9.5-1

* Das Dogu bietet nun die SonarQube-Version LTS 9.9.5 an. Die Release Notes von SonarQube finden Sie [hier](https://docs.sonarsource.com/sonarqube-server/9.9/setup-and-upgrade/release-upgrade-notes/).
