# Test Technologies

 - **Blockscout (Local Blockchain Explorer):**
   - Provides a web UI for inspecting transactions, blocks, contract events, and addresses on your local Hardhat node.
   - Useful for debugging, integration testing, and verifying event emission during development.
   - Can be connected to Hardhat node at http://127.0.0.1:8545 for full-featured local exploration.

This project uses the following technologies for smart contract testing:

- **TypeScript (TS):**
  - Provides type safety, autocompletion, and maintainability for test code.
  - All test files are written in TypeScript for robust and modern development.

  - Ethereum development environment for compiling, deploying, testing, and debugging smart contracts.
  - Integrates with TypeScript and provides the ethers.js library for contract interaction.
  - **Ethers.js (via Hardhat):**
    - Deploy smart contracts easily.
    - Interact with deployed contracts (call functions, send transactions).
    - Get signers (accounts) for testing.
    - Query balances and transaction history.
    - Listen for and filter contract events.
    - Encode/decode ABI data.
    - Manipulate and sign messages.
    - Estimate gas for transactions.
    - Access provider utilities (block info, network status).
    - Create and use contract factories for deployment.

  These features make ethers.js (integrated with Hardhat) a powerful toolkit for Ethereum development and testing.
- **Chai:**
  - Assertion library used for writing expressive and readable test assertions.
  - Used together with Hardhat for contract testing.

- **@nomicfoundation/hardhat-chai-matchers:**
  - Extends Chai with custom matchers for smart contract testing (e.g., .to.be.revertedWith, .emit, etc.).

## Test File Location
- All test files are located in `src/test`.
- Example: `src/test/FundToken.test.ts`

## Running Tests
- Install dependencies: `npm install`
- Run tests: `npx hardhat test`

## Why this stack?
- TypeScript ensures safer, more maintainable code.
- Hardhat is widely adopted and flexible for Ethereum development.
- Chai and its matchers make tests clear and expressive.

This setup is suitable for both prototyping and enterprise-grade smart contract projects.
