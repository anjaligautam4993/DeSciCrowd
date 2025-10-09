// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract BasicStorage {
    uint256 private storedNumber;  // variable to store number
    address public owner;          // contract owner

    // Constructor sets the deployer as the owner
    constructor() {
        owner = msg.sender;
    }

    // Function to store a number
    function setNumber(uint256 _number) public {
        require(msg.sender == owner, "Only owner can set the number");
        storedNumber = _number;
    }

    // Function to retrieve the stored number
    function getNumber() public view returns (uint256) {
        return storedNumber;
    }
}
