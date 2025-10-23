# Recipe for installing a package
#
# This recipe installs a package using the package resource.

# Install the 'curl' package
package 'curl' do
  action :install
end