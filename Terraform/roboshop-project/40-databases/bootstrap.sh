#!/bin/bash

component=$1
env=$2
dnf install ansible -y
# ansible-pull -U https://github.com/Sailendra26/roboshop-ansible-integration-terraform.git -e component=$component main.yaml


REPO_URL=https://github.com/Sailendra26/roboshop-ansible-integration-terraform.git
REPO_DIR=/opt/roboshop/ansible
ANSIBLE_DIR=roboshop-ansible-integration-terraform

mkdir -p $REPO_DIR
mkdir -p /var/log/roboshop/
touch /var/log/roboshop/ansible.log

cd $REPO_DIR

# check if ansible repo is already cloned or not

if [ -d $ANSIBLE_DIR ]; then

    cd $ANSIBLE_DIR
    git pull
else
    git clone $REPO_URL
    cd $ANSIBLE_DIR
fi

ansible-playbook -e component=$component -e env=$environment main.yaml