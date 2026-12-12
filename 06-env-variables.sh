#!/bin/bash

# Environment variables for live process-> this will run untill the server online
# we need to set the {export COURSE="Shell-Scripting"==> in home directory ~/.bashrc
# commands to run in server is cd .bashrc -> vim .bashrc -> export COURSE="Shell-Scripting" --> this will print as first priority eventhough export COURSE="DevSecOps with AWS" -> ENV variables, this variable is valid until this process is alive, it is accessible to sub process also. then .bashrc is running in backgroud eventhough the server goes offline and then we are able to connect to this and print.

echo "COURSE name is: $COURSE"