#!/bin/sh
if sed --version | grep -q 'GNU sed'; then
	for file in pom.c pom.h; do
		# Remove trailing white space
		# (But only if file actually has trailing white space
		#  we don't want to mess up last-modified-times otherwise)
		grep -q '\s\s*$' $file && sed -i 's/\s\s*$//' $file
	done
fi
which doxygen >/dev/null 2>/dev/null && { doxygen || exit 1; }
git add -u
