package com.faketrace.service;

import com.faketrace.repository.FuenteRepository;
import com.faketrace.repository.PublicacionRepository;
import com.faketrace.repository.TemaRepository;
import com.faketrace.repository.UsuarioRepository;
import org.springframework.stereotype.Service;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Service
public class DashboardService {

    private final UsuarioRepository usuarioRepository;
    private final PublicacionRepository publicacionRepository;
    private final FuenteRepository fuenteRepository;
    private final TemaRepository temaRepository;

    public DashboardService(UsuarioRepository usuarioRepository,
                            PublicacionRepository publicacionRepository,
                            FuenteRepository fuenteRepository,
                            TemaRepository temaRepository) {
        this.usuarioRepository = usuarioRepository;
        this.publicacionRepository = publicacionRepository;
        this.fuenteRepository = fuenteRepository;
        this.temaRepository = temaRepository;
    }

    // CAMBIO: Se mantienen respuestas simples para el dashboard (Map/List) y se corrige el formato del grafico por tema.
    // Devuelve las metricas globales del dashboard.
    public Map<String, Long> getMetricasGlobales() {
        Map<String, Long> metricas = new HashMap<>();
        metricas.put("totalUsuarios", usuarioRepository.countUsuarios());
        metricas.put("totalPublicaciones", publicacionRepository.countPublicaciones());
        // CAMBIO: totales globales para la dona (falsas vs verificadas) con las claves pedidas por el frontend.
        metricas.put("totalFalsas", publicacionRepository.countPublicacionesFalsas());
        metricas.put("totalVerificadas", publicacionRepository.countPublicacionesVerificadas());
        metricas.put("totalFuentes", fuenteRepository.countFuentes());
        metricas.put("totalTemas", temaRepository.countTemas());
        return metricas;
    }

    // Devuelve las 3 publicaciones con mayor cantidad registrada de compartidos.
    public List<Map<String, Object>> getTop3PublicacionesMasCompartidas() {
        return publicacionRepository.findTop3PublicacionesMasCompartidas().stream()
                .map(this::unwrapRow)
                .toList();
    }

    // CAMBIO: El grafico ahora necesita falsas y verificadas. Formato esperado:
    // [{ "tema": "Salud", "falsas": 4, "verificadas": 2 }]
    // Devuelve falsas y verificadas agrupadas por tema para el grafico de barras (Top 8).
    public List<Map<String, Object>> getPublicacionesFalsasPorTema() {
        return temaRepository.findFalsasYVerificadasPorTemaTop8().stream()
                .map(this::unwrapRow)
                .map(this::normalizarPorTema)
                .toList();
    }

    @SuppressWarnings("unchecked")
    private Map<String, Object> unwrapRow(Map<String, Object> row) {
        Object value = row.get("row");
        if (value instanceof Map<?, ?> map) {
            return (Map<String, Object>) map;
        }
        return row;
    }

    // CAMBIO: Normaliza tipos y claves para que el frontend no dependa de nombres internos del query.
    private Map<String, Object> normalizarPorTema(Map<String, Object> row) {
        Map<String, Object> normalizado = new HashMap<>();
        normalizado.put("tema", row.get("tema"));
        normalizado.put("falsas", toLong(row.get("falsas")));
        normalizado.put("verificadas", toLong(row.get("verificadas")));
        return normalizado;
    }

    private long toLong(Object value) {
        if (value == null) return 0L;
        if (value instanceof Number n) return n.longValue();
        try {
            return Long.parseLong(value.toString());
        } catch (Exception ignored) {
            return 0L;
        }
    }
}
