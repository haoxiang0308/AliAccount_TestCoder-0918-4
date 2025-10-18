// Определение структур данных для сервиса обработки заказов

// Структура товара
struct Item {
  1: i32 id,
  2: string name,
  3: double price,
  4: i32 quantity
}

// Структура заказа
struct Order {
  1: i64 orderId,
  2: list<Item> items,
  3: string customerName,
  4: string customerEmail,
  5: string shippingAddress,
  6: string status,
  7: double totalAmount,
  8: i64 createdAt
}

// Исключение для обработки ошибок
exception OrderException {
  1: string message
}

// Сервис обработки заказов
service OrderService {
  // Создать заказ
  i64 createOrder(1: Order order) throws (1: OrderException ex),
  
  // Получить заказ по ID
  Order getOrder(1: i64 orderId) throws (1: OrderException ex),
  
  // Обновить статус заказа
  bool updateOrderStatus(1: i64 orderId, 2: string status) throws (1: OrderException ex),
  
  // Получить все заказы клиента
  list<Order> getOrdersByCustomer(1: string customerEmail) throws (1: OrderException ex),
  
  // Удалить заказ
  bool deleteOrder(1: i64 orderId) throws (1: OrderException ex)
}