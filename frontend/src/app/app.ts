import { Component, inject, signal } from '@angular/core';
import { CommonModule, ViewportScroller } from '@angular/common';
import { RouterOutlet, Router, NavigationEnd } from '@angular/router';
import { filter } from 'rxjs';
import { HeaderComponent } from './shared/components/header/header';
import { BottomNavComponent } from './shared/components/bottom-nav/bottom-nav';

@Component({
  selector: 'app-root',
  standalone: true,
  imports: [CommonModule, RouterOutlet, HeaderComponent, BottomNavComponent],
  template: `
    <app-header *ngIf="isPublicPage()"></app-header>
    <main class="page-container" [class.no-nav]="!isPublicPage()">
      <router-outlet></router-outlet>
    </main>
    <app-bottom-nav *ngIf="isPublicPage()"></app-bottom-nav>
  `,
  styles: [`
    .page-container.no-nav {
      padding: 0 !important;
      margin: 0 !important;
      width: 100%;
      min-height: 100vh;
    }
  `]
})
export class App {
  private router = inject(Router);
  private scroller = inject(ViewportScroller);
  isPublicPage = signal<boolean>(true);
  private reintentosAncla: ReturnType<typeof setTimeout>[] = [];

  constructor() {
    // Deja libre el alto del header flotante al ir a una sección (#fragmento)
    this.scroller.setOffset([0, 88]);

    this.router.events.pipe(
      filter((e): e is NavigationEnd => e instanceof NavigationEnd)
    ).subscribe((event: NavigationEnd) => {
      const url = event.urlAfterRedirects || event.url;
      const isStandaloneRoute = url.startsWith('/login') || url.startsWith('/admin') || url.startsWith('/representante');
      this.isPublicPage.set(!isStandaloneRoute);
      this.irAlAncla(this.router.parseUrl(url).fragment);
    });
  }

  /**
   * Algunas secciones aparecen o crecen cuando llegan sus datos, después de que el router
   * ya hizo el desplazamiento. Se repite unos instantes hasta que la sección quede en su lugar,
   * y se detiene si la persona hace scroll por su cuenta.
   */
  private irAlAncla(fragmento: string | null): void {
    this.reintentosAncla.forEach(clearTimeout);
    this.reintentosAncla = [];
    if (!fragmento) return;

    let cancelado = false;
    const cancelar = () => { cancelado = true; };
    window.addEventListener('wheel', cancelar, { once: true, passive: true });
    window.addEventListener('touchmove', cancelar, { once: true, passive: true });

    for (const ms of [150, 500, 1000, 1800, 2800]) {
      this.reintentosAncla.push(setTimeout(() => {
        if (!cancelado && document.getElementById(fragmento)) {
          this.scroller.scrollToAnchor(fragmento);
        }
      }, ms));
    }
  }
}
