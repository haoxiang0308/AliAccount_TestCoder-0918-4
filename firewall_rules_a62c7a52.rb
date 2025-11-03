# Chef Recipe to Configure Firewall Rules

# Configure UFW (Uncomplicated Firewall) on Ubuntu/Debian systems
package 'ufw' do
  action :install
end

# Enable UFW
execute 'enable-ufw' do
  command 'ufw --force enable'
  not_if 'ufw status | grep -q "Status: active"'
  action :run
end

# Allow SSH connections (important to not lock yourself out)
ufw_rule 'allow ssh' do
  port     22
  protocol 'tcp'
  direction 'in'
  action   :allow
end

# Allow HTTP connections
ufw_rule 'allow http' do
  port     80
  protocol 'tcp'
  direction 'in'
  action   :allow
end

# Allow HTTPS connections
ufw_rule 'allow https' do
  port     443
  protocol 'tcp'
  direction 'in'
  action   :allow
end

# Allow specific port (example: 3000 for web applications)
ufw_rule 'allow custom port' do
  port     3000
  protocol 'tcp'
  direction 'in'
  action   :allow
end

# Optionally, you can deny all other incoming connections by default
# ufw_rule 'default deny' do
#   direction 'in'
#   policy   'deny'
#   action   :update
# end

# Example of allowing specific IP address
# ufw_rule 'allow specific ip' do
#   source   '192.168.1.100'
#   action   :allow
# end

# Example of allowing a range of ports
# ufw_rule 'allow port range' do
#   port     '7000:8000'
#   protocol 'tcp'
#   direction 'in'
#   action   :allow
# end