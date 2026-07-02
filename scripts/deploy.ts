const { ethers } = require("hardhat");

async function main() {

  // Deploy ComplianceManager

  const [deployer] = await ethers.getSigners();
  const deployerAddress = await deployer.getAddress();
  console.log("Deploying contracts with the account:", deployerAddress);

  const ComplianceManager = await ethers.getContractFactory("ComplianceManager");
  const complianceManager = await ComplianceManager.deploy(0, deployerAddress);
  await complianceManager.waitForDeployment();

  // Deploy FundToken
  const FundToken = await ethers.getContractFactory("FundToken");
  const fundToken = await FundToken.deploy("FundToken", "FTK", await complianceManager.getAddress(), deployerAddress);
  await fundToken.waitForDeployment();

  // Deploy FundManager
  const FundManager = await ethers.getContractFactory("FundManager");
  const fundManager = await FundManager.deploy(await fundToken.getAddress(), await complianceManager.getAddress());
  await fundManager.waitForDeployment();

  console.log("ComplianceManager deployed to:", await complianceManager.getAddress());
  console.log("FundToken deployed to:", await fundToken.getAddress());
  console.log("FundManager deployed to:", await fundManager.getAddress());
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
