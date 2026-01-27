#
# Cookbook Name:: install_package
# Recipe:: default
#
# Установка пакета nginx
#

package 'nginx' do
  action :install
end

service 'nginx' do
  action [:enable, :start]
end
