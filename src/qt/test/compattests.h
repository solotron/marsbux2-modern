// Copyright (c) 2009-2016 The marsbux2 Core developers
// Distributed under the MIT software license, see the accompanying
// file COPYING or http://www.opensource.org/licenses/mit-license.php.

#ifndef marsbux2_QT_TEST_COMPATTESTS_H
#define marsbux2_QT_TEST_COMPATTESTS_H

#include <QObject>
#include <QTest>

class CompatTests : public QObject
{
    Q_OBJECT

private Q_SLOTS:
    void bswapTests();
};

#endif // marsbux2_QT_TEST_COMPATTESTS_H
