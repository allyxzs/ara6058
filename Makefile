CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara6058-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara6058 demo
grafico:
	./bin/ara6058 grafico assets/grafico.svg
serve:
	./bin/ara6058 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara6058 demo
	./bin/ara6058 grafico /tmp/ara6058-grafico.svg
	diff assets/grafico.svg /tmp/ara6058-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara6058-bin
clean:
	rm -f bin/ara6058-bin
