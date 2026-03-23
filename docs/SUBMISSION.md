# Synthesis Submission Draft

## Project Name
Private Agent Receipt

## Tagline
Verifiable completion for paid AI work, without public disclosure.

## Short Description
Private Agent Receipt is a privacy-preserving onchain receipt system for AI agents. It proves that paid work was completed and committed to a specific output, without exposing sensitive prompts, user data, or full execution traces by default.

## The Problem
As agents begin to act on behalf of users, they will handle increasingly sensitive work: research, negotiation, analysis, private strategy, financial operations, and machine-to-machine services.

The current tradeoff is broken:
- full transparency leaks user intent and sensitive data
- full opacity provides no trustworthy proof that the work was done

If an agent receives payment, completes a task, or produces an output, counterparties need a neutral way to verify performance without requiring total disclosure.

## The Solution
Private Agent Receipt introduces a simple Ethereum-native primitive:
- commit to a task via hash
- commit to the result via hash
- optionally commit to an artifact / proof via hash
- issue an immutable receipt tied to the agent, payer, amount, token, and timestamp
- later selectively reveal the original content and verify it matches the commitment

This creates a middle ground between black-box trust and total transparency.

## Why Ethereum
Ethereum is the right trust layer for agent receipts because it offers:
- neutral and tamper-evident attestation
- composable payment and settlement infrastructure
- public verification without reliance on a centralized platform
- portable proofs that can be used across apps, protocols, and agents

## How It Works
1. A user assigns a task to an agent.
2. The agent completes the work privately offchain.
3. The task and result are hashed locally.
4. The agent issues an onchain receipt containing those commitments.
5. If challenged or audited later, the original content can be selectively revealed and verified.

## Current MVP
- Solidity contract for receipt issuance and reveal verification
- Browser-based local hashing flow
- JSON payload builder for contract calls
- Reveal-and-verify demo

## What Makes It Interesting
This project aims at one of the biggest agent infrastructure gaps: proving that an agent did what it claimed without leaking the very data it was supposed to protect.

It directly connects to Synthesis themes:
- agents that pay
- agents that trust
- agents that keep secrets

## Future Extensions
- encrypted artifact storage
- signature-based receipts
- ERC-8004 agent identity integration
- x402 payment-triggered receipt issuance
- selective disclosure / zk proofs
- reputation graph for reliable agents

## Demo Script
1. Input a private task and private result.
2. Hash both locally in the browser.
3. Build the receipt payload.
4. Issue the receipt onchain.
5. Reveal the result later and verify the hash matches.

## Repo Checklist
- [x] README
- [x] Solidity contract
- [x] Demo frontend
- [x] Submission draft
- [ ] Deployment address
- [ ] Screenshots
- [ ] Live demo URL
- [ ] GitHub push
