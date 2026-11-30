# SolarNode pvlib support Debian package

This directory contains packaging scripts used to create the `sn-pvlib` Debian package, which
provides support functionality for integrating SolarNode with `pvlib` and supports the SolarNode
[pvlib Datum Filter][pvlib-filter] plugin.

> :warning: **Note** that on top of the disk space required by Python, the pvlib framework
> depends on many Python packages and in total can consume 350+ MB of additional disk space.

# pvlib server

The package includes a local HTTP server for the pvlib calculations, so the pvlib filters can use
them without starting Python for each one. systemd runs it on demand:

- `sn-pvlib-server.socket` listens on `127.0.0.1` port `8099`, and starts
  `sn-pvlib-server.service` for the first connection.
- The server runs as the `solar` user, with the Python of the virtual environment set in
  `/etc/solarnode/sn-pvlib.conf`. It exits after 30 minutes without a connection, and the socket
  starts it again for the next one.

The [plugin's README][pvlib-server] describes the server's requests. To check on it:

```sh
systemctl status sn-pvlib-server.socket sn-pvlib-server.service
journalctl -u sn-pvlib-server
curl -s http://127.0.0.1:8099/health
```

Upgrading or removing the package stops the server and its socket first, so no server keeps
running the old code. After an upgrade, the socket starts again once the Python libraries are up
to date. Until then, connections are refused.

## Listening on another address

Only programs on the node itself can connect to `127.0.0.1`. To let other computers use the
server, override the socket's address with a drop-in:

```sh
sudo systemctl edit sn-pvlib-server.socket
```

The empty `ListenStream=` clears the default address:

```ini
[Socket]
ListenStream=
ListenStream=0.0.0.0:8099
```

Then restart the socket. That restarts the server too, if it is running, so that it uses the new
address:

```sh
sudo systemctl restart sn-pvlib-server.socket
```

The server has no authentication, so anyone who can connect can use it, and it logs a warning
saying so. The `sn-iptables` firewall rejects connections from other computers to port `8099`
unless a rule accepts them.

# Build requirements

Packaging is done via `make` with [fpm][fpm]. To get started:

```sh
sudo apt-get install ruby ruby-dev build-essential
sudo gem install --no-document fpm
```

# Building

Run `make` to build the package, which will produce `sn-pvlib_VERSION_all.deb` in this directory.

[fpm]: https://github.com/jordansissel/fpm
[pvlib-filter]: https://github.com/SolarNetwork/solarnetwork-node/tree/develop/net.solarnetwork.node.datum.filter.pvlib
[pvlib-server]: https://github.com/SolarNetwork/solarnetwork-node/tree/develop/net.solarnetwork.node.datum.filter.pvlib#pvlib-server
