import { Injectable } from '@angular/core';
import { BehaviorSubject, Observable } from 'rxjs';
import { HttpClient } from '@angular/common/http';
import { map, tap } from 'rxjs/operators';

export interface User {
  id: number;
  username: string;
  email: string;
  token?: string;
}

export interface LoginCredentials {
  username: string;
  password: string;
}

export interface RegisterData {
  username: string;
  email: string;
  password: string;
}

@Injectable({
  providedIn: 'root'
})
export class AuthService {
  private currentUserSubject = new BehaviorSubject<User | null>(null);
  currentUser$ = this.currentUserSubject.asObservable();

  private apiUrl = '/api/auth'; // Configura tu API endpoint

  constructor(private http: HttpClient) {
    // Verificar si hay un usuario guardado en localStorage al iniciar
    const storedUser = localStorage.getItem('currentUser');
    if (storedUser) {
      this.currentUserSubject.next(JSON.parse(storedUser));
    }
  }

  /**
   * Login del usuario
   */
  login(credentials: LoginCredentials): Observable<User> {
    return this.http.post<{ user: User; token: string }>(`${this.apiUrl}/login`, credentials)
      .pipe(
        tap(response => {
          // Guardar token en localStorage
          if (response.token) {
            localStorage.setItem('authToken', response.token);
          }
          this.currentUserSubject.next(response.user);
        }),
        map(response => response.user)
      );
  }

  /**
   * Registro de un nuevo usuario
   */
  register(data: RegisterData): Observable<User> {
    return this.http.post<{ user: User; token: string }>(`${this.apiUrl}/register`, data)
      .pipe(
        tap(response => {
          if (response.token) {
            localStorage.setItem('authToken', response.token);
          }
          this.currentUserSubject.next(response.user);
        }),
        map(response => response.user)
      );
  }

  /**
   * Logout del usuario
   */
  logout(): void {
    this.currentUserSubject.next(null);
    localStorage.removeItem('authToken');
    localStorage.removeItem('currentUser');
  }

  /**
   * Obtener el usuario actual
   */
  getCurrentUser(): User | null {
    return this.currentUserSubject.value;
  }

  /**
   * Obtener el token de autenticación
   */
  getToken(): string | null {
    return localStorage.getItem('authToken');
  }

  /**
   * Verificar si el usuario está autenticado
   */
  isAuthenticated(): boolean {
    const token = this.getToken();
    return !!token && !this.isTokenExpired(token);
  }

  /**
   * Verificar si el token ha expirado
   */
  private isTokenExpired(token: string): boolean {
    try {
      const payload = JSON.parse(atob(token.split('.')[1]));
      return payload.exp * 1000 < Date.now();
    } catch {
      return true;
    }
  }

  /**
   * Actualizar información del usuario
   */
  updateUserInfo(updatedUser: Partial<User>): void {
    const currentUser = this.getCurrentUser();
    if (currentUser) {
      this.currentUserSubject.next({ ...currentUser, ...updatedUser });
      localStorage.setItem('currentUser', JSON.stringify(this.currentUserSubject.value));
    }
  }

  /**
   * Restaurar sesión desde el token almacenado
   */
  restoreSession(): Observable<User> {
    const token = this.getToken();
    if (!token) {
      throw new Error('No token found');
    }

    return this.http.post<{ user: User }>(`${this.apiUrl}/restore`, { token })
      .pipe(
        tap(response => {
          this.currentUserSubject.next(response.user);
          localStorage.setItem('currentUser', JSON.stringify(response.user));
        }),
        map(response => response.user)
      );
  }
}
