# https://just.systems

default: serve

put: build
    ssh bz-web rm -rf /var/bz/html/*
    rsync -av public/* bzweb:/var/bz/html/

serve:
    open http://localhost:3000
    mdbook serve

build:
    mdbook build
