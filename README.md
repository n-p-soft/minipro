# minipro for BSD

An open source program for controlling the MiniPRO TL866xx series of chip programmers.

This is a port for BSD of version 0.4 of the command-line [minipro tool for Linux](https://gitlab.com/DavidGriffith/minipro) by David Griffith.

## Features

- Compatibility with Minipro TL866CS, TL866A, and TL866II+ from Autoelectric (http://www.autoelectric.cn/en/tl866_main.html)
- Experimental support for Xgecu T48 programmer
- More than 13000 target devices (including AVRs, PICs, various BIOSes
and EEPROMs)
- ZIF40 socket and ISP support
- Vendor-specific MCU configuration bits
- Chip ID verification
- Overcurrent protection
- System testing

## How to build

On FreeBSD (and others):

	make
	su root -c 'make install'

## How to use

For reading a chip:

	$ minipro -p ATMEGA48 -w atmega48.bin

For writing to a chip:

	$ minipro -p ATMEGA48 -r atmega48.bin

You can also program the fuses of an ATMEGA328, for example, using a .conf file and the --fuses option (`man minipro`):

	lfuse = 0x62
	hfuse = 0xd9
	efuse = 0xff
	lock = 0xff

## Notes

- check the access rights for ttyUSBxx or run the tool as root

## Authors

- David Griffith for the original tool
- Nicolas Provost for changes needed to run on FreeBSD
