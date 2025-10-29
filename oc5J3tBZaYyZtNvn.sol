// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // Define events
    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner, address indexed spender, uint256 value);
    event LogMessage(string message, uint256 timestamp);
    
    // State variables
    mapping(address => uint256) public balances;
    
    constructor() {
        balances[msg.sender] = 1000;
    }
    
    // Function to trigger Transfer event
    function transfer(address _to, uint256 _value) public {
        require(balances[msg.sender] >= _value, "Insufficient balance");
        balances[msg.sender] -= _value;
        balances[_to] += _value;
        
        // Trigger the Transfer event
        emit Transfer(msg.sender, _to, _value);
    }
    
    // Function to trigger Approval event
    function approve(address _spender, uint256 _value) public {
        // Trigger the Approval event
        emit Approval(msg.sender, _spender, _value);
    }
    
    // Function to trigger LogMessage event
    function logSomething(string memory _message) public {
        // Trigger the LogMessage event
        emit LogMessage(_message, block.timestamp);
    }
    
    // Function to get current balance
    function getBalance() public view returns (uint256) {
        return balances[msg.sender];
    }
}