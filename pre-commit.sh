#!/bin/sh
if sed --version | grep -q 'GNU sed'; then
	sed -i 's/\s\s*$//' pom.c pom.h
fi
git add -u
