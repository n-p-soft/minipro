# BSD Makefile for minipro 0.4
# (c) 2025, Nicolas Provost <dev@nicolas-provost.fr>

PREFIX?=/usr/local

PROG=	minipro
BINDIR=	${PREFIX}/bin
SRCS=	xml.c jedec.c ihex.c srec.c database.c bitbang.c prom.c \
	minipro.c tl866a.c tl866iiplus.c t48.c t56.c version.c \
	main.c usb_nix.c
MAN=	man/minipro.1

DATADIR=${PREFIX}/share/minipro

CFLAGS+= -I${.CURDIR} -O0 -Wall -DSHARE_INSTDIR=\"${DATADIR}\"

LDADD+=	-lusb

FILESDIR=${DATADIR}

FILES=	${.CURDIR}/infoic.xml \
	${.CURDIR}/logicic.xml

.include <bsd.prog.mk>
