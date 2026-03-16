// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/utils/ReentrancyGuard.sol";

interface IFundToken {
    function mint(address investor, uint256 amount) external;
    function burn(address investor, uint256 amount) external;
}

interface IComplianceManager {
    function validateTransfer(address from, address to, uint256 amount) external view returns (bool);
}

contract FundManager is Ownable, ReentrancyGuard {
    
    IFundToken public fundToken;
    IComplianceManager public complianceManager;

    event SubscriptionProcessed(address indexed investor, uint256 amount);
    event RedemptionProcessed(address indexed investor, uint256 amount);
    event TransferValidated(address indexed from, address indexed to, uint256 amount, bool success);

    constructor(address _fundToken, address _complianceManager) Ownable(msg.sender) {
        fundToken = IFundToken(_fundToken);
        complianceManager = IComplianceManager(_complianceManager);
    }

    function subscribe(uint256 amount) external nonReentrant {
        require(complianceManager.validateTransfer(address(0), msg.sender, amount), "Compliance failed");
        fundToken.mint(msg.sender, amount);
        emit SubscriptionProcessed(msg.sender, amount);
    }

    function redeem(uint256 amount) external nonReentrant {
        fundToken.burn(msg.sender, amount);
        emit RedemptionProcessed(msg.sender, amount);
    }

    function distributeDividends(uint256 totalAmount) external onlyOwner {
        // Implement dividend distribution logic (e.g., pro-rata to holders)
        // For minimal version, just emit event
        // In production, iterate holders and transfer tokens
    }
}