#!/usr/bin/env bash

string='Hello$World 条件判断.'


# 以下、case文(他言語ではswitch文という)。
case `uname -s` in
	asakuno)
		echo 'case：asakuno'
		;;
	Darwin)
		echo 'case：Darwin'
		;;	# case：Darwin
	arm64)
		echo 'case：arm64'
		;;
	*)
		echo 'その他'
		;;
esac


case `uname -a` in	# Darwin asakunotomohiro.local 21.6.0 Darwin Kernel Version 21.6.0: Mon Aug 22 20:19:52 PDT 2022; root:xnu-8020.140.49~2/RELEASE_ARM64_T6000 arm64
	*asakuno*)
		echo 'case：asakuno'
		;;	# case：asakuno
	Darwin)
		echo 'case：Darwin'
		;;
	arm64)
		echo 'case：arm64'
		;;
	*)
		echo "その他：`uname -a`"
		;;
esac


exit 0

# 以上。
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=bash noexpandtab:
