# Puppet manifest to install Apache

class apache_setup {
  package { 'apache2':
    ensure => installed,
  }

  service { 'apache2':
    ensure  => running,
    enable  => true,
    require => Package['apache2'],
  }

  # Allow Apache through firewall (if ufw is being used)
  exec { 'allow_apache_ufw':
    command     => '/usr/sbin/ufw allow "Apache Full"',
    onlyif      => '/usr/sbin/ufw status | grep -q "Apache Full"',
    require     => Package['apache2'],
    notify      => Service['apache2'],
  }
}

# Apply the class
include apache_setup