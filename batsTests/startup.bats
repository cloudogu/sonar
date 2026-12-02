#! /bin/bash
export BATS_TEST_START_TIME="0"
export BATSLIB_FILE_PATH_REM=""
export BATSLIB_FILE_PATH_ADD=""
export output=""
export status=""

load '/workspace/target/bats_libs/bats-support/load.bash'
load '/workspace/target/bats_libs/bats-assert/load.bash'
load '/workspace/target/bats_libs/bats-mock/load.bash'
load '/workspace/target/bats_libs/bats-file/load.bash'

setup() {
  export STARTUP_DIR=/workspace/resources/
  doguctl="$(mock_create)"
  export doguctl
  ln -s "${doguctl}" "${BATS_TMPDIR}/doguctl"

  curl="$(mock_create)"
  export curl
  ln -s "${curl}" "${BATS_TMPDIR}/curl"

  sha256sum="$(mock_create)"
  export sha256sum
  ln -s "${sha256sum}" "${BATS_TMPDIR}/sha256sum"

  awk="$(mock_create)"
  export awk
  ln -s "${awk}" "${BATS_TMPDIR}/awk"

  unzip="$(mock_create)"
  export unzip
  ln -s "${unzip}" "${BATS_TMPDIR}/unzip"

  rm="$(mock_create)"
  export rm
  ln -s "${rm}" "${BATS_TMPDIR}/rm"

  psql="$(mock_create)"
  export psql
  ln -s "${psql}" "${BATS_TMPDIR}/psql"

  export PATH="${BATS_TMPDIR}:${PATH}"
}

teardown() {
  unset STARTUP_DIR
  /bin/rm "${BATS_TMPDIR}/doguctl"
  /bin/rm "${BATS_TMPDIR}/curl"
  /bin/rm "${BATS_TMPDIR}/sha256sum"
  /bin/rm "${BATS_TMPDIR}/awk"
  /bin/rm "${BATS_TMPDIR}/unzip"
  /bin/rm "${BATS_TMPDIR}/rm"
  /bin/rm "${BATS_TMPDIR}/psql"
}

@test "should return 0 when admin groups should be amended" {
  mock_set_status "${doguctl}" 0
  mock_set_output "${doguctl}" '2025-03-19 11:22:33' 1
  mock_set_output "${doguctl}" '1970-01-01' 2

  source /workspace/resources/startup.sh

  run shouldAddCesAdminGroupToAllProjects

  assert_success
  assert_line "All projects should be amended with CES-Admin group permissions..."
  assert_equal "$(mock_get_call_num "${doguctl}")" "2"
  assert_equal "$(mock_get_call_args "${doguctl}" "1")" "config amend_projects_with_ces_admin_permissions --default none"
  assert_equal "$(mock_get_call_args "${doguctl}" "2")" "config amend_projects_with_ces_admin_permissions_last_status --default 1970-01-01"
}

@test "should return 0 when admin groups should be amended even for invalid date from local-registry" {
  mock_set_status "${doguctl}" 0
  mock_set_output "${doguctl}" '2025-03-19 11:22:33' 1
  mock_set_output "${doguctl}" 'foo_bar' 2

  source /workspace/resources/startup.sh

  run shouldAddCesAdminGroupToAllProjects

  assert_success
  assert_line "All projects should be amended with CES-Admin group permissions..."
  assert_equal "$(mock_get_call_num "${doguctl}")" "2"
  assert_equal "$(mock_get_call_args "${doguctl}" "1")" "config amend_projects_with_ces_admin_permissions --default none"
  assert_equal "$(mock_get_call_args "${doguctl}" "2")" "config amend_projects_with_ces_admin_permissions_last_status --default 1970-01-01"
}

@test "should return 1 when admin groups should not be amended" {
  mock_set_status "${doguctl}" 0
  mock_set_output "${doguctl}" '2025-03-19 11:22:33' 1
  mock_set_output "${doguctl}" '2025-03-20 11:22:33' 2

  source /workspace/resources/startup.sh

  run shouldAddCesAdminGroupToAllProjects

  assert_failure
  assert_line "Skip amending projects with CES-Admin group permissions..."
  assert_equal "$(mock_get_call_num "${doguctl}")" "2"
  assert_equal "$(mock_get_call_args "${doguctl}" "1")" "config amend_projects_with_ces_admin_permissions --default none"
  assert_equal "$(mock_get_call_args "${doguctl}" "2")" "config amend_projects_with_ces_admin_permissions_last_status --default 1970-01-01"
}


@test "should return 1 when checking admin groups should be amended for error in registry" {
  mock_set_status "${doguctl}" 1 1
  mock_set_output "${doguctl}" '2025-03-19 11:22:33' 1

  source /workspace/resources/startup.sh

  run shouldAddCesAdminGroupToAllProjects

  assert_failure
  assert_line "ERROR: Reading the registry 'amend_projects_with_ces_admin_permissions' failed with exitCode 1."
  assert_equal "$(mock_get_call_num "${doguctl}")" "1"
}

@test "should return 1 when checking admin groups should be amended for error parsing date" {
  mock_set_status "${doguctl}" 0
  mock_set_output "${doguctl}" 'foo_bar' 1

  source /workspace/resources/startup.sh

  run shouldAddCesAdminGroupToAllProjects

  assert_failure
  # date quotes the value with ' or ‘…’ depending on the locale
  assert_line --regexp "^date: invalid date .*foo_bar.*$"
  assert_line "ERROR: Parsing timestamp from registry 'amend_projects_with_ces_admin_permissions'"
  assert_equal "$(mock_get_call_num "${doguctl}")" "1"
}

@test "should return 1 when checking admin groups should be amended for error in local-registry" {
  mock_set_status "${doguctl}" 0 1
  mock_set_output "${doguctl}" '2025-03-19 11:22:33' 1
  mock_set_status "${doguctl}" 1 2

  source /workspace/resources/startup.sh

  run shouldAddCesAdminGroupToAllProjects

  assert_failure
  assert_line "ERROR: Reading the registry 'amend_projects_with_ces_admin_permissions_last_status' failed with exitCode 1."
  assert_equal "$(mock_get_call_num "${doguctl}")" "2"
}

@test "should return 1 when checking admin groups should be amended for 'none' entry" {
  mock_set_status "${doguctl}" 0 1
  mock_set_output "${doguctl}" 'none' 1
  mock_set_output "${doguctl}" '1970-01-01' 2

  source /workspace/resources/startup.sh

  run shouldAddCesAdminGroupToAllProjects

  assert_failure
  assert_line "Skip amending projects with CES-Admin group permissions..."
  assert_equal "$(mock_get_call_num "${doguctl}")" "1"
  assert_equal "$(mock_get_call_args "${doguctl}" "1")" "config amend_projects_with_ces_admin_permissions --default none"
}

@test "should update timestamp in 'resetAddCesAdminGroupToProjectKey'" {
  mock_set_status "${doguctl}" 0 1

  source /workspace/resources/startup.sh

  run resetAddCesAdminGroupToProjectKey

  local currentDate
  currentDate=$(date "+%Y-%m-%d")

  assert_success
  assert_equal "$(mock_get_call_num "${doguctl}")" "1"
  assert_regex "$(mock_get_call_args "${doguctl}" "1")" "config amend_projects_with_ces_admin_permissions_last_status ${currentDate} .*"
}

@test "should return 1 when update timestamp in 'resetAddCesAdminGroupToProjectKey' for error in registry" {
  mock_set_status "${doguctl}" 1 1

  source /workspace/resources/startup.sh

  run resetAddCesAdminGroupToProjectKey

  local currentDate
  currentDate=$(date "+%Y-%m-%d")

  assert_failure
  assert_line "ERROR: Writing the registry key 'amend_projects_with_ces_admin_permissions_last_status' failed with exitCode 1."
  assert_equal "$(mock_get_call_num "${doguctl}")" "1"
  assert_regex "$(mock_get_call_args "${doguctl}" "1")" "config amend_projects_with_ces_admin_permissions_last_status ${currentDate} .*"
}

@test "should not download any profile resource if no profile url was configured" {
  mock_set_status "${doguctl}" 0 1
  mock_set_output "${doguctl}" "empty" 1

  source /workspace/resources/startup.sh

  run downloadQualityProfiles

  assert_success
  assert_equal "$(mock_get_call_num "${doguctl}")" "1"
  assert_line "No profile URLs to import."
}

@test "should fetch configured profile url and extract it" {
  mock_set_status "${doguctl}" 0
  mock_set_output "${doguctl}" "cloudogu.com/nexus/profiles.zip" 1
  # Skip credentials
  mock_set_output "${doguctl}" "empty" 2
  mock_set_output "${doguctl}" "empty" 3
  mock_set_output "${doguctl}" "empty" 4
  # Skip proxy
  mock_set_output "${doguctl}" "empty" 5
  # Retry limit
  mock_set_output "${doguctl}" "5" 6
  # Old hash
  mock_set_output "${doguctl}" "empty" 7
  # Flag Force upload
  mock_set_output "${doguctl}" "false" 8

  mock_set_status "${curl}" 0 1
  mock_set_output "${curl}" "200" 1

  mock_set_status "${sha256sum}" 0 1
  mock_set_output "${sha256sum}" "205b16da72842143a6fa1849126b7bd74b5d12a609387d3d037fb104440ea349  /var/lib/qualityprofiles/profiles.zip" 1

  mock_set_status "${awk}" 0 1
  mock_set_output "${awk}" "205b16da72842143a6fa1849126b7bd74b5d12a609387d3d037fb104440ea349" 1

  mock_set_status "${unzip}" 0 1

  mock_set_status "${rm}" 0 1
  mock_set_output "${rm}" "" 1

  source /workspace/resources/startup.sh

  run downloadQualityProfiles

  assert_success
  assert_equal "$(mock_get_call_num "${doguctl}")" "8"
  assert_equal "$(mock_get_call_args "${doguctl}" "1")" 'config --default empty profiles/url'
  assert_equal "$(mock_get_call_args "${doguctl}" "2")" 'config --default empty profiles/user'
  assert_equal "$(mock_get_call_args "${doguctl}" "3")" 'config -e --default empty profiles/password'
  assert_equal "$(mock_get_call_args "${doguctl}" "4")" 'config profiles/allow_insecure'
  assert_equal "$(mock_get_call_args "${doguctl}" "5")" 'config --global proxy/enabled'
  assert_equal "$(mock_get_call_args "${doguctl}" "6")" 'config profiles/retry_limit'
  assert_equal "$(mock_get_call_args "${doguctl}" "7")" 'config --default empty profiles/archive_sum'
  assert_equal "$(mock_get_call_args "${doguctl}" "8")" 'config profiles/force_upload'
  assert_equal "$(mock_get_call_args "${curl}" "1")" '-w %{http_code} --silent --retry 5 -o /var/lib/qualityprofiles/profiles.zip cloudogu.com/nexus/profiles.zip'
  assert_equal "$(mock_get_call_args "${sha256sum}" "1")" '/var/lib/qualityprofiles/profiles.zip'
  assert_equal "$(mock_get_call_args "${awk}" "1")" '{print ""$1""}'
  assert_equal "$(mock_get_call_args "${unzip}" "1")" '/var/lib/qualityprofiles/profiles.zip -d /var/lib/qualityprofiles'
  assert_equal "$(mock_get_call_args "${rm}" "1")" '/var/lib/qualityprofiles/profiles.zip'
  assert_line "Download URL: cloudogu.com/nexus/profiles.zip"
  assert_line "Retry limit: 5"
  assert_line "Determine quality profiles hash"
  assert_line "Extract quality profiles archive"
}

@test "should do nothing if checksums are equal" {
  mock_set_status "${doguctl}" 0
  mock_set_output "${doguctl}" "cloudogu.com/nexus/profiles.zip" 1
  # Skip credentials
  mock_set_output "${doguctl}" "empty" 2
  mock_set_output "${doguctl}" "empty" 3
  mock_set_output "${doguctl}" "empty" 4
  # Skip proxy
  mock_set_output "${doguctl}" "empty" 5
  # Retry limit
  mock_set_output "${doguctl}" "5" 6
  # Old hash
  mock_set_output "${doguctl}" "205b16da72842143a6fa1849126b7bd74b5d12a609387d3d037fb104440ea349" 7
  # Flag Force upload
  mock_set_output "${doguctl}" "false" 8

  mock_set_status "${curl}" 0 1
  mock_set_output "${curl}" "200" 1

  mock_set_status "${sha256sum}" 0 1
  mock_set_output "${sha256sum}" "205b16da72842143a6fa1849126b7bd74b5d12a609387d3d037fb104440ea349  /var/lib/qualityprofiles/profiles.zip" 1

  mock_set_status "${awk}" 0 1
  mock_set_output "${awk}" "205b16da72842143a6fa1849126b7bd74b5d12a609387d3d037fb104440ea349" 1

  mock_set_status "${rm}" 0 1
  mock_set_output "${rm}" "" 1

  source /workspace/resources/startup.sh

  run downloadQualityProfiles

  assert_success
  assert_equal "$(mock_get_call_num "${doguctl}")" "8"
  assert_equal "$(mock_get_call_args "${doguctl}" "1")" 'config --default empty profiles/url'
  assert_equal "$(mock_get_call_args "${doguctl}" "2")" 'config --default empty profiles/user'
  assert_equal "$(mock_get_call_args "${doguctl}" "3")" 'config -e --default empty profiles/password'
  assert_equal "$(mock_get_call_args "${doguctl}" "4")" 'config profiles/allow_insecure'
  assert_equal "$(mock_get_call_args "${doguctl}" "5")" 'config --global proxy/enabled'
  assert_equal "$(mock_get_call_args "${doguctl}" "6")" 'config profiles/retry_limit'
  assert_equal "$(mock_get_call_args "${doguctl}" "7")" 'config --default empty profiles/archive_sum'
  assert_equal "$(mock_get_call_args "${doguctl}" "8")" 'config profiles/force_upload'
  assert_equal "$(mock_get_call_args "${curl}" "1")" '-w %{http_code} --silent --retry 5 -o /var/lib/qualityprofiles/profiles.zip cloudogu.com/nexus/profiles.zip'
  assert_equal "$(mock_get_call_args "${sha256sum}" "1")" '/var/lib/qualityprofiles/profiles.zip'
  assert_equal "$(mock_get_call_args "${awk}" "1")" '{print ""$1""}'
  assert_equal "$(mock_get_call_args "${rm}" "1")" '/var/lib/qualityprofiles/profiles.zip'
  assert_line "Download URL: cloudogu.com/nexus/profiles.zip"
  assert_line "Retry limit: 5"
  assert_line "Determine quality profiles hash"
  assert_line "Quality profiles archive did not change."
}

@test "should upload if checksums are equal and force upload flag is true" {
  mock_set_status "${doguctl}" 0 1
  mock_set_output "${doguctl}" "cloudogu.com/nexus/profiles.zip" 1
  # Skip credentials
  mock_set_output "${doguctl}" "empty" 2
  mock_set_output "${doguctl}" "empty" 3
  mock_set_output "${doguctl}" "empty" 4
  # Skip proxy
  mock_set_output "${doguctl}" "empty" 5
  # Retry limit
  mock_set_output "${doguctl}" "5" 6
  # Old hash
  mock_set_output "${doguctl}" "205b16da72842143a6fa1849126b7bd74b5d12a609387d3d037fb104440ea349" 7
  # Flag Force upload
  mock_set_output "${doguctl}" "true" 8

  mock_set_status "${curl}" 0 1
  mock_set_output "${curl}" "200" 1

  mock_set_status "${sha256sum}" 0 1
  mock_set_output "${sha256sum}" "205b16da72842143a6fa1849126b7bd74b5d12a609387d3d037fb104440ea349  /var/lib/qualityprofiles/profiles.zip" 1

  mock_set_status "${awk}" 0 1
  mock_set_output "${awk}" "205b16da72842143a6fa1849126b7bd74b5d12a609387d3d037fb104440ea349" 1

  mock_set_status "${unzip}" 0 1

  mock_set_status "${rm}" 0 1
  mock_set_output "${rm}" "" 1

  source /workspace/resources/startup.sh

  run downloadQualityProfiles

  assert_success
  assert_equal "$(mock_get_call_num "${doguctl}")" "8"
  assert_equal "$(mock_get_call_args "${doguctl}" "1")" 'config --default empty profiles/url'
  assert_equal "$(mock_get_call_args "${doguctl}" "2")" 'config --default empty profiles/user'
  assert_equal "$(mock_get_call_args "${doguctl}" "3")" 'config -e --default empty profiles/password'
  assert_equal "$(mock_get_call_args "${doguctl}" "4")" 'config profiles/allow_insecure'
  assert_equal "$(mock_get_call_args "${doguctl}" "5")" 'config --global proxy/enabled'
  assert_equal "$(mock_get_call_args "${doguctl}" "6")" 'config profiles/retry_limit'
  assert_equal "$(mock_get_call_args "${doguctl}" "7")" 'config --default empty profiles/archive_sum'
  assert_equal "$(mock_get_call_args "${doguctl}" "8")" 'config profiles/force_upload'
  assert_equal "$(mock_get_call_args "${curl}" "1")" '-w %{http_code} --silent --retry 5 -o /var/lib/qualityprofiles/profiles.zip cloudogu.com/nexus/profiles.zip'
  assert_equal "$(mock_get_call_args "${sha256sum}" "1")" '/var/lib/qualityprofiles/profiles.zip'
  assert_equal "$(mock_get_call_args "${awk}" "1")" '{print ""$1""}'
  assert_equal "$(mock_get_call_args "${unzip}" "1")" '/var/lib/qualityprofiles/profiles.zip -d /var/lib/qualityprofiles'
  assert_equal "$(mock_get_call_args "${rm}" "1")" '/var/lib/qualityprofiles/profiles.zip'
  assert_line "Download URL: cloudogu.com/nexus/profiles.zip"
  assert_line "Retry limit: 5"
  assert_line "Determine quality profiles hash"
  assert_line "Flag force_upload is true. Keep in mind to turn this configuration to false after using it."
  assert_line "Extract quality profiles archive"
}

@test "should do nothing on error http code" {
  mock_set_status "${doguctl}" 0
  mock_set_output "${doguctl}" "cloudogu.com/nexus/profiles.zip" 1
  # Skip credentials
  mock_set_output "${doguctl}" "empty" 2
  mock_set_output "${doguctl}" "empty" 3
  mock_set_output "${doguctl}" "empty" 4
  # Skip proxy
  mock_set_output "${doguctl}" "empty" 5
  # Retry limit
  mock_set_output "${doguctl}" "5" 6

  mock_set_status "${curl}" 0 1
  mock_set_output "${curl}" "400" 1

  mock_set_status "${rm}" 0 1
  mock_set_output "${rm}" "" 1

  source /workspace/resources/startup.sh

  run downloadQualityProfiles

  assert_success
  assert_equal "$(mock_get_call_num "${doguctl}")" "6"
  assert_equal "$(mock_get_call_args "${doguctl}" "1")" 'config --default empty profiles/url'
  assert_equal "$(mock_get_call_args "${doguctl}" "2")" 'config --default empty profiles/user'
  assert_equal "$(mock_get_call_args "${doguctl}" "3")" 'config -e --default empty profiles/password'
  assert_equal "$(mock_get_call_args "${doguctl}" "4")" 'config profiles/allow_insecure'
  assert_equal "$(mock_get_call_args "${doguctl}" "5")" 'config --global proxy/enabled'
  assert_equal "$(mock_get_call_args "${doguctl}" "6")" 'config profiles/retry_limit'
  assert_equal "$(mock_get_call_args "${curl}" "1")" '-w %{http_code} --silent --retry 5 -o /var/lib/qualityprofiles/profiles.zip cloudogu.com/nexus/profiles.zip'
  assert_equal "$(mock_get_call_args "${rm}" "1")" '/var/lib/qualityprofiles/profiles.zip'
  assert_line "Download URL: cloudogu.com/nexus/profiles.zip"
  assert_line "Retry limit: 5"
  assert_line "Returned http code 400 on getting profiles archive. Return"
}

@test "should use configured credentials and proxy settings" {
  mock_set_status "${doguctl}" 0
  mock_set_output "${doguctl}" "cloudogu.com/nexus/profiles.zip" 1
  # Credentials
  mock_set_output "${doguctl}" "user" 2
  mock_set_output "${doguctl}" "password" 3
  mock_set_output "${doguctl}" "true" 4
  # proxy
  mock_set_output "${doguctl}" "true" 5
  mock_set_output "${doguctl}" "domain.com,cloudogu.com" 6
  mock_set_output "${doguctl}" "proxyHost" 7
  mock_set_output "${doguctl}" "3128" 8
  mock_set_output "${doguctl}" "proxyUser" 9
  mock_set_output "${doguctl}" "proxyPw" 10
  # Retry limit
  mock_set_output "${doguctl}" "5" 11

  mock_set_status "${curl}" 0 1
  mock_set_output "${curl}" "400" 1

  mock_set_status "${rm}" 0 1
  mock_set_output "${rm}" "" 1

  source /workspace/resources/startup.sh

  run downloadQualityProfiles

  assert_success
  assert_equal "$(mock_get_call_num "${doguctl}")" "11"
  assert_equal "$(mock_get_call_args "${doguctl}" "1")" 'config --default empty profiles/url'
  assert_equal "$(mock_get_call_args "${doguctl}" "2")" 'config --default empty profiles/user'
  assert_equal "$(mock_get_call_args "${doguctl}" "3")" 'config -e --default empty profiles/password'
  assert_equal "$(mock_get_call_args "${doguctl}" "4")" 'config profiles/allow_insecure'
  assert_equal "$(mock_get_call_args "${doguctl}" "5")" 'config --global proxy/enabled'
  assert_equal "$(mock_get_call_args "${doguctl}" "6")" 'config --global --default empty proxy/no_proxy_hosts'
  assert_equal "$(mock_get_call_args "${doguctl}" "7")" 'config --default empty --global proxy/server'
  assert_equal "$(mock_get_call_args "${doguctl}" "8")" 'config --default empty --global proxy/port'
  assert_equal "$(mock_get_call_args "${doguctl}" "9")" 'config --global --default empty proxy/user'
  assert_equal "$(mock_get_call_args "${doguctl}" "10")" 'config --global --default empty proxy/password'
  assert_equal "$(mock_get_call_args "${doguctl}" "11")" 'config profiles/retry_limit'
  assert_equal "$(mock_get_call_args "${curl}" "1")" '-u user:password -k -x proxyHost:3128 --proxy-user proxyUser:proxyPw -w %{http_code} --silent --retry 5 -o /var/lib/qualityprofiles/profiles.zip cloudogu.com/nexus/profiles.zip'
  assert_equal "$(mock_get_call_args "${rm}" "1")" '/var/lib/qualityprofiles/profiles.zip'
  assert_line "Download URL: cloudogu.com/nexus/profiles.zip"
  assert_line "Retry limit: 5"
  assert_line "Returned http code 400 on getting profiles archive. Return"
}

@test "should convert the comma separated no_proxy_hosts into a pipe separated list" {
  mock_set_status "${doguctl}" 0
  # proxy/enabled
  mock_set_output "${doguctl}" "true" 1
  # fqdn
  mock_set_output "${doguctl}" "ces.example.com" 2
  # proxy/no_proxy_hosts
  mock_set_output "${doguctl}" "*.example.com, cloudogu.com" 3

  source /workspace/resources/startup.sh

  export SONAR_PROPERTIES_FILE="${BATS_TMPDIR}/sonar.properties"
  : > "${SONAR_PROPERTIES_FILE}"

  run appendJavaNonProxyHosts

  assert_success
  assert_equal "$(mock_get_call_num "${doguctl}")" "3"
  assert_equal "$(mock_get_call_args "${doguctl}" "1")" 'config --global --default false proxy/enabled'
  local emptyDefault=""
  assert_equal "$(mock_get_call_args "${doguctl}" "2")" "config --global --default ${emptyDefault} fqdn"
  assert_equal "$(mock_get_call_args "${doguctl}" "3")" 'config --global --default empty proxy/no_proxy_hosts'
  assert_equal "$(cat "${SONAR_PROPERTIES_FILE}")" 'http.nonProxyHosts=localhost|127.*|[::1]|ces.example.com|*.example.com|cloudogu.com'

  /bin/rm -f "${SONAR_PROPERTIES_FILE}"
  unset SONAR_PROPERTIES_FILE
}

@test "should keep the default non proxy hosts when no_proxy_hosts is missing" {
  source /workspace/resources/startup.sh

  doguctl() {
    case "${@: -1}" in
      proxy/enabled) printf 'true\n' ;;
      fqdn) printf 'ces.example.com\n' ;;
      proxy/no_proxy_hosts)
        # Like doguctl, reject a missing key unless a non-empty default is supplied.
        [[ "$#" -eq 5 && "$3" == "--default" && -n "$4" ]] || return 1
        printf '%s\n' "$4"
        ;;
    esac
  }
  SONAR_PROPERTIES_FILE="${BATS_TEST_TMPDIR}/sonar.properties"

  appendJavaNonProxyHosts

  assert_equal "$(cat "${SONAR_PROPERTIES_FILE}")" 'http.nonProxyHosts=localhost|127.*|[::1]|ces.example.com'
}

@test "should not write non proxy hosts when the proxy is disabled" {
  mock_set_status "${doguctl}" 0
  mock_set_output "${doguctl}" "false" 1

  source /workspace/resources/startup.sh

  export SONAR_PROPERTIES_FILE="${BATS_TMPDIR}/sonar.properties"
  : > "${SONAR_PROPERTIES_FILE}"

  run appendJavaNonProxyHosts

  assert_success
  assert_equal "$(mock_get_call_num "${doguctl}")" "1"
  assert_equal "$(cat "${SONAR_PROPERTIES_FILE}")" ''

  /bin/rm -f "${SONAR_PROPERTIES_FILE}"
  unset SONAR_PROPERTIES_FILE
}

@test "should set mail configuration" {

  mock_set_status "${psql}" 0
  mock_set_output "${psql}" "0" 1

  export MAIL_ADDRESS="test@cloudogu.invalid"

  source /workspace/resources/startup.sh

  run upsertMailConfiguration

  assert_success
  assert_line "Setting email configuration..."
  local actual_args
  actual_args=$(mock_get_call_args "${psql}" "1")

  assert_equal "$(contains "$actual_args" "INSERT INTO internal_properties (kee, is_empty, text_value, created_at)")" "0"
  assert_equal "$(contains "$actual_args" "VALUES")" "0"
  assert_equal "$(contains "$actual_args" "('email.smtp_host.secured', 'f', 'postfix', (extract(epoch from now()) * 1000)::bigint),")" "0"
  assert_equal "$(contains "$actual_args" "('email.smtp_port.secured', 'f', '25', (extract(epoch from now()) * 1000)::bigint),")" "0"
  assert_equal "$(contains "$actual_args" "('email.smtp_username.secured', 't', '', (extract(epoch from now()) * 1000)::bigint),")" "0"
  assert_equal "$(contains "$actual_args" "('email.smtp_password.secured', 't', '', (extract(epoch from now()) * 1000)::bigint),")" "0"
  assert_equal "$(contains "$actual_args" "('email.smtp_secure_connection.secured', 'f', 'NONE', (extract(epoch from now()) * 1000)::bigint),")" "0"
  assert_equal "$(contains "$actual_args" "('email.smtp.auth.method', 'f', 'BASIC', (extract(epoch from now()) * 1000)::bigint),")" "0"
  assert_equal "$(contains "$actual_args" "('email.prefix', 'f', '[SONARQUBE]', (extract(epoch from now()) * 1000)::bigint),")" "0"
  assert_equal "$(contains "$actual_args" "('email.from', 'f', 'test@cloudogu.invalid', (extract(epoch from now()) * 1000)::bigint)")" "0"
  assert_equal "$(contains "$actual_args" "ON CONFLICT (kee)")" "0"
  assert_equal "$(contains "$actual_args" "DO UPDATE SET")" "0"
  assert_equal "$(contains "$actual_args" "text_value = EXCLUDED.text_value,")" "0"
  assert_equal "$(contains "$actual_args" "is_empty = EXCLUDED.is_empty,")" "0"
  assert_equal "$(contains "$actual_args" "created_at = EXCLUDED.created_at;")" "0"
}

@test "removeCasPlugin should delete any version of the CAS plugin jar" {
  sonarhome=$(mktemp -d)
  mkdir -p "${sonarhome}"/extensions/plugins
  file1="${sonarhome}"/extensions/plugins/sonar-cas-plugin-5.4.3.jar
  file2="${sonarhome}"/extensions/plugins/sonar-cas-plugin-6.1.0.jar
  touch "${file1}" "${file2}"
  export SONARQUBE_HOME="${sonarhome}"
  mock_set_status "${rm}" 0

  source /workspace/resources/startup.sh

  run removeCasPlugin

  assert_success
  assert_line "Deleting obsolete SonarQube CAS plugins..."
  assert_equal "$(mock_get_call_num "${rm}")" "1"
  assert_equal "$(mock_get_call_args "${rm}" "1")" "-f ${file1} ${file2}"
}

function contains {
  if [[ $1 == *"$2"* ]]; then
    echo "0"
    return
  fi

  return "1"
}
