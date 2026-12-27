CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5172-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5172 demo
grafico:
	./bin/ara5172 grafico assets/grafico.svg
serve:
	./bin/ara5172 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5172 demo
	./bin/ara5172 grafico /tmp/ara5172-grafico.svg
	diff assets/grafico.svg /tmp/ara5172-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5172-bin
clean:
	rm -f bin/ara5172-bin
