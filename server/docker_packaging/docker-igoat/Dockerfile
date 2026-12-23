FROM ruby:4.0.10

RUN mkdir -p /usr/src/app

ENV RACK_ENV production

COPY . /usr/src/app/

ADD docker_packaging/docker-igoat/startup.sh /startup.sh

WORKDIR /usr/src/app

EXPOSE 8080
EXPOSE 8443
EXPOSE 8442

CMD ["/bin/bash", "/startup.sh"]
