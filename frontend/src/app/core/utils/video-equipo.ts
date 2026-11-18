/**
 * Interpreta el video_url de un equipo para saber cómo mostrarlo en comunidad:
 * - YouTube o Vimeo: reproductor del sitio (iframe), con sus controles.
 * - Archivo de video (.mp4, .webm, .ogg, .mov, .m4v): etiqueta <video> con controles.
 * Arrancan solos en silencio (los navegadores bloquean el autoplay con sonido) y en bucle;
 * el sonido se activa con el control de volumen del reproductor.
 * - Cualquier otra cosa: null (no se muestra video, solo el póster).
 *
 * La URL del iframe se arma aquí a partir del identificador validado del video,
 * nunca con el texto que escribió la usuaria; por eso es seguro marcarla como confiable.
 */
export type VideoEquipo =
  | { tipo: 'archivo'; url: string }
  | { tipo: 'embed'; proveedor: 'youtube' | 'vimeo'; url: string };

export const MENSAJE_VIDEO_INVALIDO =
  'El video debe ser un enlace de YouTube o Vimeo, o un archivo .mp4 o .webm.';

const ARCHIVO_VIDEO = /\.(mp4|webm|ogg|ogv|mov|m4v)$/i;
const ID_YOUTUBE = /^[A-Za-z0-9_-]{11}$/;
const HOSTS_YOUTUBE = ['youtube.com', 'www.youtube.com', 'm.youtube.com', 'music.youtube.com', 'youtube-nocookie.com', 'www.youtube-nocookie.com'];

export function analizarVideoEquipo(valor: string | null | undefined): VideoEquipo | null {
  const texto = (valor || '').trim();
  if (!texto) return null;

  // Archivo local servido por la app (ej. /videos/good_vibes.mp4)
  if (texto.startsWith('/')) {
    return ARCHIVO_VIDEO.test(texto.split('?')[0]) ? { tipo: 'archivo', url: texto } : null;
  }

  let url: URL;
  try {
    url = new URL(texto);
  } catch {
    return null;
  }
  if (url.protocol !== 'https:') return null;
  const host = url.hostname.toLowerCase();

  // YouTube: watch?v=, youtu.be/, /embed/, /shorts/, /live/
  let idYoutube: string | null = null;
  if (host === 'youtu.be') {
    idYoutube = url.pathname.split('/')[1] || null;
  } else if (HOSTS_YOUTUBE.includes(host)) {
    const partes = url.pathname.split('/').filter(Boolean);
    idYoutube = url.pathname === '/watch'
      ? url.searchParams.get('v')
      : ['embed', 'shorts', 'live', 'v'].includes(partes[0]) ? partes[1] ?? null : null;
  }
  if (idYoutube !== null) {
    if (!ID_YOUTUBE.test(idYoutube)) return null;
    // loop en YouTube requiere repetir el id en playlist; se ignoran listas y mixes del enlace
    const params = new URLSearchParams({
      autoplay: '1', mute: '1', loop: '1', playlist: idYoutube,
      controls: '1', playsinline: '1', rel: '0', modestbranding: '1'
    });
    const inicio = segundosDeInicio(url.searchParams.get('t') ?? url.searchParams.get('start'));
    if (inicio) params.set('start', String(inicio));
    return { tipo: 'embed', proveedor: 'youtube', url: `https://www.youtube-nocookie.com/embed/${idYoutube}?${params}` };
  }

  // Vimeo: vimeo.com/123, vimeo.com/123/hash (privado), player.vimeo.com/video/123
  if (host === 'vimeo.com' || host === 'www.vimeo.com' || host === 'player.vimeo.com') {
    const partes = url.pathname.split('/').filter(Boolean);
    const i = partes.findIndex(p => /^\d+$/.test(p));
    if (i === -1) return null;
    // Sin background=1: ese modo oculta los controles y no permite activar el sonido
    const params = new URLSearchParams({ autoplay: '1', muted: '1', loop: '1' });
    const hash = url.searchParams.get('h') ?? (partes[i + 1] && /^[a-f0-9]+$/i.test(partes[i + 1]) ? partes[i + 1] : null);
    if (hash) params.set('h', hash);
    return { tipo: 'embed', proveedor: 'vimeo', url: `https://player.vimeo.com/video/${partes[i]}?${params}` };
  }

  // Archivo de video en otro servidor https
  return ARCHIVO_VIDEO.test(url.pathname) ? { tipo: 'archivo', url: url.href } : null;
}

/** true si el valor está vacío o es un video que se puede mostrar. */
export function videoEquipoValido(valor: string | null | undefined): boolean {
  return !(valor || '').trim() || analizarVideoEquipo(valor) !== null;
}

// "90", "90s", "1m30s" o "1h2m3s" -> segundos
function segundosDeInicio(t: string | null): number | null {
  if (!t) return null;
  if (/^\d+s?$/.test(t)) return parseInt(t, 10);
  const m = /^(?:(\d+)h)?(?:(\d+)m)?(?:(\d+)s)?$/.exec(t);
  if (!m) return null;
  const total = (+(m[1] || 0)) * 3600 + (+(m[2] || 0)) * 60 + (+(m[3] || 0));
  return total > 0 ? total : null;
}
