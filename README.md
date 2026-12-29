# SecureVote

SecureVote is a React voting interface with a Node.js backend, PostgreSQL identity database, and a Hyperledger Fabric blockchain ledger.

## Required configuration

Set these values in `.env`:

```env
DATABASE_URL=postgresql://USERNAME:PASSWORD@HOST:5432/DATABASE_NAME
DATABASE_SSL=false
ADMIN_NAME=ElectionAdmin
ADMIN_ACCESS_CODE=SecureVote!84-Lumen
VOTER_COMMITMENT_SALT=replace-with-a-long-random-secret
```

Set `DATABASE_SSL=true` if your PostgreSQL provider requires SSL.

## Run locally

```powershell
npm install
npm run dev
```

Start Docker Desktop, then deploy the Fabric test network and voting smart contract:

```powershell
.\blockchain\start-network.ps1
# Run the Git Bash command shown by that script, then:
.\blockchain\deploy-chaincode.ps1
```

The backend starts at `http://localhost:3001`; Vite starts the website and forwards `/api` requests to the backend.

## Database

`database/schema.sql` contains PostgreSQL voter identity, OTP, and party display data. The backend applies this schema when it starts. The Fabric chaincode at `blockchain/chaincode/index.js` owns election scheduling, vote records, one-vote markers, and tallies. PostgreSQL does not contain vote records or election results.
