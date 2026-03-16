# Digital Asset QE Sandbox – Tokenized Fund Smart Contract System

## Architecture Overview

This project simulates a tokenized investment fund for deployment on EVM-compatible testnets (e.g., Plume, Sepolia). It uses Solidity ^0.8.x and OpenZeppelin libraries for security and modularity.

### Contracts

#### 1. FundToken (ERC20)
- **Purpose:** Represents shares of the tokenized fund.
- **Responsibilities:**
  - Inherits from OpenZeppelin ERC20, Ownable, and Pausable.
  - Only FundManager can mint/burn tokens (subscriptions/redemptions).
  - Transfers require compliance checks via ComplianceManager.
  - Can pause/unpause transfers for security or regulatory reasons.
  - Emits events for subscription and redemption actions.

#### 2. ComplianceManager
- **Purpose:** Implements programmable compliance rules.
- **Responsibilities:**
  - Maintains a whitelist of approved (KYC-passed) investors.
  - Enforces transfer restrictions: only whitelisted, not frozen, and within holding limits.
  - Allows owner to add/remove investors, freeze accounts, and set holding limits.
  - Provides `validateTransfer` function used by FundToken and FundManager to check compliance before any transfer/mint/burn.

#### 3. FundManager
- **Purpose:** Controls investor subscriptions and redemptions.
- **Responsibilities:**
  - Handles minting FundToken shares to investors (after compliance check).
  - Handles burning FundToken shares during redemption.
  - Can distribute dividends (optional, logic can be expanded).
  - Emits events for processed subscriptions, redemptions, and transfer validations.

---

## Summary
- **FundToken:** ERC20 share token, enforcing compliance and pausing.
- **ComplianceManager:** Compliance gatekeeper, managing investor eligibility and transfer rules.
- **FundManager:** Operational controller, handling subscriptions, redemptions, and dividend distributions, always checking compliance before acting.

---

## OpenZeppelin Best Practices
- Use of Ownable, Pausable, and ReentrancyGuard for security.
- Modular contract design for clarity and maintainability.
- Events for all key operations to support auditability.

---

## Unit Test Suggestions

### FundToken
- Minting only via FundManager.
- Burning tokens on redemption.
- Compliance checks on transfer (whitelisted, frozen, holding limit).
- Pausing/unpausing disables/enables transfers.
- Events: Subscription, Redemption.

### ComplianceManager
- Adding/removing investors.
- Freezing/unfreezing accounts.
- Holding limit enforcement.
- `validateTransfer` returns correct values.

### FundManager
- `subscribe` mints tokens and emits event.
- `redeem` burns tokens and emits event.
- Compliance check before minting.
- `distributeDividends` event (and logic if implemented).

---

## How to Use
1. Deploy ComplianceManager and configure compliance rules.
2. Deploy FundToken, linking ComplianceManager.
3. Deploy FundManager, linking FundToken and ComplianceManager.
4. Integrate your backend API (Node.js or Spring Boot) with the FundManager contract:
  - The FundManager is the main entry point for investor operations (subscribe, redeem, distribute dividends).
  - FundManager internally checks compliance and interacts with FundToken and ComplianceManager.
  - Your API should expose endpoints for investors to subscribe, redeem, and receive dividends, mapping to FundManager functions.
  - ComplianceManager and FundToken are managed on-chain by the contract owner/admin; your API does not need to call them directly for normal investor operations.
  - This keeps integration simple and secure, as FundManager orchestrates all fund operations and compliance checks.

---

For questions or improvements, please open an issue or contact the project maintainer.
