#!/usr/bin/env python
# -*- coding: utf-8 -*-

import sys
import random
import time
import os
sys.path.append(os.path.join(os.path.dirname(__file__), 'gen-py'))

from order_service import OrderService
from order_service.ttypes import *

class OrderHandler:
    def __init__(self):
        # In a real application, this would connect to a database
        self.orders = {}
        self.next_order_id = 1

    def create_order(self, order):
        """Create a new order"""
        try:
            # Assign a new ID to the order
            order.id = self.next_order_id
            self.next_order_id += 1
            
            # Set creation timestamp
            order.created_at = int(time.time())
            
            # Set initial status if not provided
            if not order.status:
                order.status = "PENDING"
            
            # Save the order
            self.orders[order.id] = order
            
            print(f"Created order with ID: {order.id}")
            return order
        except Exception as e:
            raise OrderException(message=f"Failed to create order: {str(e)}", code=1)

    def get_order(self, order_id):
        """Get an order by ID"""
        try:
            if order_id in self.orders:
                return self.orders[order_id]
            else:
                raise OrderException(message=f"Order with ID {order_id} not found", code=2)
        except Exception as e:
            raise OrderException(message=f"Failed to get order: {str(e)}", code=1)

    def update_order(self, order):
        """Update an existing order"""
        try:
            if order.id in self.orders:
                # Preserve the creation time
                order.created_at = self.orders[order.id].created_at
                self.orders[order.id] = order
                return order
            else:
                raise OrderException(message=f"Order with ID {order.id} not found", code=2)
        except Exception as e:
            raise OrderException(message=f"Failed to update order: {str(e)}", code=1)

    def cancel_order(self, order_id):
        """Cancel an order"""
        try:
            if order_id in self.orders:
                self.orders[order_id].status = "CANCELLED"
                return True
            else:
                raise OrderException(message=f"Order with ID {order_id} not found", code=2)
        except Exception as e:
            raise OrderException(message=f"Failed to cancel order: {str(e)}", code=1)

    def get_orders_by_customer(self, customer_email):
        """Get all orders for a specific customer"""
        try:
            customer_orders = []
            for order in self.orders.values():
                if order.customer_email == customer_email:
                    customer_orders.append(order)
            return customer_orders
        except Exception as e:
            raise OrderException(message=f"Failed to get orders for customer: {str(e)}", code=1)

    def update_order_status(self, order_id, new_status):
        """Update the status of an order"""
        try:
            if order_id in self.orders:
                self.orders[order_id].status = new_status
                return True
            else:
                raise OrderException(message=f"Order with ID {order_id} not found", code=2)
        except Exception as e:
            raise OrderException(message=f"Failed to update order status: {str(e)}", code=1)

# Example usage
if __name__ == "__main__":
    handler = OrderHandler()
    
    # Create a sample order
    item1 = OrderItem(product_id=1, product_name="Laptop", quantity=1, unit_price=999.99)
    item2 = OrderItem(product_id=2, product_name="Mouse", quantity=2, unit_price=25.50)
    
    sample_order = Order(
        customer_name="John Doe",
        customer_email="john.doe@example.com",
        items=[item1, item2],
        total_amount=1050.99,
        shipping_address="123 Main St, Anytown, USA"
    )
    
    # Create the order
    created_order = handler.create_order(sample_order)
    print(f"Created order: {created_order.id}")
    
    # Get the order
    retrieved_order = handler.get_order(created_order.id)
    print(f"Retrieved order ID: {retrieved_order.id}, Status: {retrieved_order.status}")
    
    # Update order status
    handler.update_order_status(created_order.id, "SHIPPED")
    updated_order = handler.get_order(created_order.id)
    print(f"Order status updated to: {updated_order.status}")
    
    # Get orders by customer
    customer_orders = handler.get_orders_by_customer("john.doe@example.com")
    print(f"Found {len(customer_orders)} orders for customer")