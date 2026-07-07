// SPDX-License-Identifier: MIT
pragma solidity ^0.8.35;

import {Test, console} from "forge-std/Test.sol";
import {OrderBook} from "../src/OrderBook.sol";

contract OrderBookTest is Test {
    OrderBook public orderBook;
    
    // Create two mock trader addresses
    address public traderAlice = address(0x1111);
    address public traderBob = address(0x2222);

    function setUp() public {
        orderBook = new OrderBook();
    }

    function test_PlaceLimitOrders() public {
        // 1. Simulate Alice placing a BUY order
        // price = $100, amount = 10 tokens, isBuy = true
        vm.prank(traderAlice); 
        orderBook.placeOrder(100, 10, true);

        // 2. Simulate Bob placing a SELL order
        // price = $105, amount = 5 tokens, isBuy = false
        vm.prank(traderBob);
        orderBook.placeOrder(105, 5, false);

        // 3. Verify the state updated correctly
        (address trader, uint256 price, uint256 amount, bool isBuy) = orderBook.orders(0);
        assertEq(trader, traderAlice);
        assertEq(price, 100);
        assertEq(amount, 10);
        assertTrue(isBuy);

        console.log("Successfully tracked Alice and Bob's orders!");
    }
}