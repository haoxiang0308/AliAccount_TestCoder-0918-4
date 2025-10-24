// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义事件
    event Transfer(address indexed from, address indexed to, uint256 value);
    event LogMessage(string message, uint256 timestamp);
    event UserAction(address indexed user, string action, uint256 amount);

    // 存储变量
    mapping(address => uint256) public balances;

    // 触发Transfer事件的函数
    function sendTokens(address to, uint256 amount) public {
        require(balances[msg.sender] >= amount, "Insufficient balance");
        
        balances[msg.sender] -= amount;
        balances[to] += amount;
        
        // 触发Transfer事件
        emit Transfer(msg.sender, to, amount);
    }

    // 触发LogMessage事件的函数
    function logSomething(string memory message) public {
        emit LogMessage(message, block.timestamp);
    }

    // 触发UserAction事件的函数
    function performAction(string memory action, uint256 amount) public {
        // 执行某些操作
        balances[msg.sender] += amount;
        
        // 触发UserAction事件
        emit UserAction(msg.sender, action, amount);
    }

    // 充值函数
    function deposit(uint256 amount) public {
        balances[msg.sender] += amount;
        emit LogMessage("Deposit made", block.timestamp);
    }
}