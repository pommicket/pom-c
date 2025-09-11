#include "pom.h"

struct pom_error {
	const pom_error *next;
	const char *file;
	uint64_t line;
	const char *message;
};

const pom_error *
pom_error_next(const pom_error *error) {
	return error->next;
}

const char *
pom_error_file(const pom_error *error) {
	return error->file;
}

uint64_t
pom_error_line(const pom_error *error) {
	return error->line;
}

const char *
pom_error_message(const pom_error *error) {
	return error->message;
}
