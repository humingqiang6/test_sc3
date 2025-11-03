// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract RandomContract {
    uint256 public myNumber;
    string public myString;
    address public owner;
    bool public isActive;

    constructor(uint256 _number, string memory _string, bool _isActive) {
        myNumber = _number;
        myString = _string;
        owner = msg.sender;
        isActive = _isActive;
    }
}