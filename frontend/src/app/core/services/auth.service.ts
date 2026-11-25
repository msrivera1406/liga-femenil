import { Injectable, signal, computed, inject } from '@angular/core';
import { Router } from '@angular/router';
import { Observable, of } from 'rxjs';
import { catchError, finalize, map, tap } from 'rxjs/operators';
import { Usuario } from '../models';
import { BackendApiService } from './backend-api.service';

interface RespuestaSesion {
  ok: true;
  usuario: Usuario | null;
}

@Injectable({
  providedIn: 'root'
})
export class AuthService {
  private router = inject(Router);
  private api = inject(BackendApiService);

  currentUser = signal<Usuario | null>(null);
  isAuthenticated = computed(() => !!this.currentUser());
  isSuperadmin = computed(() => this.currentUser()?.rol === 'superadmin');
  isRepresentante = computed(() => this.currentUser()?.rol === 'capitana');

  cargarSesion(): Observable<Usuario | null> {
    return this.api.auth<RespuestaSesion>('sesion').pipe(
      map(res => res.usuario),
      catchError(() => of(null)),
      tap(usuario => this.currentUser.set(usuario))
    );
  }

  login(email: string, password: string): Observable<Usuario> {
    return this.api.auth<RespuestaSesion>('login', { email: email.trim(), password }).pipe(
      map(res => {
        if (!res.usuario) {
          throw new Error('No se pudo iniciar sesión. Inténtalo nuevamente.');
        }
        return res.usuario;
      }),
      tap(usuario => this.currentUser.set(usuario))
    );
  }

  cerrarSesionLocal(): void {
    this.currentUser.set(null);
  }

  logout(): void {
    this.api.auth<{ ok: true }>('logout').pipe(
      catchError(() => of(null)),
      finalize(() => {
        this.currentUser.set(null);
        this.router.navigate(['/login']);
      })
    ).subscribe();
  }
}
