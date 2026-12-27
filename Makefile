CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4796-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4796 demo
grafico:
	./bin/ara4796 grafico assets/grafico.svg
serve:
	./bin/ara4796 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4796 demo
	./bin/ara4796 grafico /tmp/ara4796-grafico.svg
	diff assets/grafico.svg /tmp/ara4796-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4796-bin
clean:
	rm -f bin/ara4796-bin
