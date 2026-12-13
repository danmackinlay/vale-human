# Package the style and the vale-ai-tells config for Vale and publish them as a GitHub release:
# make release TAG=v0.2.0
.PHONY: zip release lint
zip:
	rm -f human.zip human-ai-tells.zip
	zip -qr human.zip human
	zip -qr human-ai-tells.zip human-ai-tells

release: zip
	@test -n "$(TAG)" || (echo "usage: make release TAG=vX.Y.Z" && exit 1)
	gh release create $(TAG) human.zip human-ai-tells.zip --title "$(TAG)" --notes "Vale style human, $(TAG)."

# Lint this README with the style itself.
lint:
	vale --config .vale.ini README.md
