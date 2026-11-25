import { HttpErrorResponse, HttpInterceptorFn } from '@angular/common/http';
import { inject } from '@angular/core';
import { Router } from '@angular/router';
import { catchError, throwError } from 'rxjs';
import { environment } from '../../../environments/environment';
import { AuthService } from '../services/auth.service';

export const sesionExpiradaInterceptor: HttpInterceptorFn = (req, next) => {
  const auth = inject(AuthService);
  const router = inject(Router);

  return next(req).pipe(
    catchError((err: unknown) => {
      const esBackend = req.url.startsWith(environment.backendUrl) && !req.url.endsWith('/auth.php');
      if (err instanceof HttpErrorResponse && err.status === 401 && esBackend && auth.currentUser()) {
        auth.cerrarSesionLocal();
        router.navigate(['/login'], { queryParams: { motivo: 'sesion', volver: router.url } });
      }
      return throwError(() => err);
    })
  );
};
