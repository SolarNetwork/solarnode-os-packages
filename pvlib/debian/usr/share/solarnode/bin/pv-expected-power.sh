#!/usr/bin/env sh

CONF=/etc/solarnode/sn-pvlib.conf
PVLIB_VENV=/usr

if [ -r "$CONF" ]; then
	. "$CONF"
fi

exec "$PVLIB_VENV/bin/python3" /usr/share/solarnode/bin/pv-expected-power.py "$@"
