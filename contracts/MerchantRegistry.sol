// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract MerchantRegistry {
    address public admin;
    mapping(address => bool) public merchant;
    mapping(address => uint8) public merchantCategory;
    // 1=Food, 2=Medicine, 3=Shelter

    constructor() {
        admin = msg.sender;
    }

    modifier onlyAdmin(){
        require(msg.sender == admin, "Not admin");
        _;
    }

    function addMerchant(address shop, uint8 category) external onlyAdmin {
        merchant[shop] = true;
        merchantCategory[shop] = category;
    }

    function isMerchant(address user) external view returns(bool){
        return merchant[user];
    }

    function getCategory(address user) external view returns(uint8){
        return merchantCategory[user];
    }
}
