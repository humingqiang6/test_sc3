// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义事件
    event ValueChanged(address indexed sender, uint256 oldValue, uint256 newValue);
    event Transfer(address indexed from, address indexed to, uint256 value);
    event LogMessage(string message, uint256 timestamp);

    uint256 private value;

    constructor(uint256 initialValue) {
        value = initialValue;
        // 在构造函数中触发事件
        emit ValueChanged(msg.sender, 0, initialValue);
    }

    // 修改值的函数，会触发事件
    function setValue(uint256 newValue) public {
        uint256 oldValue = value;
        value = newValue;
        emit ValueChanged(msg.sender, oldValue, newValue);
    }

    // 获取当前值
    function getValue() public view returns (uint256) {
        return value;
    }

    // 转账函数，触发Transfer事件
    function transfer(address to, uint256 amount) public {
        emit Transfer(msg.sender, to, amount);
    }

    // 记录消息的函数，触发LogMessage事件
    function logMessage(string memory message) public {
        emit LogMessage(message, block.timestamp);
    }
}