# Puppet manifest to install Apache

class apache_setup {
  # Install Apache package
  package { 'apache2':
    ensure => installed,
  }

  # Ensure Apache service is running and enabled
  service { 'apache2':
    ensure  => running,
    enable  => true,
    require => Package['apache2'],
  }

  # Create a basic index.html file
  file { '/var/www/html/index.html':
    ensure  => file,
    content => '<html><body><h1>Hello from Puppet-managed Apache!</h1></body></html>',
    require => Service['apache2'],
  }
}

# Apply the class
include apache_setup