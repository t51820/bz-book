# https://just.systems

default: serve

serve:
    open http://localhost:3000
    mdbook serve

build:
    mdbook build
