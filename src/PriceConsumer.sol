// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

interface AggregatorV3Interface {
  function decimals() external view returns (uint8);

  function description() external view returns (string memory);

  function version() external view returns (uint256);

  function getRoundData(
    uint80 _roundId
  ) external view returns (uint80 roundId, int256 answer, uint256 startedAt, uint256 updatedAt, uint80 answeredInRound);

  function latestRoundData()
    external
    view
    returns (uint80 roundId, int256 answer, uint256 startedAt, uint256 updatedAt, uint80 answeredInRound);
}

contract PriceConsumer {
    AggregatorV3Interface internal priceFeed;

    constructor(address _oracle) {
        priceFeed = AggregatorV3Interface(_oracle);
    }

    function getLatestPrice() public view returns (int) {
        (, int price,,uint updatedA,) = priceFeed.latestRoundData();
        require(price > 0, "Invalid price from oracle");
        require(updatedA + 3600 > block.timestamp, "Price is too old");
        return price;
    }
}
