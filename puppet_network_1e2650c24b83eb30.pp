# Puppet class for network configuration
class network_config {
  # Parameters for network settings
  $interface = $facts['networking']['primary'],
  $ip_address = '192.168.1.100',
  $netmask = '255.255.255.0',
  $gateway = '192.168.1.1',
  $dns_servers = ['8.8.8.8', '8.8.4.4']

  # Configure network interface
  file { "/etc/network/interfaces.d/${interface}":
    ensure  => file,
    content => template('network_config/interface.erb'),
    require => Package['net-tools'],
    notify  => Exec['restart-networking'],
  }

  # Install required packages
  package { 'net-tools':
    ensure => installed,
  }

  # Set hostname
  file { '/etc/hostname':
    ensure  => file,
    content => "${facts['hostname']}\n",
    mode    => '0644',
  }

  # Configure DNS
  file { '/etc/resolv.conf':
    ensure  => file,
    content => epp('network_config/resolv.conf.epp'),
    mode    => '0644',
  }

  # Restart networking service after changes
  exec { 'restart-networking':
    command     => '/etc/init.d/networking restart',
    refreshonly => true,
  }

  # Alternative for systemd systems
  exec { 'systemctl-reload-network':
    command     => '/bin/systemctl reload networking',
    onlyif      => '/bin/systemctl is-active systemd-networkd',
    refreshonly => true,
  }
}

# Define resource for individual interface configuration
define network_interface(
  String $ip,
  String $netmask = '255.255.255.0',
  Boolean $dhcp = false,
) {
  if $dhcp {
    $config_content = "iface ${title} inet dhcp\n"
  } else {
    $config_content = "iface ${title} inet static\naddress ${ip}\nnetmask ${netmask}\n"
  }

  file { "/etc/network/interfaces.d/${title}":
    ensure  => file,
    content => $config_content,
    mode    => '0644',
  }
}