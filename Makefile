CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara6057-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara6057 demo
grafico:
	./bin/ara6057 grafico assets/grafico.svg
serve:
	./bin/ara6057 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara6057 demo
	./bin/ara6057 grafico /tmp/ara6057-grafico.svg
	diff assets/grafico.svg /tmp/ara6057-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara6057-bin
clean:
	rm -f bin/ara6057-bin
