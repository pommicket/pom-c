PROFILE?=release
build/read_conf: read_conf.c ../$(PROFILE)/libpom.a
	@mkdir -p build
	$(CC) -I.. -Wall -o $@ read_conf.c ../$(PROFILE)/libpom.a
