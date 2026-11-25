// Datos de contacto públicos de la liga (footer y login).
export const CONTACTO_LIGA = {
  instagramUsuario: 'liga_fut_mujeres_diversas_mex',
  instagramUrl: 'https://www.instagram.com/liga_fut_mujeres_diversas_mex/',
  whatsappDirectora: '525598765432',
  correo: 'admin@ligafemenil.mx'
} as const;

export function enlaceWhatsApp(mensaje: string): string {
  return `https://wa.me/${CONTACTO_LIGA.whatsappDirectora}?text=${encodeURIComponent(mensaje)}`;
}
