# Chef recipe to create a user

# Define a user resource
user 'demo_user' do
  comment 'Demo User for Chef Recipe'
  uid 1234
  gid 'users'
  home '/home/demo_user'
  shell '/bin/bash'
  password '$1$somehashedpassword$somehashvalue'  # This is a placeholder hash
  action [:create]
end

# Create the user's home directory
directory '/home/demo_user' do
  owner 'demo_user'
  group 'users'
  mode '0755'
  action :create
  recursive true
end