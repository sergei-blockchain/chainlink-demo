// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Script, console} from "forge-std/Script.sol";
import {PriceConsumer} from "../src/PriceConsumer.sol";

contract CounterScript is Script {
    PriceConsumer public counter;

    function setUp() public {}

    function run() public {
        vm.startBroadcast();

        counter = new PriceConsumer(0x694AA1769357215DE4FAC081bf1f309aDC325306);

        vm.stopBroadcast();
    }
}
