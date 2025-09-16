#!/bin/sh

# Ensure no doxygen errors
which doxygen >/dev/null 2>/dev/null && { doxygen || exit 1; }

make -j`nproc` test || exit 1

if [ "$NO_TIDY" = '' ] && \
	which clang-tidy >/dev/null && \
	git diff --name-status HEAD -- pom.c | grep -q 'M\s*pom.c'; then
	echo 'Running clang-tidy...'
	clang-tidy pom.c || exit 1
fi
