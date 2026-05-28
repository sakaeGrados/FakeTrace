package com.faketrace.repository;

import com.faketrace.model.Tema;
import org.springframework.data.neo4j.repository.Neo4jRepository;
import org.springframework.data.neo4j.repository.query.Query;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Map;

@Repository
public interface TemaRepository extends Neo4jRepository<Tema, Long> {

    // CAMBIO: La consulta del grafico ahora devuelve falsas y verificadas por tema, limitada a los 8 temas con mas publicaciones.
    // Conteo simple sin usar id() interno.
    @Query("MATCH (t:Tema) RETURN count(t)")
    long countTemas();

    // Cantidad de publicaciones falsas y verificadas agrupadas por tema (Top 8 por total de publicaciones).
    @Query("""
            MATCH (t:Tema)<-[:TRATA_SOBRE]-(p:Publicacion)
            WITH t,
                 sum(CASE WHEN p.esVerificada = false THEN 1 ELSE 0 END) AS falsas,
                 sum(CASE WHEN p.esVerificada = true THEN 1 ELSE 0 END)  AS verificadas,
                 count(p) AS total
            ORDER BY total DESC
            LIMIT 8
            RETURN {tema: t.nombre, falsas: falsas, verificadas: verificadas} AS row
            """)
    List<Map<String, Object>> findFalsasYVerificadasPorTemaTop8();
}
