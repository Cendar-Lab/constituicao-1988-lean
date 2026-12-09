CC      := gcc
CFLAGS  := -std=c11 -Wall -Wextra -Werror -Wpedantic -O2
SANFLAGS := -std=c11 -Wall -Wextra -Werror -Wpedantic -g -O1 -fsanitize=address,undefined -fno-omit-frame-pointer
BINDIR  := ../bin

.PHONY: all test clean

all: $(BINDIR)/cf88_hash $(BINDIR)/cf88_auditar $(BINDIR)/cf88_extrair

$(BINDIR):
	mkdir -p $(BINDIR)

$(BINDIR)/cf88_hash: cf88_hash.c cf88_sha256.c cf88_sha256.h | $(BINDIR)
	$(CC) $(CFLAGS) -o $@ cf88_hash.c cf88_sha256.c

$(BINDIR)/cf88_auditar: cf88_auditar.c cf88_auditor_lib.c cf88_auditor_lib.h | $(BINDIR)
	$(CC) $(CFLAGS) -o $@ cf88_auditar.c cf88_auditor_lib.c

$(BINDIR)/cf88_extrair: cf88_extrair.c cf88_parser_lib.c cf88_parser_lib.h cf88_sha256.c cf88_sha256.h | $(BINDIR)
	$(CC) $(CFLAGS) -o $@ cf88_extrair.c cf88_parser_lib.c cf88_sha256.c

test: test_ferramentas.c cf88_sha256.c cf88_sha256.h cf88_auditor_lib.c cf88_auditor_lib.h cf88_parser_lib.c cf88_parser_lib.h | $(BINDIR)
	$(CC) $(SANFLAGS) -o $(BINDIR)/test_ferramentas test_ferramentas.c cf88_sha256.c cf88_auditor_lib.c cf88_parser_lib.c
	$(BINDIR)/test_ferramentas

clean:
	rm -rf $(BINDIR)
