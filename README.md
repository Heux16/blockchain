# Subscription Payments
ST3BZ4JG2ZSB3MFJ347MEY72R33VEEVM210VWEYRZ.pro
![alt text](image.png)

A decentralized subscription payment system built on the Stacks blockchain using Clarity smart contracts.

## Table of Contents

- [Project Description](#project-description)
- [Project Vision](#project-vision)
- [Features](#features)
- [Installation](#installation)
- [Quick Start](#quick-start)
- [Usage Examples](#usage-examples)
- [API Documentation](#api-documentation)
- [Contract Address](#contract-address)
- [Future Scope](#future-scope)
- [Contributing](#contributing)
- [Troubleshooting](#troubleshooting)
- [FAQ](#faq)
- [License](#license)

## Project Description

The Subscription Payments project is a smart contract built on the Stacks blockchain using Clarity that implements a recurring payment system with counter-based token releases. This contract enables users to create subscription-based services where payments are processed manually, providing a decentralized foundation for subscription payment systems.

The contract manages subscriptions with payment tracking, allowing subscribers to create subscriptions and enabling payment processing through the contract owner, ensuring controlled token distribution and subscription management.

## Project Vision

Our vision is to revolutionize the subscription economy by providing a trustless, transparent, and decentralized payment infrastructure. We aim to eliminate intermediaries in recurring payment systems, reduce transaction costs, and provide both subscribers and service providers with complete control and visibility over their subscription agreements.

By leveraging blockchain technology, we ensure that subscription terms are immutable, payments are processed fairly, and both parties have equal rights and protections in the subscription relationship.

## Features

- ✅ **Decentralized Subscriptions**: Create trustless subscription agreements
- ✅ **Counter-based Tracking**: Payment tracking using payment counters
- ✅ **Payment History**: Complete tracking of all subscription payments made
- ✅ **Controlled Processing**: Secure payment processing through contract management
- ✅ **Token Management**: Built-in fungible token (sub-token) system
- ✅ **Transparent Terms**: All subscription terms stored on-chain

## Installation

### Prerequisites

- [Clarinet](https://github.com/hirosystems/clarinet) for local development
- [Stacks CLI](https://docs.stacks.co/references/stacks-cli) for deployment
- Node.js (v14 or higher)

### Setup

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd bc/project
   ```

2. **Initialize Clarinet project** (if not already done)
   ```bash
   clarinet new .
   ```

3. **Verify contract location**
   ```bash
   ls contracts/pro.clar
   ```

## Quick Start

1. **Start local blockchain**
   ```bash
   clarinet console
   ```

2. **Deploy and initialize contract**
   ```clarity
   ::deploy_contract pro
   (contract-call? .pro initialize-contract)
   ```

3. **Create a subscription**
   ```clarity
   (contract-call? .pro create-subscription u100)
   ```

4. **Process a payment**
   ```clarity
   (contract-call? .pro process-payment 'ST1PQHQKV0RJXZFY1DGX8MNSNYVE3VGZJSRTPGZGM)
   ```

## Usage Examples

### Initializing the Contract

```clarity
;; Must be called by contract owner after deployment
(contract-call? .pro initialize-contract)
```

### Creating a Subscription

```clarity
;; Create a subscription with 100 tokens per payment
(contract-call? .pro create-subscription u100)
```

### Processing a Payment

```clarity
;; Process payment for a subscriber (only contract owner can call this)
(contract-call? .pro process-payment 'ST1PQHQKV0RJXZFY1DGX8MNSNYVE3VGZJSRTPGZGM)
```

### Checking Subscription Status

```clarity
;; Get subscription details
(contract-call? .pro get-subscription 'ST1PQHQKV0RJXZFY1DGX8MNSNYVE3VGZJSRTPGZGM)

;; Check payments made
(contract-call? .pro get-payments-made 'ST1PQHQKV0RJXZFY1DGX8MNSNYVE3VGZJSRTPGZGM)
```

## API Documentation

### Public Functions

#### `initialize-contract ()`
Initializes the contract with initial token supply. Must be called by contract owner after deployment.
- **Returns:** `(ok bool)` on success
- **Errors:** 
  - `(err u100)`: Owner only error

#### `create-subscription (amount uint)`
Creates a new subscription for the calling principal.
- **Parameters:**
  - `amount`: Payment amount per subscription cycle
- **Returns:** `(ok bool)` on success
- **Errors:** 
  - `(err u103)`: Invalid amount (must be > 0)

#### `process-payment (subscriber principal)`
Processes a payment for the specified subscriber. Transfers tokens from contract to subscriber.
- **Parameters:**
  - `subscriber`: Subscriber's principal address
- **Returns:** `(ok bool)` on success
- **Errors:**
  - `(err u102)`: Subscription not found or inactive
  - `(err u101)`: Insufficient contract balance

### Read-Only Functions

#### `get-subscription (subscriber principal)`
Returns subscription details for a subscriber.
- **Parameters:**
  - `subscriber`: Principal address to check
- **Returns:** `(ok (optional subscription-data))` 

#### `get-contract-balance ()`
Returns the contract's token balance.
- **Returns:** `(ok uint)` contract balance

#### `get-subscriber-balance (subscriber principal)`
Returns the token balance of a subscriber.
- **Parameters:**
  - `subscriber`: Principal address to check
- **Returns:** `(ok uint)` subscriber balance

#### `get-payments-made (subscriber principal)`
Returns the number of payments made for a subscription.
- **Parameters:**
  - `subscriber`: Principal address to check
- **Returns:** `(ok (optional uint))` payments count

## Contract Address

**Contract Name:** Subscription Payments Contract (pro.clar)  
**File Location:** `c:\Users\VICTUS\Desktop\bc\project\contracts\pro.clar`  
**Network:** Stacks Blockchain  
**Status:** Development Phase  
**Token:** sub-token (Fungible Token)  
**Initial Supply:** 1,000,000 tokens

*Note: Contract address will be available after deployment to testnet/mainnet*

## Future Scope

### Phase 1 (Current)
- ✅ Basic subscription creation and manual payment processing
- ✅ Counter-based payment tracking
- ✅ Subscription status management

### Phase 2 (Planned)
- 🔄 Automatic payment processing based on time intervals
- 🔄 Subscription cancellation and pausing mechanisms
- 🔄 Multi-provider support for different services
- 🔄 Payment frequency controls (daily, weekly, monthly)

### Phase 3 (Future)
- 📋 Integration with external oracles for real-world time tracking
- 📋 Subscription marketplace for discovering services
- 📋 Dispute resolution mechanisms
- 📋 Analytics dashboard for subscription metrics
- 📋 Mobile app integration for easy subscription management

### Phase 4 (Long-term)
- 📋 Cross-chain subscription compatibility
- 📋 Integration with traditional payment gateways
- 📋 AI-powered subscription optimization
- 📋 Governance token for platform decisions
- 📋 Enterprise-grade subscription management tools

## Contributing

We welcome contributions! Please see our [Contributing Guidelines](CONTRIBUTING.md) for details.

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests
5. Submit a pull request

## Troubleshooting

### Common Issues

**Q: Contract deployment fails**
A: Ensure you have sufficient STX in your wallet and the contract syntax is valid.

**Q: initialize-contract fails**
A: Make sure you're calling this function as the contract owner and it hasn't been initialized already.

**Q: process-payment returns error u102**
A: This means the subscription doesn't exist or is inactive. Ensure the subscriber has created a subscription first.

**Q: Insufficient balance error (u101)**
A: The contract doesn't have enough tokens. Make sure the contract was properly initialized.

### Debug Mode

Enable debug logging in Clarinet:
```bash
clarinet console --debug
```

## FAQ

**Q: How are payments tracked?**
A: Payments are tracked using a counter system. Each time a payment is processed, the payment counter increments.

**Q: Who can process payments?**
A: Currently, only the contract owner can process payments using the `process-payment` function.

**Q: Can I cancel a subscription?**
A: Currently, subscription cancellation is not implemented but is planned for Phase 2.

**Q: Are there any fees?**
A: Only standard Stacks network transaction fees apply. The contract itself doesn't charge additional fees.

**Q: What is the sub-token?**
A: sub-token is the fungible token used within this contract for subscription payments. It starts with a supply of 1,000,000 tokens.

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

**Built with ❤️ on Stacks Blockchain**
