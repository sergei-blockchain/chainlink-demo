// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "forge-std/Test.sol";
import "../src/PriceConsumer.sol";

contract MockV3Aggregator {
    int256 private answer;

    constructor(int256 _answer) {
        answer = _answer;
    }

    function latestRoundData()
        external
        view
        returns (
            uint80,
            int256,
            uint256,
            uint256,
            uint80
        )
    {
        return (0, answer, 0, 0, 0);
    }
}

contract PriceConsumerTest is Test {
    PriceConsumer priceConsumer;
    MockV3Aggregator mock;

    function setUp() public {
        mock = new MockV3Aggregator(123456789);
        priceConsumer = new PriceConsumer(address(mock));
    }

    function testGetLatestPrice() public view {
        int price = priceConsumer.getLatestPrice();
        assertEq(price, 123456789);
    }
}
