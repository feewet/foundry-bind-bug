// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.8.30;

import {Test} from "forge-std/Test.sol";
import {VaultV2} from "test/external/morpho/VaultV2.sol";
import {ERC20Mintable} from "src/ERC20Mintable.sol";

contract ERC20MintableTest is Test {
    address minter;
    address user;
    ERC20Mintable internal token;
    VaultV2 internal vault;

    function setUp() public {
        minter = vm.addr(0x0001);
        user = vm.addr(0x0002);
        token = new ERC20Mintable("Token", "TKN");
        vault = new VaultV2(address(this), address(token));
        token.setMinter(minter);
    }

    function test_Mint() public {
        vm.prank(minter);
        token.mint(user, 100e18);
        assertEq(token.balanceOf(user), 100e18);
    }

    function test_Deposit() public {
        vm.prank(minter);
        token.mint(user, 100e18);
        vm.startPrank(user);
        token.approve(address(vault), type(uint).max);
        vault.deposit(100e18, user);
        assertEq(token.balanceOf(address(vault)), 100e18);
    }
}
