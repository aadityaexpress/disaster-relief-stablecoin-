let provider, signer, contract;
const CONTRACT_ADDRESS = "PUT_DEPLOYED_ADDRESS_HERE";
const ABI = [
  "function spendOnMerchant(address shop, uint256 amount, uint8 requiredCategory)",
  "function sendRelief(address to, uint256 amount) external",
];

async function connectWallet(){
  await window.ethereum.request({method: "eth_requestAccounts"});
  provider = new ethers.providers.Web3Provider(window.ethereum);
  signer = provider.getSigner();
  contract = new ethers.Contract(CONTRACT_ADDRESS, ABI, signer);
  document.getElementById("status").innerText = "Wallet Connected ✔";
}

async function spendNow(){
  const shop = document.getElementById("shop").value;
  const amt = ethers.utils.parseEther(document.getElementById("amt").value);
  const cat = parseInt(document.getElementById("cat").value);

  const tx = await contract.spendOnMerchant(shop, amt, cat);
  await tx.wait();
  alert("Transaction Successful!");
}
