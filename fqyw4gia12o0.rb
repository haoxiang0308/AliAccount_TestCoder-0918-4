# Chef Recipe to Create a User

# Create a user with specified attributes
user 'newuser' do
  comment 'A user created by Chef'
  uid 1234
  gid 'users'
  home '/home/newuser'
  shell '/bin/bash'
  password '$1$somepassword$hash'  # This is a placeholder hash
  action [:create, :manage]
end

# Ensure the user's home directory exists
directory '/home/newuser' do
  owner 'newuser'
  group 'users'
  mode '0755'
  action :create
  recursive true
end

# Add the user to additional groups if needed
group 'additional_group' do
  action :modify
  members 'newuser'
  append true
end