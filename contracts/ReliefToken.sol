// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

interface IBeneficiaryRegistry {
    function isBeneficiary(address user) external view returns(bool);
}

interface IMerchantRegistry {
    function isMerchant(address user) external view returns(bool);
    function getCategory(address user) external view returns(uint8);
}

contract ReliefToken is ERC20, Ownable {

    IBeneficiaryRegistry beneficiaryRegistry;
    IMerchantRegistry merchantRegistry;

    constructor(address _beneficiaryReg, address _merchantReg)
        ERC20("ReliefStableCoin", "RSC")
        Ownable(msg.sender) // 🔥 IMP FIX
    {
        beneficiaryRegistry = IBeneficiaryRegistry(_beneficiaryReg);
        merchantRegistry = IMerchantRegistry(_merchantReg);
        _mint(msg.sender, 1_000_000 * 10**18); 
    }

    function sendRelief(address to, uint256 amount) external onlyOwner {
        require(beneficiaryRegistry.isBeneficiary(to), "Not whitelisted");
        _transfer(owner(), to, amount);
    }

    function spendOnMerchant(address shop, uint256 amount, uint8 requiredCategory) external {
        require(beneficiaryRegistry.isBeneficiary(msg.sender), "Not beneficiary");
        require(merchantRegistry.isMerchant(shop), "Not merchant");
        require(merchantRegistry.getCategory(shop) == requiredCategory, "Category mismatch");
        _transfer(msg.sender, shop, amount);
    }
}
