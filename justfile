# https://just.systems

default: serve

put: build
    ssh bz-web rm -rf /var/bz/html/*
    rsync -av public/* bzweb:/var/bz/html/

serve:
    mdbook serve

build:
    mdbook build
