# Puppet class for network configuration
class puppet_network_config {
  # Parameters for network configuration
  $interface = $facts['networking']['primary'],
  $ip_address = '192.168.1.100',
  $netmask = '255.255.255.0',
  $gateway = '192.168.1.1',
  $dns_servers = ['8.8.8.8', '8.8.4.4']

  # Configure network interface
  file { "/etc/network/interfaces.d/${interface}":
    ensure  => file,
    content => template('puppet_network_config/interface.erb'),
    require => Package['network-manager'],
    notify  => Service['networking'],
  }

  # Install required package
  package { 'network-manager':
    ensure => installed,
  }

  # Manage networking service
  service { 'networking':
    ensure => running,
    enable => true,
  }

  # Configure DNS settings
  file { '/etc/resolv.conf':
    ensure  => file,
    content => epp('puppet_network_config/resolv.epp'),
    require => Package['netbase'],
  }

  # Example of configuring a static IP using the network module approach
  # This would be more appropriate in a real implementation:
  exec { "configure_ip_${interface}":
    command => "/sbin/ifconfig ${interface} ${ip_address} netmask ${netmask}",
    onlyif  => "/bin/expr '${ip_address}' : '[0-9][0-9]*\.[0-9][0-9]*\.[0-9][0-9]*\.[0-9][0-9]*$' >& /dev/null",
    require => Package['net-tools'],
  }
}

# Define resource for individual network interface configuration
define network::interface(
  $ipaddress,
  $netmask = '255.255.255.0',
  $ensure = 'present',
) {
  # Create configuration file for the interface
  file { "/etc/network/interfaces.d/${name}":
    ensure  => $ensure,
    content => inline_template("
iface <%= @name %> inet static
    address <%= @ipaddress %>
    netmask <%= @netmask %>
"),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    require => Package['netbase'],
    notify  => Service['networking'],
  }
}