#!/usr/bin/env bash
#
#  ####   #####     ##    #####      #     ####
# #    #  #    #   #  #   #    #     #    #    #
# #    #  #    #  #    #  #    #     #    #    #
# #    #  #####   ######  #    #     #    #    #
# #    #  #   #   #    #  #    #     #    #    #
#  ####   #    #  #    #  #####      #     ####
#
# Created on November 3, 2026
# @author:        Henk Stevens & Olaf Mastenbroek & Onno Janssen
# @copyright:     Stichting Oradio
# @license:       GNU General Public License (GPL)
# @organization:  Stichting Oradio
# @version:       8
# @email:         info@stichtingoradio.nl
# @status:        Development
# @purpose:
#	Oradio3 final check: the one way to start it, on the test computer.
#	bash eindcontrole.sh [--config eindcontrole_config.json]
#	Checks first what eindcontrole.py needs, so a missing part gives a clear message instead of a
#	Python error: not on an Oradio itself, not Git Bash or Cygwin on Windows (use WSL), Python 3.9
#	or newer and an SSH client. Kept to plain bash 3.2, the version macOS still ships.
#

DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd) || exit 1

# Never on an Oradio: the test restarts the Oradio service and empties its logs.
if [ -f /var/log/oradio_sw_version.log ] ||
   { [ -d "$HOME/Oradio3/Main" ] && grep -qs "Raspberry Pi" /proc/device-tree/model; }; then
	echo "Dit is een Oradio. Start de eindcontrole op de testcomputer, niet op de Oradio zelf." >&2
	exit 1
fi

case "$(uname -s)" in
	MINGW*|MSYS*|CYGWIN*)
		echo "In Git Bash of Cygwin werkt de eindcontrole niet. Gebruik op Windows een WSL-venster." >&2
		exit 1 ;;
esac

if ! command -v python3 >/dev/null 2>&1; then
	echo "python3 ontbreekt. Installeer Python 3.9 of nieuwer" \
	     "(Debian, Ubuntu, WSL: sudo apt install python3; Mac: xcode-select --install)." >&2
	exit 1
fi
if ! python3 -c 'import sys; sys.exit(sys.version_info < (3, 9))' 2>/dev/null; then
	echo "Python $(python3 -c 'import platform; print(platform.python_version())' 2>/dev/null) is te oud;" \
	     "de eindcontrole heeft Python 3.9 of nieuwer nodig." >&2
	exit 1
fi

if ! command -v ssh >/dev/null 2>&1; then
	echo "ssh ontbreekt. Installeer eerst een SSH-client (Debian, Ubuntu, WSL: sudo apt install openssh-client)." >&2
	exit 1
fi

exec python3 "$DIR/eindcontrole.py" "$@"
