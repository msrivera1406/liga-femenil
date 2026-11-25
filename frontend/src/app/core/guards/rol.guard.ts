import { inject } from '@angular/core';
import { CanActivateFn, Router } from '@angular/router';
import { RolUsuario } from '../models';
import { AuthService } from '../services/auth.service';

const PANEL_POR_ROL: Record<RolUsuario, string> = {
  superadmin: '/admin',
  capitana: '/representante'
};

export const rolGuard = (rol: RolUsuario): CanActivateFn => (_route, state) => {
  const auth = inject(AuthService);
  const router = inject(Router);
  const usuario = auth.currentUser();

  if (!usuario) {
    return router.createUrlTree(['/login'], { queryParams: { volver: state.url } });
  }
  return usuario.rol === rol ? true : router.createUrlTree([PANEL_POR_ROL[usuario.rol]]);
};
