export interface HorarioDia {
  activo: boolean;
  horas: string[];
}

export interface DisponibilidadEntrenador {
  lunes?: HorarioDia;
  martes?: HorarioDia;
  miercoles?: HorarioDia;
  jueves?: HorarioDia;
  viernes?: HorarioDia;
  sabado?: HorarioDia;
  domingo?: HorarioDia;
  [dia: string]: HorarioDia | undefined;
}

export interface Entrenador {
  id: number;
  nombre_completo: string;
  disciplinas: string;
  zonas_cobertura: string;
  bio: string;
  precio_sesion: number;
  telefono_publico: string;
  disponibilidad_json: DisponibilidadEntrenador | null;
  activo: boolean;
  foto_url?: string | null;
}
