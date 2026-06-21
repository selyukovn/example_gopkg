#!/bin/sh

imgTag="example_gopkg-go:latest"

echo $imgTag

docker build --build-arg USER="$(id -u)" --tag $imgTag ./

docker run --rm -it -u "$(id -u)" -w /app -v "./:/app" example_gopkg-go:latest /bin/sh

docker image rm $imgTag
