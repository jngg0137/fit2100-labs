#!/bin/bash

# Reads /etc/passwd file and print user info
grep "^$USER" /etc/passwd | awk -F: '{print "Username: "$whoami", UID: "$3", GID: "$4", Shell: "$7", Home: "$6}'
