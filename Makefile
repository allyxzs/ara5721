CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5721-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5721 demo
grafico:
	./bin/ara5721 grafico assets/grafico.svg
serve:
	./bin/ara5721 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5721 demo
	./bin/ara5721 grafico /tmp/ara5721-grafico.svg
	diff assets/grafico.svg /tmp/ara5721-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5721-bin
clean:
	rm -f bin/ara5721-bin
