# Chef recipe to configure firewall rules
#
# This recipe configures basic firewall rules using the iptables or ufw resources
# depending on the platform.

# For systems using UFW (Ubuntu/Debian-based)
if platform_family?('debian')
  # Enable UFW
  execute 'enable-ufw' do
    command 'ufw --force enable'
    not_if 'ufw status | grep -q "Status: active"'
    action :run
  end

  # Allow SSH connections
  execute 'allow-ssh' do
    command 'ufw allow ssh'
    not_if 'ufw status verbose | grep -q "22/tcp.*ALLOW"'
    action :run
  end

  # Allow HTTP connections
  execute 'allow-http' do
    command 'ufw allow http'
    not_if 'ufw status verbose | grep -q "80/tcp.*ALLOW"'
    action :run
  end

  # Allow HTTPS connections
  execute 'allow-https' do
    command 'ufw allow https'
    not_if 'ufw status verbose | grep -q "443/tcp.*ALLOW"'
    action :run
  end

  # Deny all other incoming connections by default
  execute 'default-deny-incoming' do
    command 'ufw default deny incoming'
    action :run
  end

  # Allow all outgoing connections by default
  execute 'default-allow-outgoing' do
    command 'ufw default allow outgoing'
    action :run
  end
end

# For systems using iptables (RHEL/CentOS-based)
if platform_family?('rhel')
  # Install iptables service if needed
  package 'iptables-services' do
    action :install
  end

  # Enable and start iptables service
  service 'iptables' do
    action [:enable, :start]
  end

  # Allow SSH connections
  bash 'allow-ssh-iptables' do
    code <<-EOH
      iptables -A INPUT -p tcp --dport 22 -j ACCEPT
      iptables-save > /etc/sysconfig/iptables
    EOH
    not_if 'iptables -C INPUT -p tcp --dport 22 -j ACCEPT 2>/dev/null'
    action :run
  end

  # Allow HTTP connections
  bash 'allow-http-iptables' do
    code <<-EOH
      iptables -A INPUT -p tcp --dport 80 -j ACCEPT
      iptables-save > /etc/sysconfig/iptables
    EOH
    not_if 'iptables -C INPUT -p tcp --dport 80 -j ACCEPT 2>/dev/null'
    action :run
  end

  # Allow HTTPS connections
  bash 'allow-https-iptables' do
    code <<-EOH
      iptables -A INPUT -p tcp --dport 443 -j ACCEPT
      iptables-save > /etc/sysconfig/iptables
    EOH
    not_if 'iptables -C INPUT -p tcp --dport 443 -j ACCEPT 2>/dev/null'
    action :run
  end

  # Allow loopback connections
  bash 'allow-loopback-iptables' do
    code <<-EOH
      iptables -A INPUT -i lo -j ACCEPT
      iptables -A OUTPUT -o lo -j ACCEPT
      iptables-save > /etc/sysconfig/iptables
    EOH
    action :run
  end

  # Allow established connections
  bash 'allow-established-iptables' do
    code <<-EOH
      iptables -A INPUT -m state --state ESTABLISHED,RELATED -j ACCEPT
      iptables-save > /etc/sysconfig/iptables
    EOH
    action :run
  end
end

# Generic resource for firewall rules using iptables cookbook if available
# This is an alternative approach if you're using the iptables cookbook
# iptables_rule 'allow-ssh' do
#   source 'ssh.erb'
#   variables({
#     :port => 22
#   })
#   notifies :run, 'execute[iptables-restore]', :immediately
# end