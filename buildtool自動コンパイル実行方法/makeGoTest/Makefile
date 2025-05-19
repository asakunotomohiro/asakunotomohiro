.DEFAULT_GOAL := build

fmt:
	go fmt
.PHONY: fmt

# 以下、書籍内容。
#lint: fmt
#	staticcheck
#.PHONY: lint
#
#vet: fmt
#	go vet
#.PHONY: vet
#
#build: vet
#	go mod tidy
#	go build
#.PHONY: build

build: fmt
	go build
.PHONY: build

# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=make noexpandtab: 
