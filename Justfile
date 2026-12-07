default:
    @echo "maths.ohrg.org: 'just watch' to live-rebuild, 'just dev' to live-rebuild without fonts, 'just build' for a one-shot"

fonts:
    mkdir -p build/html/fonts
    cp fonts/*.ttf build/html/fonts/

watch: fonts
    rheo watch . --open --html

# Live-rebuild without the licensed fonts; falls back to system monospace.
dev:
    rheo watch . --open --html

build:
    rheo compile . --html
    just fonts
