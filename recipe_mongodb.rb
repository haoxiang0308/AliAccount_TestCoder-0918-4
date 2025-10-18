# Recipe for installing MongoDB
# This recipe installs the MongoDB package

package 'mongodb-org' do
  action :install
end

service 'mongod' do
  action [:enable, :start]
end