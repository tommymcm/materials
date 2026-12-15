NODE=bun run
ELEVENTY=$(NODE) eleventy

GAMES_URL=https://github.com/tommymcm/solitaire/releases/download/web-latest
GAMES_FILES=card-capture.js card-capture.wasm pair-match.js pair-match.wasm

all: build

deps:
	bun install

# Download the latest game builds published by the solitaire repo's CI.
.PHONY: games
games:
	mkdir -p assets/wasm
	for f in $(GAMES_FILES); do curl -fsSL -o assets/wasm/$$f $(GAMES_URL)/$$f || exit 1; done

build: deps games
	$(ELEVENTY)

serve: deps games
	$(ELEVENTY) --serve

.PHONY: cv.pdf
cv.pdf: build
	typst compile --root _site _site/cv/cv.typ $@
