prefix=/usr/local
bindir=$(prefix)/bin
mandir=$(prefix)/share/man

CFLAGS=-Wall

INSTALL=install
INSTALL_PROGRAM=$(INSTALL)
INSTALL_DATA=$(INSTALL) -m 0644

all: 9mount 9umount 9bind

9mount: 9mount.c
9umount: 9umount.c
9bind: 9bind.c

%: %.c
	$(CC) $(CFLAGS) $(CPPFLAGS) $(LDFLAGS) $^ -o $@

clean:
	rm -f 9mount 9umount 9bind

install-man:
	mkdir -p "$(DESTDIR)$(mandir)/man1"
	$(INSTALL_DATA) 9mount.1 "$(DESTDIR)$(mandir)/man1"

install-suid: all install-man
	mkdir -p "$(DESTDIR)$(bindir)"
	$(INSTALL_PROGRAM) -t "$(DESTDIR)$(bindir)" -o root -m 4755 9mount 9umount 9bind

#non-suid mode -- users will need to use eg. sudo 9mount
install-nosuid: all install-man
	mkdir -p "$(DESTDIR)$(bindir)"
	$(INSTALL_PROGRAM) -t "$(DESTDIR)$(bindir)" -m 0755 9mount 9umount 9bind

install: install-suid
