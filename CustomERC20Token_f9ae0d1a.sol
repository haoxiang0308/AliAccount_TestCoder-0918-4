// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract MyToken is ERC20, Ownable {
    constructor(address initialOwner) ERC20("MyToken", "MTK") Ownable(initialOwner) {
        // Можете добавить начальную эмиссию токенов при необходимости
        // _mint(msg.sender, 1000000 * 10 ** decimals()); // Пример: 1,000,000 токенов
    }

    // Пример функции для минта новых токенов (опционально)
    function mint(address to, uint256 amount) public onlyOwner {
        _mint(to, amount);
    }
}