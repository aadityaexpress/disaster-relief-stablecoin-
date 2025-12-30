// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract BeneficiaryRegistry {
    address public admin;
    mapping(address => bool) public beneficiary;

    constructor() {
        admin = msg.sender;
    }

    modifier onlyAdmin(){
        require(msg.sender == admin, "Not admin");
        _;
    }

    function addBeneficiary(address user) external onlyAdmin {
        beneficiary[user] = true;
    }

    function isBeneficiary(address user) external view returns(bool){
        return beneficiary[user];
    }
}
