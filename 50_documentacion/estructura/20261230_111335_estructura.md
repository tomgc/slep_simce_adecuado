# Estructura actual — slep_simce_adecuado

- **Raiz:** `C:/GitHub/slep_simce_adecuado`
- **Fecha:** 2026-12-30 11:13:35
- **Totales:** 79 carpetas, 443 archivos
- **Nota:** todos los datos son publicos (Agencia de Calidad) y se versionan en el repo.

## Arbol

```
slep_simce_adecuado/
├── 10_utils/
│   ├── fuentes/
│   │   ├── gobCL_Bold.otf  (43.7K)
│   │   └── gobCL_Regular.otf  (35.7K)
│   ├── 10_alertas.R  (21.7K)
│   ├── 10_configuracion.R  (5.05K)
│   ├── 10_html.R  (11.9K)
│   ├── 10_leer_canonico.R  (8.92K)
│   ├── 10_locale.R  (11.5K)
│   ├── 10_postergaciones.R  (6.73K)
│   ├── 10_utils.R  (12.7K)
│   ├── 10_validar_portabilidad.R  (16.4K)
│   ├── babel.min.js  (2.99M)
│   ├── d3.min.js  (273K)
│   ├── pako.min.js  (45.8K)
│   ├── react-dom.production.min.js  (129K)
│   └── react.production.min.js  (10.5K)
├── 20_insumos/
│   ├── auxiliares/
│   │   ├── prototipo_design/
│   │   │   ├── app.jsx  (13.5K)
│   │   │   ├── charts.jsx  (11.9K)
│   │   │   ├── colors_and_type.css  (8.31K)
│   │   │   ├── data.js  (4.48K)
│   │   │   ├── main.jsx  (10.3K)
│   │   │   ├── motor_simce.html  (1.42K)
│   │   │   ├── styles.css  (27.7K)
│   │   │   ├── table.jsx  (7.22K)
│   │   │   └── tweaks-panel.jsx  (23.3K)
│   │   ├── .gitkeep  (0)
│   │   ├── 20261126_directorio_slep_total_comuna.xlsx  (60.4K)
│   │   ├── 20261229_postergaciones_traspaso_slep.csv  (2.69K)
│   │   ├── anexo_indicadores_simce.xlsx  (81.1K)
│   │   ├── caracterizacion_establecimientos.xlsx  (16.5K)
│   │   ├── diccionario_territorios.xlsx  (16.8K)
│   │   ├── dim_slep_comunas.csv  (51.3K)
│   │   ├── glosas_directorio_oficial_ee.pdf  (457K)
│   │   ├── glosas_simce_consolidado_simce.xlsx  (59.4K)
│   │   ├── glosas_simce_resumen_cambios_simce_rbd_2014_2025.csv  (844)
│   │   └── glosas_simce_tabla_comparativa_simce_rbd_2014_2025.csv  (17.9K)
│   └── simce/
│       ├── 2m/
│       │   ├── .gitkeep  (0)
│       │   ├── simce2m2014_rbd_final.xlsx  (745K)
│       │   ├── simce2m2015_rbd_final.xlsx  (674K)
│       │   ├── simce2m2016_rbd_final.xlsx  (703K)
│       │   ├── simce2m2017_rbd_final.xlsx  (711K)
│       │   ├── simce2m2018_rbd_final.xlsx  (543K)
│       │   ├── simce2m2022_rbd_final.xlsx  (587K)
│       │   ├── simce2m2023_rbd_final.xlsx  (509K)
│       │   ├── simce2m2024_rbd_final.xlsx  (509K)
│       │   └── simce2m2025_rbd_final.xlsx  (528K)
│       └── 4b/
│           ├── .gitkeep  (0)
│           ├── simce4b2014_rbd_final.xlsx  (1.97M)
│           ├── simce4b2015_rbd_final.xlsx  (1.39M)
│           ├── simce4b2016_rbd_final.xlsx  (1.38M)
│           ├── simce4b2017_rbd_final.xlsx  (1.31M)
│           ├── simce4b2018_rbd_final.xlsx  (1.08M)
│           ├── simce4b2022_rbd_final.xlsx  (1.34M)
│           ├── simce4b2023_rbd_final.xlsx  (1.11M)
│           ├── simce4b2024_rbd_final.xlsx  (1.09M)
│           └── simce4b2025_rbd_final.xlsx  (1.05M)
├── 30_procesamiento/
│   ├── 30_construir_auxiliares.R  (17.2K)
│   ├── 31_leer_normalizar.R  (21.1K)
│   ├── 32_agregar_comunal.R  (8.59K)
│   ├── 33_fragmento_sitio.html  (6.53K)
│   ├── 33_generar_html.R  (24.6K)
│   ├── 33_motor_template.html  (295K)
│   ├── 33_verificar_motor.R  (81.5K)
│   ├── 34_historico_pct_adecuado_costa_central.R  (6.19K)
│   ├── 36_funciones_trayectorias.R  (39.5K)
│   ├── 36_generar_trayectorias.R  (8.54K)
│   ├── 36_trayectorias_template.html  (80K)
│   └── 36_verificar_trayectorias.R  (75.1K)
├── 40_salidas/
│   ├── intermedios/
│   │   ├── .gitkeep  (0)
│   │   ├── comunas_chile.parquet  (7.16K)
│   │   ├── establecimientos_chile.parquet  (262K)
│   │   ├── simce_comunal.parquet  (1.02M)
│   │   ├── simce_rbd.parquet  (2.05M)
│   │   ├── slep_cc_establecimientos.parquet  (5.68K)
│   │   └── sleps_chile.parquet  (74.5K)
│   ├── historico_pct_adecuado_costa_central.xlsx  (12K)
│   ├── motor_comparacion.html  (3.14M)
│   └── trayectorias_traspasos.html  (2.12M)
├── 50_documentacion/
│   ├── activa/
│   │   ├── decisiones/
│   │   │   ├── 20260611_decision_color_por_nivel.md  (3.02K)
│   │   │   ├── 20260611_decision_licencia_apache.md  (3.17K)
│   │   │   ├── 20260611_decision_nombres_establecimientos.md  (1.85K)
│   │   │   ├── 20260611_decision_repo_publico.md  (1.32K)
│   │   │   ├── 20260620_decision_celda_unico_establecimiento.md  (3.77K)
│   │   │   ├── 20260622_decision_cumplimiento_ley_21719.md  (5.35K)
│   │   │   ├── 20260923_decision_transpilacion_en_build.md  (1.69K)
│   │   │   ├── 20260924_decision_datos_vista_trayectorias.md  (2.91K)
│   │   │   ├── 20260924_decision_referente_traspasos.md  (11.7K)
│   │   │   ├── 20260924_decision_regla_filas_y_publicacion_trayectorias.md  (5.73K)
│   │   │   ├── 20260925_decision_cierre_pendientes_v34.md  (12.5K)
│   │   │   ├── 20261109_decision_inclusion_resultados_simbologia.md  (5.5K)
│   │   │   ├── 20261216_decision_directorio_slep_y_olas.md  (6.5K)
│   │   │   ├── 20261217_decision_simbologia_2014.md  (4.03K)
│   │   │   ├── 20261218_decision_avances_y_alertas.md  (6.16K)
│   │   │   ├── 20261229_decision_directorio_canonico.md  (3.55K)
│   │   │   ├── 20261229_decision_postergaciones_traspaso.md  (5.06K)
│   │   │   └── 20261230_decision_anio_en_curso_2027.md  (2.57K)
│   │   ├── .gitkeep  (0)
│   │   ├── 50_datos_versionados_autorizados.md  (10.2K)
│   │   ├── 50_diseno_ramas_deteccion.md  (15.4K)
│   │   ├── 50_excepciones_estructura.md  (1.4K)
│   │   ├── 50_locale_utf8.md  (5.77K)
│   │   ├── 50_ordenacion_repositorio.md  (4.51K)
│   │   ├── 50_revision_safari_trayectorias.md  (4.03K)
│   │   ├── 50_triaje_auditorias.md  (17K)
│   │   ├── backlog_acumulativo.md  (82.2K)
│   │   ├── documentacion_tecnica_v1.md  (139K)
│   │   ├── ESTADO.md  (1.11K)
│   │   ├── gobernanza_datos.md  (7.6K)
│   │   ├── guia_uso_v1.md  (36.1K)
│   │   ├── informe_auditoria_prelanzamiento.md  (10.6K)
│   │   ├── manifiesto_insumos.md  (8.19K)
│   │   ├── POLITICA_PROYECTO.md  (77.7K)
│   │   ├── publicacion_github_pages.md  (5.11K)
│   │   ├── referencia_glosas_simce.md  (9.7K)
│   │   ├── resena_slep_simce_adecuado.md  (1.4K)
│   │   └── SETTINGS_Y_PROMPTS_OPERACIONALES.md  (159K)
│   ├── andamios/
│   │   ├── logs/
│   │   │   ├── 20260829_rescate_rotulos_y_precedente_c3_log_reanudacion.md  (15.7K)
│   │   │   ├── 20260911_sesion30_errores_asistente.md  (5.01K)
│   │   │   ├── 20260923_sesion31_errores_asistente.md  (8.04K)
│   │   │   ├── 20260923_sesion32_errores_asistente.md  (5.54K)
│   │   │   ├── 20260924_sesion33_errores_asistente.md  (3.37K)
│   │   │   ├── 20260924_sesion34_errores_asistente.md  (2.68K)
│   │   │   ├── 20260924_sesion35_errores_asistente.md  (27.8K)
│   │   │   └── cierres_log.md  (83.1K)
│   │   ├── 20260909_plan_spinoff_trayectoria_traspasos.md  (6.22K)
│   │   ├── 20260911_brief_diseno_spinoff.md  (14.4K)
│   │   ├── 20260911_filas_anomalas_simce_rbd.xlsx  (198K)
│   │   ├── 20260917_instruccion_spinoff_trayectorias.md  (9.1K)
│   │   ├── 20260924_contexto_referente_trayectorias.html  (18.1K)
│   │   ├── 20261230_errores_asistente_sesion39.md  (5.35K)
│   │   ├── 20261230_pendientes_sesion39.md  (5.46K)
│   │   ├── mockup_trayectoria_traspasos.html  (1.6M)
│   │   ├── paquete_cierre_v39.md  (35.5K)
│   │   └── verificar_trayectorias.R  (6.25K)
│   ├── auditorias_externas/
│   │   ├── 202611/
│   │   │   └── 20261119_154943_auditoria.md  (34.3K)
│   │   └── 202612/
│   │       └── 20261201_122326_auditoria.md  (35.7K)
│   ├── encargos/
│   │   ├── 202611/
│   │   │   ├── 20261109_documentacion_s36/
│   │   │   │   ├── anexos/
│   │   │   │   │   ├── 50_insumo_decision_cierre_v34.md.txt  (12.5K)
│   │   │   │   │   ├── 50_insumo_decision_referente.md.txt  (11.7K)
│   │   │   │   │   ├── 50_insumo_publicacion.md.txt  (5.11K)
│   │   │   │   │   ├── 50_insumo_readme.md.txt  (18.1K)
│   │   │   │   │   └── 50_R_inventario.txt  (1.2K)
│   │   │   │   ├── 50_encargo.md  (22.5K)
│   │   │   │   └── 50_log.md  (20.5K)
│   │   │   ├── 20261109_inclusion_resultados_simbologia/
│   │   │   │   ├── anexos/
│   │   │   │   │   ├── 50_insumo_decision_d36_1.md.txt  (5.5K)
│   │   │   │   │   ├── 50_insumo_errores_s36.md.txt  (5.25K)
│   │   │   │   │   ├── 50_R_inventario.txt  (2.36K)
│   │   │   │   │   ├── 50_sonda_json.R  (1.93K)
│   │   │   │   │   └── 50_sonda_simbologia.R  (2.82K)
│   │   │   │   ├── 50_encargo.md  (58K)
│   │   │   │   └── 50_log.md  (45.5K)
│   │   │   ├── 20261109_mapa_hashes/
│   │   │   │   ├── anexos/
│   │   │   │   │   ├── 50_mapa_hashes.md  (29.6K)
│   │   │   │   │   └── 50_R_inventario.txt  (1.29K)
│   │   │   │   ├── 50_encargo.md  (27.6K)
│   │   │   │   └── 50_log.md  (24.3K)
│   │   │   ├── 20261109_ordenacion_estructura/
│   │   │   │   ├── anexos/
│   │   │   │   │   ├── 50_insumo_excepciones.md.txt  (980)
│   │   │   │   │   └── 50_R_inventario.txt  (1.75K)
│   │   │   │   ├── 50_encargo.md  (24.6K)
│   │   │   │   └── 50_log.md  (27K)
│   │   │   ├── 20261111_modal_simbologia_sin_directorio/
│   │   │   │   ├── anexos/
│   │   │   │   │   ├── 50_R_inventario.txt  (2.1K)
│   │   │   │   │   ├── 50_sonda_catalogo.R  (1.78K)
│   │   │   │   │   ├── 50_sonda_catalogo_alt.R  (1.34K)
│   │   │   │   │   └── 50_sonda_json_igual.R  (1.33K)
│   │   │   │   ├── 50_encargo.md  (44K)
│   │   │   │   └── 50_log.md  (41.2K)
│   │   │   ├── 20261111_pie_y_publicacion/
│   │   │   │   ├── anexos/
│   │   │   │   │   └── 50_R_inventario.txt  (2.37K)
│   │   │   │   ├── 50_encargo.md  (35.8K)
│   │   │   │   └── 50_log.md  (45.3K)
│   │   │   └── 20261111_pie_y_publicacion_reemision/
│   │   │       ├── anexos/
│   │   │       │   └── 50_R_inventario.txt  (2.58K)
│   │   │       ├── 50_encargo.md  (37.3K)
│   │   │       └── 50_log.md  (49.2K)
│   │   ├── 202612/
│   │   │   ├── 20261216_olas_directorio/
│   │   │   │   ├── anexos/
│   │   │   │   │   ├── 50_0_entorno.txt  (416)
│   │   │   │   │   ├── 50_0_entorno_esperado.txt  (176)
│   │   │   │   │   ├── 50_R_inventario.txt  (2.01K)
│   │   │   │   │   ├── 50_sonda_motor_igual.R  (1.56K)
│   │   │   │   │   ├── 50_sonda_olas.R  (3.55K)
│   │   │   │   │   ├── 50_sonda_vista.R  (1.71K)
│   │   │   │   │   ├── 50_T1_parche.txt  (43.1K)
│   │   │   │   │   └── 50_T2_parche.txt  (10.7K)
│   │   │   │   ├── 50_encargo.md  (74.7K)
│   │   │   │   ├── 50_evaluacion.md  (2.51K)
│   │   │   │   └── 50_log.md  (51.6K)
│   │   │   ├── 20261216_slep_2027_filtro/
│   │   │   │   ├── anexos/
│   │   │   │   │   ├── 50_0_entorno.txt  (416)
│   │   │   │   │   ├── 50_0_entorno_esperado.txt  (176)
│   │   │   │   │   ├── 50_R_inventario.txt  (2.33K)
│   │   │   │   │   ├── 50_sonda_motor.R  (2.15K)
│   │   │   │   │   ├── 50_sonda_rut.R  (1.38K)
│   │   │   │   │   ├── 50_sonda_sleps.R  (1.89K)
│   │   │   │   │   └── 50_sonda_sleps_alt.R  (838)
│   │   │   │   ├── 50_encargo.md  (70.5K)
│   │   │   │   ├── 50_evaluacion.md  (3.26K)
│   │   │   │   └── 50_log.md  (53.1K)
│   │   │   ├── 20261218_avances_y_alertas/
│   │   │   │   ├── anexos/
│   │   │   │   │   ├── 50_0_entorno.txt  (416)
│   │   │   │   │   ├── 50_0_entorno_esperado.txt  (176)
│   │   │   │   │   ├── 50_R_inventario.txt  (1.83K)
│   │   │   │   │   ├── 50_sonda_alertas.R  (5.35K)
│   │   │   │   │   ├── 50_sonda_motor_bloques.R  (1.91K)
│   │   │   │   │   ├── 50_T1_parche.txt  (101K)
│   │   │   │   │   └── 50_T2_parche.txt  (4.45K)
│   │   │   │   ├── 50_encargo.md  (73.8K)
│   │   │   │   ├── 50_evaluacion.md  (4.59K)
│   │   │   │   └── 50_log.md  (46K)
│   │   │   ├── 20261218_simbologia_2014/
│   │   │   │   ├── anexos/
│   │   │   │   │   ├── 50_0_entorno.txt  (416)
│   │   │   │   │   ├── 50_0_entorno_esperado.txt  (176)
│   │   │   │   │   ├── 50_R_inventario.txt  (2.76K)
│   │   │   │   │   ├── 50_sonda_marcas.R  (2.98K)
│   │   │   │   │   ├── 50_sonda_motor_simb.R  (2.56K)
│   │   │   │   │   ├── 50_sonda_rbd_simb.R  (2.13K)
│   │   │   │   │   ├── 50_T1_parche.txt  (23.9K)
│   │   │   │   │   └── 50_T2_parche.txt  (1.92K)
│   │   │   │   ├── 50_encargo.md  (71.4K)
│   │   │   │   ├── 50_evaluacion.md  (3.46K)
│   │   │   │   └── 50_log.md  (54.7K)
│   │   │   ├── 20261222_documentacion_g1_v1/
│   │   │   │   ├── anexos/
│   │   │   │   │   ├── 50_0_base.txt  (41)
│   │   │   │   │   ├── 50_0_entorno.txt  (401)
│   │   │   │   │   ├── 50_0_entorno_esperado.txt  (338)
│   │   │   │   │   ├── 50_crear_log.sh  (814)
│   │   │   │   │   ├── 50_ficha_arranque.md  (619)
│   │   │   │   │   ├── 50_g1.sh  (989)
│   │   │   │   │   ├── 50_log_plantilla.md  (2.36K)
│   │   │   │   │   ├── 50_medir.sh  (3.06K)
│   │   │   │   │   ├── 50_medir_001.txt  (7.35K)
│   │   │   │   │   ├── 50_r_inventario.txt  (2.98K)
│   │   │   │   │   ├── 50_rederivar.sh  (1.88K)
│   │   │   │   │   ├── 50_sonda_fuentes.sh  (1.08K)
│   │   │   │   │   ├── 50_sonda_g1.R  (27.5K)
│   │   │   │   │   ├── 50_sonda_insumos.sh  (2.45K)
│   │   │   │   │   ├── 50_sonda_invariantes.sh  (2.37K)
│   │   │   │   │   ├── 50_sonda_partida.sh  (1.66K)
│   │   │   │   │   ├── 50_sonda_privacidad.sh  (2.68K)
│   │   │   │   │   ├── 50_t1_inventario_fuentes.md  (18.2K)
│   │   │   │   │   ├── 50_t2_citados.md  (5.83K)
│   │   │   │   │   ├── 50_t2_libro_decisiones.md  (18.9K)
│   │   │   │   │   ├── 50_t3_etapas_hitos.md  (10.6K)
│   │   │   │   │   ├── 50_t3_fechas.md  (2.78K)
│   │   │   │   │   ├── 50_t3_tabla_sesiones.md  (4.89K)
│   │   │   │   │   ├── 50_t4_esquema_guia.md  (11K)
│   │   │   │   │   ├── 50_t4_esquema_tecnico.md  (13.3K)
│   │   │   │   │   ├── 50_utilidad.sh  (1.12K)
│   │   │   │   │   └── 50_verificar_log.sh  (1.12K)
│   │   │   │   ├── 50_encargo.md  (76.2K)
│   │   │   │   ├── 50_evaluacion.md  (3.22K)
│   │   │   │   └── 50_log.md  (57.5K)
│   │   │   ├── 20261222_documentacion_g2_v1/
│   │   │   │   ├── anexos/
│   │   │   │   │   ├── 50_0_base.txt  (41)
│   │   │   │   │   ├── 50_0_entorno.txt  (401)
│   │   │   │   │   ├── 50_0_entorno_esperado.txt  (344)
│   │   │   │   │   ├── 50_contrato_verificador.md  (3.93K)
│   │   │   │   │   ├── 50_crear_log.sh  (814)
│   │   │   │   │   ├── 50_fuentes.txt  (5.02K)
│   │   │   │   │   ├── 50_g2.sh  (1.13K)
│   │   │   │   │   ├── 50_log_plantilla.md  (2.64K)
│   │   │   │   │   ├── 50_medir.sh  (3.06K)
│   │   │   │   │   ├── 50_r_inventario.txt  (4.51K)
│   │   │   │   │   ├── 50_rederivar.sh  (1.76K)
│   │   │   │   │   ├── 50_sonda_g2.R  (51.4K)
│   │   │   │   │   ├── 50_sonda_insumos.sh  (3.43K)
│   │   │   │   │   ├── 50_sonda_invariantes.sh  (3.55K)
│   │   │   │   │   ├── 50_sonda_partida.sh  (2.21K)
│   │   │   │   │   ├── 50_sonda_privacidad.sh  (3.22K)
│   │   │   │   │   ├── 50_t1_fichas_codigo.md  (48.3K)
│   │   │   │   │   ├── 50_t1_fichas_decisiones.md  (30.8K)
│   │   │   │   │   ├── 50_t1_fichas_registros.md  (25.7K)
│   │   │   │   │   ├── 50_t4_respaldo_guia.md  (23.1K)
│   │   │   │   │   ├── 50_t4_respaldo_tecnico.md  (213K)
│   │   │   │   │   ├── 50_t4_vacios.md  (5.9K)
│   │   │   │   │   ├── 50_t5_verificacion.md  (11.8K)
│   │   │   │   │   ├── 50_t6_gobernanza.md  (3.85K)
│   │   │   │   │   ├── 50_t7_manifiesto_guia.md  (1.16K)
│   │   │   │   │   ├── 50_t7_manifiesto_tecnico.md  (6.22K)
│   │   │   │   │   ├── 50_utilidad.sh  (1.76K)
│   │   │   │   │   └── 50_verificar_log.sh  (1.12K)
│   │   │   │   ├── 50_aprobacion_guia.md  (3.84K)
│   │   │   │   ├── 50_encargo.md  (96.4K)
│   │   │   │   ├── 50_evaluacion.md  (4.43K)
│   │   │   │   ├── 50_guia_corregida.md  (36.6K)
│   │   │   │   ├── 50_log.md  (75.4K)
│   │   │   │   └── 50_revision_equipo.md  (6.73K)
│   │   │   ├── 20261229_directorio_canonico/
│   │   │   │   ├── anexos/
│   │   │   │   │   ├── 50_0_entorno_esperado.txt  (176)
│   │   │   │   │   ├── 50_md5_anexos.txt  (409)
│   │   │   │   │   ├── 50_pasos.sh  (7.28K)
│   │   │   │   │   ├── 50_sonda_directorio.R  (2.81K)
│   │   │   │   │   ├── 50_sonda_salidas.R  (2.27K)
│   │   │   │   │   ├── 50_T1_blobs.txt  (301)
│   │   │   │   │   ├── 50_T1_parche.txt  (20.1K)
│   │   │   │   │   ├── 50_T2_blobs.txt  (774)
│   │   │   │   │   └── 50_T2_parche.txt  (45K)
│   │   │   │   ├── 50_encargo.md  (15.1K)
│   │   │   │   ├── 50_evaluacion.md  (1.45K)
│   │   │   │   └── 50_log.md  (18.3K)
│   │   │   └── 20261230_postergaciones_traspaso/
│   │   │       ├── anexos/
│   │   │       │   ├── 50_0_entorno_esperado.txt  (176)
│   │   │       │   ├── 50_huella.R  (795)
│   │   │       │   ├── 50_md5_anexos.txt  (498)
│   │   │       │   ├── 50_pasos.sh  (8.57K)
│   │   │       │   ├── 50_sonda_cambios.R  (3.5K)
│   │   │       │   ├── 50_T1_blobs.txt  (747)
│   │   │       │   ├── 50_T1_parche.txt  (39.4K)
│   │   │       │   ├── 50_T2_blobs.txt  (673)
│   │   │       │   ├── 50_T2_parche.txt  (45.6K)
│   │   │       │   ├── 50_T3_blobs.txt  (234)
│   │   │       │   └── 50_T3_parche.txt  (3.14K)
│   │   │       ├── 50_encargo.md  (17.6K)
│   │   │       ├── 50_evaluacion.md  (2.58K)
│   │   │       └── 50_log.md  (21.6K)
│   │   ├── historico/
│   │   │   ├── 202606/
│   │   │   │   ├── activa/
│   │   │   │   │   └── encargos/
│   │   │   │   │       ├── encargo_auditoria_slep_simce_adecuado.md  (9.39K)
│   │   │   │   │       └── encargo_claude_code_simce_suite_standalone.md  (10.5K)
│   │   │   │   └── andamios/
│   │   │   │       └── logs/
│   │   │   │           ├── 20260620_cotejo_marcas_suite_log.md  (6.69K)
│   │   │   │           ├── 20260620_reconstruccion_backlog_log.md  (9.44K)
│   │   │   │           ├── 20260622_anexo_delta_s20_backlog_log.md  (4.71K)
│   │   │   │           ├── 20260622_auditoria_ley21719_log.md  (8.43K)
│   │   │   │           └── 20260622_suite_standalone_simce_log.md  (5.48K)
│   │   │   ├── 202607/
│   │   │   │   ├── activa/
│   │   │   │   │   └── encargos/
│   │   │   │   │       └── encargo_renombrar_entidad_territorio.md  (11.2K)
│   │   │   │   └── andamios/
│   │   │   │       └── logs/
│   │   │   │           └── 20260701_renombrar_entidad_territorio_log.md  (7.02K)
│   │   │   ├── 202608/
│   │   │   │   ├── activa/
│   │   │   │   │   └── encargos/
│   │   │   │   │       ├── encargo_correcciones_d1_d3.md  (13.7K)
│   │   │   │   │       ├── encargo_deuda_tipografica_svg_y_codigo_muerto.md  (10.7K)
│   │   │   │   │       ├── encargo_entorno_y_suite_standalone.md  (9.04K)
│   │   │   │   │       ├── encargo_homogeneidad_y_quinto_territorio.md  (13.7K)
│   │   │   │   │       ├── encargo_normalizar_backlog_politica10.md  (14.1K)
│   │   │   │   │       ├── encargo_ordenacion_repositorio.md  (10.1K)
│   │   │   │   │       ├── encargo_pendientes_inmediatos_s29.md  (29.1K)
│   │   │   │   │       ├── encargo_rescate_rotulos_y_precedente_c3.md  (14.3K)
│   │   │   │   │       └── encargo_verificacion_dudas_s29.md  (18.6K)
│   │   │   │   └── andamios/
│   │   │   │       └── logs/
│   │   │   │           ├── 20260826_homogeneidad_y_quinto_territorio_log.md  (11.2K)
│   │   │   │           ├── 20260827_correcciones_d1_d3_log.md  (29.4K)
│   │   │   │           ├── 20260827_entorno_y_suite_standalone_log.md  (29K)
│   │   │   │           ├── 20260827_medicion_panorama_territorial_log.md  (65.1K)
│   │   │   │           ├── 20260827_ordenacion_repositorio_log.md  (25.5K)
│   │   │   │           ├── 20260827_tipografia_svg_y_codigo_muerto_log.md  (23.3K)
│   │   │   │           ├── 20260828_normalizacion_backlog_log.md  (21.6K)
│   │   │   │           ├── 20260829_pendientes_inmediatos_s29_log.md  (31K)
│   │   │   │           ├── 20260829_rescate_rotulos_y_precedente_c3_log.md  (26.6K)
│   │   │   │           └── 20260829_verificacion_dudas_s29_log.md  (32.1K)
│   │   │   ├── 202609/
│   │   │   │   ├── activa/
│   │   │   │   │   └── encargos/
│   │   │   │   │       ├── encargo_bateria_familias_s35i.md  (27.2K)
│   │   │   │   │       ├── encargo_documentacion_s35p.md  (19.3K)
│   │   │   │   │       ├── encargo_ejecucion_decisiones_s35k.md  (25.8K)
│   │   │   │   │       ├── encargo_enlaces_renviron_s35q.md  (17.3K)
│   │   │   │   │       ├── encargo_memos_y_rutas_no_ejercidas.md  (14.6K)
│   │   │   │   │       ├── encargo_pantallas_angostas_s35h.md  (30.5K)
│   │   │   │   │       ├── encargo_pendientes_s35.md  (52.6K)
│   │   │   │   │       ├── encargo_pendientes_s35b.md  (39.5K)
│   │   │   │   │       ├── encargo_pendientes_s35c.md  (33.3K)
│   │   │   │   │       ├── encargo_ramas_bloqueos_s35j.md  (20.4K)
│   │   │   │   │       ├── encargo_readme_s35o.md  (16K)
│   │   │   │   │       ├── encargo_retiro_cdn_v8.md  (17.2K)
│   │   │   │   │       ├── encargo_retiro_cdn_v8_adenda.md  (3.44K)
│   │   │   │   │       ├── encargo_riesgos_s35d.md  (24.8K)
│   │   │   │   │       ├── encargo_simce2025_final.md  (12.1K)
│   │   │   │   │       ├── encargo_suite_s35n.md  (20.6K)
│   │   │   │   │       ├── encargo_supports_cohortes_s35g.md  (23K)
│   │   │   │   │       ├── encargo_textos_anios_s35m.md  (17.6K)
│   │   │   │   │       ├── encargo_tooltip_centrado_s35f.md  (22.6K)
│   │   │   │   │       ├── encargo_traslado_trayectorias.md  (14.4K)
│   │   │   │   │       ├── encargo_traslado_trayectorias_adenda.md  (6.02K)
│   │   │   │   │       ├── encargo_traslado_trayectorias_reanudacion.md  (6.14K)
│   │   │   │   │       └── encargo_verificaciones_s35l.md  (29.7K)
│   │   │   │   └── andamios/
│   │   │   │       └── logs/
│   │   │   │           ├── 20260711_contrato_contexto_simce_log.md  (12.5K)
│   │   │   │           ├── 20260829_memos_y_rutas_no_ejercidas_log.md  (29.2K)
│   │   │   │           ├── 20260923_retiro_cdn_v8_adenda_log.md  (48.9K)
│   │   │   │           ├── 20260923_retiro_cdn_v8_log.md  (86.2K)
│   │   │   │           ├── 20260923_simce2025_final_log.md  (81.1K)
│   │   │   │           ├── 20260923_traslado_trayectorias_adenda_log.md  (53.7K)
│   │   │   │           ├── 20260923_traslado_trayectorias_log.md  (106K)
│   │   │   │           ├── 20260923_traslado_trayectorias_reanudacion_log.md  (86.1K)
│   │   │   │           ├── 20260924_pendientes_s35_log.md  (90.1K)
│   │   │   │           ├── 20260925_pantallas_angostas_s35h_log.md  (96.3K)
│   │   │   │           ├── 20260925_pendientes_s35b_log.md  (105K)
│   │   │   │           ├── 20260925_pendientes_s35c_log.md  (84.4K)
│   │   │   │           ├── 20260925_riesgos_s35d_log.md  (69.7K)
│   │   │   │           ├── 20260925_supports_cohortes_s35g_log.md  (66.6K)
│   │   │   │           ├── 20260925_tooltip_centrado_s35f_log.md  (66.2K)
│   │   │   │           ├── 20260926_bateria_familias_s35i_log.md  (84.3K)
│   │   │   │           ├── 20260926_documentacion_s35p_log.md  (84.7K)
│   │   │   │           ├── 20260926_ejecucion_decisiones_s35k_log.md  (73.8K)
│   │   │   │           ├── 20260926_enlaces_renviron_s35q_log.md  (74.2K)
│   │   │   │           ├── 20260926_ramas_bloqueos_s35j_log.md  (72.6K)
│   │   │   │           ├── 20260926_readme_s35o_log.md  (71.2K)
│   │   │   │           ├── 20260926_suite_s35n_log.md  (81.5K)
│   │   │   │           ├── 20260926_textos_anios_s35m_log.md  (62.9K)
│   │   │   │           ├── 20260926_verificaciones_s35l_log.md  (19K)
│   │   │   │           └── 20260926_verificaciones_s35l2_log.md  (94.5K)
│   │   │   └── 50_migracion_rutas.md  (15K)
│   │   └── 50_indice_encargos.md  (8.19K)
│   ├── estructura/
│   │   ├── 20261218_150608_estructura.md  (25.3K)
│   │   ├── 20261218_150608_estructura.txt  (25.4K)
│   │   ├── 20261229_170028_estructura.md  (29.8K)
│   │   ├── 20261229_170028_estructura.txt  (29.9K)
│   │   ├── estructura_actual.md  (29.8K)
│   │   └── estructura_actual.txt  (29.9K)
│   ├── suite/
│   │   ├── arquitectura_general_slep_simce_adecuado_standalone.html  (444K)
│   │   ├── arquitectura_slep_simce_adecuado_standalone.html  (450K)
│   │   ├── documentacion_general_slep_simce_adecuado_standalone.html  (435K)
│   │   ├── documentacion_proyecto_slep_simce_adecuado_standalone.html  (442K)
│   │   ├── documentar.R  (59.8K)
│   │   └── suite_estilos.css  (21.7K)
│   └── traspasos/
│       ├── archivo/
│       │   ├── traspaso_cierre_v01.md  (17.8K)
│       │   ├── traspaso_cierre_v02.md  (30.9K)
│       │   ├── traspaso_cierre_v03.md  (26.7K)
│       │   ├── traspaso_cierre_v04.md  (23.1K)
│       │   ├── traspaso_cierre_v05.md  (19.3K)
│       │   ├── traspaso_cierre_v06.md  (16.6K)
│       │   ├── traspaso_cierre_v07.md  (13.5K)
│       │   ├── traspaso_cierre_v08.md  (15K)
│       │   ├── traspaso_cierre_v09.md  (27.8K)
│       │   ├── traspaso_cierre_v10.md  (28.2K)
│       │   ├── traspaso_cierre_v11.md  (28.1K)
│       │   ├── traspaso_cierre_v12.md  (14.1K)
│       │   ├── traspaso_cierre_v13.md  (16.4K)
│       │   ├── traspaso_cierre_v14.md  (17.4K)
│       │   ├── traspaso_cierre_v15.md  (16.4K)
│       │   ├── traspaso_cierre_v16.md  (15.6K)
│       │   ├── traspaso_cierre_v17.md  (19.8K)
│       │   ├── traspaso_cierre_v18.md  (11.5K)
│       │   ├── traspaso_cierre_v19.md  (16.3K)
│       │   ├── traspaso_cierre_v20.md  (18.4K)
│       │   ├── traspaso_cierre_v21.md  (19.1K)
│       │   ├── traspaso_cierre_v22.md  (16.4K)
│       │   ├── traspaso_cierre_v23.md  (20.1K)
│       │   ├── traspaso_cierre_v24.md  (10.6K)
│       │   ├── traspaso_cierre_v25.md  (16.8K)
│       │   ├── traspaso_cierre_v26.md  (12.5K)
│       │   ├── traspaso_cierre_v27.md  (14.8K)
│       │   ├── traspaso_cierre_v28.md  (27.4K)
│       │   ├── traspaso_cierre_v29.md  (20.8K)
│       │   ├── traspaso_cierre_v30.md  (47.1K)
│       │   ├── traspaso_cierre_v31.md  (31.4K)
│       │   ├── traspaso_cierre_v32.md  (27.5K)
│       │   ├── traspaso_cierre_v33.md  (28K)
│       │   ├── traspaso_cierre_v34.md  (26.9K)
│       │   ├── traspaso_cierre_v35.md  (42.2K)
│       │   ├── traspaso_cierre_v36.md  (32.2K)
│       │   └── traspaso_cierre_v37.md  (35.7K)
│       └── traspaso_cierre_v38.md  (24.4K)
├── Claude outputs/
│   └── Informe Simce 2025 y Categoria de Desempeno 2026 SLEP Costa Central.docx  (13.3K)
├── docs/
│   ├── index.html  (3.14M)
│   └── trayectorias.html  (2.12M)
├── .gitignore  (4.13K)
├── .Renviron.example  (1.62K)
├── .Rprofile  (26)
├── 00_build.R  (2K)
├── 00_escanear_proyecto.R  (9.31K)
├── CLAUDE.md  (15.8K)
├── LICENSE  (11.1K)
├── NOTICE  (2.97K)
├── README.md  (21.4K)
├── renv.lock  (110K)
└── slep_simce_adecuado.Rproj  (220)
```

## Conteo por extension

| Extension | Archivos |
|---|---|
| md | 238 |
| txt | 59 |
| r | 44 |
| xlsx | 25 |
| sh | 23 |
| html | 14 |
| (sin extension) | 9 |
| js | 6 |
| parquet | 6 |
| jsx | 5 |
| csv | 4 |
| css | 3 |
| otf | 2 |
| docx | 1 |
| example | 1 |
| lock | 1 |
| pdf | 1 |
| rproj | 1 |
