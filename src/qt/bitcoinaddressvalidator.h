// Copyright (c) 2011-2014 The marsbux2 Core developers
// Distributed under the MIT software license, see the accompanying
// file COPYING or http://www.opensource.org/licenses/mit-license.php.

#ifndef marsbux2_QT_marsbux2ADDRESSVALIDATOR_H
#define marsbux2_QT_marsbux2ADDRESSVALIDATOR_H

#include <QValidator>

/** Base58 entry widget validator, checks for valid characters and
 * removes some whitespace.
 */
class marsbux2AddressEntryValidator : public QValidator
{
    Q_OBJECT

public:
    explicit marsbux2AddressEntryValidator(QObject *parent);

    State validate(QString &input, int &pos) const override;
};

/** marsbux2 address widget validator, checks for a valid marsbux2 address.
 */
class marsbux2AddressCheckValidator : public QValidator
{
    Q_OBJECT

public:
    explicit marsbux2AddressCheckValidator(QObject *parent);

    State validate(QString &input, int &pos) const override;
};

#endif // marsbux2_QT_marsbux2ADDRESSVALIDATOR_H
