// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/utils/Pausable.sol";

interface IComplianceManager {
    function validateTransfer(address from, address to, uint256 amount) external view returns (bool);
}

contract FundToken is ERC20, Ownable, Pausable {
    IComplianceManager public complianceManager;
    address public fundManager;

    event Subscription(address indexed investor, uint256 amount);
    event Redemption(address indexed investor, uint256 amount);

    constructor(string memory name, string memory symbol, address _complianceManager, address initialOwner) 
        ERC20(name, symbol)
        Ownable(initialOwner)
        Pausable()
    {
        complianceManager = IComplianceManager(_complianceManager);
    }

    modifier onlyFundManager() {
        require(msg.sender == fundManager, "Only FundManager");
        _;
    }

    function setFundManager(address _fundManager) external onlyOwner {
        fundManager = _fundManager;
    }

    function mint(address investor, uint256 amount) external onlyFundManager whenNotPaused {
        require(complianceManager.validateTransfer(address(0), investor, amount), "Compliance failed");
        _mint(investor, amount);
        emit Subscription(investor, amount);
    }

    function burn(address investor, uint256 amount) external onlyFundManager whenNotPaused {
        _burn(investor, amount);
        emit Redemption(investor, amount);
    }

    function pause() external onlyOwner {
        _pause();
    }

    function unpause() external onlyOwner {
        _unpause();
    }

    
    // Override transfer to add compliance check and pausing
    function _update(address from, address to, uint256 amount) internal override whenNotPaused {
        if (from != address(0) && to != address(0)) {
            require(complianceManager.validateTransfer(from, to, amount), "Compliance failed");
        }
        super._update(from, to, amount);
    }
}