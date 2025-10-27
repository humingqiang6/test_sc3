class puppet {
  # Network configuration parameters
  $network_interface = 'eth0'
  $ip_address = '192.168.1.100'
  $netmask = '255.255.255.0'
  $gateway = '192.168.1.1'
  $dns_servers = ['8.8.8.8', '8.8.4.4']

  # Configure network interface
  file { "/etc/network/interfaces.d/${network_interface}":
    ensure  => file,
    content => template('puppet/network_interface.erb'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    require => Package['puppet'],
    notify  => Exec['restart_network'],
  }

  # Set up DNS configuration
  file { '/etc/resolv.conf':
    ensure  => file,
    content => template('puppet/resolv.conf.erb'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }

  # Restart network service after changes
  exec { 'restart_network':
    command     => '/etc/init.d/networking restart',
    refreshonly => true,
  }

  # Alternative approach using network::interface defined type (if network module is available)
  # network::interface { $network_interface:
  #   ipaddress => $ip_address,
  #   netmask   => $netmask,
  #   gateway   => $gateway,
  #   dns1      => $dns_servers[0],
  #   dns2      => $dns_servers[1],
  # }
}