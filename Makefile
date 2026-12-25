CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4177-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4177 demo
grafico:
	./bin/ara4177 grafico assets/grafico.svg
serve:
	./bin/ara4177 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4177 demo
	./bin/ara4177 grafico /tmp/ara4177-grafico.svg
	diff assets/grafico.svg /tmp/ara4177-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4177-bin
clean:
	rm -f bin/ara4177-bin
