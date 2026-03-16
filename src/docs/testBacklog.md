# Test Backlog

| Domain           | Functional                                      | Security         | Performance | Compliance |
|------------------|------------------------------------------------|------------------|-------------|------------|
| Smart Contract   | Event emission for off-chain integration; DeFi protocol integration (Aave) | Reentrancy tests |             |            |
| Token Lifecycle  | DeFi lifecycle: supply, borrow, withdraw, repay |                  |             |            |
| Custody          | DeFi custody: token movement between user and protocol |                  |             |            |

This table tracks key test categories for the project. Add new tests as needed for each area and type.

// Reentrancy tests must be performed on FundManager and any contract handling external calls or value transfers. These tests ensure that functions are protected against reentrancy attacks, especially those involving token minting, burning, or fund distribution.

// Event emission for off-chain integration must be tested to ensure that contract events are correctly emitted and can be reliably captured by external systems (e.g., message queues, event listeners) for triggering fiat transfer or other processes.
