import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface ApiResponse {
  [key: string]: any;
}

@Injectable({
  providedIn: 'root'
})
export class RandomHttpService {
  private baseUrl: string = 'https://jsonplaceholder.typicode.com'; // Пример API

  constructor(private http: HttpClient) { }

  /**
   * Получение данных с сервера
   * @param endpoint Конечная точка API
   * @returns Observable с данными
   */
  getData<T = ApiResponse>(endpoint: string): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.get<T>(url);
  }

  /**
   * Отправка POST-запроса
   * @param endpoint Конечная точка API
   * @param data Данные для отправки
   * @returns Observable с ответом
   */
  postData<T = ApiResponse>(endpoint: string, data: any): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });
    return this.http.post<T>(url, data, { headers });
  }

  /**
   * Отправка GET-запроса с параметрами
   * @param endpoint Конечная точка API
   * @param params Параметры запроса
   * @returns Observable с ответом
   */
  getDataWithParams<T = ApiResponse>(endpoint: string, params: any): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.get<T>(url, { params });
  }
}