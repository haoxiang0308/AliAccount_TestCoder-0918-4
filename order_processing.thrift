namespace java com.example.order
namespace py order_service
namespace cpp order_service

// Define an Order struct
struct Order {
  1: i64 id,
  2: string customerName,
  3: string customerEmail,
  4: list<OrderItem> items,
  5: double totalAmount,
  6: string status,
  7: i64 createdAt
}

// Define an OrderItem struct
struct OrderItem {
  1: i64 productId,
  2: string productName,
  3: i32 quantity,
  4: double price
}

// Define request/response structs
struct CreateOrderRequest {
  1: string customerName,
  2: string customerEmail,
  3: list<OrderItem> items
}

struct CreateOrderResponse {
  1: bool success,
  2: string message,
  3: i64 orderId
}

struct GetOrderRequest {
  1: i64 orderId
}

struct GetOrderResponse {
  1: bool success,
  2: string message,
  3: Order order
}

struct UpdateOrderStatusRequest {
  1: i64 orderId,
  2: string newStatus
}

struct UpdateOrderStatusResponse {
  1: bool success,
  2: string message
}

// Define the OrderService
service OrderService {
  // Create a new order
  CreateOrderResponse createOrder(1: CreateOrderRequest request),
  
  // Get an order by ID
  GetOrderResponse getOrder(1: GetOrderRequest request),
  
  // Update order status
  UpdateOrderStatusResponse updateOrderStatus(1: UpdateOrderStatusRequest request),
  
  // List all orders (with optional filters in the future)
  list<Order> listOrders()
}