# Package the style for Vale and publish it as a GitHub release: make release TAG=v0.2.0
.PHONY: zip release lint
zip:
	rm -f human.zip && zip -qr human.zip human

release: zip
	@test -n "$(TAG)" || (echo "usage: make release TAG=vX.Y.Z" && exit 1)
	gh release create $(TAG) human.zip --title "$(TAG)" --notes "Vale style human, $(TAG)."

# Lint this README with the style itself.
lint:
	vale --config .vale.ini README.md
