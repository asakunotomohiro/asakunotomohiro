.DEFAULT_GOAL := build

# どうやって動かせばいい？
#	引数の渡し方が分からない。
#import:
#	goimports -l -w
#.PHONY: import

fmt:
	go fmt
.PHONY: fmt

#lint: import
#.PHONY: lint

build: fmt
	go build
.PHONY: build

# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=make noexpandtab: 
