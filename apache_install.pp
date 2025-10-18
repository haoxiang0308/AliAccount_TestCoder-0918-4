# Puppet manifest to install Apache
class apache_install {
  package { 'apache2':
    ensure => installed,
  }

  service { 'apache2':
    ensure  => running,
    enable  => true,
    require => Package['apache2'],
  }

  # Allow Apache through firewall (if UFW is being used)
  exec { 'ufw allow Apache':
    command     => '/usr/sbin/ufw allow Apache',
    onlyif      => '/usr/sbin/ufw status | grep -q "Apache"',
    require     => Package['apache2'],
    subscribe   => Package['apache2'],
    refreshonly => true,
  }
}

# Apply the class
include apache_install