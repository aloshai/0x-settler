// SPDX-License-Identifier: MIT
pragma solidity ^0.8.25;

// Optimism deployment
address constant velodromeFactory = 0xCc0bDDB707055e04e497aB22a59c2aF4391cd12F;
bytes32 constant velodromeInitHash = 0x339492e30b7a68609e535da9b0773082bfe60230ca47639ee5566007d525f5a7;
uint8 constant velodromeForkId = 4;

// Ink (chainId 57073) deployment.
// Factory `0x04625B046C69577EfC40e6c0Bb83CDBAfab5a55F` uses OpenZeppelin
// `Clones.cloneDeterministic` with the standard EIP-1167 minimal proxy
// targeting pool implementation `0x321f7dfb9b2ea9131b8c17691cf6e01e5c149ca8`.
// Salt is `keccak256(abi.encode(token0, token1, int24 tickSpacing))` —
// the canonical Slipstream salt format that Settler already uses for
// other Slipstream-style forks. Init hash verified empirically by
// reproducing pool address `0xFcB8fbE878A537330D07EaD4036Eda827BA0C2c1`
// (WETH/USDC.e tickSpacing=10) from factory + salt + initHash.
address constant velodromeInkFactory = 0x04625B046C69577EfC40e6c0Bb83CDBAfab5a55F;
bytes32 constant velodromeInkInitHash = 0x7b216153c50849f664871825fa6f22b3356cdce2436e4f48734ae2a926a4c7e5;
