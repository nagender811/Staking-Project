// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";
import {ReentrancyGuard} from "@openzeppelin/contracts/utils/ReentrancyGuard.sol";

import {SafeERC20} from "@openzeppelin/contracts/token/ERC20/utils/SafeERC20.sol";

import {IERC20} from "@openzeppelin/contracts/interfaces/IERC20.sol";
import {TokenConfig, RewardConfig} from "./Types.sol";

contract StakingPool is Ownable, ReentrancyGuard {
   using SafeERC20 for IERC20;
   IERC20 private rewardToken;
   IERC20 private stakedToken;

   uint256 public accumaletedRewardPerShare;
   uint256 public rewardStartBlock;
   uint256 public rewardEndBlock;
   uint256 public rewardPerBlock;
   uint256 private totalShareAmount;
   uint256 public lastRewardBlock;
   uint256 public immutable PRECISION_FACTOR;

   mapping(address => UserInfo) private userInfo;

   struct UserInfo {
      uint256 amount;
      uint256 rewardPerSharePaid;
   }

   constructor(address initialOwner, TokenConfig memory tokenConfig, RewardConfig memory rewardConfig) Ownable(initialOwner) {
      stakedToken = IERC20(tokenConfig.stakedToken);
      rewardToken = IERC20(tokenConfig.rewardToken);

      rewardPerBlock = rewardConfig.rewardPerBlack;
      rewardStartBlock = rewardConfig.rewardStartBlock;

      rewardEndBlock = rewardConfig.rewardEndBlock;

      require(tokenConfig.rewardTokenDecimals < 19, "Decimals of reward token must be less than 19");

      PRECISION_FACTOR = 1e28;

      lastRewardBlock = rewardStartBlock;
   }

   
}
