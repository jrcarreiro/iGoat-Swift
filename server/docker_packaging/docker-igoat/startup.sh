#!/bin/bash
gem install sinatra:4.2.2 json:3.3.2 webrick:1.9.2 rack:3.2.9 rackup:2.3.1
export OPENSSL_CONF="${OPENSSL_CONF:-/usr/src/app/openssl-legacy.cnf}"
ruby $MAIN_APP_FILE
