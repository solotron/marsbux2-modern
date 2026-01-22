marsbux2 Core
=============

Setup
---------------------
marsbux2 Core is the original marsbux2 client and it builds the backbone of the network. It downloads and, by default, stores the entire history of marsbux2 transactions, which requires approximately 22 gigabytes of disk space. Depending on the speed of your computer and network connection, the synchronization process can take anywhere from a few hours to a day or more.

To download marsbux2 Core, visit [marsbux2.org](https://marsbux2.org/).

Running
---------------------
The following are some helpful notes on how to run marsbux2 Core on your native platform.

### Unix

Unpack the files into a directory and run:

- `bin/marsbux2-qt` (GUI) or
- `bin/marsbux2d` (headless)

### Windows

Unpack the files into a directory, and then run marsbux2-qt.exe.

### macOS

Drag marsbux2 Core to your applications folder, and then run marsbux2 Core.

### Need Help?

* See the documentation at the [marsbux2 Wiki](https://marsbux2.info/) for help and more information.
* Ask for help on [#marsbux2](https://webchat.freenode.net/#marsbux2) on Freenode. If you don't have an IRC client, use [webchat here](https://webchat.freenode.net/#marsbux2).
* Ask for help on the [marsbux2Talk](https://marsbux2talk.io/) forums, in the [Technical Support board](https://marsbux2talk.io/c/technical-support).

Building
---------------------
The following are developer notes on how to build marsbux2 Core on your native platform. They are not complete guides, but include notes on the necessary libraries, compile flags, etc.

- [Dependencies](dependencies.md)
- [macOS Build Notes](build-osx.md)
- [Unix Build Notes](build-unix.md)
- [Windows Build Notes](build-windows.md)
- [FreeBSD Build Notes](build-freebsd.md)
- [OpenBSD Build Notes](build-openbsd.md)
- [NetBSD Build Notes](build-netbsd.md)
- [Gitian Building Guide (External Link)](https://github.com/marsbux2-core/docs/blob/master/gitian-building.md)

Development
---------------------
The marsbux2 repo's [root README](/README.md) contains relevant information on the development process and automated testing.

- [Developer Notes](developer-notes.md)
- [Productivity Notes](productivity.md)
- [Release Notes](release-notes.md)
- [Release Process](release-process.md)
- [Source Code Documentation (External Link)](https://doxygen.marsbux2core.org/)
- [Translation Process](translation_process.md)
- [Translation Strings Policy](translation_strings_policy.md)
- [JSON-RPC Interface](JSON-RPC-interface.md)
- [Unauthenticated REST Interface](REST-interface.md)
- [Shared Libraries](shared-libraries.md)
- [BIPS](bips.md)
- [Dnsseed Policy](dnsseed-policy.md)
- [Benchmarking](benchmarking.md)

### Resources
* Discuss on the [marsbux2Talk](https://marsbux2talk.io/) forums.
* Discuss general marsbux2 development on #marsbux2-dev on Freenode. If you don't have an IRC client, use [webchat here](https://webchat.freenode.net/#marsbux2-dev).

### Miscellaneous
- [Assets Attribution](assets-attribution.md)
- [marsbux2.conf Configuration File](marsbux2-conf.md)
- [Files](files.md)
- [Fuzz-testing](fuzzing.md)
- [Reduce Memory](reduce-memory.md)
- [Reduce Traffic](reduce-traffic.md)
- [Tor Support](tor.md)
- [Init Scripts (systemd/upstart/openrc)](init.md)
- [ZMQ](zmq.md)
- [PSBT support](psbt.md)

License
---------------------
Distributed under the [MIT software license](/COPYING).
