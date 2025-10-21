# Puppet class for network configuration
class Puppet {
  # Network configuration parameters
  $network_interface = 'eth0'
  $ip_address = '192.168.1.10'
  $netmask = '255.255.255.0'
  $gateway = '192.168.1.1'
  $dns_servers = ['8.8.8.8', '8.8.4.4']

  # Configure network interface
  file { "/etc/network/interfaces.d/${network_interface}":
    ensure  => file,
    content => template('puppet/network_interface.erb'),
    require => Package['network-manager'],
    notify  => Exec['restart-network'],
  }

  # Install required packages
  package { 'network-manager':
    ensure => installed,
  }

  # Restart network service after changes
  exec { 'restart-network':
    command     => '/sbin/service networking restart',
    refreshonly => true,
  }

  # Configure DNS settings
  file { '/etc/resolv.conf':
    ensure  => file,
    content => generate_dns_config($dns_servers),
  }

  # Private function to generate DNS configuration
  define generate_dns_config(Array[String] $servers) {
    $content = $servers.map |$server| { "nameserver ${server}" }.join("\n")
    file { '/etc/resolv.conf':
      ensure  => file,
      content => $content,
    }
  }
}