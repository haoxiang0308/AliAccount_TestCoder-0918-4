import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface HttpOptions {
  headers?: HttpHeaders;
  observe?: 'body';
  reportProgress?: boolean;
  responseType?: 'json';
  withCredentials?: boolean;
}

@Injectable({
  providedIn: 'root'
})
export class DataService {
  private baseUrl: string = '';

  constructor(private http: HttpClient) { }

  /**
   * GET request
   */
  getData<T>(url: string, options?: HttpOptions): Observable<T> {
    return this.http.get<T>(`${this.baseUrl}${url}`, options);
  }

  /**
   * POST request
   */
  postData<T>(url: string, body: any, options?: HttpOptions): Observable<T> {
    return this.http.post<T>(`${this.baseUrl}${url}`, body, options);
  }

  /**
   * PUT request
   */
  putData<T>(url: string, body: any, options?: HttpOptions): Observable<T> {
    return this.http.put<T>(`${this.baseUrl}${url}`, body, options);
  }

  /**
   * DELETE request
   */
  deleteData<T>(url: string, options?: HttpOptions): Observable<T> {
    return this.http.delete<T>(`${this.baseUrl}${url}`, options);
  }

  /**
   * Set base URL for all requests
   */
  setBaseUrl(url: string): void {
    this.baseUrl = url;
  }
}