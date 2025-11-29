// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Script.sol";
import "../src/KipuBankV3.sol";

contract DeployKipuBankPro is Script {
    function run() external {
        uint256 deployerKey = 0x47e179ec197488593b187f80a00eb0da91f1b9d0b13f8733639f19c30a34926a;

        address usdc           = 0x07865c6E87B9F70255377e024ace6630C1Eaa37F;
        address uniswapRouter  = 0x7a250d5630B4cF539739dF2C5dAcb4c659F2488D;
        address uniswapFactory = 0x5C69bEe701ef814a2B6a3EDD4B1652CB9cc5aA6f;
        address chainlinkFeed  = 0x5f4eC3Df9cbd43714FE2740f5E3616155c5b8419;
        uint256 bankCapUSD     = 10_000_000 * 1e8;

        vm.startBroadcast(deployerKey);
        KipuBankV3 bank = new KipuBankV3(usdc, uniswapRouter, uniswapFactory, chainlinkFeed, bankCapUSD);
        vm.stopBroadcast();

        console.log("KipuBankV3 PRO deployado en:");
        console.logAddress(address(bank));
    }
}