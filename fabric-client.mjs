import crypto from 'node:crypto';
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import * as grpc from '@grpc/grpc-js';
import { connect, hash, signers } from '@hyperledger/fabric-gateway';

const root = process.env.FABRIC_CRYPTO_PATH || 'C:/Users/GK/hyperledger-voting/fabric-samples/test-network/organizations/peerOrganizations/org1.example.com';
const peerEndpoint = process.env.FABRIC_PEER_ENDPOINT || 'localhost:7051';
const peerHostAlias = process.env.FABRIC_PEER_HOST_ALIAS || 'peer0.org1.example.com';
const channelName = process.env.FABRIC_CHANNEL || 'mychannel';
const chaincodeName = process.env.FABRIC_CHAINCODE || 'securevote';

function firstFile(folder) { return fs.readFileSync(path.join(folder, fs.readdirSync(folder)[0])); }

export async function withContract(work) {
  const tlsCert = fs.readFileSync(path.join(root, 'peers', 'peer0.org1.example.com', 'tls', 'ca.crt'));
  const client = new grpc.Client(peerEndpoint, grpc.credentials.createSsl(tlsCert), { 'grpc.ssl_target_name_override': peerHostAlias });
  const certificate = firstFile(path.join(root, 'users', 'Admin@org1.example.com', 'msp', 'signcerts'));
  const privateKey = firstFile(path.join(root, 'users', 'Admin@org1.example.com', 'msp', 'keystore'));
  const gateway = connect({ client, identity: { mspId: 'Org1MSP', credentials: certificate }, signer: signers.newPrivateKeySigner(crypto.createPrivateKey(privateKey)), hash: hash.sha256 });
  try { return await work(gateway.getNetwork(channelName).getContract(chaincodeName)); }
  finally { gateway.close(); client.close(); }
}

export const fabricEvaluate = async (name, ...args) => JSON.parse(Buffer.from(await withContract((contract) => contract.evaluateTransaction(name, ...args))).toString() || 'null');
export const fabricSubmit = async (name, ...args) => JSON.parse(Buffer.from(await withContract((contract) => contract.submitTransaction(name, ...args))).toString() || 'null');
