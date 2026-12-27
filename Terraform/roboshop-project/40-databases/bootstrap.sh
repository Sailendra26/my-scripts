#!/bin/bash

component=$1

dnf install ansible -y

ansible-pull -U https://github.com/Sailendra26/roboshop-ansible-integration-terraform.git -e component=$component instances.yaml