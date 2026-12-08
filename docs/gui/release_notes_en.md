# Release Notes

Below you will find the release notes for the SonarQube Dogu. 

Technical details on a release can be found in the corresponding [Changelog](https://docs.cloudogu.com/en/ecosystem/operations-manual/dogus/sonarqube/changelog).

## [Unreleased]

## [v26.9.0-1] - 2026-12-02
### Changed
- The Dogu now offers SonarQube version v26.9.0. The release notes can be found [here](https://docs.sonarsource.com/sonarqube-community-build/server-update-and-maintenance/release-notes).
- Upgrading to this version is only possible from SonarQube v25.12 or newer.

### Fixed
- Plugins are updated again when upgrading from SonarQube v25.x to v26.x.
- Plugins not updated by Dogu versions v26.2.0-1 to v26.2.0-3 are updated with this version.
- Upgrades no longer fail if SonarQube is still starting when the upgrade begins.
- A failed upgrade no longer leaves temporary administrator accounts behind in SonarQube.

## [v26.2.0-3] - 2026-11-25
### Fixed
- SonarQube did not start if the proxy was enabled but proxy/no_proxy_hosts was not set. The error occurred since version v25.12.0-15.

## [v26.2.0-2] - 2026-11-23
### Security
- Fix vulnerability [CVE-2026-114938](https://nvd.nist.gov/vuln/detail/CVE-2026-114938) (Java4Shell)

## [v26.2.0-1] - 2026-11-05
### Changed
- The Dogu now offers SonarQube version v26.2.0. The release notes can be found [here](https://docs.sonarsource.com/sonarqube-community-build/server-update-and-maintenance/release-notes).
- SonarQube v26 no longer supports PostgreSQL 13. The PostgreSQL Dogu is therefore required in version v14.12-1 or newer.
- Upgrading to this version is only possible from SonarQube v25.x.
- Due to a known bug, a direct upgrade from SonarQube v25.x to v26.5 or newer is not possible. Upgrade to this version (v26.2.0) first.

### Fixed
- Upgrading from Dogu version v25.1.0-5 or older no longer fails because of the obsolete CAS plugin, which prevented SonarQube from starting.

## [v25.12.0-17] - 2026-10-07
### Fixed
- SonarQube for IDE (SonarLint) could no longer connect to SonarQube with a user token. The connection now works again.

## [v25.12.0-16] - 2026-09-22
### Security
- This release closes a security vulnerability in doguctl, bundled via the base image [CVE-2026-56854](https://avd.aquasec.com/nvd/2026/cve-2026-56854/)

## [v25.12.0-15] - 2026-09-21
### Fixed
- Outgoing connections of the SonarQube Dogu were routed through the proxy even if the target host was listed in proxy/no_proxy_hosts. Among other things, this caused the Jenkins notification after an analysis to fail.
  - The instance's FQDN is now always excluded from proxy usage.

## [v25.12.0-14] - 2026-09-01
### Changed
- The documentation of old version was removed. References to Classic CES were replaced by MN CES.

## [v25.12.0-13] - 2026-08-14
### Fixed
- A bug has been fixed in which values for global proxy configurations were retrieved from two different keys. Now, only one key is used. For more information, see the changelog.

## [v25.12.0-12] - 2026-07-29
### Fixed
- To use the community-branch plugin, the SonarQube frontend was patched
  - The Message "This application is based on SonarQube™ but is not an official version provided by SonarSource Sàrl." is shown within the footer bar, when the plugin is installed.

## [v25.12.0-11] - 2026-07-01
### Added
- Configuration `health_timeout_seconds`, to configure the wait mechanism for long migrations.

## [v25.12.0-10] - 2026-05-06
### Changed
- Sonar now uses the configured ces proxy for update center calls

## [v25.12.0-9] - 2026-04-23
### Fixed
* Deactivated the Welcome Tour, which caused issues with the Warp Menu.

### Changed
* We have only made technical changes. You can find more details in the changelogs.

## [v25.12.0-8] - 2026-04-02
### Fixed
* This release fixes the initial mail configuration.

## [v25.12.0-7] - 2026-04-01
### Added
- Configuration `remove_product_news` to remove the product news widget and its outgoing internet calls.

## [v25.12.0-6] - 2026-03-25
### Fixed
* this release fixes plugin upgrades and startup problems when a new version of the CommunityBranch-plugin is installed.

## [v25.12.0-5] - 2026-02-18
### Fixed
* this release fixes a potential issue when using doguctl in a multi-node environment.

## [v25.12.0-4] - 2026-02-13
### Security
- This Release closes a critical security vulnerability in the Go compiler standard library [CVE-2025-68121](https://avd.aquasec.com/nvd/2025/cve-2025-68121/)

## [v25.12.0-3] - 2026-01-29

### Security
- [#159] fixed [cve-2025-15467](https://avd.aquasec.com/nvd/2025/cve-2025-15467/)

## [v25.12.0-2] - 2026-01-15
### Fixed
* Bugfix for the creation of multiple temporary admin users that has not been deleted

## [v25.12.0-1] - 2025-12-29
### Changed
* The Dogu now offers SonarQube version 25.12.0.117093. The release notes can be found [here](https://docs.sonarsource.com/sonarqube-community-build/server-update-and-maintenance/release-notes).

## [v25.7.0-1] - 2025-11-18
### Changed
* The Dogu now offers SonarQube version 25.7.0.110598. The release notes can be found [here](https://docs.sonarsource.com/sonarqube-community-build/server-update-and-maintenance/release-notes).

## [v25.10.0-1] - 2025-11-12
* The Dogu now offers SonarQube version 2025.10 (LTS). The SonarQube release notes can be found [here](https://docs.sonarsource.com/sonarqube-community-build/server-update-and-maintenance/release-notes#latest-release-25.10.0.114319).
* Bug fix for navigation in the browser even though the user is already logged out.
* This release removes a defect while executing SonarQube scans with Maven (without Community Branch plugin).
> **Notice:** Version **v25.10.0-1** was depublished and is not available anymore.

## [v25.1.0-6] - 2025-10-22
* Validation has been added to allow only upgrades from version 9 to 25.
* The Sonar CAS plugin has been replaced with a new authentication method.
* Sharing telemetry data with SonarSource has been disabled for added security.

## [v25.1.0-5] - 2025-05-13
* We have only made technical changes. You can find more details in the changelogs.

## [v25.1.0-4] - 2025-04-29

### Changed
- Usage of memory and CPU was optimized for the Kubernetes Multinode environment.

## [v25.1.0-3] - 2025-04-16
* This release adds the option to load sonar quality profiles from a remote url.

## [v25.1.0-2] - 2025-03-27
* This release fixes authorization problems when the Dogu is executed in the CES multinode context. Project authorizations may be activated for the default admin group.

## [v25.1.0-1] - 2025-03-04
* The Dogu now offers SonarQube version 2025.1 (LTS). The SonarQube release notes can be found [here](https://docs.sonarsource.com/sonarqube-server/2025.1/server-upgrade-and-maintenance/release-notes-and-notices/release-notes/).
  A list of the improvements included in the current major release can be found [here](https://sonarsource.atlassian.net/issues/?jql=project%20%3D%2010139%20AND%20fixVersion%20%3D%2015952%20AND%20issuetype%20%21%3D%20Task)

## [v9.9.8-2] - 2025-02-12
* We have only made technical changes. You can find more details in the changelogs.

## [v9.9.8-1] - 2025-01-13
* The Dogu now offers SonarQube version 9.9.8. The SonarQube release notes can be found [here](https://docs.sonarsource.com/sonarqube-server/9.9/setup-and-upgrade/release-upgrade-notes/).
A list of the improvements included in the current patch release can be found [here](https://sonarsource.atlassian.net/issues/?jql=project%20%3D%2010139%20AND%20fixVersion%20%3D%2016011%20AND%20issuetype%20%21%3D%20Task)

## 9.9.7-1
* The Dogu now offers SonarQube version 9.9.7. The SonarQube release notes can be found [here](https://docs.sonarsource.com/sonarqube-server/9.9/setup-and-upgrade/release-upgrade-notes/).
A list of the improvements included in the current patch release can be found [here](https://sonarsource.atlassian.net/issues/?jql=project%20%3D%2010139%20AND%20fixVersion%20%3D%2015864%20AND%20issuetype%20%21%3D%20Task)

## 9.9.5-5
We have only made technical changes. You can find more details in the changelogs.

## 9.9.5-4
- Relicense own code to AGPL-3-only

## 9.9.5-3
* Fix of critical CVE-2024-41110 in library dependencies. This vulnerability could not be actively exploited, though.

## 9.9.5-2
We have only made technical changes. You can find more details in the changelogs.

## 9.9.5-1

* The Dogu now offers the SonarQube version LTS 9.9.5. The release notes of SonarQube can be found [here](https://docs.sonarsource.com/sonarqube-server/9.9/setup-and-upgrade/release-upgrade-notes/).
