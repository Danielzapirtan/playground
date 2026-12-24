#! /bin/bash

PATH=$HOME/.local/sbin:/usr/bin:/bin

set -e

command -v rit

username=$1
test -n "$username"
for repo in $(gh repo list -L 63 $username|grep -vi archive|cut -f 1); do
  rit clone https://github.com/$repo.git
done
