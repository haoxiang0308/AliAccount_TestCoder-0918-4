import { Injectable } from '@angular/core';
import { HttpClient, HttpErrorResponse, HttpHeaders } from '@angular/common/http';
import { Observable, throwError } from 'rxjs';
import { catchError, retry } from 'rxjs/operators';

export interface HttpOptions {
  headers?: HttpHeaders | {[header: string]: string | string[]};
  observe?: 'body';
  params?: any;
  reportProgress?: boolean;
  responseType?: 'json';
  withCredentials?: boolean;
}

@Injectable({
  providedIn: 'root'
})
export class HttpDataService {
  private baseUrl: string = '';

  constructor(private http: HttpClient) { }

  /**
   * GET request with error handling
   */
  getData<T>(url: string, options?: HttpOptions): Observable<T> {
    return this.http.get<T>(`${this.baseUrl}${url}`, options).pipe(
      retry(1),
      catchError(this.handleError)
    );
  }

  /**
   * POST request with error handling
   */
  postData<T>(url: string, body: any, options?: HttpOptions): Observable<T> {
    return this.http.post<T>(`${this.baseUrl}${url}`, body, options).pipe(
      retry(1),
      catchError(this.handleError)
    );
  }

  /**
   * PUT request with error handling
   */
  putData<T>(url: string, body: any, options?: HttpOptions): Observable<T> {
    return this.http.put<T>(`${this.baseUrl}${url}`, body, options).pipe(
      retry(1),
      catchError(this.handleError)
    );
  }

  /**
   * DELETE request with error handling
   */
  deleteData<T>(url: string, options?: HttpOptions): Observable<T> {
    return this.http.delete<T>(`${this.baseUrl}${url}`, options).pipe(
      retry(1),
      catchError(this.handleError)
    );
  }

  /**
   * Set base URL for all requests
   */
  setBaseUrl(url: string): void {
    this.baseUrl = url;
  }

  /**
   * Error handling method
   */
  private handleError(error: HttpErrorResponse) {
    let errorMessage = 'An unknown error occurred!';
    if (error.error instanceof ErrorEvent) {
      // Client-side error
      errorMessage = `Error: ${error.error.message}`;
    } else {
      // Server-side error
      errorMessage = `Error Code: ${error.status}\nMessage: ${error.message}`;
    }
    console.error(errorMessage);
    return throwError(errorMessage);
  }
}