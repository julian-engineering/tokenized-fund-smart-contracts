// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

interface IERC20 {
    function balanceOf(address account) external view returns (uint256);
}

import "@openzeppelin/contracts/access/Ownable.sol";

contract ComplianceManager is Ownable {

    mapping(address => bool) public whitelist;
    mapping(address => bool) public frozen;
    uint256 public maxHoldingLimit;

    event InvestorWhitelisted(address indexed investor);
    event InvestorRemoved(address indexed investor);
    event InvestorFrozen(address indexed investor);
    event InvestorUnfrozen(address indexed investor);

    constructor(uint256 _maxHoldingLimit, address initialOwner) Ownable(initialOwner) {
        maxHoldingLimit = _maxHoldingLimit;
    }

    function addInvestor(address investor) external onlyOwner {
        whitelist[investor] = true;
        emit InvestorWhitelisted(investor);
    }

    function removeInvestor(address investor) external onlyOwner {
        whitelist[investor] = false;
        emit InvestorRemoved(investor);
    }

    function isInvestorWhitelisted(address investor) public view returns (bool) {
        return whitelist[investor];
    }

    function freezeInvestor(address investor) external onlyOwner {
        frozen[investor] = true;
        emit InvestorFrozen(investor);
    }

    function unfreezeInvestor(address investor) external onlyOwner {
        frozen[investor] = false;
        emit InvestorUnfrozen(investor);
    }

    function isInvestorFrozen(address investor) public view returns (bool) {
        return frozen[investor];
    }

    function setMaxHoldingLimit(uint256 limit) external onlyOwner {
        maxHoldingLimit = limit;
    }

    function getMaxHoldingLimit() external view returns (uint256) {
        return maxHoldingLimit;
    }

    function checkHoldingLimit(address investor, uint256 amount) public view returns (bool) {
        if (maxHoldingLimit == 0) return true;
        uint256 balance = IERC20(msg.sender).balanceOf(investor);
        return (amount + balance) <= maxHoldingLimit;
    }

    // Called by FundToken before transfer/mint
    function validateTransfer(address from, address to, uint256 amount) external view virtual returns (bool) {
        if (!isInvestorWhitelisted(to) || isInvestorFrozen(to)) return false;
        if (!checkHoldingLimit(to, amount)) return false;
        return true;
    }
}