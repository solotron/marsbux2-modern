#!/usr/bin/env bash
# Copyright (c) 2016-2019 The marsbux2 Core developers
# Distributed under the MIT software license, see the accompanying
# file COPYING or http://www.opensource.org/licenses/mit-license.php.

export LC_ALL=C
TOPDIR=${TOPDIR:-$(git rev-parse --show-toplevel)}
BUILDDIR=${BUILDDIR:-$TOPDIR}

BINDIR=${BINDIR:-$BUILDDIR/src}
MANDIR=${MANDIR:-$TOPDIR/doc/man}

marsbux2D=${marsbux2D:-$BINDIR/marsbux2d}
marsbux2CLI=${marsbux2CLI:-$BINDIR/marsbux2-cli}
marsbux2TX=${marsbux2TX:-$BINDIR/marsbux2-tx}
WALLET_TOOL=${WALLET_TOOL:-$BINDIR/marsbux2-wallet}
marsbux2QT=${marsbux2QT:-$BINDIR/qt/marsbux2-qt}

[ ! -x $marsbux2D ] && echo "$marsbux2D not found or not executable." && exit 1

# The autodetected version git tag can screw up manpage output a little bit
read -r -a BTCVER <<< "$($marsbux2CLI --version | head -n1 | awk -F'[ -]' '{ print $6, $7 }')"

# Create a footer file with copyright content.
# This gets autodetected fine for marsbux2d if --version-string is not set,
# but has different outcomes for marsbux2-qt and marsbux2-cli.
echo "[COPYRIGHT]" > footer.h2m
$marsbux2D --version | sed -n '1!p' >> footer.h2m

for cmd in $marsbux2D $marsbux2CLI $marsbux2TX $WALLET_TOOL $marsbux2QT; do
  cmdname="${cmd##*/}"
  help2man -N --version-string=${BTCVER[0]} --include=footer.h2m -o ${MANDIR}/${cmdname}.1 ${cmd}
  sed -i "s/\\\-${BTCVER[1]}//g" ${MANDIR}/${cmdname}.1
done

rm -f footer.h2m
