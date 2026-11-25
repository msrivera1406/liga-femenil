export interface PosicionTabla {
  posicion?: number;
  equipo_id: number;
  nombre_equipo: string;
  escudo_url: string | null;
  pj: number;
  pg: number;
  pe: number;
  pp: number;
  gf: number;
  gc: number;
  dg: number;
  pts: number;
  penales_ganados?: number;
  forma_reciente?: ('G' | 'P')[];
}
