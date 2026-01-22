Shared Libraries
================

## marsbux2consensus

The purpose of this library is to make the verification functionality that is critical to marsbux2's consensus available to other applications, e.g. to language bindings.

### API

The interface is defined in the C header `marsbux2consensus.h` located in `src/script/marsbux2consensus.h`.

#### Version

`marsbux2consensus_version` returns an `unsigned int` with the API version *(currently `1`)*.

#### Script Validation

`marsbux2consensus_verify_script` returns an `int` with the status of the verification. It will be `1` if the input script correctly spends the previous output `scriptPubKey`.

##### Parameters
- `const unsigned char *scriptPubKey` - The previous output script that encumbers spending.
- `unsigned int scriptPubKeyLen` - The number of bytes for the `scriptPubKey`.
- `const unsigned char *txTo` - The transaction with the input that is spending the previous output.
- `unsigned int txToLen` - The number of bytes for the `txTo`.
- `unsigned int nIn` - The index of the input in `txTo` that spends the `scriptPubKey`.
- `unsigned int flags` - The script validation flags *(see below)*.
- `marsbux2consensus_error* err` - Will have the error/success code for the operation *(see below)*.

##### Script Flags
- `marsbux2consensus_SCRIPT_FLAGS_VERIFY_NONE`
- `marsbux2consensus_SCRIPT_FLAGS_VERIFY_P2SH` - Evaluate P2SH ([BIP16](https://github.com/marsbux2/bips/blob/master/bip-0016.mediawiki)) subscripts
- `marsbux2consensus_SCRIPT_FLAGS_VERIFY_DERSIG` - Enforce strict DER ([BIP66](https://github.com/marsbux2/bips/blob/master/bip-0066.mediawiki)) compliance
- `marsbux2consensus_SCRIPT_FLAGS_VERIFY_NULLDUMMY` - Enforce NULLDUMMY ([BIP147](https://github.com/marsbux2/bips/blob/master/bip-0147.mediawiki))
- `marsbux2consensus_SCRIPT_FLAGS_VERIFY_CHECKLOCKTIMEVERIFY` - Enable CHECKLOCKTIMEVERIFY ([BIP65](https://github.com/marsbux2/bips/blob/master/bip-0065.mediawiki))
- `marsbux2consensus_SCRIPT_FLAGS_VERIFY_CHECKSEQUENCEVERIFY` - Enable CHECKSEQUENCEVERIFY ([BIP112](https://github.com/marsbux2/bips/blob/master/bip-0112.mediawiki))
- `marsbux2consensus_SCRIPT_FLAGS_VERIFY_WITNESS` - Enable WITNESS ([BIP141](https://github.com/marsbux2/bips/blob/master/bip-0141.mediawiki))

##### Errors
- `marsbux2consensus_ERR_OK` - No errors with input parameters *(see the return value of `marsbux2consensus_verify_script` for the verification status)*
- `marsbux2consensus_ERR_TX_INDEX` - An invalid index for `txTo`
- `marsbux2consensus_ERR_TX_SIZE_MISMATCH` - `txToLen` did not match with the size of `txTo`
- `marsbux2consensus_ERR_DESERIALIZE` - An error deserializing `txTo`
- `marsbux2consensus_ERR_AMOUNT_REQUIRED` - Input amount is required if WITNESS is used

### Example Implementations
- [Nmarsbux2](https://github.com/NicolasDorier/Nmarsbux2/blob/master/Nmarsbux2/Script.cs#L814) (.NET Bindings)
- [node-libmarsbux2consensus](https://github.com/bitpay/node-libmarsbux2consensus) (Node.js Bindings)
- [java-libmarsbux2consensus](https://github.com/dexX7/java-libmarsbux2consensus) (Java Bindings)
- [marsbux2consensus-php](https://github.com/Bit-Wasp/marsbux2consensus-php) (PHP Bindings)
