#! /usr/local/env bash

cd $HOME/tmp/Danielzapirtan
for repo in volumes vorbix vremea zil; do
  cd $HOME/code/Danielzapirtan
  gh repo create $repo --public --clone || break
  cd $repo
  cp -a $HOME/tmp/Danielzapirtan/$repo/* .
  cp -a $HOME/tmp/Danielzapirtan/$repo/.[^.]* .
#  git branch -m main
#  git push -u origin main
  ph
  echo "$repo initialized"
  sleep 320
done

