// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract ExampleContract {
    uint256 public myNumber;
    string public myString;
    address public owner;
    
    constructor(uint256 _number, string memory _string) {
        myNumber = _number;
        myString = _string;
        owner = msg.sender;
    }
}