// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Initializable {
    string private _name;
    uint256 private _value;
    address private _owner;
    bool private _initialized;

    constructor(string memory name_, uint256 value_) {
        _name = name_;
        _value = value_;
        _owner = msg.sender;
        _initialized = true;
    }

    function getName() public view returns (string memory) {
        return _name;
    }

    function getValue() public view returns (uint256) {
        return _value;
    }

    function getOwner() public view returns (address) {
        return _owner;
    }

    function isInitialized() public view returns (bool) {
        return _initialized;
    }
}
