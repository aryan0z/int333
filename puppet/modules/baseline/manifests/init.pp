class baseline {
  package { ['curl', 'vim', 'git']:
    ensure => installed,
  }

  file { '/etc/devops-config-managed':
    ensure  => file,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => "Managed by Puppet.\nRepository: DevOps-Advanced-Configuration-Management\n",
    require => Package['curl'],
  }

  service { 'ssh':
    ensure => running,
    enable => true,
  }
}
