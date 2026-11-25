import { Component, OnInit, inject, signal, computed } from '@angular/core';
import { CommonModule } from '@angular/common';
import { RouterModule } from '@angular/router';
import { FormsModule } from '@angular/forms';
import { AuthService, TorneoService, EquiposService, JugadorasService } from '../../core/services';
import { PosicionTabla, Jornada, Partido, Equipo, JugadoraPublica } from '../../core/models';
import { RepClubComponent } from './components/rep-club/rep-club';
import { RepJugadorasComponent } from './components/rep-jugadoras/rep-jugadoras';

export interface RepServiceItem {
  id: 'club' | 'jugadoras';
  categoryLabel: string;
  title: string;
  desc: string;
}

export interface GoleadoraClub {
  jugadoraId: number;
  nombre: string;
  dorsal: number | null;
  posicion: string;
  foto_url: string | null;
  goles: number;
  partidosConGol: number;
}

export interface AmonestadaClub {
  jugadoraId: number;
  nombre: string;
  dorsal: number | null;
  posicion: string;
  amarillas: number;
  rojas: number;
  suspendida: boolean; // no puede jugar la siguiente fecha
  enCapilla: boolean;  // a una amarilla de la suspensión
}

// Regla disciplinaria que anuncia el panel: 3 amarillas acumuladas = 1 fecha de suspensión;
// una roja también suspende la siguiente fecha.
const AMARILLAS_POR_SUSPENSION = 3;

@Component({
  selector: 'app-representante',
  standalone: true,
  imports: [CommonModule, RouterModule, FormsModule, RepClubComponent, RepJugadorasComponent],
  templateUrl: './representante.html',
  styleUrls: ['./representante.scss']
})
export class RepresentanteComponent implements OnInit {
  authService = inject(AuthService);
  private torneoService = inject(TorneoService);
  private equiposService = inject(EquiposService);
  private jugadorasService = inject(JugadorasService);

  // Club de la capitana en sesión; null si su cuenta todavía no tiene club asignado
  miEquipoId = computed<number | null>(() => this.authService.currentUser()?.equipo_id ?? null);

  // Datos reactivos del club en sesión
  miEquipo = signal<Equipo | null>(null);
  posiciones = signal<PosicionTabla[]>([]);
  jornadas = signal<Jornada[]>([]);
  selectedJornadaIndex = signal<number>(0);
  totalJugadoras = signal<number>(0);
  isLoading = signal<boolean>(true);

  // Posición del equipo en la tabla
  miPosicion = computed<PosicionTabla | null>(() => {
    const eqId = this.miEquipoId();
    const list = this.posiciones();
    return list.find(p => p.equipo_id === eqId) || null;
  });

  // Jornada activa en el selector
  currentJornada = computed<Jornada | null>(() => {
    const list = this.jornadas();
    const idx = this.selectedJornadaIndex();
    return list[idx] || null;
  });

  // Partido exclusivo de este equipo en la jornada seleccionada
  partidoDeMiEquipo = computed<Partido | null>(() => {
    const j = this.currentJornada();
    if (!j || !j.partidos || j.partidos.length === 0) return null;
    const eqId = this.miEquipoId();
    return j.partidos.find(p => 
      p.equipo_local_id === eqId || 
      p.equipo_visitante_id === eqId ||
      p.equipo_local?.id === eqId ||
      p.equipo_visitante?.id === eqId
    ) || null;
  });

  // Determina si el equipo juega como local en este partido
  esLocal = computed<boolean>(() => {
    const p = this.partidoDeMiEquipo();
    if (!p) return false;
    const eqId = this.miEquipoId();
    return p.equipo_local_id === eqId || p.equipo_local?.id === eqId;
  });

  // Catálogo de los 2 módulos de gestión para el representante
  readonly servicesList: RepServiceItem[] = [
    {
      id: 'club',
      categoryLabel: 'Identidad Institucional',
      title: 'Mi Club y Escudo',
      desc: 'Actualiza el nombre oficial del equipo, escudo de juego, colores representativos, video de presentación y enlaces de contacto.'
    },
    {
      id: 'jugadoras',
      categoryLabel: 'Plantel Deportivo',
      title: 'Plantel de Jugadoras',
      desc: 'Consulta las jugadoras registradas en tu equipo, asigna números de dorsal, actualiza fotos de perfil y revisa sus fichas deportivas.'
    }
  ];

  // ==============================================
  // ESTADÍSTICAS OFICIALES DEL CLUB
  // ==============================================
  // Plantel público del club (la foto llega en null si la jugadora no autorizó su imagen)
  plantel = signal<JugadoraPublica[]>([]);

  // Partidos finalizados del club en orden cronológico, con sus incidencias (actas de la Directora)
  private partidosJugados = computed(() => {
    const eqId = this.miEquipoId();
    return this.jornadas()
      .slice()
      .sort((a, b) => a.numero_jornada - b.numero_jornada)
      .flatMap(j => (j.partidos ?? []).slice().sort((a, b) => a.horario.localeCompare(b.horario)))
      .filter(p => p.estado === 'finalizado' && (p.equipo_local_id === eqId || p.equipo_visitante_id === eqId));
  });

  // Incidencias de jugadoras del club en sus partidos jugados
  private incidenciasClub = computed(() => {
    const eqId = this.miEquipoId();
    return this.partidosJugados().flatMap(p => (p.incidencias ?? []).filter(i => i.equipo_id === eqId).map(i => ({ ...i, partido_id: p.id })));
  });

  // Jornada del siguiente partido pendiente del club (a la que aplican las suspensiones)
  proximaJornadaClub = computed<number | null>(() => {
    const eqId = this.miEquipoId();
    const jornada = this.jornadas()
      .slice()
      .sort((a, b) => a.numero_jornada - b.numero_jornada)
      .find(j => j.partidos?.some(p => p.estado !== 'finalizado' && (p.equipo_local_id === eqId || p.equipo_visitante_id === eqId)));
    return jornada?.numero_jornada ?? null;
  });

  statsGolesFavor = computed<number>(() => this.miPosicion()?.gf ?? 0);
  statsGolesContra = computed<number>(() => this.miPosicion()?.gc ?? 0);
  private partidosJugadosCount = computed<number>(() => this.miPosicion()?.pj ?? this.partidosJugados().length);

  statsPromedioGf = computed<string>(() => (this.statsGolesFavor() / Math.max(this.partidosJugadosCount(), 1)).toFixed(1));
  statsPromedioGc = computed<string>(() => (this.statsGolesContra() / Math.max(this.partidosJugadosCount(), 1)).toFixed(1));

  // Partidos en los que el rival no anotó
  statsVallasInvictas = computed<number>(() => {
    const eqId = this.miEquipoId();
    return this.partidosJugados().filter(p => (p.equipo_local_id === eqId ? p.goles_visitante : p.goles_local) === 0).length;
  });

  // Lugar del club en goles a favor (1 = mejor ofensiva)
  rankingOfensiva = computed<number | null>(() => {
    const mios = this.miPosicion();
    if (!mios) return null;
    return this.posiciones().filter(p => p.gf > mios.gf).length + 1;
  });

  // Goles a favor que todavía no tienen anotadora registrada en el acta
  golesSinAnotadora = computed<number>(() => {
    const registrados = this.clubGoleadoras().reduce((acc, g) => acc + g.goles, 0);
    return Math.max(this.statsGolesFavor() - registrados, 0);
  });

  private datosJugadora(id: number, nombre?: string, dorsal?: number | null) {
    const j = this.plantel().find(x => x.id === id);
    return {
      nombre: j?.nombre_deportivo ?? nombre ?? `Jugadora #${id}`,
      dorsal: j?.dorsal ?? dorsal ?? null,
      posicion: j?.posicion ?? '',
      foto_url: j && j.autoriza_imagen ? j.foto_url : null
    };
  }

  // Ranking interno de goleadoras del club (solo goles con anotadora registrada en el acta)
  clubGoleadoras = computed<GoleadoraClub[]>(() => {
    const porJugadora = new Map<number, { goles: number; partidos: Set<number>; nombre?: string; dorsal?: number | null }>();
    for (const inc of this.incidenciasClub()) {
      if (inc.tipo !== 'gol') continue;
      const acc = porJugadora.get(inc.jugadora_id) ?? { goles: 0, partidos: new Set<number>(), nombre: inc.nombre_jugadora, dorsal: inc.dorsal };
      acc.goles++;
      acc.partidos.add(inc.partido_id);
      porJugadora.set(inc.jugadora_id, acc);
    }
    return [...porJugadora.entries()]
      .map(([id, a]) => ({ jugadoraId: id, ...this.datosJugadora(id, a.nombre, a.dorsal), goles: a.goles, partidosConGol: a.partidos.size }))
      .sort((a, b) => b.goles - a.goles || a.partidosConGol - b.partidosConGol || a.nombre.localeCompare(b.nombre));
  });

  // Máximo de goles de una jugadora del club (para la barra de progreso)
  maxGolesJugadora = computed<number>(() => Math.max(1, ...this.clubGoleadoras().map(g => g.goles)));

  // Amonestaciones y estatus disciplinario del club para la siguiente fecha
  clubAmonestadas = computed<AmonestadaClub[]>(() => {
    const ultimo = this.partidosJugados().at(-1)?.id ?? null;
    const porJugadora = new Map<number, { amarillas: number; rojas: number; amarillasUltimo: number; rojaUltimo: boolean; nombre?: string; dorsal?: number | null }>();
    for (const inc of this.incidenciasClub()) {
      if (inc.tipo !== 'tarjeta_amarilla' && inc.tipo !== 'tarjeta_roja') continue;
      const acc = porJugadora.get(inc.jugadora_id) ?? { amarillas: 0, rojas: 0, amarillasUltimo: 0, rojaUltimo: false, nombre: inc.nombre_jugadora, dorsal: inc.dorsal };
      if (inc.tipo === 'tarjeta_amarilla') {
        acc.amarillas++;
        if (inc.partido_id === ultimo) acc.amarillasUltimo++;
      } else {
        acc.rojas++;
        if (inc.partido_id === ultimo) acc.rojaUltimo = true;
      }
      porJugadora.set(inc.jugadora_id, acc);
    }
    return [...porJugadora.entries()]
      .map(([id, a]) => {
        // Completó un múltiplo de 3 amarillas justo en el último partido jugado
        const antes = a.amarillas - a.amarillasUltimo;
        const completoCiclo = Math.floor(a.amarillas / AMARILLAS_POR_SUSPENSION) > Math.floor(antes / AMARILLAS_POR_SUSPENSION);
        const suspendida = a.rojaUltimo || completoCiclo;
        return {
          jugadoraId: id,
          ...this.datosJugadora(id, a.nombre, a.dorsal),
          amarillas: a.amarillas,
          rojas: a.rojas,
          suspendida,
          enCapilla: !suspendida && a.amarillas % AMARILLAS_POR_SUSPENSION === AMARILLAS_POR_SUSPENSION - 1
        };
      })
      .sort((a, b) => Number(b.suspendida) - Number(a.suspendida) || b.amarillas + b.rojas * 3 - (a.amarillas + a.rojas * 3) || a.nombre.localeCompare(b.nombre));
  });

  statsTotalAmarillas = computed<number>(() => this.clubAmonestadas().reduce((acc, curr) => acc + curr.amarillas, 0));
  statsTotalRojas = computed<number>(() => this.clubAmonestadas().reduce((acc, curr) => acc + curr.rojas, 0));
  statsSuspendidas = computed<number>(() => this.clubAmonestadas().filter(a => a.suspendida).length);
  statsEnCapilla = computed<number>(() => this.clubAmonestadas().filter(a => a.enCapilla).length);
  // Porcentaje del plantel que puede jugar la siguiente fecha
  statsHabilitado = computed<number>(() => {
    const total = this.plantel().length;
    return total === 0 ? 100 : Math.round(((total - this.statsSuspendidas()) / total) * 100);
  });

  ngOnInit(): void {
    this.cargarDatosDashboard();
  }

  cargarDatosDashboard(): void {
    const eqId = this.miEquipoId();
    if (eqId === null) {
      this.isLoading.set(false); // sin club no hay nada que cargar; la vista muestra un aviso
      return;
    }
    this.isLoading.set(true);

    // 1. Cargar info del equipo
    this.equiposService.getEquipoById(eqId).subscribe({
      next: (eq) => {
        if (eq) {
          this.miEquipo.set(eq);
        } else {
          // Fallback buscando en la lista general
          this.equiposService.getEquipos().subscribe(equipos => {
            const found = equipos.find(e => e.id === eqId) || equipos[0] || null;
            this.miEquipo.set(found);
          });
        }
      },
      error: () => {
        this.equiposService.getEquipos().subscribe(equipos => {
          this.miEquipo.set(equipos[0] || null);
        });
      }
    });

    // 2. Cargar tabla de posiciones
    this.torneoService.getPosiciones().subscribe({
      next: (pos) => {
        this.posiciones.set(pos || []);
      }
    });

    // 3. Cargar jornadas y enfocar en la próxima fecha (Jornada 5)
    this.torneoService.getJornadas().subscribe({
      next: (jorns) => {
        const list = jorns || [];
        this.jornadas.set(list);

        // Jornada en curso: la primera con partidos sin finalizar (o la última si ya terminó el torneo)
        const firstPending = list.findIndex(j => j.partidos?.some(p => p.estado !== 'finalizado'));
        this.selectedJornadaIndex.set(firstPending !== -1 ? firstPending : Math.max(list.length - 1, 0));
        this.isLoading.set(false);
      },
      error: () => this.isLoading.set(false)
    });

    // 4. Cargar total de jugadoras del equipo
    this.jugadorasService.getJugadorasByEquipo(eqId).subscribe({
      next: (jugs) => {
        this.plantel.set(jugs ?? []);
        this.totalJugadoras.set(jugs ? jugs.length : 0);
      }
    });
  }

  // Modal de servicio activo ('club' | 'jugadoras' | null)
  activeModal = signal<'club' | 'jugadoras' | null>(null);

  currentModalData = computed<RepServiceItem | null>(() => {
    const modal = this.activeModal();
    if (!modal) return null;
    return this.servicesList.find(s => s.id === modal) || null;
  });

  // Navegación de jornadas en el widget de partido del equipo
  prevJornada(): void {
    this.selectedJornadaIndex.update(idx => Math.max(0, idx - 1));
  }

  nextJornada(): void {
    const max = this.jornadas().length - 1;
    this.selectedJornadaIndex.update(idx => Math.min(max, idx + 1));
  }

  // Apertura y cierre de los módulos oficiales
  openService(serviceId: 'club' | 'jugadoras'): void {
    this.activeModal.set(serviceId);
  }

  closeModal(): void {
    this.activeModal.set(null);
  }

  // Callback cuando se actualiza la ficha del club
  onClubActualizado(updated: Equipo): void {
    this.miEquipo.set(updated);
    
    // Sincronizar nombre y escudo en la tabla de posiciones reactiva
    this.posiciones.update(list => list.map(p => {
      if (p.equipo_id === updated.id) {
        return {
          ...p,
          nombre_equipo: updated.nombre,
          escudo_url: updated.escudo_url
        };
      }
      return p;
    }));
  }

  onLogout(): void {
    this.authService.logout();
  }
}
