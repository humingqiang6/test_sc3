# Chef Recipe to install a package
# This recipe installs the 'curl' package as an example

package 'curl' do
  action :install
end

# You can add more packages as needed
# Example of installing multiple packages:
# package ['git', 'vim', 'curl'] do
#   action :install
# end