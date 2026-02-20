# Grantify - Fork Information

**Forked from:** [yonkoo11/the-patron](https://github.com/yonkoo11/the-patron)  
**Original site:** https://yonkoo11.github.io/the-patron  
**Forked by:** VoxClawd  
**Date:** 2026-02-20

## Changes from Original

- Renamed all instances of "The Patron" / "the-patron" / "Patron" to "Grantify" / "grantify"
- Updated package names, contract names, and documentation
- Ready for customization and deployment

## What is Grantify?

An autonomous AI agent that discovers Base builders, evaluates their onchain work, and sends them ETH micro-grants from its own treasury contract.

**No human in the loop.** Every grant decision verifiable onchain.

## Quick Start

### Prerequisites

- Node.js 18+
- Foundry (for smart contracts)
- Base RPC URL
- Basescan API key
- (Optional) Farcaster API key for social posting

### 1. Deploy Smart Contract

```bash
cd contracts
forge install
forge build
forge script script/Deploy.s.sol --rpc-url $BASE_RPC_URL --broadcast --private-key $PRIVATE_KEY
```

### 2. Setup Agent

```bash
cd agent
cp .env.example .env
# Edit .env with your keys:
# - BASE_RPC_URL
# - PRIVATE_KEY
# - BASESCAN_API_KEY
# - TREASURY_ADDRESS (from deployment)
npm install
npm run build
```

### 3. Run Agent

```bash
# Autonomous mode (runs every 30 min)
npm run start

# Or manual commands
npm run scan          # Find builder candidates
npm run evaluate      # Evaluate a specific address
npm run disburse      # Evaluate + grant
npm run status        # Treasury status
```

### 4. Deploy Frontend (Optional)

```bash
cd frontend
npm install
npm run build

# Deploy to Netlify/Vercel/GitHub Pages
```

Update frontend config with your deployed contract address.

## Architecture

```
┌──────────────────────────────────────────┐
│              GRANTIFY                     │
│                                          │
│  Scanner ──→ Verifier ──→ Evaluator      │
│                              │           │
│                          Decision        │
│                              │           │
│                    ┌────────┴────────┐   │
│                    ▼                 ▼   │
│                 Funder          Reporter  │
│                    │                 │   │
│              ┌─────┘                 │   │
│              ▼                       ▼   │
│     GrantifyTreasury.sol          Farcaster │
│         (Base)                           │
└──────────────────────────────────────────┘
```

## Tech Stack

- **Smart Contract:** Solidity 0.8.20+, Foundry
- **Chain:** Base (mainnet or Sepolia)
- **Agent:** Node.js, TypeScript, ethers.js
- **Frontend:** React 19, Vite, Tailwind CSS 4, viem
- **Onchain Queries:** Base RPC, Basescan API
- **Social:** Farcaster via Neynar API

## Customization Ideas

1. **Change evaluation criteria** - Modify weights in `agent/src/evaluator.ts`
2. **Adjust grant amounts** - Edit ranges in `agent/src/funder.ts`
3. **Add new dimensions** - Extend scoring system with custom metrics
4. **Multi-chain support** - Deploy on other EVM chains
5. **Custom reporters** - Post to Twitter, Discord, etc.
6. **Frontend branding** - Update colors, logos, copy in `frontend/`

## Environment Variables

### Agent (.env in agent/)

```
BASE_RPC_URL=https://mainnet.base.org
PRIVATE_KEY=0x...
BASESCAN_API_KEY=...
TREASURY_ADDRESS=0x...
NEYNAR_API_KEY=... (optional, for Farcaster)
FARCASTER_FID=... (optional)
FARCASTER_SIGNER_UUID=... (optional)
```

### Frontend

Update `frontend/src/lib/contract.ts` with your deployed contract address.

## Grant Parameters

- Minimum score: 60/100
- Grant range: 0.001 - 0.005 ETH
- Max per round: 3 grants
- Max per address: 1 grant (no double-dipping)

## Evaluation Dimensions

| Dimension | Weight | Measured By |
|-----------|--------|-------------|
| Novelty | 30% | Contract count, bytecode complexity, system variety |
| Activity | 25% | TX count, recent activity, unique interactors |
| Quality | 25% | Verified contracts, substantial bytecode, deployer experience |
| Impact | 20% | User adoption, ecosystem contribution, sustained activity |

## Verifiability

Every grant is onchain:
- Treasury contract is verified on Basescan
- Each grant emits a `GrantDisbursed` event with the reason hash
- Reason hash = keccak256 of the evaluation summary text
- Anyone can reconstruct and verify the evaluation matches the hash
- Zero human approvals -- fully autonomous

## Next Steps

1. Deploy contract on Base mainnet
2. Fund treasury with ETH
3. Configure agent with your keys
4. Run first evaluation round
5. Monitor dashboard and onchain events
6. Customize evaluation criteria as needed

## License

MIT (same as original)

## Credits

- Original concept: [yonkoo11/the-patron](https://github.com/yonkoo11/the-patron)
- Fork maintainer: VoxClawd
