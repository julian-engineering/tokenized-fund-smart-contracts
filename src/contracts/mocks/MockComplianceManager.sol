// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "../../contracts/ComplianceManager.sol";

contract MockComplianceManager is ComplianceManager {
    constructor(uint256 _maxHoldingLimit, address initialOwner) ComplianceManager(_maxHoldingLimit, initialOwner) {}

    // Override validateTransfer to always return true for testing
    function validateTransfer(address from, address to, uint256 amount) public view override returns (bool) {
        return true;
    }
}
