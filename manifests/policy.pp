# == Class: murano::policy
#
# Configure the murano policies
#
# === Parameters
#
# [*policies*]
#   (optional) Set of policies to configure for murano
#   Defaults to empty hash.
#
# [*policy_path*]
#   (optional) Path to the murano policy.json file
#   Defaults to /etc/murano/policy.json
#
class murano::policy (
  $policies    = {},
  $policy_path = '/etc/murano/policy.json',
) {

  include ::murano::deps

  validate_hash($policies)

  exec { 'policy.json':
    command => "echo '{}' > ${policy_path}",
    creates => $policy_path,
    path    => '/bin/',
  }

  Openstacklib::Policy::Base {
    file_path => $policy_path,
    require   => Exec['policy.json'],
  }

  create_resources('openstacklib::policy::base', $policies)
  oslo::policy { 'murano_config': policy_file => $policy_path }
}
