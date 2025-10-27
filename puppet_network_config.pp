# Puppet class for network configuration
class puppet_network_config {
  # Define network interfaces configuration
  define network_interface (
    String $ipaddress,
    String $netmask,
    String $gateway = undef,
    Boolean $enable = true,
  ) {
    # Create network interface configuration file
    file { "/etc/network/interfaces.d/${name}":
      ensure  => file,
      content => template('puppet_network_config/interface.erb'),
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
      require => Package['puppet'],
      notify  => Exec['restart-networking'],
    }
  }

  # Manage network service
  service { 'networking':
    ensure  => running,
    enable  => true,
    require => Package['puppet'],
  }

  # Execute to restart networking when configuration changes
  exec { 'restart-networking':
    command     => '/bin/systemctl restart networking',
    refreshonly => true,
  }

  # Package requirement
  package { 'puppet':
    ensure => installed,
  }
}

# Example usage:
# class { 'puppet_network_config': }
# 
# puppet_network_config::network_interface { 'eth0':
#   ipaddress => '192.168.1.10',
#   netmask   => '255.255.255.0',
#   gateway   => '192.168.1.1',
# }