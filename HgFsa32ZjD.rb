# Recipe to install a package
# This recipe installs the curl package as an example

package 'curl' do
  action :install
end

# Example with conditional installation
package 'vim' do
  action :install
  not_if { ::File.exist?('/usr/bin/vim') }
end

# You can also specify version
# package 'nginx' do
#   version '1.18.0'
#   action :install
# end