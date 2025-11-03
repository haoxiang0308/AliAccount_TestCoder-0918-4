// Definición del tipo para una respuesta de API
interface ApiResponse<T> {
  data: T;
  status: number;
  message: string;
  timestamp: string;
}

// Ejemplo de uso del tipo
interface User {
  id: number;
  name: string;
  email: string;
}

type UserApiResponse = ApiResponse<User>;

export { ApiResponse, UserApiResponse };