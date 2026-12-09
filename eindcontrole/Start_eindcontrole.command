#!/bin/bash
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
#	Oradio3 eindcontrole voor macOS: dubbelklik in Finder.
#	Start eindcontrole.sh uit dezelfde map en houdt het venster open tot je Enter drukt.
#

cd -- "$(dirname -- "$0")" || exit 1
bash eindcontrole.sh "$@"
result=$?
printf '\nDe rapporten staan in de map rapporten naast het script. Druk op Enter en sluit het venster.'
read -r _
exit "$result"
