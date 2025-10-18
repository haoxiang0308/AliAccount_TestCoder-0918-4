namespace java com.example.orders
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
}