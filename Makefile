CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4166-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4166 demo
grafico:
	./bin/ara4166 grafico assets/grafico.svg
serve:
	./bin/ara4166 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4166 demo
	./bin/ara4166 grafico /tmp/ara4166-grafico.svg
	diff assets/grafico.svg /tmp/ara4166-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4166-bin
clean:
	rm -f bin/ara4166-bin
