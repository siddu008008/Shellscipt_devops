#!/bin/bash

read -p "Enter username: " user

if [ -d "/home/$user" ]
then
    echo "User exists"
    echo "UID: $(id -u $user)"
    echo "GID: $(id -g $user)"
else
    echo "User does not exist"
fi
