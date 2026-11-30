#!/usr/bin/env sh

# Run the pvlib server with the sn-pvlib virtual environment's Python. exec
# keeps the server in this process, the one systemd passed its socket to.

CONF=/etc/solarnode/sn-pvlib.conf
PVLIB_VENV=/usr

if [ -r "$CONF" ]; then
	. "$CONF"
fi

exec "$PVLIB_VENV/bin/python3" /usr/share/solarnode/bin/sn-pvlib-server.py "$@"
