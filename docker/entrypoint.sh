#!/bin/sh
# megaclisas-status (default), megacli/MegaCli64 with arguments, or any command.
case "$1" in
  megaclisas-status) shift; exec python3 -W ignore::SyntaxWarning /usr/local/sbin/megaclisas-status "$@" ;;
  *) exec "$@" ;;
esac
