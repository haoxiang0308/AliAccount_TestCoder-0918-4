// Order Service Definition in Thrift

namespace java com.example.order
namespace cpp order_service
namespace py order_service
namespace php order_service
namespace ruby order_service

// Define an order item
struct OrderItem {
  1: i64 id,
  2: string name,
  3: i32 quantity,
  4: double price,
}

// Define an order
struct Order {
  1: i64 orderId,
  2: list<OrderItem> items,
  3: string customerEmail,
  4: string shippingAddress,
  5: double totalAmount,
  6: string status,
  7: i64 createdAt,
}

// Define possible exceptions
exception OrderNotFoundException {
  1: string message,
}

exception InvalidOrderException {
  1: string message,
}

// Define the service
service OrderService {
  // Create a new order
  i64 createOrder(1: Order order) throws (1: InvalidOrderException e),
  
  // Get an order by ID
  Order getOrder(1: i64 orderId) throws (1: OrderNotFoundException e),
  
  // Update an existing order
  bool updateOrder(1: i64 orderId, 2: Order order) throws (1: OrderNotFoundException e, 2: InvalidOrderException e),
  
  // Delete an order
  bool deleteOrder(1: i64 orderId) throws (1: OrderNotFoundException e),
  
  // Get all orders for a customer
  list<Order> getOrdersByCustomer(1: string customerEmail),
  
  // Change order status
  bool updateOrderStatus(1: i64 orderId, 2: string status) throws (1: OrderNotFoundException e),
}