# Manifiesto: documentación técnica, propuesta base

```text
documento: documentacion_tecnica
version: 1.0
fecha: 2026-12-22
commit_repositorio: a0403e7
pauta: pauta_documentacion_tecnica.md, Versión 0.1.
habilidad: documentar_proyecto, Versión 0.3.
modelo: claude-opus-5-6
esfuerzo: high
via: A interactiva
costo_informado: no informado
encargo: 50_documentacion/encargos/202612/20261222_documentacion_g2_v1
```

## Fuentes usadas

| Ruta | md5 |
|---|---|
| 00_build.R | 2fe6798670f200444dd65ae8baeee0b1 |
| 00_escanear_proyecto.R | 082bdcb0b845c257dc80c4d4da2d3b13 |
| 10_utils/10_configuracion.R | 2e41ac27d461029e7c19f0e9eb500ef7 |
| 10_utils/10_utils.R | b19e0d0133bd54d00ff091283bdc73e1 |
| 10_utils/10_alertas.R | 028cda8aafda02596fdb9b1465c54036 |
| 10_utils/10_html.R | a8528a435bca2eae1aaa92e779e5c970 |
| 10_utils/10_locale.R | dc900c1b0d2d252c9e5730875be5d632 |
| 10_utils/10_validar_portabilidad.R | 39dd4c9e014b235d69e6044ef2f33b9d |
| 30_procesamiento/30_construir_auxiliares.R | 2fd5ef8de28bf00151a107c08caf443e |
| 30_procesamiento/31_leer_normalizar.R | 70ce426117cc97684efc1f3b61f6927c |
| 30_procesamiento/32_agregar_comunal.R | 9eb6c0a52652a2dc6dcd2c0703e7515d |
| 30_procesamiento/33_generar_html.R | 8d7b3c98580fc397a91e767ea4329d49 |
| 30_procesamiento/33_verificar_motor.R | b62d64fef73c746d5fac0a0c22bad53d |
| 30_procesamiento/34_historico_pct_adecuado_costa_central.R | 0bcc8b665d24fe5497c9adf8ac98695e |
| 30_procesamiento/36_funciones_trayectorias.R | 4aa44630e25bbe6f4df367e877a77987 |
| 30_procesamiento/36_generar_trayectorias.R | e8257d1f713899ec00dc0ac0e1539860 |
| 30_procesamiento/36_verificar_trayectorias.R | ddd2b1f88c4461120fdfa89bebc4dcbb |
| 50_documentacion/suite/documentar.R | 76965f2500d96ac62aaf087f223210e3 |
| 30_procesamiento/33_fragmento_sitio.html | 8cf07c5f167df6d8e90119bb0408beb1 |
| 30_procesamiento/33_motor_template.html | af642b068ae647374b3b33efa80116ea |
| 30_procesamiento/36_trayectorias_template.html | 893107e8f2b7b84587221344e6a33e63 |
| 50_documentacion/activa/decisiones/20260611_decision_color_por_nivel.md | e2d23e3071b857c6df3f20d2111f0bd7 |
| 50_documentacion/activa/decisiones/20260611_decision_licencia_apache.md | 10a4b481295aae0b6540cb5fcbe7e74e |
| 50_documentacion/activa/decisiones/20260611_decision_nombres_establecimientos.md | 767d249d0ed29f19bc056075ac143590 |
| 50_documentacion/activa/decisiones/20260611_decision_repo_publico.md | 49a0e65391182b03ceaa4fc513aed1a7 |
| 50_documentacion/activa/decisiones/20260620_decision_celda_unico_establecimiento.md | 772ae141616e597456c2655d6757da14 |
| 50_documentacion/activa/decisiones/20260622_decision_cumplimiento_ley_21719.md | 177651dd8da7e1a022d5e143ea8c0985 |
| 50_documentacion/activa/decisiones/20260923_decision_transpilacion_en_build.md | 0b9850e5b46851c27a8a0b1e4ead4538 |
| 50_documentacion/activa/decisiones/20260924_decision_datos_vista_trayectorias.md | d76951a793fdcb7225d943f8604b0f64 |
| 50_documentacion/activa/decisiones/20260924_decision_referente_traspasos.md | f5658adf2a9b83c497e0f94daba70d20 |
| 50_documentacion/activa/decisiones/20260924_decision_regla_filas_y_publicacion_trayectorias.md | 03444e5317dd2382885c58226525c901 |
| 50_documentacion/activa/decisiones/20260925_decision_cierre_pendientes_v34.md | 333b0fe170ceb410becb8de1f8d18671 |
| 50_documentacion/activa/decisiones/20261109_decision_inclusion_resultados_simbologia.md | 2b89f14e2fd4498e379cb5941699f3d7 |
| 50_documentacion/activa/decisiones/20261216_decision_directorio_slep_y_olas.md | 840499bfdf63cdddc2ee5adc05302729 |
| 50_documentacion/activa/decisiones/20261217_decision_simbologia_2014.md | 3b9e004111ad6fa2cb0da401c0ced152 |
| 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md | b5742822a0d98eefdf28421e1ca7c6a4 |
| README.md | c087a1f51295040f772379ccd96fff69 |
| NOTICE | 3a4e21ed8269b92255f38694615975cc |
| .Renviron.example | 9706173a59cae092a24ce95fa3af4a23 |
| renv.lock | e6323bf2d0fb341589c4ce8a19b74636 |
| 50_documentacion/activa/ESTADO.md | 0e44cface592788556928bfe51c65968 |
| 50_documentacion/traspasos/traspaso_cierre_v37.md | 9dfacf124286be43f0717f0db3626e1c |
| 50_documentacion/activa/backlog_acumulativo.md | 8f5d413760c27b3ebd21e86763701e45 |
| 50_documentacion/activa/gobernanza_datos.md | e84e49ac4e2cbaf736a88edc252fa9ec |
| 50_documentacion/activa/manifiesto_insumos.md | 67fb6e6fe6d9fcec44bd258210d371dc |
| 50_documentacion/activa/referencia_glosas_simce.md | da3afc343c15fe6d07f88b515766a5e3 |
| 50_documentacion/activa/publicacion_github_pages.md | 2fdb2d0f47ebf2ed6f3e4eb87bdc470a |
| 50_documentacion/activa/50_datos_versionados_autorizados.md | 29b73b093f3e9e9432ec18e9ef755220 |
| 50_documentacion/activa/50_excepciones_estructura.md | be92bc9e0905b415967b4bf335e4df62 |
| 50_documentacion/activa/50_locale_utf8.md | 2bb904a5a39f4db1f8bde1a92ac7d3a1 |
| 50_documentacion/activa/50_ordenacion_repositorio.md | 0f3cff55104bdc43bda6fbc01dd2c4c6 |
| 50_documentacion/activa/50_revision_safari_trayectorias.md | f95c07afc6f8d4fd60d745bb2d1adb99 |
| 50_documentacion/activa/resena_slep_simce_adecuado.md | 826fb8a4dc9b21f986cab1309dc369c0 |
| 50_documentacion/estructura/estructura_actual.md | 40d15f2466641deead64cf810cdf18bc |
| 50_documentacion/auditorias_externas/202611/20261119_154943_auditoria.md | 2c4dcf9c8eff4f50093d415b69cc5735 |
| 50_documentacion/auditorias_externas/202612/20261201_122326_auditoria.md | e47e0009bb2c7f4e83813f3ba9222b2c |
| 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_t2_libro_decisiones.md | 25491ddb856ffd91d7208f68e7fbf48b |
| 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_t3_etapas_hitos.md | 31081f466bf2e370c34404d7380c57c4 |
| 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_t4_esquema_tecnico.md | 9fb9513eb8e9bced0072bc639fdd9176 |
| 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_ficha_arranque.md | 2e2159330b767d27d0dfeabffb4a4e49 |

## Secciones aprobadas

| Sección | md5 del texto aprobado | Fecha de aprobación |
|---|---|---|

## Cobertura

| Medida | Valor |
|---|---|
| Secciones presentes / exigidas | 16 / 16 |
| Scripts con ficha / existentes | 18 / 18 |
| Decisiones metodológicas con ficha / seleccionadas | 13 / 13 |
| Identificadores del índice con registro / citados | 49 / 123 |

## Tasa de edición

Se mide al aprobar.
