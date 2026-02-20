// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Script, console} from "forge-std/Script.sol";
import {GrantifyTreasury} from "../src/GrantifyTreasury.sol";

contract DeployScript is Script {
    function run() public {
        vm.startBroadcast();
        GrantifyTreasury treasury = new GrantifyTreasury();
        console.log("GrantifyTreasury deployed at:", address(treasury));
        console.log("Grantify (owner):", treasury.grantify());
        vm.stopBroadcast();
    }
}
