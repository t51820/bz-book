# https://just.systems

default: serve

serve:
    open http://localhost:3000
    mdbook serve

build:
    lune run codegen/gen_markdown.luau
    mdbook build
