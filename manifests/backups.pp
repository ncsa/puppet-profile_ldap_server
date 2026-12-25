# @summary Configure backup (cron) jobs for the LDAP service
#
# @example
#   include profile_ldap_server::backups
class profile_ldap_server::backups {

  if ( lookup('profile_backup::client::enabled') ) {
    include ::profile_backup::client
    $work_directory = lookup('profile_backup::client::work_directory')
    profile_backup::client::add_job { 'ds389_backup':
      paths =>  [ "$work_directory/ds389" ]
    }
  }

}
