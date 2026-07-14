// SPDX-License-Identifier: MIT

pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {DeployOurToken} from "../script/DeployOurToken.s.sol";
import {OurToken} from "../src/OurToken.sol";

contract OurTokenTest is Test {
    OurToken public ourToken;
    DeployOurToken public deployer;

    address bob = makeAddr("bob");
    address alice = makeAddr("alice");

    uint256 public constant INITIAL_SUPPLY = 100 ether;

    function setUp() public {
        deployer = new DeployOurToken();
        ourToken = deployer.run(); 
    }

    function testInitialSupply() public view {
        assertEq(ourToken.totalSupply(), INITIAL_SUPPLY);
    }
    
    function testAllowances() public {
        // The deployer script minted the initial supply to msg.sender (which is this test contract itself since we didn't specify a different sender for broadcast).
        // Transfer some to bob
        ourToken.transfer(bob, 50 ether);

        vm.prank(bob);
        ourToken.approve(alice, 10 ether);
        assertEq(ourToken.allowance(bob, alice), 10 ether);

        vm.prank(alice);
        ourToken.transferFrom(bob, alice, 5 ether);
        
        assertEq(ourToken.balanceOf(bob), 45 ether);
        assertEq(ourToken.balanceOf(alice), 5 ether);
    }
}
