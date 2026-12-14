// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import "../src/Assignment.sol";

contract AssignmentTest is Test {
    function testFactory() public {
        MarketplaceFactory f=new MarketplaceFactory(); address alice=makeAddr("alice"); address buyer=makeAddr("buyer");
        vm.prank(alice); MarketplaceFactory.Project memory p=f.createProject();
        assertEq(f.count(alice),1); assertEq(f.count(buyer),0); assertEq(f.getProject(alice,0).marketplace,p.marketplace);
        PaymentToken t=PaymentToken(p.token); assertEq(t.balanceOf(alice),100_000 ether);
        vm.prank(alice); t.transfer(buyer,5 ether);
        vm.startPrank(buyer); t.approve(p.marketplace,5 ether); uint256 id=Marketplace(p.marketplace).buy(); vm.stopPrank();
        assertEq(Collection(p.collection).ownerOf(id),buyer); assertEq(t.balanceOf(alice),100_000 ether);
    }
}
