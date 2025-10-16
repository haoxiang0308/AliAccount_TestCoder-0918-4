import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface DataServiceConfig {
  baseUrl: string;
}

@Injectable({
  providedIn: 'root'
})
export class RandomDataService {
  private baseUrl: string = '';

  constructor(private http: HttpClient) {}

  /**
   * Sets the base URL for API requests
   */
  setConfig(config: DataServiceConfig) {
    this.baseUrl = config.baseUrl;
  }

  /**
   * Makes a GET request to fetch data
   * @param endpoint The API endpoint to call
   * @returns Observable with the response data
   */
  getData<T>(endpoint: string): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.get<T>(url);
  }

  /**
   * Makes a POST request to send data
   * @param endpoint The API endpoint to call
   * @param data The data to send in the request body
   * @returns Observable with the response data
   */
  postData<T>(endpoint: string, data: any): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });
    return this.http.post<T>(url, data, { headers });
  }

  /**
   * Makes a PUT request to update data
   * @param endpoint The API endpoint to call
   * @param data The data to send in the request body
   * @returns Observable with the response data
   */
  putData<T>(endpoint: string, data: any): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });
    return this.http.put<T>(url, data, { headers });
  }

  /**
   * Makes a DELETE request to remove data
   * @param endpoint The API endpoint to call
   * @returns Observable with the response data
   */
  deleteData<T>(endpoint: string): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.delete<T>(url);
  }
}