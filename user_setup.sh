#!/bin/bash
# A simple script to create a user and group automatically

echo "Enter username:"
read username

echo "Enter group name:"
read groupname

# Create group if it doesn’t exist
if ! getent group $groupname >/dev/null; then
    sudo groupadd $groupname
    echo "Group '$groupname' created successfully."
else
    echo "Group '$groupname' already exists."
fi

# Create the user and add them to the group
sudo useradd -m -G $groupname $username
echo "User '$username' added to group '$groupname'."

# Set a password
echo "Set password for $username:"
sudo passwd $username

echo "User and group setup completed successfully!"
