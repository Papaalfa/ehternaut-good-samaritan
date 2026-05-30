//SPDX-License-Identifier: MIT

pragma solidity ^0.8.0;

import "../src/GoodSamaritanSolve.sol";
import "lib/forge-std/src/Script.sol";

contract GoodSamaritanSolveScript is Script {
    function run() external {
        address instance = vm.envAddress("LEVEL_ADDRESS");

        vm.startBroadcast();

        GoodSamaritanSolve solve = new GoodSamaritanSolve(instance);
        solve.requestDonation();

        vm.stopBroadcast();
    }
}
