import { Injectable } from '@angular/core';
import { HttpClient, HttpErrorResponse, HttpHeaders, HttpParams } from '@angular/common/http';
import { Observable, throwError } from 'rxjs';
import { catchError, retry } from 'rxjs/operators';

export interface ApiResponse<T> {
  data: T;
  message: string;
  status: number;
}

@Injectable({
  providedIn: 'root'
})
export class DataFetchService {
  private defaultHeaders = new HttpHeaders({
    'Content-Type': 'application/json'
  });

  constructor(private http: HttpClient) {}

  /**
   * Generic GET request
   */
  get<T>(url: string, options?: { headers?: HttpHeaders; params?: HttpParams }): Observable<ApiResponse<T>> {
    return this.http.get<ApiResponse<T>>(url, options).pipe(
      retry(1),
      catchError(this.handleError)
    );
  }

  /**
   * Generic POST request
   */
  post<T>(url: string, body: any, options?: { headers?: HttpHeaders }): Observable<ApiResponse<T>> {
    return this.http.post<ApiResponse<T>>(url, body, options).pipe(
      retry(1),
      catchError(this.handleError)
    );
  }

  /**
   * Generic PUT request
   */
  put<T>(url: string, body: any, options?: { headers?: HttpHeaders }): Observable<ApiResponse<T>> {
    return this.http.put<ApiResponse<T>>(url, body, options).pipe(
      retry(1),
      catchError(this.handleError)
    );
  }

  /**
   * Generic DELETE request
   */
  delete<T>(url: string, options?: { headers?: HttpHeaders; params?: HttpParams }): Observable<ApiResponse<T>> {
    return this.http.delete<ApiResponse<T>>(url, options).pipe(
      retry(1),
      catchError(this.handleError)
    );
  }

  /**
   * Handle HTTP errors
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
    return throwError(() => new Error(errorMessage));
  }
}