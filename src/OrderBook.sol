// SPDX-License-Identifier: MIT
pragma solidity ^0.8.35;

contract OrderBook {
    struct Order {
        address trader;
        uint256 price;
        uint256 amount;
        bool isBuy;
    }

    uint256 public nextOrderId;
    
    // Quick lookups for our order state
    mapping(uint256 => Order) public orders;
    
    // Arrays tracking active order IDs (Simplified view)
    uint256[] public buyOrderIds;
    uint256[] public sellOrderIds;

    event OrderPlaced(uint256 indexed id, address indexed trader, uint256 price, uint256 amount, bool isBuy);
    event OrderMatched(uint256 indexed buyId, uint256 indexed sellId, uint256 matchedAmount, uint256 price);

    // Place a limit order
    function placeOrder(uint256 _price, uint256 _amount, bool _isBuy) external {
        uint256 orderId = nextOrderId++;
        orders[orderId] = Order(msg.sender, _price, _amount, _isBuy);

        emit OrderPlaced(orderId, msg.sender, _price, _amount, _isBuy);

        // Run matching engine logic
        matchOrders();
    }

    // A very basic matching engine loop
    function matchOrders() public {
        // In reality, this searches through bids and asks to find overlapping prices.
        // If a buy price >= sell price, execute a trade and emit OrderMatched.
    }
}