CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3267-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3267 demo
grafico:
	./bin/ara3267 grafico assets/grafico.svg
serve:
	./bin/ara3267 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3267 demo
	./bin/ara3267 grafico /tmp/ara3267-grafico.svg
	diff assets/grafico.svg /tmp/ara3267-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3267-bin
clean:
	rm -f bin/ara3267-bin
