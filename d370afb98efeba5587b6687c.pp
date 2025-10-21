# Puppet class for network configuration
class network_config (
  String $interface = 'eth0',
  Optional[String] $ip_address = undef,
  Optional[String] $netmask = undef,
  Optional[String] $gateway = undef,
  Array[String] $dns_servers = [],
  Optional[String] $hostname = undef,
) {
  # Set hostname if provided
  if $hostname {
    host { 'set_hostname':
      name    => $hostname,
      ip      => $ip_address,
      target  => '/etc/hosts',
    }
    
    # Also update the system hostname
    file { '/etc/hostname':
      ensure  => file,
      content => "${hostname}\n",
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
    }
  }

  # Configure network interface if IP and netmask are provided
  if $ip_address and $netmask {
    # Create the interface configuration file
    file { "/etc/network/interfaces.d/${interface}":
      ensure  => file,
      content => template('network_config/interface.erb'),
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
    }
    
    # Template content for the interface configuration
    # This is a simplified example for Debian/Ubuntu systems
    file { '/tmp/interface_config':
      ensure  => file,
      content => "auto ${interface}\niface ${interface} inet static\n    address ${ip_address}\n    netmask ${netmask}\n",
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
    }
  }

  # Configure DNS servers if provided
  if $dns_servers {
    file { '/etc/resolv.conf':
      ensure  => file,
      content => epp('network_config/resolv_conf.epp', { 'dns_servers' => $dns_servers }),
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
    }
  }

  # Configure default gateway if provided
  if $gateway {
    file { '/etc/network/interfaces.d/gateway':
      ensure  => file,
      content => "up route add default gw ${gateway}\n",
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
    }
  }

  # Ensure networking service is running
  service { 'networking':
    ensure  => running,
    enable  => true,
    require => [File["/etc/network/interfaces.d/${interface}"], File['/etc/resolv.conf']],
  }
}

# Example usage of the class
# class { 'network_config':
#   interface   => 'eth0',
#   ip_address  => '192.168.1.100',
#   netmask     => '255.255.255.0',
#   gateway     => '192.168.1.1',
#   dns_servers => ['8.8.8.8', '8.8.4.4'],
#   hostname    => 'myserver.local',
# }