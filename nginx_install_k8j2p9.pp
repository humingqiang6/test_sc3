# Puppet manifest to install Nginx server

class nginx_install {
  package { 'nginx':
    ensure => installed,
  }

  service { 'nginx':
    ensure  => running,
    enable  => true,
    require => Package['nginx'],
  }

  # Ensure default configuration is in place
  file { '/etc/nginx/sites-available/default':
    ensure  => file,
    content => '# Default Nginx configuration
server {
    listen 80 default_server;
    listen [::]:80 default_server;

    root /var/www/html;
    index index.html index.htm index.nginx-debian.html;

    server_name _;

    location / {
        try_files $uri $uri/ =404;
    }
}',
    require => Package['nginx'],
    notify  => Service['nginx'],
  }
}

# Apply the class
include nginx_install