#!/bin/bash

dir_name='repo'

if [ "$#" -ne 2 ]; then
  echo "Usage: ./builder.sh <github-repo> <docker-image>"
  exit 1
fi

# download from github logic
git clone $1 $dir_name

# build the app
docker build -t $2 $dir_name

# publish it to Docker Hub
function verifyLogin(){
  logged=$( [[ grep "Username" <(docker info) ]] 

}

docker push $2
