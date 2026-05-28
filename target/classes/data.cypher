// ==========================================================
// DATASET DEMO (CAMBIO): datos ficticios mas realistas y desiguales
// - Followers muy desiguales (influencers + bots + usuarios chicos)
// - Compartidos muy desiguales (virales + medianas + chicas)
// - 10 falsas vs 5 verificadas
// - Fuentes no confiables concentran falsas, confiables solo verificadas
// - Cadenas largas para falsas virales y cortas para verificadas
// ==========================================================

// ========================
// LIMPIEZA DE LA BASE
// ========================
MATCH (n) DETACH DELETE n;

// ========================
// TEMAS (6) - distribucion desigual de desinformacion
// ========================
CREATE
  (:Tema {id: 1, nombre: "Salud", categoria: "salud"}),
  (:Tema {id: 2, nombre: "Politica", categoria: "politica"}),
  (:Tema {id: 3, nombre: "Tecnologia", categoria: "tecnologia"}),
  (:Tema {id: 4, nombre: "Entretenimiento", categoria: "entretenimiento"}),
  (:Tema {id: 5, nombre: "Economia", categoria: "economia"}),
  (:Tema {id: 6, nombre: "Ciencia", categoria: "ciencia"});

// ========================
// FUENTES (5) - 3 no confiables, 2 confiables
// NOTA: Las fuentes confiables se usan SOLO para publicaciones verificadas.
// ========================
CREATE
  (:Fuente {id: 1, nombre: "Diario Horizonte", url: "https://www.diariohorizonte.test", confiable: true}),
  (:Fuente {id: 2, nombre: "Red Alerta Viral", url: "https://www.redalertaviral.test", confiable: false}),
  (:Fuente {id: 3, nombre: "Agencia Verifica", url: "https://www.agenciaverifica.test", confiable: true}),
  (:Fuente {id: 4, nombre: "Mundo Secreto News", url: "https://www.mundosecretonews.test", confiable: false}),
  (:Fuente {id: 5, nombre: "Canal Impacto 24", url: "https://www.canalimpacto24.test", confiable: false});

// ========================
// USUARIOS (20) - followers muy desiguales + bots
// - 3 influencers: >50.000
// - 5 medios: 5.000-20.000
// - resto: <1.000
// - al menos 3 bots claramente identificables
// ========================
CREATE
  (:Usuario {id: 1, nombre: "Valeria Rios", cantSeguidores: 92000, verificado: true, fechaRegistro: "2019-02-14"}),
  (:Usuario {id: 2, nombre: "Marcos Beltran", cantSeguidores: 67000, verificado: true, fechaRegistro: "2018-11-03"}),
  (:Usuario {id: 3, nombre: "Sofia Ledesma", cantSeguidores: 54000, verificado: true, fechaRegistro: "2020-01-22"}),

  (:Usuario {id: 4, nombre: "Nicolas Ferreyra", cantSeguidores: 18500, verificado: false, fechaRegistro: "2021-07-09"}),
  (:Usuario {id: 5, nombre: "Camila Duarte", cantSeguidores: 14200, verificado: true, fechaRegistro: "2020-05-18"}),
  (:Usuario {id: 6, nombre: "Tomas Ibarra", cantSeguidores: 9800, verificado: false, fechaRegistro: "2022-09-12"}),
  (:Usuario {id: 7, nombre: "Julieta Pardo", cantSeguidores: 7600, verificado: false, fechaRegistro: "2023-03-05"}),
  (:Usuario {id: 8, nombre: "Agustin Molina", cantSeguidores: 5200, verificado: false, fechaRegistro: "2023-06-19"}),

  (:Usuario {id: 9, nombre: "Rocio Campos", cantSeguidores: 920, verificado: false, fechaRegistro: "2024-01-04"}),
  (:Usuario {id: 10, nombre: "Federico Sosa", cantSeguidores: 870, verificado: false, fechaRegistro: "2024-01-07"}),
  (:Usuario {id: 11, nombre: "Micaela Torres", cantSeguidores: 730, verificado: false, fechaRegistro: "2024-01-11"}),
  (:Usuario {id: 12, nombre: "Bruno Salvatierra", cantSeguidores: 640, verificado: false, fechaRegistro: "2024-01-13"}),
  (:Usuario {id: 13, nombre: "Lucia Benitez", cantSeguidores: 520, verificado: false, fechaRegistro: "2024-01-17"}),
  (:Usuario {id: 14, nombre: "Diego Arce", cantSeguidores: 410, verificado: false, fechaRegistro: "2024-01-20"}),
  (:Usuario {id: 15, nombre: "Elena Costa", cantSeguidores: 260, verificado: false, fechaRegistro: "2024-02-02"}),

  (:Usuario {id: 16, nombre: "Bot_Noticias_AR", cantSeguidores: 680, verificado: false, fechaRegistro: "2024-02-10"}),
  (:Usuario {id: 17, nombre: "AutoShare_01", cantSeguidores: 540, verificado: false, fechaRegistro: "2024-02-10"}),
  (:Usuario {id: 18, nombre: "Bot_Tendencias_24", cantSeguidores: 610, verificado: false, fechaRegistro: "2024-02-11"}),

  (:Usuario {id: 19, nombre: "Ana Quiroga", cantSeguidores: 140, verificado: false, fechaRegistro: "2024-03-01"}),
  (:Usuario {id: 20, nombre: "Pablo Medina", cantSeguidores: 90, verificado: false, fechaRegistro: "2024-03-05"});

// ========================
// PUBLICACIONES (15) - compartidos muy desiguales (10 falsas / 5 verificadas)
// - 2 virales: >10.000
// - algunas medianas: 2.000-5.000
// - varias chicas: <500
// ========================
CREATE
  // FALSAS (10)
  (:Publicacion {id: 1, texto: "ALERTA: Medicos revelan que una infusion casera 'borra' la diabetes en 72 horas (lo quieren censurar)", fechaCreacion: "2024-01-15", esVerificada: false, cantCompartidos: 18500}),
  (:Publicacion {id: 2, texto: "Se filtra audio: 'se suspenden las elecciones' y ya habria un decreto listo para firmar", fechaCreacion: "2024-01-22", esVerificada: false, cantCompartidos: 12400}),
  (:Publicacion {id: 3, texto: "Nueva 'vacuna' causaria infertilidad: dicen tener documentos internos (compartilo antes de que lo borren)", fechaCreacion: "2024-02-01", esVerificada: false, cantCompartidos: 4800}),
  (:Publicacion {id: 4, texto: "App secreta permite espiar WhatsApp sin que se den cuenta: 'funciona en cualquier celular'", fechaCreacion: "2024-02-10", esVerificada: false, cantCompartidos: 3100}),
  (:Publicacion {id: 5, texto: "Urgente: candidato acusado de 'plan oculto' para confiscar ahorros, segun documento filtrado", fechaCreacion: "2024-02-15", esVerificada: false, cantCompartidos: 2600}),
  (:Publicacion {id: 6, texto: "Brote: hospital estaria ocultando casos de una 'nueva gripe' y piden no ir a guardias", fechaCreacion: "2024-02-22", esVerificada: false, cantCompartidos: 2300}),
  (:Publicacion {id: 7, texto: "Famosa actriz 'escapo del pais' por una denuncia: video editado se vuelve viral", fechaCreacion: "2024-03-02", esVerificada: false, cantCompartidos: 420}),
  (:Publicacion {id: 8, texto: "Revelan lista: 'van a subir impuestos mañana' y ya circula el borrador del anuncio", fechaCreacion: "2024-03-05", esVerificada: false, cantCompartidos: 380}),
  (:Publicacion {id: 9, texto: "Cadena viral: 'el agua con limon y sal elimina el cancer' segun un medico anonimo", fechaCreacion: "2024-03-10", esVerificada: false, cantCompartidos: 290}),
  (:Publicacion {id: 10, texto: "5G: dicen que una antena estaria 'provocando migrañas masivas' en un barrio entero", fechaCreacion: "2024-03-12", esVerificada: false, cantCompartidos: 210}),

  // VERIFICADAS (5)
  (:Publicacion {id: 11, texto: "Salud: el ministerio publica calendario oficial de vacunacion y refuerzos 2024", fechaCreacion: "2024-03-18", esVerificada: true, cantCompartidos: 3800}),
  (:Publicacion {id: 12, texto: "Economia: organismo oficial informa variacion mensual del IPC con metodologia y fuentes", fechaCreacion: "2024-03-20", esVerificada: true, cantCompartidos: 1200}),
  (:Publicacion {id: 13, texto: "Ciencia: equipo universitario publica resultados revisados sobre un nuevo tratamiento (paper)", fechaCreacion: "2024-03-23", esVerificada: true, cantCompartidos: 480}),
  (:Publicacion {id: 14, texto: "Tecnologia: empresa libera parche de seguridad critico y recomienda actualizar hoy mismo", fechaCreacion: "2024-03-28", esVerificada: true, cantCompartidos: 340}),
  (:Publicacion {id: 15, texto: "Politica: camara electoral confirma fechas, padron y recomendaciones oficiales para votar", fechaCreacion: "2024-04-02", esVerificada: true, cantCompartidos: 260});

// ========================
// RELACIONES ORIGINADA_EN y TRATA_SOBRE (coherentes con fuentes/temas)
// - Fuentes no confiables: concentran falsas
// - Fuentes confiables: SOLO verificadas
// - Distribucion de falsas por tema:
//   Salud=4, Politica=3, Tecnologia=2, Entretenimiento=1
// ========================
MATCH
  (p1:Publicacion {id: 1}), (p2:Publicacion {id: 2}), (p3:Publicacion {id: 3}), (p4:Publicacion {id: 4}), (p5:Publicacion {id: 5}),
  (p6:Publicacion {id: 6}), (p7:Publicacion {id: 7}), (p8:Publicacion {id: 8}), (p9:Publicacion {id: 9}), (p10:Publicacion {id: 10}),
  (p11:Publicacion {id: 11}), (p12:Publicacion {id: 12}), (p13:Publicacion {id: 13}), (p14:Publicacion {id: 14}), (p15:Publicacion {id: 15}),
  (f1:Fuente {id: 1}), (f2:Fuente {id: 2}), (f3:Fuente {id: 3}), (f4:Fuente {id: 4}), (f5:Fuente {id: 5}),
  (t1:Tema {id: 1}), (t2:Tema {id: 2}), (t3:Tema {id: 3}), (t4:Tema {id: 4}), (t5:Tema {id: 5}), (t6:Tema {id: 6})
CREATE
  // FALSAS -> fuentes NO confiables
  (p1)-[:ORIGINADA_EN]->(f4), (p1)-[:TRATA_SOBRE]->(t1),
  (p2)-[:ORIGINADA_EN]->(f2), (p2)-[:TRATA_SOBRE]->(t2),
  (p3)-[:ORIGINADA_EN]->(f5), (p3)-[:TRATA_SOBRE]->(t1),
  (p4)-[:ORIGINADA_EN]->(f2), (p4)-[:TRATA_SOBRE]->(t3),
  (p5)-[:ORIGINADA_EN]->(f4), (p5)-[:TRATA_SOBRE]->(t2),
  (p6)-[:ORIGINADA_EN]->(f5), (p6)-[:TRATA_SOBRE]->(t1),
  (p7)-[:ORIGINADA_EN]->(f2), (p7)-[:TRATA_SOBRE]->(t4),
  (p8)-[:ORIGINADA_EN]->(f4), (p8)-[:TRATA_SOBRE]->(t2),
  (p9)-[:ORIGINADA_EN]->(f5), (p9)-[:TRATA_SOBRE]->(t1),
  (p10)-[:ORIGINADA_EN]->(f2), (p10)-[:TRATA_SOBRE]->(t3),

  // VERIFICADAS -> fuentes CONFIABLES (solo f1/f3)
  (p11)-[:ORIGINADA_EN]->(f3), (p11)-[:TRATA_SOBRE]->(t1),
  (p12)-[:ORIGINADA_EN]->(f1), (p12)-[:TRATA_SOBRE]->(t5),
  (p13)-[:ORIGINADA_EN]->(f3), (p13)-[:TRATA_SOBRE]->(t6),
  (p14)-[:ORIGINADA_EN]->(f1), (p14)-[:TRATA_SOBRE]->(t3),
  (p15)-[:ORIGINADA_EN]->(f3), (p15)-[:TRATA_SOBRE]->(t2);

// ========================
// RELACIONES SIGUE - influencers con muchos seguidores (muchos los siguen)
// ========================
MATCH
  (u1:Usuario {id: 1}), (u2:Usuario {id: 2}), (u3:Usuario {id: 3}),
  (u4:Usuario {id: 4}), (u5:Usuario {id: 5}), (u6:Usuario {id: 6}), (u7:Usuario {id: 7}), (u8:Usuario {id: 8}),
  (u9:Usuario {id: 9}), (u10:Usuario {id: 10}), (u11:Usuario {id: 11}), (u12:Usuario {id: 12}), (u13:Usuario {id: 13}), (u14:Usuario {id: 14}), (u15:Usuario {id: 15}),
  (u16:Usuario {id: 16}), (u17:Usuario {id: 17}), (u18:Usuario {id: 18}), (u19:Usuario {id: 19}), (u20:Usuario {id: 20})
CREATE
  // Muchos siguen a influencers
  (u4)-[:SIGUE]->(u1), (u5)-[:SIGUE]->(u1), (u6)-[:SIGUE]->(u1), (u7)-[:SIGUE]->(u1), (u8)-[:SIGUE]->(u1),
  (u9)-[:SIGUE]->(u1), (u10)-[:SIGUE]->(u1), (u11)-[:SIGUE]->(u1), (u12)-[:SIGUE]->(u1), (u13)-[:SIGUE]->(u1),
  (u14)-[:SIGUE]->(u1), (u15)-[:SIGUE]->(u1), (u19)-[:SIGUE]->(u1), (u20)-[:SIGUE]->(u1),

  (u6)-[:SIGUE]->(u2), (u7)-[:SIGUE]->(u2), (u8)-[:SIGUE]->(u2), (u10)-[:SIGUE]->(u2), (u11)-[:SIGUE]->(u2),
  (u12)-[:SIGUE]->(u2), (u13)-[:SIGUE]->(u2), (u14)-[:SIGUE]->(u2), (u15)-[:SIGUE]->(u2), (u19)-[:SIGUE]->(u2),

  (u5)-[:SIGUE]->(u3), (u8)-[:SIGUE]->(u3), (u9)-[:SIGUE]->(u3), (u11)-[:SIGUE]->(u3), (u13)-[:SIGUE]->(u3),
  (u16)-[:SIGUE]->(u3), (u17)-[:SIGUE]->(u3), (u18)-[:SIGUE]->(u3),

  // Bots se siguen entre si (patron de granja)
  (u16)-[:SIGUE]->(u17), (u17)-[:SIGUE]->(u18), (u18)-[:SIGUE]->(u16);

// ========================
// RELACIONES COMPARTIO - cadenas de propagacion desiguales
// Reglas:
// - La publicacion mas viral (p1) tiene 8+ "saltos" (muchos compartidos en cadena)
// - Bots comparten p1 con diferencia de segundos
// - Verificadas (p11-p15) se propagan en cadenas cortas (2-3 compartidos)
// ========================
MATCH
  (u1:Usuario {id: 1}), (u2:Usuario {id: 2}), (u3:Usuario {id: 3}),
  (u4:Usuario {id: 4}), (u5:Usuario {id: 5}), (u6:Usuario {id: 6}), (u7:Usuario {id: 7}), (u8:Usuario {id: 8}),
  (u9:Usuario {id: 9}), (u10:Usuario {id: 10}), (u11:Usuario {id: 11}), (u12:Usuario {id: 12}), (u13:Usuario {id: 13}), (u14:Usuario {id: 14}), (u15:Usuario {id: 15}),
  (u16:Usuario {id: 16}), (u17:Usuario {id: 17}), (u18:Usuario {id: 18}), (u19:Usuario {id: 19}), (u20:Usuario {id: 20}),
  (p1:Publicacion {id: 1}), (p2:Publicacion {id: 2}), (p3:Publicacion {id: 3}), (p4:Publicacion {id: 4}), (p5:Publicacion {id: 5}),
  (p6:Publicacion {id: 6}), (p7:Publicacion {id: 7}), (p8:Publicacion {id: 8}), (p9:Publicacion {id: 9}), (p10:Publicacion {id: 10}),
  (p11:Publicacion {id: 11}), (p12:Publicacion {id: 12}), (p13:Publicacion {id: 13}), (p14:Publicacion {id: 14}), (p15:Publicacion {id: 15})
CREATE
  // --------------------------------
  // p1 (FALSA) - la mas viral: cadena larga + bots en segundos
  // --------------------------------
  (u1)-[:COMPARTIO {fecha: "2024-01-15", hora: "10:00:00", plataforma: "X"}]->(p1),
  (u16)-[:COMPARTIO {fecha: "2024-01-15", hora: "10:00:04", plataforma: "X"}]->(p1),
  (u17)-[:COMPARTIO {fecha: "2024-01-15", hora: "10:00:07", plataforma: "X"}]->(p1),
  (u18)-[:COMPARTIO {fecha: "2024-01-15", hora: "10:00:09", plataforma: "X"}]->(p1),
  (u4)-[:COMPARTIO {fecha: "2024-01-15", hora: "10:02:30", plataforma: "X"}]->(p1),
  (u5)-[:COMPARTIO {fecha: "2024-01-15", hora: "10:05:10", plataforma: "Facebook"}]->(p1),
  (u6)-[:COMPARTIO {fecha: "2024-01-15", hora: "10:09:55", plataforma: "WhatsApp"}]->(p1),
  (u7)-[:COMPARTIO {fecha: "2024-01-15", hora: "10:18:20", plataforma: "Instagram"}]->(p1),
  (u8)-[:COMPARTIO {fecha: "2024-01-15", hora: "10:29:40", plataforma: "Facebook"}]->(p1),
  (u9)-[:COMPARTIO {fecha: "2024-01-15", hora: "10:45:05", plataforma: "WhatsApp"}]->(p1),
  (u10)-[:COMPARTIO {fecha: "2024-01-15", hora: "11:08:12", plataforma: "X"}]->(p1),
  (u12)-[:COMPARTIO {fecha: "2024-01-15", hora: "11:41:33", plataforma: "Facebook"}]->(p1),

  // --------------------------------
  // p2 (FALSA) - segunda viral: cadena mediana
  // --------------------------------
  (u2)-[:COMPARTIO {fecha: "2024-01-22", hora: "09:15:00", plataforma: "Facebook"}]->(p2),
  (u16)-[:COMPARTIO {fecha: "2024-01-22", hora: "09:15:06", plataforma: "X"}]->(p2),
  (u17)-[:COMPARTIO {fecha: "2024-01-22", hora: "09:15:12", plataforma: "X"}]->(p2),
  (u18)-[:COMPARTIO {fecha: "2024-01-22", hora: "09:15:18", plataforma: "X"}]->(p2),
  (u5)-[:COMPARTIO {fecha: "2024-01-22", hora: "09:22:40", plataforma: "WhatsApp"}]->(p2),
  (u7)-[:COMPARTIO {fecha: "2024-01-22", hora: "09:35:10", plataforma: "X"}]->(p2),
  (u11)-[:COMPARTIO {fecha: "2024-01-22", hora: "10:12:05", plataforma: "Instagram"}]->(p2),

  // --------------------------------
  // p3 (FALSA) - salud, mediana
  // --------------------------------
  (u4)-[:COMPARTIO {fecha: "2024-02-01", hora: "08:05:00", plataforma: "X"}]->(p3),
  (u16)-[:COMPARTIO {fecha: "2024-02-01", hora: "08:05:05", plataforma: "X"}]->(p3),
  (u6)-[:COMPARTIO {fecha: "2024-02-01", hora: "08:22:30", plataforma: "Facebook"}]->(p3),
  (u9)-[:COMPARTIO {fecha: "2024-02-01", hora: "09:10:40", plataforma: "WhatsApp"}]->(p3),

  // p4 (FALSA) - tecnologia, mediana
  (u3)-[:COMPARTIO {fecha: "2024-02-10", hora: "19:30:00", plataforma: "X"}]->(p4),
  (u17)-[:COMPARTIO {fecha: "2024-02-10", hora: "19:30:06", plataforma: "X"}]->(p4),
  (u8)-[:COMPARTIO {fecha: "2024-02-10", hora: "19:44:21", plataforma: "Facebook"}]->(p4),
  (u12)-[:COMPARTIO {fecha: "2024-02-10", hora: "20:18:55", plataforma: "WhatsApp"}]->(p4),

  // p5 (FALSA) - politica, mediana
  (u2)-[:COMPARTIO {fecha: "2024-02-15", hora: "12:10:00", plataforma: "X"}]->(p5),
  (u18)-[:COMPARTIO {fecha: "2024-02-15", hora: "12:10:08", plataforma: "X"}]->(p5),
  (u5)-[:COMPARTIO {fecha: "2024-02-15", hora: "12:27:20", plataforma: "Facebook"}]->(p5),
  (u10)-[:COMPARTIO {fecha: "2024-02-15", hora: "13:05:42", plataforma: "WhatsApp"}]->(p5),

  // p6 (FALSA) - salud, mediana
  (u1)-[:COMPARTIO {fecha: "2024-02-22", hora: "07:40:00", plataforma: "Facebook"}]->(p6),
  (u16)-[:COMPARTIO {fecha: "2024-02-22", hora: "07:40:05", plataforma: "X"}]->(p6),
  (u7)-[:COMPARTIO {fecha: "2024-02-22", hora: "08:02:18", plataforma: "WhatsApp"}]->(p6),

  // p7 (FALSA) - entretenimiento, chica
  (u8)-[:COMPARTIO {fecha: "2024-03-02", hora: "18:30:00", plataforma: "Instagram"}]->(p7),
  (u13)-[:COMPARTIO {fecha: "2024-03-02", hora: "19:55:10", plataforma: "WhatsApp"}]->(p7),

  // p8 (FALSA) - politica, chica
  (u5)-[:COMPARTIO {fecha: "2024-03-05", hora: "08:10:00", plataforma: "Facebook"}]->(p8),
  (u17)-[:COMPARTIO {fecha: "2024-03-05", hora: "08:10:06", plataforma: "X"}]->(p8),

  // p9 (FALSA) - salud, chica
  (u12)-[:COMPARTIO {fecha: "2024-03-10", hora: "22:05:00", plataforma: "WhatsApp"}]->(p9),
  (u18)-[:COMPARTIO {fecha: "2024-03-10", hora: "22:05:08", plataforma: "X"}]->(p9),

  // p10 (FALSA) - tecnologia, chica
  (u6)-[:COMPARTIO {fecha: "2024-03-12", hora: "06:55:00", plataforma: "X"}]->(p10),
  (u16)-[:COMPARTIO {fecha: "2024-03-12", hora: "06:55:07", plataforma: "X"}]->(p10),

  // --------------------------------
  // VERIFICADAS - cadenas cortas (2-3 compartidos, mas lentas)
  // --------------------------------
  (u3)-[:COMPARTIO {fecha: "2024-03-18", hora: "09:00:00", plataforma: "X"}]->(p11),
  (u5)-[:COMPARTIO {fecha: "2024-03-18", hora: "11:20:10", plataforma: "Facebook"}]->(p11),
  (u9)-[:COMPARTIO {fecha: "2024-03-18", hora: "16:05:30", plataforma: "WhatsApp"}]->(p11),

  (u2)-[:COMPARTIO {fecha: "2024-03-20", hora: "10:10:00", plataforma: "X"}]->(p12),
  (u4)-[:COMPARTIO {fecha: "2024-03-20", hora: "14:55:12", plataforma: "LinkedIn"}]->(p12),

  (u1)-[:COMPARTIO {fecha: "2024-03-23", hora: "13:40:00", plataforma: "X"}]->(p13),
  (u6)-[:COMPARTIO {fecha: "2024-03-23", hora: "18:22:18", plataforma: "Facebook"}]->(p13),

  (u5)-[:COMPARTIO {fecha: "2024-03-28", hora: "08:30:00", plataforma: "LinkedIn"}]->(p14),
  (u11)-[:COMPARTIO {fecha: "2024-03-28", hora: "12:10:45", plataforma: "X"}]->(p14),

  (u3)-[:COMPARTIO {fecha: "2024-04-02", hora: "09:10:00", plataforma: "Facebook"}]->(p15),
  (u7)-[:COMPARTIO {fecha: "2024-04-02", hora: "15:45:05", plataforma: "WhatsApp"}]->(p15);

// ========================
// RESUMEN DE LOS DATOS
// ========================
// - 66.7% de las publicaciones son falsas (10 de 15)
// - El tema con mas desinformacion es Salud (4 publicaciones falsas)
// - La publicacion mas viral tiene 18500 compartidos y 12 eventos de compartido (cadena larga)
// - Los bots Bot_Noticias_AR y AutoShare_01 comparten en menos de 10 segundos
// - Las noticias verificadas se propagan aprox. 3 veces mas lento (horas) que las falsas virales (segundos/minutos)
