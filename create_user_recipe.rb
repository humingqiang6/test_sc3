# Chef recipe to create a user

# Define a user resource to create a new user account
user 'newuser' do
  comment 'A new user account created by Chef'
  uid 1001
  gid 'users'
  home '/home/newuser'
  shell '/bin/bash'
  password '$1$somehashedpassword$hashvalue'  # This should be a proper hash in real usage
  action [:create, :manage]
end

# Create the user's home directory
directory '/home/newuser' do
  owner 'newuser'
  group 'users'
  mode '0755'
  action :create
  recursive true
end