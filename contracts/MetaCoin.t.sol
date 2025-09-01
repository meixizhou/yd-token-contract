import { expect } from "chai";
import { ethers } from "hardhat";
import { MetaCoin } from "../typechain-types"; // 自动生成的类型文件

describe("MetaCoin", function () {
  let metaCoin: MetaCoin;
  let owner: any;
  let addr1: any;
  let addr2: any;

  // 在所有测试前部署合约并获取测试地址
  before(async function () {
    // 获取测试账户（Hardhat内置的测试账户）
    [owner, addr1, addr2] = await ethers.getSigners();

    // 部署MetaCoin合约
    const MetaCoinFactory = await ethers.getContractFactory("MetaCoin");
    metaCoin = await MetaCoinFactory.deploy();
    await metaCoin.deployed(); // 等待部署完成
  });

  // 测试1：验证初始发行量和部署者余额
  it("Should set the right initial supply and owner balance", async function () {
    // 验证总供应量是否为10000
    const totalSupply = await metaCoin.totalSupply();
    expect(totalSupply).to.equal(10000);

    // 验证部署者（owner）的余额是否等于总供应量
    const ownerBalance = await metaCoin.balanceOf(owner.address);
    expect(ownerBalance).to.equal(totalSupply);
  });

  // 测试2：验证代币名称和符号
  it("Should have correct name and symbol", async function () {
    const name = await metaCoin.name();
    const symbol = await metaCoin.symbol();

    expect(name).to.equal("YidengERC20Token");
    expect(symbol).to.equal("YD");
  });

  // 测试3：验证小数位数（重写后为0）
  it("Should have 0 decimals", async function () {
    const decimals = await metaCoin.decimals();
    expect(decimals).to.equal(0);
  });

  // 测试4：验证转账功能
  it("Should transfer tokens between accounts", async function () {
    // 从owner转账100个代币到addr1
    await metaCoin.transfer(addr1.address, 100);
    const addr1Balance = await metaCoin.balanceOf(addr1.address);
    expect(addr1Balance).to.equal(100);

    // 验证owner剩余余额（10000 - 100）
    const ownerBalanceAfterTransfer = await metaCoin.balanceOf(owner.address);
    expect(ownerBalanceAfterTransfer).to.equal(9900);

    // 从addr1转账50个代币到addr2
    await metaCoin.connect(addr1).transfer(addr2.address, 50);
    const addr2Balance = await metaCoin.balanceOf(addr2.address);
    expect(addr2Balance).to.equal(50);

    // 验证addr1剩余余额（100 - 50）
    const addr1BalanceAfterTransfer = await metaCoin.balanceOf(addr1.address);
    expect(addr1BalanceAfterTransfer).to.equal(50);
  });

  // 测试5：验证转账失败场景（余额不足）
  it("Should fail if sender doesn't have enough tokens", async function () {
    // addr1当前只有50个代币，尝试转账100个（余额不足）
    await expect(
      metaCoin.connect(addr1).transfer(owner.address, 100)
    ).to.be.revertedWithCustomError(metaCoin, "ERC20InsufficientBalance");
  });
});
