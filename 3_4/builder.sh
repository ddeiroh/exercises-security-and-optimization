#!/bin/sh

dir_name='repo'
GITHUB_REPO=$1
DOCKER_IMAGE=$2

if [ "$#" -ne 2 ]; then
  echo "Usage: ./builder.sh <github-repo> <docker-image>"
  exit 1
fi

# download from github logic
git clone https://github.com/$GITHUB_REPO.git $dir_name
# build the app
docker build -t $DOCKER_IMAGE $dir_name

# publish it to Docker Hub
echo "$DOCKER_PWD" | docker login -u $DOCKER_USER --password-stdin
docker push $DOCKER_IMAGE
