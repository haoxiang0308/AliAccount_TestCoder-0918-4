# Puppet class for network configuration
class puppet_network_config {
  # Parameters for network configuration
  $interface = 'eth0',
  $ip_address = '192.168.1.10',
  $netmask = '255.255.255.0',
  $gateway = '192.168.1.1',
  $dns_servers = ['8.8.8.8', '8.8.4.4']
) {
  
  # Configure network interface
  file { "/etc/network/interfaces.d/${interface}":
    ensure  => file,
    content => template('puppet_network_config/interface.erb'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    require => Package['network-manager'],
    notify  => Service['networking'],
  }

  # Configure static IP address
  exec { "configure_ip_${interface}":
    command     => "/sbin/ifconfig ${interface} ${ip_address} netmask ${netmask}",
    onlyif      => "/bin/expr '${ip_address}' : '[0-9][0-9]*\.[0-9][0-9]*\.[0-9][0-9]*\.[0-9][0-9]*$' >/dev/null",
    refreshonly => true,
  }

  # Set up default gateway
  file_line { 'set_gateway':
    ensure => present,
    path   => '/etc/network/interfaces',
    match  => '^gateway',
    line   => "gateway ${gateway}",
  }

  # Configure DNS servers
  file { '/etc/resolv.conf':
    ensure  => file,
    content => epp('puppet_network_config/resolv.conf.epp', {
      'dns_servers' => $dns_servers
    }),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }

  # Install required packages
  package { ['network-manager', 'net-tools']:
    ensure => installed,
  }

  # Ensure networking service is running
  service { 'networking':
    ensure  => running,
    enable  => true,
    require => [
      Package['network-manager'],
      File["/etc/network/interfaces.d/${interface}"],
    ],
  }
}

# Alternative implementation for systemd-networkd systems
class puppet_network_config::systemd (
  $interface = 'eth0',
  $ip_address = '192.168.1.10',
  $prefix_length = '24',
  $gateway = '192.168.1.1',
  $dns_servers = ['8.8.8.8', '8.8.4.4']
) {
  
  # Create network configuration file for systemd-networkd
  file { "/etc/systemd/network/${interface}.network":
    ensure  => file,
    content => epp('puppet_network_config/systemd-interface.epp', {
      'interface'   => $interface,
      'ip_address'  => $ip_address,
      'prefix_length' => $prefix_length,
      'gateway'     => $gateway,
      'dns_servers' => $dns_servers
    }),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }

  # Enable and start systemd-networkd
  service { 'systemd-networkd':
    ensure  => running,
    enable  => true,
    require => File["/etc/systemd/network/${interface}.network"],
  }
}