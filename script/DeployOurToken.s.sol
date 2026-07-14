//SPDX-License-Identifir:MIT

pragma solidity ^0.8.20;


import "forge-std/Script.sol";
import "../src/OurToken.sol";

contract DeployOurToken is Script{
    uint256 public constant INITIAL_SUPPLY=100 ether;

    function run() public returns (OurToken) {
        vm.startBroadcast();
        OurToken ourToken = new OurToken(INITIAL_SUPPLY);
        vm.stopBroadcast();
        return ourToken;
    }
}