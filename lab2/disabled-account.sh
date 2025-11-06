#!/bin/bash

echo "Your account has been disabled for violating the server security policies."
echo "Please, contact the system administrator."
read -p "Press Enter to exit..."

USER=$(whoami)

sudo sed -i "s|^\($USER:[^:]*:[^:]*:[^:]*:[^:]*:[^:]*:\).*|\1/bin/false|" /etc/passwd

exit 1