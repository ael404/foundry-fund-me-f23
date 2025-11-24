// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {Test, console} from "forge-std/Test.sol";
import {FundMe} from "../../src/FundMe.sol";
import {DeployFundMe} from "../../script/DeployFundMe.s.sol";
import {FundFundMe, WithdrawFundMe} from "../../script/Interaction.s.sol";

contract InteractionsTest is Test {
    FundMe fundMe;
    address USER = makeAddr("user");
    uint256 constant SEND_VALUE = 0.1 ether;
    uint256 constant STARTING_BALANCE = 1 ether;

    function setUp() external {
        DeployFundMe deploy = new DeployFundMe();
        vm.deal(USER, STARTING_BALANCE);
        fundMe = deploy.run();
    }

    function testUserCanFundInteractions() public {
        console.log("fundme in Interaction Test: ", address(fundMe));
        console.log("Sender in Test Interactions:", msg.sender);
        console.log("Address of Interaction Test: ", address(this));
        FundFundMe fundFundMe = new FundFundMe();       
        fundFundMe.fundFundMe(address(fundMe));
        
        WithdrawFundMe withdrawFundMe = new WithdrawFundMe();
        withdrawFundMe.withdrawFundMe(address(fundMe));

        assert(address(fundMe).balance == 0);
        
    }
}