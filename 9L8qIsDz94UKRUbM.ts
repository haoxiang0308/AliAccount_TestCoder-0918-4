/**
 * 订单状态枚举
 */
export enum OrderStatus {
  /**
   * 待付款
   */
  PENDING_PAYMENT = 'PENDING_PAYMENT',
  
  /**
   * 待发货
   */
  PENDING_SHIPMENT = 'PENDING_SHIPMENT',
  
  /**
   * 已发货
   */
  SHIPPED = 'SHIPPED',
  
  /**
   * 已完成
   */
  COMPLETED = 'COMPLETED',
  
  /**
   * 已取消
   */
  CANCELLED = 'CANCELLED',
  
  /**
   * 退款中
   */
  REFUND_IN_PROGRESS = 'REFUND_IN_PROGRESS',
  
  /**
   * 已退款
   */
  REFUNDED = 'REFUNDED'
}

// 示例用法
const orderStatus: OrderStatus = OrderStatus.PENDING_PAYMENT;
console.log('当前订单状态:', orderStatus);

// 根据订单状态执行不同操作的示例
function handleOrderStatus(status: OrderStatus): string {
  switch (status) {
    case OrderStatus.PENDING_PAYMENT:
      return '请尽快完成支付';
    case OrderStatus.PENDING_SHIPMENT:
      return '订单已确认，等待发货';
    case OrderStatus.SHIPPED:
      return '商品已发出，请注意查收';
    case OrderStatus.COMPLETED:
      return '订单已完成，感谢您的购买';
    case OrderStatus.CANCELLED:
      return '订单已取消';
    case OrderStatus.REFUND_IN_PROGRESS:
      return '正在处理退款';
    case OrderStatus.REFUNDED:
      return '退款已完成';
    default:
      return '未知订单状态';
  }
}

// 测试函数
console.log(handleOrderStatus(OrderStatus.SHIPPED));