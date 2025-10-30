/**
 * Tipo que representa una respuesta estándar de una API
 */
type ApiResponse<T = any> = {
  /**
   * Indica si la solicitud fue exitosa
   */
  success: boolean;
  
  /**
   * Datos devueltos por la API
   */
  data?: T;
  
  /**
   * Mensaje descriptivo del resultado
   */
  message?: string;
  
  /**
   * Código de estado HTTP
   */
  statusCode?: number;
  
  /**
   * Error detallado en caso de fallo
   */
  error?: {
    code?: string;
    message: string;
    details?: any;
  };
  
  /**
   * Timestamp de cuando se generó la respuesta
   */
  timestamp?: string;
};

export type { ApiResponse };