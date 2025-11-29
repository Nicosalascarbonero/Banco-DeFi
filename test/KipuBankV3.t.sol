// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../src/KipuBankV3.sol";

contract MockUSDC {
    mapping(address => uint256) public balanceOf;
    mapping(address => mapping(address => uint256)) public allowance;

    function transferFrom(address, address to, uint256 amount) public returns (bool) {
        balanceOf[to] += amount;
        return true;
    }
}

contract KipuBankTest is Test {
    KipuBankV3 bank;
    MockUSDC usdc;
    address alice = address(0xA1);

    function setUp() public {
        usdc = new MockUSDC();
        bank = new KipuBankV3(address(usdc));
        vm.store(address(usdc), keccak256(abi.encode(alice, uint256(0))), bytes32(uint256(1_000_000 * 1e6)));
        vm.store(address(usdc), keccak256(abi.encode(alice, uint256(1))), bytes32(uint256(type(uint256).max)));
    }

    function testDepositAndWithdraw() public {
        vm.prank(alice);
        bank.deposit(80_000 * 1e6);
        vm.prank(alice);
        bank.withdraw(30_000 * 1e6);
        assertEq(bank.getBalance(alice), 50_000 * 1e6);
    }
}