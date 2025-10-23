# Recipe to install a package using Chef

# Install a package (example: curl)
package 'curl' do
  action :install
end

# You can replace 'curl' with any package name you want to install
# For example, to install git:
#
# package 'git' do
#   action :install
# end

# For service management, you can add:
#
# service 'apache2' do
#   action [:enable, :start]
# end