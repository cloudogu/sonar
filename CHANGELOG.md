# SonarQube Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [v26.9.0-1] - 2026-12-02
### Changed
- [#201] Update SonarQube to v26.9.0
- [#201] Only allow upgrades to SonarQube v26.x from v25.12
- [#201] Bump go to v1.27.4

### Fixed
- [#201] Reinstall plugins on upgrade from SonarQube v25.x to v26.x
- [#201] Update plugins on upgrade from v26.2.0-1, v26.2.0-2 or v26.2.0-3
- [#201] Wait for SonarQube to be ready before collecting plugins in pre-upgrade
- [#201] Remove temporary admin in pre-upgrade even if collecting plugins fails

## [v26.2.0-3] - 2026-11-25
### Fixed
- [#199] Allow SonarQube to start with the proxy enabled and no proxy bypass hosts configured.

## [v26.2.0-2] - 2026-11-23
### Changed
- [#197] Update java base image to v21.0.13-3

### Security
- [#197] Fix [CVE-2026-114938](https://nvd.nist.gov/vuln/detail/CVE-2026-114938)

## [v26.2.0-1] - 2026-11-05
### Changed
- [#193] Update SonarQube to v26.2.0
  - the webapp of the community-branch-plugin is updated to v26.2.0 accordingly
- [#193] Update java base image to v21.0.13-1
- [#193] Require postgresql dogu >= v14.12-1, as SonarQube v26.2 dropped support for PostgreSQL 13
- [#193] Allow upgrade from SonarQube v25.x to v26.x
- [#193] Prevent the direct upgrade from SonarQube v25.x to v26.5 or newer due to a known upgrade bug
- [#193] Bump go to v1.27.3
- [#193] Bump go modules
- [#193] Update makefiles to v11.2.0
- [#193] Migrate sonarcarp mocks to mockery v3

### Fixed
- [#193] Remove CAS plugin on startup instead of post-upgrade
  - a leftover CAS plugin crashed SonarQube when upgrading from v25.1.0-5 or older to v26.x

## [v25.12.0-17] - 2026-10-07
### Fixed
- [#194] Allow unauthenticated requests to `/sonar/api/system/status` in sonarcarp
  - SonarQube for IDE requests the server status without its token, which sonarcarp answered with HTTP 401

## [v25.12.0-16] - 2026-09-22
### Changed
- [#191] Update java base image to v21.0.12-1

### Security
- [#191] Fix [CVE-2026-56854](https://avd.aquasec.com/nvd/2026/cve-2026-56854/)

## [v25.12.0-15] - 2026-09-21
### Fixed
- [#189] convert the comma separated `proxy/no_proxy_hosts` into the pipe separated list Java expects for `http.nonProxyHosts`

## [v25.12.0-14] - 2026-09-01
### Added
- [#185] update docs for multinode

## [v25.12.0-13] - 2026-08-14
### Fixed
- [#187] use correct ``no_proxy_hosts`` config key instead of ``no_proxy``

## [v25.12.0-12] - 2026-07-29
### Fixed
- [#183] deliver webapp for community-branch-plugin
  - when using the community-branch-plugin, the corresponding webapp is needed
  - After patching the webapp the disclaimer "This application is based on SonarQube™ but is not an official version provided by SonarSource Sàrl." is shown in the footerbar

## [v25.12.0-11] - 2026-07-01
### Added
- [#178] Configuration `health_timeout_seconds` to fix errors during upgrades caused by long-running migration tasks.

## [v25.12.0-10] - 2026-05-06
### Added
- [#175] integration tests for intercepting getbeamer calls
- [#176] use configured ces proxy for update center

## [v25.12.0-9] - 2026-04-23
### Fixed
 - [#172] Hide New-Mode-Tour to prevent interaction with warp menu

## [v25.12.0-8] - 2026-04-02
### Fixed
- [#170] Fix mail configuration because the location switched in sonar v25 from the `properties` to the `internal_properties` table.
  - Always update the mail configuration on every dogu start to fix v25 instances where no configuration was set.

## [v25.12.0-7] - 2026-04-01
### Added
- [#168] Remove outgoing getbeamer.com-calls (and the then breaking product news widget) via the configuration flag: `remove_product_news`

## [v25.12.0-6] - 2026-03-25
### Fixed
- [#166] Fix update and startup problems in the plugin process
- enable automatic integration tests in multinode pipeline

## [v25.12.0-5] - 2026-02-18
- [#163] Update Java-Base-Image to 21.0.10.4

## [v25.12.0-4] - 2026-02-13
### Security
- [#161] Fix Go stdlib [CVE-2025-68121](https://avd.aquasec.com/nvd/2025/cve-2025-68121/) used to compile the Sonarcarp binary

## [v25.12.0-3] - 2026-01-29
### Security
- [#159] CVE fixed: [cve-2025-15467](https://avd.aquasec.com/nvd/2025/cve-2025-15467/)

## [v25.12.0-2] - 2026-01-15
### Fixed
- [#156] Import quality profiles in CES-MN
  - Due to an error while importing quality profiles in CES-VM multiple temporary admin accounts have been created

## [v25.12.0-1] - 2025-12-29
### Changed
- [#148] Update documentation to aid understanding sonarcarp request handling
- [#154] Update SonarQube to v25.12.0.117093

## [v25.7.0-1] - 2025-11-18
### Changed
- [#149] Update SonarQube to v25.7.0.110598

## [v25.10.0-1] - 2025-11-12
### Changed
- [#146] Update SonarQube to v25.10.0.114319
- [#146] Update base image to v21.0.5-1

> **Important Notice:** Version **v25.10.0-1** was depublished because it was released prematurely.  

### Fixed
- [#144] Handle unauthenticated API request properly
- [#151] Make remove the need for authentication for the API endpoint `/sonar/batch`
  - default maven sonar goals must use the property `-Dsonar.token` to avoid `HTTP 401 Unauthenticated` results as `-Dsonar.login` is deprecated

> **Important Notice:** Version **v25.10.0-1** was depublished because it was released prematurely.

## [v25.1.0-6] - 2025-10-22
### Added
- [#136] Add upgrade validation to only allow upgrades from version 9.9.x to 25.1.x

### Changed
- [#136] Use reverse proxy for authentication against CAS-Dogu
    - Implement sonar carp that uses HTTP header authentication
    - Remove Sonar-CAS-Plugin from Sonar
- [#143] disable on-by-default sharing of analysis telemetry data

### Fixed
- Remove stale elasticsearch lockfiles after container start
  - left lockfiles may prohibit a proper SonarQube start

## [v25.1.0-5] - 2025-05-13
### Fixed
- [#132] Update sonar-Cas-Plugin to 6.1.0

## [v25.1.0-4] - 2025-04-29
### Changed
- [#129] Set sensible resource requests and limits

## [v25.1.0-3] - 2025-04-16
### Added
- [#127] Option to load quality profiles from a remote url, besides the old and still usable way to copy profiles in the `qualityprofiles` volume.
Configure url with `profiles/url` configuration. See `dogu.json` for more configuration keys like for credentials.

## [v25.1.0-2] - 2025-03-27
### Fixed
- [#124] Authorization problems when the Dogu is executed in the CES multinode context. Project authorizations may be activated for the default admin group.

## [v25.1.0-1] - 2025-03-04
- [#121] Update Sonarqube to 2025.1 (LTS version)
- [#121] Update Sonar cas plugin to 6.0.0

## [v9.9.8-2] - 2025-02-12
### Fixed
- [#122] Exit on invalid logging key configuration

### Removed
- Remove duplicated config keys in dogu.json

## [v9.9.8-1] - 2025-01-13
- [#118] Update SonarQube to 9.9.8.100196
- [#118] Update dogu-build-lib to 3.0.0, ces-build-lib to 4.0.1 
- [#118] Added directory creation for trivy output in Dockerfile
- [#118] Update cas plugin version in goss to sonar-cas-plugin-5.1.0.jar
- [#118] Update cas plugin to 5.1.0
- [#118] Update Java Base Image to 17.0.13-1
- [#116] Update Makefiles to 9.5.0

## [v9.9.7-1] - 2024-11-04
### Changed
- [#114] upgrade SonarQube to 9.9.7
- [#114] upgrade dogu-build-lib to 2.5.0
- [#114] temporarily ignore CVE-2024-1597 until 10LTA

## [v9.9.5-5] - 2024-09-25
### Changed
- Switch to new CAS service account structure in dogu.json

## [v9.9.5-4] - 2024-09-18
### Changed
- Relicense to AGPL-3.0-only

## [v9.9.5-3] - 2024-08-07
### Changed
- Update base image to OpenJDK 17.0.12-1
- Update Alpine to 3.20.2-1

### Security
- [#108] close CVE-2024-41110

## [v9.9.5-2] - 2024-07-01
### Changed
- Update base image to java:17.0.11-3 to use doguctl v0.12.0 (#106)

## [v9.9.5-1] - 2024-06-06
### Changed
- [#104] upgrade SonarQube to LTS 9.9.5

## [v9.9.4-1] - 2024-02-19
### Changed
- [#100] upgrade SonarQube to LTS 9.9.4

### Security
- Fix CVE-2022-45047 / CVE-2022-45047

## [v9.9.3-1] - 2024-02-01
### Changed
- [#98] upgrade SonarQube to LTS 9.9.3
- upgrade base image to Java 17.0.9-1

## [v9.9.1-7] - 2023-10-23
### Fixed
- [#96] Fixed CVE-2023-35945 CVE-2023-38039 CVE-2023-38545 CVE-2023-39417 CVE-2023-44487

### Changed
- [#96] Update base image to reduce vulnerable packages

## [v9.9.1-6] - 2023-06-27
### Added
- [#92] Configuration options for resource requirements
- [#92] Defaults for CPU and memory requests

## [v9.9.1-5] - 2023-06-12
### Fixed
- Fixed elasticsearch bootstrap error where `vm.max_map_count` is too low (#90)
  - Set `node.store.allow_mmap` to `false` and restrict the usage of `mmap` in k8s environments to avoid elasticsearch bootstrap error. This option is used to avoid usage of privileged containers.

## [v9.9.1-4] - 2023-06-05
### Fixed
- Temporary user creation during dogu start (#88)
- Permissions of the temporary admin user used to import quality profiles (#88)
- Add admin group to default permission template if it exists (#88)

### Changed
- Blocked updates from versions prior to 8.x

### Added
- German translations for permission docs

## [v9.9.1-3] - 2023-05-15
### Changed
- Update CAS plugin to version v5.0.2 (#86)

## [v9.9.1-2] - 2023-05-11
### Fixed
- Update installed plugins when upgrading to sonar 9.9.1

### Changed
- Update Cypress and Integration-Tests-Library to fix integration tests

## [v9.9.1-1] - 2023-05-04
### Changed
- Upgrade sonar to version 9.9.1.69595 (#80)
- Update sonar-cas-plugin to version [5.0.0](https://github.com/cloudogu/sonar-cas-plugin/releases/tag/v5.0.0) (#80)

## [v8.9.8-3] - 2023-04-21
### Fixed
- Update installed packages and base image to reduce vulnerable packages (#81)

## [v8.9.8-2] - 2022-08-22
### Changed
- Update sonar-cas-plugin to version [4.2.1](https://github.com/cloudogu/sonar-cas-plugin/releases/tag/v4.2.1) (#78)
- Add missing makefile content from v6.0.3

## [v8.9.8-1] - 2022-07-12
### Changed
- Upgrade sonar to version 8.9.8-54436 (#76)
- Update Makefiles to 6.0.3

## [v8.9.6-2] - 2022-04-04
### Changed
- Upgrade java base image to 11.0.14-3

## [v8.9.6-1] - 2021-12-22
### Changed
- Upgrade sonar to 8.9.6 to fix jndi vulnerability of version 2.16.0 (#74)

## [v8.9.5-1] - 2021-12-20
### Changed
- Upgrade sonar to 8.9.5 to fix jndi vulnerability

## [v8.9.2-2] - 2021-12-13
### Fixed
- disable jndi lookup due to a vulnerability (69, https://community.sonarsource.com/t/sonarqube-and-the-log4j-vulnerability/54721)

## [v8.9.2-1] - 2021-11-24
- Re-release of 8.9.0-5 to use correct version

## [v8.9.0-5] - 2021-11-23
### Added
- Make log level configurable

### Changed
- Upgrade to SonarQube 8.9.2; #67
- Upgrade to java base image 11.0.11-2
- Switch to dogu.json format v2
- Switch to Cypress/Cucumber integration tests
- Upgrade to sonar-cas-plugin v4.2.0

## [v8.9.0-6] - 2021-12-15
### Fixed
- disable jndi lookup due to a vulnerability (69, https://community.sonarsource.com/t/sonarqube-and-the-log4j-vulnerability/54721)

## [v8.9.0-4] - 2021-07-28
### Added
- Add CAS proxy ticketing (#65)

### Changed
- Switch from CAS specification 2.0 to 3.0 (#65)

## [v8.9.0-3] - 2021-07-19
### Fixed
- Fix CAS authentication error with previously logged-in users during migration (#63)

## [v8.9.0-2] - 2021-06-16
### Removed
- Removed global proxy mechanism (#61)

## [v8.9.0-1] - 2021-06-03

### Added
- agent settings for the new version of the community-branch-plugin (1.8.0+)

### Changed
- update to new LTS version 8.9 (#59)
- update CAS plugin to version 4.0.0
- any installed versions of the community-branch-plugin will be removed when upgrading to SonarQube 8.9
- SonarQube inlines a lot of functionality that was previously supplied as plugin. Please refer to the SonarQube [documentation](https://docs.sonarqube.org/latest/instance-administration/plugin-version-matrix/) for detailed information. The following plugins will be moved to `extensions/deprecated-plugins` if the upgrade script detects them (#59):
  - C# Code Quality and Security
  - CFamily Code Quality and Security
  - COBOL Code Quality
  - Git
  - GitHub Authentication for SonarQube
  - JaCoCo
  - Java Code Quality and Security
  - PHP Code Quality and Security
  - Python Code Quality and Security
  - RPG Code Quality
  - SAML 2.0 Authentication for SonarQube 	Bundled
  - SonarABAP
  - SonarApex
  - SonarCSS
  - SonarFlex
  - SonarGo
  - SonarHTML
  - SonarJS
  - SonarKotlin
  - SonarPLI
  - SonarPLSQL
  - SonarRuby
  - SonarScala
  - SonarSwift
  - SonarTS
  - SonarTSQL
  - SonarVB6
  - SonarXML
  - Svn
  - VB.NET Code Quality and Security

## [v7.9.4-4] - 2021-02-18
### Changed
- Members of the CES administrator group receive project admin permissions for new projects (#3)
- CES_ADMIN group can be enabled to administer all projects using the key `amend_projects_with_ces_admin_permissions`
(see `dogu.json` for details) (#3)

## [v7.9.4-3] - 2021-02-01
### Fixed
- pass truststore as jvm options to compute engine (#56)

### Changed
- Update dogu-build-lib to `v1.1.1`
- Update zalenium-build-lib to `v2.1.0`
- toggle video recording with build parameter (#53)

## [v7.9.4-2] - 2020-12-14
### Added
- Added the ability to configure the memory limits with `cesapp edit-config`
- Ability to configure the `MaxRamPercentage` and `MinRamPercentage` for the sonar main/web/search/compute processes inside the container via `cesapp edit-conf` (#51)

## [v7.9.4-1] - 2020-11-13
### Changed
- Upgrade to SonarQube 7.9.4 LTS; #49
- Upgrade java base image to 11.0.5-4

## [v7.9.3-3] - 2020-09-07
### Changed
- Changed order of plugin installation and quality profile import (#46)
    - Quality profiles may depend on plugins. This change guarantees a restart of SonarQube if quality profiles are about to be imported
    - There will be no additional restart if no quality profiles are supposed to be imported

## [v7.9.3-2] - 2020-08-14
### Changed
* Removed sonarqubedoguadmin
* An admin with a random name is generated at every startup for configuration and removed after startup

## [v7.9.3-1] - 2020-06-18
### Fixed
* Fixed bug where a new dogu admin user was created on each restart

### Added
* Add automated release process
* The pre-Upgrade script now will delete es6 cache when upgrading from 7.9.1-4 or lower

### Changed 
* Update SonarQube from 7.9.1 to 7.9.3

## [7.9.1-4] - 2020-01-29

### Added
* Compatibility to community branch plugin 

## [7.9.1-3] - 2020-01-24

### Changed
* Configure update center url before starting sonar
* Restart sonar after installing default plugins

## [7.9.1-2] - 2020-01-16

### Added

* config key `sonar.plugins.default` which may contain a comma separated list with plugin names that are installed on startup

## [7.9.1-1] - 2020-01-02

SonarQube 7.9.1 LTS

Make sure to upgrade ces-commons package to at least v0.2.0 before upgrading to this version.

### Changed
* Upgrade to Java 11
* Upgrade to SonarQube 7.9.1
* Upgrade sonar-cas-plugin
