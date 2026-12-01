FROM docker:29.10.1-dind-alpine3.24
ENV DOCKER_USER="default"
ENV DOCKER_PWD="your_password_here"
WORKDIR /app
COPY --chmod=755 builder.sh /usr/bin
ENTRYPOINT ["builder.sh"]
