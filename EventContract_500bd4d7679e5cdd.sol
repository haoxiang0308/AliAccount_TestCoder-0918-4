// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventContract {
    // 定义事件
    event ValueChanged(address indexed sender, uint256 oldValue, uint256 newValue);
    event UserRegistered(address indexed user, string name);
    event Transfer(address indexed from, address indexed to, uint256 value);

    uint256 public value;
    mapping(address => string) public userNames;

    constructor(uint256 initialValue) {
        value = initialValue;
        emit ValueChanged(msg.sender, 0, initialValue);
    }

    // 更改值并触发事件
    function setValue(uint256 newValue) public {
        uint256 oldValue = value;
        value = newValue;
        emit ValueChanged(msg.sender, oldValue, newValue);
    }

    // 注册用户并触发事件
    function registerUser(string memory name) public {
        userNames[msg.sender] = name;
        emit UserRegistered(msg.sender, name);
    }

    // 转账并触发事件
    function transfer(address to, uint256 amount) public {
        emit Transfer(msg.sender, to, amount);
    }

    // 获取当前值
    function getValue() public view returns (uint256) {
        return value;
    }
}