# Hyperledger Fabric ledger

`chaincode/` contains the JavaScript smart contract that runs on the Fabric peers.
Fabric—not PostgreSQL—records election configuration, one-vote markers, votes, tallies, transaction IDs, and transaction history in its immutable distributed ledger.

The chaincode stores only a SHA-256 voter commitment, never a voter ID or identity data.
