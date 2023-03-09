#!/usr/bin/env bash

string='Hello$World 条件判断.'

if [ "$string" == 'Hello$World 条件判断.' ]
then
	echo "${string}"	# Hello$World 条件判断.
fi


exit 0

# 以上。
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=bash noexpandtab:
