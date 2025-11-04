import { Injectable } from '@angular/core';
import { BehaviorSubject, Observable } from 'rxjs';

export interface User {
  id: number;
  username: string;
  email: string;
  // otros campos según sea necesario
}

@Injectable({
  providedIn: 'root'
})
export class AuthXtjmhentService {
  private currentUserSubject = new BehaviorSubject<User | null>(null);
  public currentUser$ = this.currentUserSubject.asObservable();

  private isAuthenticatedSubject = new BehaviorSubject<boolean>(false);
  public isAuthenticated$ = this.isAuthenticatedSubject.asObservable();

  constructor() { }

  login(username: string, password: string): Observable<boolean> {
    // Simulación de una llamada a API de autenticación
    return new Observable(observer => {
      // Aquí iría la lógica real para autenticar con un backend
      setTimeout(() => {
        if (username === 'admin' && password === 'password') {
          const mockUser: User = {
            id: 1,
            username: username,
            email: `${username}@example.com`
          };
          this.currentUserSubject.next(mockUser);
          this.isAuthenticatedSubject.next(true);
          observer.next(true);
        } else {
          observer.next(false);
        }
        observer.complete();
      }, 1000);
    });
  }

  logout(): void {
    this.currentUserSubject.next(null);
    this.isAuthenticatedSubject.next(false);
  }

  register(userData: any): Observable<boolean> {
    // Simulación de registro de usuario
    return new Observable(observer => {
      setTimeout(() => {
        // Lógica de registro aquí
        observer.next(true);
        observer.complete();
      }, 1000);
    });
  }

  getCurrentUser(): User | null {
    return this.currentUserSubject.value;
  }

  getToken(): string | null {
    // En una implementación real, devolvería el token JWT del almacenamiento local
    return localStorage.getItem('authToken');
  }

  setToken(token: string): void {
    // En una implementación real, guardaría el token JWT en el almacenamiento local
    localStorage.setItem('authToken', token);
  }

  checkAuthenticationStatus(): void {
    // Verificar si hay un token válido y actualizar el estado de autenticación
    const token = this.getToken();
    if (token) {
      // Aquí normalmente harías una verificación con el backend para validar el token
      // Por simplicidad, asumiremos que el token es válido
      this.isAuthenticatedSubject.next(true);
    } else {
      this.isAuthenticatedSubject.next(false);
    }
  }
}