// contracts/RunnerScore.sol
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract RunnerScore {
    mapping(address => uint256) public record;

    function save(uint256 newScore) external {
        if (newScore > record[msg.sender]) {
            record[msg.sender] = newScore;
        }
    }

    function best(address user) external view returns (uint256) {
        return record[user];
    }
}
