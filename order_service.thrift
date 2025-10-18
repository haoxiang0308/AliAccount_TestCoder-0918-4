namespace java com.example.orderservice
namespace py order_service
namespace cpp order_service

// Define an OrderItem struct
struct OrderItem {
  1: i32 id,
  2: string name,
  3: i32 quantity,
  4: double price
}

// Define an Address struct
struct Address {
  1: string street,
  2: string city,
  3: string state,
  4: string zipCode
}

// Define an Order struct
struct Order {
  1: i64 id,
  2: list<OrderItem> items,
  3: double totalAmount,
  4: string status,
  5: i64 createdAt,
  6: Address shippingAddress
}

// Define an exception
exception OrderNotFoundException {
  1: string message
}

exception InvalidOrderException {
  1: string message
}

// Define the service
service OrderService {
  // Create a new order
  i64 createOrder(1: Order order) throws (1: InvalidOrderException e),

  // Get an order by ID
  Order getOrder(1: i64 orderId) throws (1: OrderNotFoundException e),

  // Update an order status
  bool updateOrderStatus(1: i64 orderId, 2: string status) throws (1: OrderNotFoundException e),

  // Cancel an order
  bool cancelOrder(1: i64 orderId) throws (1: OrderNotFoundException e),

  // List all orders
  list<Order> getAllOrders(),

  // Get orders by status
  list<Order> getOrdersByStatus(1: string status)
}