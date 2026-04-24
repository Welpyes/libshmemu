CC ?= clang
AR ?= ar
CFLAGS += -fPIC -O2 -Wall
PREFIX ?= /data/data/com.termux/files/usr

LIBNAME = libshmemu
STATIC_LIB = $(LIBNAME).a
SHARED_LIB = $(LIBNAME).so
PC_FILE = $(LIBNAME).pc

all: $(STATIC_LIB) $(SHARED_LIB)

$(STATIC_LIB): shmemu.o
	$(AR) rcs $@ $^

$(SHARED_LIB): shmemu.o
	$(CC) -shared -o $@ $^

%.o: %.c shmemu.h
	$(CC) $(CFLAGS) -c $< -o $@

install: all
	mkdir -p $(DESTDIR)$(PREFIX)/lib/pkgconfig
	mkdir -p $(DESTDIR)$(PREFIX)/include
	cp -f $(STATIC_LIB) $(DESTDIR)$(PREFIX)/lib
	cp -f $(SHARED_LIB) $(DESTDIR)$(PREFIX)/lib
	cp -f shmemu.h $(DESTDIR)$(PREFIX)/include
	sed "s|prefix=.*|prefix=$(PREFIX)|" $(PC_FILE) > $(DESTDIR)$(PREFIX)/lib/pkgconfig/$(PC_FILE)

uninstall:
	rm -f $(DESTDIR)$(PREFIX)/lib/$(STATIC_LIB)
	rm -f $(DESTDIR)$(PREFIX)/lib/$(SHARED_LIB)
	rm -f $(DESTDIR)$(PREFIX)/include/shmemu.h
	rm -f $(DESTDIR)$(PREFIX)/lib/pkgconfig/$(PC_FILE)

clean:
	rm -f *.o $(STATIC_LIB) $(SHARED_LIB)

.PHONY: all clean install uninstall
