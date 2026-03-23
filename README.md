# Private Agent Receipt

Private Agent Receipt is a minimal proof-of-completion primitive for AI agents.

It lets an agent create an onchain receipt proving:
- who did the work
- who paid for it
- what task was committed to
- what result was committed to
- whether the revealed result matches the original commitment

The key idea: **verify completion without publishing private context by default**.

## Why this exists

As agents begin to act on behalf of users, they will increasingly:
- receive funds
- perform paid work
- interact with sensitive inputs
- need to prove outcomes to counterparties

Today the tradeoff is ugly:
- reveal everything and lose privacy
- reveal nothing and lose trust

Private Agent Receipt uses Ethereum as a neutral trust layer for payment-linked attestations.

An agent stores cryptographic commitments to:
- the task
- the result
- an optional proof artifact

The raw contents can stay private offchain. Later, the agent or user can selectively reveal any piece and verify that it matches the original commitment.

## MVP

This repo includes:
- a Solidity contract for storing receipts
- a tiny browser demo for hashing task/result text
- a verifier flow for checking revealed content
- a clean project narrative for hackathon submission

## Core flow

1. User gives an agent a private task.
2. Agent completes the work offchain.
3. Frontend hashes the task and result locally in the browser.
4. A receipt is issued onchain containing those commitments plus payment metadata.
5. Later, a party can reveal the original task/result and verify the hashes match.

## Project framing

**One-line pitch:**

> A privacy-preserving onchain receipt system for AI agents that proves paid work was completed without exposing sensitive prompts, user data, or full execution traces.

## Contract

Main contract: `contracts/PrivateAgentReceipt.sol`

Receipt fields:
- `agent`
- `payer`
- `taskHash`
- `resultHash`
- `proofHash`
- `amount`
- `token`
- `timestamp`
- `success`
- `metadataURI`

## Frontend

Static frontend in `frontend/`.

Features:
- local hashing in browser via `ethers`
- issue-receipt form scaffold
- reveal-and-verify flow
- architecture / demo oriented UI

## Quick start

### Contract

This contract is written for Solidity `^0.8.24` and can be compiled with Foundry or Hardhat.

### Frontend

The frontend is intentionally lightweight.

You can serve it with any static server, for example:

```bash
cd frontend
python3 -m http.server 8080
```

Then open:

```text
http://localhost:8080
```

## Suggested next steps

If continuing beyond the hackathon MVP:
- add encrypted artifact storage
- add signature-based attestations
- add selective disclosure proofs
- add x402 or ERC-3009 payment-linked flows
- add agent identity via ERC-8004
- deploy to Base or Ethereum mainnet/L2

## Hackathon answers

### Short description
Private Agent Receipt lets AI agents generate verifiable, payment-linked receipts on Ethereum without exposing the private contents of prompts, outputs, or execution traces.

### Problem
AI agents increasingly perform sensitive paid work, but there is no clean way to prove they completed that work without leaking the underlying user data.

### Solution
Store hashes of the task, result, and optional proof artifact onchain as a tamper-evident receipt tied to the agent and payer. Keep raw contents private by default and selectively reveal only when needed.

### Why Ethereum
Ethereum provides neutral, programmable trust: immutable receipts, settlement, and verification that do not depend on a centralized API provider or platform.

## Repo structure

```text
private-agent-receipt/
├─ contracts/
│  └─ PrivateAgentReceipt.sol
├─ frontend/
│  ├─ index.html
│  ├─ style.css
│  └─ app.js
├─ docs/
│  └─ SUBMISSION.md
└─ README.md
```

## Status

Hackathon MVP: functional concept repo, contract implemented, demo frontend included.

## License

MIT
