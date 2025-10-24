# Recipe to install a package using Chef
#
# This recipe installs a package using the package resource.

package 'curl' do
  action :install
end