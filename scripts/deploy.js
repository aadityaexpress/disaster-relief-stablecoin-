const { ethers } = require("hardhat");

async function main(){
  const Beneficiary = await ethers.getContractFactory("BeneficiaryRegistry");
  const Merchant = await ethers.getContractFactory("MerchantRegistry");
  const Token = await ethers.getContractFactory("ReliefToken");

  console.log("📌 Deploying contracts...");

  const ben = await Beneficiary.deploy();
  await ben.waitForDeployment();  // 👈 NEW
  console.log("BeneficiaryRegistry deployed at:", await ben.getAddress());

  const mer = await Merchant.deploy();
  await mer.waitForDeployment();  // 👈 NEW
  console.log("MerchantRegistry deployed at:", await mer.getAddress());

  const token = await Token.deploy(await ben.getAddress(), await mer.getAddress());
  await token.waitForDeployment();  // 👈 NEW
  console.log("ReliefToken deployed at:", await token.getAddress());

  console.log("\n🚀 Deployment Successful!");
  console.log("🔗 Copy these addresses into your frontend:");
  console.log("BENEFICIARY:", await ben.getAddress());
  console.log("MERCHANT:", await mer.getAddress());
  console.log("TOKEN:", await token.getAddress());
}

main().catch((error)=>{
  console.error("❌ Deployment Failed:", error);
  process.exit(1);
});
