import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders, HttpParams } from '@angular/common/http';
import { Observable, throwError } from 'rxjs';
import { catchError, retry } from 'rxjs/operators';

export interface ApiResponse<T = any> {
  data?: T;
  message?: string;
  status?: number;
}

@Injectable({
  providedIn: 'root'
})
export class DataService {
  private baseUrl = 'https://jsonplaceholder.typicode.com'; // Example API
  private headers = new HttpHeaders({
    'Content-Type': 'application/json'
  });

  constructor(private http: HttpClient) { }

  /**
   * Generic GET request
   */
  get<T>(endpoint: string, params?: HttpParams): Observable<ApiResponse<T>> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.get<T>(url, { headers: this.headers, params })
      .pipe(
        retry(1),
        catchError(this.handleError)
      ) as Observable<ApiResponse<T>>;
  }

  /**
   * Generic POST request
   */
  post<T>(endpoint: string, body: any): Observable<ApiResponse<T>> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.post<T>(url, body, { headers: this.headers })
      .pipe(
        retry(1),
        catchError(this.handleError)
      ) as Observable<ApiResponse<T>>;
  }

  /**
   * Generic PUT request
   */
  put<T>(endpoint: string, body: any): Observable<ApiResponse<T>> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.put<T>(url, body, { headers: this.headers })
      .pipe(
        retry(1),
        catchError(this.handleError)
      ) as Observable<ApiResponse<T>>;
  }

  /**
   * Generic DELETE request
   */
  delete<T>(endpoint: string): Observable<ApiResponse<T>> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.delete<T>(url, { headers: this.headers })
      .pipe(
        retry(1),
        catchError(this.handleError)
      ) as Observable<ApiResponse<T>>;
  }

  /**
   * Error handling
   */
  private handleError(error: any) {
    console.error('An error occurred:', error);
    return throwError(() => error);
  }
}