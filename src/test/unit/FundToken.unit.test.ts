import { expect } from "chai";
import { ethers } from "hardhat";

describe("FundToken (unit tests with mock ComplianceManager)", function () {

  let fundToken: import("ethers").Contract;
  let mockComplianceManager: import("ethers").Contract;
  let contractOwner: import("ethers").Signer;
  let investor: import("ethers").Signer;

  beforeEach(async function () {
    
    [contractOwner, investor] = await ethers.getSigners();

    // Deploy the MockComplianceManager Solidity contract
    const MockComplianceManager = await ethers.getContractFactory("MockComplianceManager");
    mockComplianceManager = await MockComplianceManager.deploy(0, await contractOwner.getAddress());
    await mockComplianceManager.waitForDeployment();

    // Deploy the FundToken contract with the mock ComplianceManager address
    const FundToken = await ethers.getContractFactory("FundToken");
    fundToken = await FundToken.deploy("FundToken", "FTK", await mockComplianceManager.getAddress(), await contractOwner.getAddress());
    await fundToken.waitForDeployment();
  });

  it("should mint tokens to investor when called by fundManager", async function () {
    await fundToken.setFundManager(await contractOwner.getAddress());
    await fundToken.mint(await investor.getAddress(), 100);
    expect(await fundToken.balanceOf(await investor.getAddress())).to.equal(100);
  });

  it("should not allow minting by non-fundManager", async function () {
    await expect(fundToken.mint(await investor.getAddress(), 100)).to.be.revertedWith("Only FundManager");
  });

  it("should burn tokens from investor when called by fundManager", async function () {
    await fundToken.setFundManager(await contractOwner.getAddress());
    await fundToken.mint(await investor.getAddress(), 100);
    await fundToken.burn(await investor.getAddress(), 100);
    expect(await fundToken.balanceOf(await investor.getAddress())).to.equal(0);
  });

  it("should pause and unpause token transfers", async function () {
    
    await fundToken.setFundManager(await contractOwner.getAddress());
    await fundToken.pause();
    await expect(fundToken.mint(await investor.getAddress(), 100)).to.be.revertedWithCustomError(fundToken, "EnforcedPause");

    await fundToken.unpause();
    await fundToken.mint(await investor.getAddress(), 100);
    expect(await fundToken.balanceOf(await investor.getAddress())).to.equal(100);
  });
});
