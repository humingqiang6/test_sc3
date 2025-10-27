// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract RandomEventContract {
    // 定义事件
    event ValueChanged(address indexed author, uint256 oldValue, uint256 newValue, string reason);
    event UserAction(address indexed user, string action, uint256 timestamp);
    event DepositReceived(address indexed sender, uint256 amount, uint256 balance);

    // 状态变量
    uint256 public value;
    mapping(address => uint256) public userBalances;
    uint256 public totalDeposits;

    constructor(uint256 initialValue) {
        value = initialValue;
    }

    // 修改值并触发ValueChanged事件
    function setValue(uint256 newValue, string memory reason) public {
        uint256 oldValue = value;
        value = newValue;
        
        // 触发ValueChanged事件
        emit ValueChanged(msg.sender, oldValue, newValue, reason);
    }

    // 记录用户操作并触发UserAction事件
    function performAction(string memory action) public {
        // 触发UserAction事件
        emit UserAction(msg.sender, action, block.timestamp);
    }

    // 接收存款并触发DepositReceived事件
    function deposit() public payable {
        require(msg.value > 0, "Deposit amount must be greater than 0");
        
        userBalances[msg.sender] += msg.value;
        totalDeposits += msg.value;
        
        // 触发DepositReceived事件
        emit DepositReceived(msg.sender, msg.value, userBalances[msg.sender]);
    }

    // 获取合约余额
    function getContractBalance() public view returns (uint256) {
        return address(this).balance;
    }
}