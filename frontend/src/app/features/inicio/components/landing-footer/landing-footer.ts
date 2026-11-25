import { Component } from '@angular/core';
import { CommonModule } from '@angular/common';
import { RouterModule } from '@angular/router';
import { CONTACTO_LIGA, enlaceWhatsApp } from '../../../../core/config/contacto';

@Component({
  selector: 'app-landing-footer',
  standalone: true,
  imports: [CommonModule, RouterModule],
  templateUrl: './landing-footer.html',
  styleUrls: ['./landing-footer.scss']
})
export class LandingFooterComponent {
  readonly contacto = CONTACTO_LIGA;
  readonly whatsappUrl = enlaceWhatsApp('Hola, me gustaría recibir información sobre la Liga de Fútbol Mujeres Diversas México.');
  readonly anio = new Date().getFullYear();
}
