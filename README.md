# Marketplace Factory

Assignment 07 | Solidity 0.8.24 | Foundry

## Objective
Deploy a token, NFT collection and marketplace atomically; register each creator’s projects.

## Project layout
- `src/Assignment.sol` — implementation
- `test/Assignment.t.sol` — local Foundry tests
- `script/Deploy.s.sol` — deployment entry point
- `setup.sh` — pinned library installation
- `.github/workflows/ci.yml` — build/test workflow

## Getting started
Install Foundry from https://getfoundry.sh/introduction/installation/ and Git. From this repository:

```bash
bash setup.sh
forge build
forge test -vvv
```

## Deploy
Start `anvil` in a separate terminal. Import a dedicated test-only signer with `cast wallet import test-deployer --interactive` (never commit keys). Set any variables documented below; use `cp .env.example .env`, edit, then `set -a; source .env; set +a`.

```bash
forge script script/Deploy.s.sol:Deploy --rpc-url http://127.0.0.1:8545 --account test-deployer --sender YOUR_SIGNER_ADDRESS --broadcast
```

Replace the RPC URL with a configured testnet URL for live testing. Fund the signer with test ETH. Do not use mainnet or real funds.

## Demonstration and design notes
Call `createProject()`, read `count(creator)` and `getProject(creator,index)`. Each collection is owned by its marketplace; the creator holds the payment token supply and receives purchase proceeds.

## Verification status
Educational starter project. Source and tests supplied; not independently compiled or executed in the generation environment. Run the commands above and record actual output before claiming passing tests or deployed addresses. Not audited or production-ready.
