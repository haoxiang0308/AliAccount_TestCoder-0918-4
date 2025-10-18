#!/usr/bin/env python
# -*- coding: utf-8 -*-

import sys
import random
import string
from datetime import datetime

# Define the structures that would normally come from the generated Thrift code
class OrderStatus:
    PENDING = 1
    CONFIRMED = 2
    PROCESSING = 3
    SHIPPED = 4
    DELIVERED = 5
    CANCELLED = 6

class OrderItem:
    def __init__(self, productId=None, productName=None, quantity=None, price=None):
        self.productId = productId
        self.productName = productName
        self.quantity = quantity
        self.price = price

class Order:
    def __init__(self, orderId=None, userId=None, items=None, totalAmount=None, status=None, createdAt=None, updatedAt=None):
        self.orderId = orderId
        self.userId = userId
        self.items = items or []
        self.totalAmount = totalAmount
        self.status = status
        self.createdAt = createdAt
        self.updatedAt = updatedAt

class OrderException(Exception):
    def __init__(self, message=None, errorCode=None):
        self.message = message
        self.errorCode = errorCode

# Mock database to store orders
orders_db = {}
next_order_id = 1

class OrderServiceHandler:
    def createOrder(self, items, userId):
        global next_order_id
        order_id = next_order_id
        next_order_id += 1
        
        total_amount = sum(item.quantity * item.price for item in items)
        
        order = Order(
            orderId=order_id,
            userId=userId,
            items=items,
            totalAmount=total_amount,
            status=OrderStatus.PENDING,
            createdAt=datetime.now().isoformat(),
            updatedAt=datetime.now().isoformat()
        )
        
        orders_db[order_id] = order
        print(f"Created order {order_id} for user {userId}")
        return order_id

    def getOrderById(self, orderId):
        if orderId not in orders_db:
            raise OrderException(f"Order with ID {orderId} not found", 404)
        return orders_db[orderId]

    def updateOrderStatus(self, orderId, status):
        if orderId not in orders_db:
            raise OrderException(f"Order with ID {orderId} not found", 404)
        
        order = orders_db[orderId]
        order.status = status
        order.updatedAt = datetime.now().isoformat()
        print(f"Updated order {orderId} status to {status}")
        return True

    def getOrdersByUser(self, userId):
        user_orders = []
        for order in orders_db.values():
            if order.userId == userId:
                user_orders.append(order)
        return user_orders

    def cancelOrder(self, orderId):
        if orderId not in orders_db:
            raise OrderException(f"Order with ID {orderId} not found", 404)
        
        order = orders_db[orderId]
        if order.status == OrderStatus.CANCELLED:
            return True  # Already cancelled
        
        order.status = OrderStatus.CANCELLED
        order.updatedAt = datetime.now().isoformat()
        print(f"Cancelled order {orderId}")
        return True

    def getAllOrders(self):
        return list(orders_db.values())

def generate_random_filename():
    """Generate a random filename for the Thrift service"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10)) + ".thrift"
    return random_name

if __name__ == "__main__":
    print("Order Processing Thrift Service Implementation")
    print("This file contains the handler implementation for the order processing service.")
    
    # Generate a random filename and save the Thrift definition to it
    random_filename = generate_random_filename()
    thrift_content = '''namespace java com.example.orders
namespace py orders_service

// Enum for order status
enum OrderStatus {
    PENDING = 1,
    CONFIRMED = 2,
    PROCESSING = 3,
    SHIPPED = 4,
    DELIVERED = 5,
    CANCELLED = 6
}

// Struct for order items
struct OrderItem {
    1: i32 productId,
    2: string productName,
    3: i32 quantity,
    4: double price
}

// Struct for order
struct Order {
    1: i64 orderId,
    2: i64 userId,
    3: list<OrderItem> items,
    4: double totalAmount,
    5: OrderStatus status,
    6: string createdAt,
    7: string updatedAt
}

// Exception for order-related errors
exception OrderException {
    1: string message,
    2: i32 errorCode
}

// Main service for order processing
service OrderService {
    // Create a new order
    i64 createOrder(1: list<OrderItem> items, 2: i64 userId) throws (1: OrderException ex),
    
    // Get order by ID
    Order getOrderById(1: i64 orderId) throws (1: OrderException ex),
    
    // Update order status
    bool updateOrderStatus(1: i64 orderId, 2: OrderStatus status) throws (1: OrderException ex),
    
    // Get all orders for a user
    list<Order> getOrdersByUser(1: i64 userId) throws (1: OrderException ex),
    
    // Cancel an order
    bool cancelOrder(1: i64 orderId) throws (1: OrderException ex),
    
    // Get all orders
    list<Order> getAllOrders() throws (1: OrderException ex)
}'''
    
    with open(f"/workspace/{random_filename}", 'w') as f:
        f.write(thrift_content)
    
    print(f"Thrift service definition saved to: /workspace/{random_filename}")
    
    # Create a sample usage
    handler = OrderServiceHandler()
    
    # Create a sample order
    item1 = OrderItem(productId=1, productName="Laptop", quantity=1, price=999.99)
    item2 = OrderItem(productId=2, productName="Mouse", quantity=2, price=29.99)
    
    try:
        order_id = handler.createOrder([item1, item2], 123)
        print(f"Created order with ID: {order_id}")
        
        order = handler.getOrderById(order_id)
        print(f"Retrieved order: ID={order.orderId}, Status={order.status}, Total={order.totalAmount}")
        
        handler.updateOrderStatus(order_id, OrderStatus.CONFIRMED)
        print("Order status updated to CONFIRMED")
        
    except OrderException as e:
        print(f"Error: {e.message} (Code: {e.errorCode})")