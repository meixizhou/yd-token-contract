// SPDX-License-Identifier: MIT
pragma solidity ^0.8.10;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";

// is ERC20：表示 MetaCoin 合约继承自 ERC20 合约，因此拥有 ERC20 标准的所有功能（如 transfer、approve、balanceOf 等函数）。
contract MetaCoin is ERC20 {
    // 给我的代币起一个名字
    string public constant NAME = "YidengERC20Token";
    // 给代币一个缩写
    string public constant SYMBOL = "YD";
    // 初始发行量
    uint256 public constant INITIAL_SUPPLY = 10000;

    constructor() ERC20(NAME, SYMBOL) {
        // 将初始发行量全部分配给合约的创建者
        _mint(msg.sender, INITIAL_SUPPLY);
    }
    // decimals()：ERC20 标准中的函数，用于指定代币的小数位数（决定代币的最小单位）。
    // 默认情况下，ERC20 代币的小数位数是 18（即 1 个代币 = 10^18 个最小单位），这里重写为 0，表示该代币没有小数位，只能整数转账（如 1 个、2 个，不能转 0.5 个）。
    // override 关键字表示该函数重写了父合约（ERC20）中的同名函数
    function decimals() public view virtual override returns (uint8) {
        return 0;
    }
}