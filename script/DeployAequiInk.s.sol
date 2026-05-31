// SPDX-License-Identifier: MIT
pragma solidity =0.8.34;

import {Script, console} from "@forge-std/Script.sol";

import {InkSettler} from "../src/chains/Ink/TakerSubmitted.sol";
import {InkSettlerMetaTxn} from "../src/chains/Ink/MetaTxn.sol";

/// @notice Aequi's standalone deploy of the Ink Settler variants (the build
/// that adds Velodrome Slipstream dispatch). NOT routed through 0x's Deployer
/// multisig — the SettlerBase constructor's Deployer-ownership assertion is
/// bypassed on chainId 57073 via the Aequi fork patch.
///
/// Usage from WSL (in the submodule directory):
///   forge script script/DeployAequiInk.s.sol \
///       --rpc-url https://rpc-gel.inkonchain.com \
///       --private-key $INK_DEPLOYER_PK \
///       --broadcast \
///       -vvv
contract DeployAequiInk is Script {
    function run() external {
        // gitCommit is metadata, emitted in GitCommit event. We pass zero
        // since we're not gated on it. The constructor emits the event then
        // returns (Aequi-fork branch on chainId 57073).
        bytes20 gitCommit = bytes20(0);

        vm.startBroadcast();

        InkSettler settler = new InkSettler(gitCommit);
        InkSettlerMetaTxn metaTxn = new InkSettlerMetaTxn(gitCommit);

        vm.stopBroadcast();

        console.log("Aequi Ink Settler deployment complete.");
        console.log("InkSettler        :", address(settler));
        console.log("InkSettlerMetaTxn :", address(metaTxn));
        console.log("");
        console.log("Update Aequi appConfig.settler.byChain.ink:");
        console.log("  settler        =", address(settler));
        console.log("  settlerMetaTxn =", address(metaTxn));
    }
}
