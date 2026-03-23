// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "forge-std/Script.sol";
import "../contracts/PrivateAgentReceipt.sol";

contract DeployPrivateAgentReceipt is Script {
    function run() external returns (PrivateAgentReceipt deployed) {
        uint256 deployerKey = vm.envUint("PRIVATE_KEY");
        vm.startBroadcast(deployerKey);
        deployed = new PrivateAgentReceipt();
        vm.stopBroadcast();
    }
}
