import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface ApiResponse {
  // Пример интерфейса для ответа API
  [key: string]: any;
}

@Injectable({
  providedIn: 'root'
})
export class DataFetchService {
  private baseUrl = 'https://jsonplaceholder.typicode.com'; // Пример API

  constructor(private http: HttpClient) { }

  /**
   * Метод для выполнения GET-запроса
   * @param endpoint Конечная точка API
   * @returns Observable с данными
   */
  getData<T = ApiResponse>(endpoint: string): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.get<T>(url);
  }

  /**
   * Метод для выполнения POST-запроса
   * @param endpoint Конечная точка API
   * @param data Данные для отправки
   * @returns Observable с ответом
   */
  postData<T = ApiResponse>(endpoint: string, data: any): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.post<T>(url, data);
  }

  /**
   * Метод для выполнения PUT-запроса
   * @param endpoint Конечная точка API
   * @param data Данные для обновления
   * @returns Observable с ответом
   */
  putData<T = ApiResponse>(endpoint: string, data: any): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.put<T>(url, data);
  }

  /**
   * Метод для выполнения DELETE-запроса
   * @param endpoint Конечная точка API
   * @returns Observable с ответом
   */
  deleteData<T = ApiResponse>(endpoint: string): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.delete<T>(url);
  }
}