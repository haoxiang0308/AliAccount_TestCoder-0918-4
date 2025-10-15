// Order Service Definition in Thrift
namespace java com.example.order
namespace py order_service
namespace cpp order_service

// Define an Order structure
struct Order {
  1: i64 id,
  2: string customer_name,
  3: string customer_email,
  4: list<OrderItem> items,
  5: double total_amount,
  6: string status,
  7: i64 created_at,
  8: optional string shipping_address
}

// Define an OrderItem structure
struct OrderItem {
  1: i64 product_id,
  2: string product_name,
  3: i32 quantity,
  4: double unit_price
}

// Define an exception for order-related errors
exception OrderException {
  1: string message,
  2: i32 code
}

// Define the OrderService interface
service OrderService {
  // Create a new order
  Order create_order(1: Order order) throws (1: OrderException ex),

  // Get an order by ID
  Order get_order(1: i64 order_id) throws (1: OrderException ex),

  // Update an existing order
  Order update_order(1: Order order) throws (1: OrderException ex),

  // Cancel an order
  bool cancel_order(1: i64 order_id) throws (1: OrderException ex),

  // List all orders for a customer
  list<Order> get_orders_by_customer(1: string customer_email) throws (1: OrderException ex),

  // Change order status
  bool update_order_status(1: i64 order_id, 2: string new_status) throws (1: OrderException ex)
}