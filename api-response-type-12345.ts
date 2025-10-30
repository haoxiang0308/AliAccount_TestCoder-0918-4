/**
 * Tipo que representa una respuesta estándar de una API
 */
export type ApiResponse<T = any> = {
  /**
   * Indica si la solicitud fue exitosa
   */
  success: boolean;
  
  /**
   * Código de estado HTTP
   */
  status: number;
  
  /**
   * Mensaje descriptivo
   */
  message?: string;
  
  /**
   * Datos de la respuesta (puede ser de cualquier tipo T)
   */
  data?: T;
  
  /**
   * Timestamp de la respuesta
   */
  timestamp: string;
  
  /**
   * ID de la solicitud (opcional)
   */
  requestId?: string;
};

/**
 * Tipo para respuestas de error de API
 */
export type ApiErrorResponse = {
  success: false;
  status: number;
  message: string;
  error?: {
    code?: string;
    details?: any;
  };
  timestamp: string;
  requestId?: string;
};

/**
 * Tipo para respuestas exitosas de API
 */
export type ApiSuccessResponse<T = any> = {
  success: true;
  status: number;
  message?: string;
  data: T;
  timestamp: string;
  requestId?: string;
};