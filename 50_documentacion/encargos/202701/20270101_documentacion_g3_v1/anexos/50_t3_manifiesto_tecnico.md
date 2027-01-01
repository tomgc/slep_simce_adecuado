# Manifiesto: documentación técnica, versión aprobada

```text
documento: documentacion_tecnica
version: 1.1
fecha: 2027-01-01
commit_repositorio: 73557d7
pauta: pauta_documentacion_tecnica.md, Versión 0.3
habilidad: no aplica
modelo: claude-opus-5-6
esfuerzo: high
via: A interactiva
costo_informado: no informado
encargo: 50_documentacion/encargos/202701/20270101_documentacion_g3_v1
```

La versión 1.0 es la propuesta base, del expediente `20261222_documentacion_g2_v1`. La revisión se escribió en una sesión de chat, y este encargo la instala.

## Fuentes usadas

| Ruta | md5 |
|---|---|
| 00_build.R | 5b85c1128d9af0600f309e4fe5061e17 |
| 00_escanear_proyecto.R | 082bdcb0b845c257dc80c4d4da2d3b13 |
| 10_utils/10_configuracion.R | eb1a8423c03114dd3dd207c3b07ddcff |
| 10_utils/10_utils.R | f00aa0143baa2cff54115d05fcba5583 |
| 10_utils/10_alertas.R | 028cda8aafda02596fdb9b1465c54036 |
| 10_utils/10_html.R | a8528a435bca2eae1aaa92e779e5c970 |
| 10_utils/10_locale.R | dc900c1b0d2d252c9e5730875be5d632 |
| 10_utils/10_validar_portabilidad.R | 39dd4c9e014b235d69e6044ef2f33b9d |
| 30_procesamiento/30_construir_auxiliares.R | 5c0c3ddd63568ceab879fd3a6659eeda |
| 30_procesamiento/31_leer_normalizar.R | b41ae86c760722a66a4e9bcc770a2052 |
| 30_procesamiento/32_agregar_comunal.R | 9eb6c0a52652a2dc6dcd2c0703e7515d |
| 30_procesamiento/33_generar_html.R | 2cabc10cb437e6c9cd68408cf125532d |
| 30_procesamiento/33_verificar_motor.R | c3eed882efcfff786118fe19503f548c |
| 30_procesamiento/34_historico_pct_adecuado_costa_central.R | 0bcc8b665d24fe5497c9adf8ac98695e |
| 30_procesamiento/36_funciones_trayectorias.R | b039b6ef526777ad4eedbba69fd1f393 |
| 30_procesamiento/36_generar_trayectorias.R | f40f7162f85ea0eccf40c1e7cb1e1bd3 |
| 30_procesamiento/36_verificar_trayectorias.R | e40a0d4c8267af372bcc2d80628853c8 |
| 30_procesamiento/33_fragmento_sitio.html | 8cf07c5f167df6d8e90119bb0408beb1 |
| 30_procesamiento/33_motor_template.html | a829e2be84dd70b5d0c8e046ea85d959 |
| 30_procesamiento/36_trayectorias_template.html | d727229f7ad68a8afadc80d62d3bfe57 |
| 50_documentacion/activa/decisiones/20260611_decision_color_por_nivel.md | e2d23e3071b857c6df3f20d2111f0bd7 |
| 50_documentacion/activa/decisiones/20260611_decision_licencia_apache.md | 10a4b481295aae0b6540cb5fcbe7e74e |
| 50_documentacion/activa/decisiones/20260611_decision_nombres_establecimientos.md | 767d249d0ed29f19bc056075ac143590 |
| 50_documentacion/activa/decisiones/20260611_decision_repo_publico.md | 49a0e65391182b03ceaa4fc513aed1a7 |
| 50_documentacion/activa/decisiones/20260620_decision_celda_unico_establecimiento.md | 772ae141616e597456c2655d6757da14 |
| 50_documentacion/activa/decisiones/20260622_decision_cumplimiento_ley_21719.md | 177651dd8da7e1a022d5e143ea8c0985 |
| 50_documentacion/activa/decisiones/20260923_decision_transpilacion_en_build.md | 0b9850e5b46851c27a8a0b1e4ead4538 |
| 50_documentacion/activa/decisiones/20260924_decision_datos_vista_trayectorias.md | d2e3ed68cff5410a6da6b635364a404b |
| 50_documentacion/activa/decisiones/20260924_decision_referente_traspasos.md | 431f7cd2246170263e220193a02ba006 |
| 50_documentacion/activa/decisiones/20260924_decision_regla_filas_y_publicacion_trayectorias.md | 03444e5317dd2382885c58226525c901 |
| 50_documentacion/activa/decisiones/20260925_decision_cierre_pendientes_v34.md | 333b0fe170ceb410becb8de1f8d18671 |
| 50_documentacion/activa/decisiones/20261109_decision_inclusion_resultados_simbologia.md | 41888f6e509e95580a9681d3a3680924 |
| 50_documentacion/activa/decisiones/20261216_decision_directorio_slep_y_olas.md | dc082115d69275eeb22fea2b8e691412 |
| 50_documentacion/activa/decisiones/20261217_decision_simbologia_2014.md | 1f8059072461033ec4ec52e5f3198d23 |
| 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md | f56b3c2de7787069d872dfa81eafa6d0 |
| README.md | 111d589111e2a2ea303f71359fbaa929 |
| NOTICE | 3a4e21ed8269b92255f38694615975cc |
| .Renviron.example | 2907a470d9a6db7acae1e5cba97939cf |
| renv.lock | e6323bf2d0fb341589c4ce8a19b74636 |
| 50_documentacion/activa/ESTADO.md | fbd3ac7720343bacb76c27dbc5f5c3ac |
| 50_documentacion/activa/backlog_acumulativo.md | 9d92d573d49e6085b7018af5dc42da04 |
| 50_documentacion/activa/gobernanza_datos.md | 83a55abf328726892dbb252474af552d |
| 50_documentacion/activa/manifiesto_insumos.md | 8b08e8584b65a476850e4eeda1334ef3 |
| 50_documentacion/activa/referencia_glosas_simce.md | 6f4283489208f391f81935cea11bc9e2 |
| 50_documentacion/activa/publicacion_github_pages.md | 2fdb2d0f47ebf2ed6f3e4eb87bdc470a |
| 50_documentacion/activa/50_datos_versionados_autorizados.md | 62b1108de828a97fe0cf04c723cb22f7 |
| 50_documentacion/activa/50_excepciones_estructura.md | be92bc9e0905b415967b4bf335e4df62 |
| 50_documentacion/activa/50_locale_utf8.md | 2bb904a5a39f4db1f8bde1a92ac7d3a1 |
| 50_documentacion/activa/50_ordenacion_repositorio.md | 0f3cff55104bdc43bda6fbc01dd2c4c6 |
| 50_documentacion/activa/50_revision_safari_trayectorias.md | f95c07afc6f8d4fd60d745bb2d1adb99 |
| 50_documentacion/activa/resena_slep_simce_adecuado.md | 826fb8a4dc9b21f986cab1309dc369c0 |
| 50_documentacion/estructura/estructura_actual.md | c4f9f8afff6cac2bfed7d75a60428f4d |
| 50_documentacion/auditorias_externas/202611/20261119_154943_auditoria.md | 1f976fd7953dc556400182feb8362e84 |
| 50_documentacion/auditorias_externas/202612/20261201_122326_auditoria.md | 587ee1cdecf37f86368251782b36216c |
| 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_t2_libro_decisiones.md | 25491ddb856ffd91d7208f68e7fbf48b |
| 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_t3_etapas_hitos.md | 31081f466bf2e370c34404d7380c57c4 |
| 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_t4_esquema_tecnico.md | 9fb9513eb8e9bced0072bc639fdd9176 |
| 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_ficha_arranque.md | 2e2159330b767d27d0dfeabffb4a4e49 |
| 10_utils/10_leer_canonico.R | 64063035be47464ad5682d453ed7e335 |
| 10_utils/10_bases_simce.R | 056e22d0d2c7be8c2838735858efa84d |
| 10_utils/10_puntajes.R | 6ed6dd867b9a5660852b918fd2ba13c2 |
| 10_utils/10_postergaciones.R | a65f3790575887cf258111b5f9fa9cac |
| 30_procesamiento/35_generar_puntajes.R | b0cff93302ec790e5e6389f6bd754a95 |
| 50_documentacion/activa/decisiones/20261229_decision_directorio_canonico.md | a7b7a22f0f2f45cd792588785b9048cd |
| 50_documentacion/activa/decisiones/20261229_decision_postergaciones_traspaso.md | 69f85f0ed7ab132e452021c533b34b1b |
| 50_documentacion/activa/decisiones/20261230_decision_anio_en_curso_2027.md | 126c9756869eabf181716873d5c21478 |
| 50_documentacion/activa/decisiones/20261230_decision_estandares_2013.md | f39f98079c08b9f8e704ad0828fa4973 |
| 50_documentacion/activa/decisiones/20261230_decision_marcas_2015.md | f99568e00bafee7f1a8704edb0a444a6 |
| 50_documentacion/activa/decisiones/20261230_decision_puntajes_y_bases_historicas.md | b526c1429855b024ba1b5ee898cf67bd |
| 50_documentacion/activa/decisiones/20261231_decision_documentacion_aprobada.md | a9f70a85c2129ae6785bc6b8c18bde2a |
| 50_documentacion/activa/decisiones/20261231_decision_marcas_2014.md | 6288be0197bac7616d5cd26fbb12f251 |
| 50_documentacion/activa/decisiones/20261231_decision_marcas_2018.md | 9a3db4f878cc595f55cdb2a6b4cc2993 |
| 50_documentacion/activa/decisiones/20261231_decision_porcentajes_un_decimal.md | 6ac6413e4ce45a91dc213950921efca6 |
| 50_documentacion/activa/decisiones/20261231_decision_redondeo_unico_motor.md | 15f5392b08135ea0da0400b21b968406 |
| 50_documentacion/activa/50_triaje_auditorias.md | 5cd4d0dba2876a8280015ccf8674a0b3 |
| 50_documentacion/traspasos/traspaso_cierre_v40.md | 90c03101d6cb41b4308ecf5ba3cae686 |
| 50_documentacion/traspasos/archivo/traspaso_cierre_v38.md | 6cb156bbd1a9eef380f210922e01f900 |
| 50_documentacion/traspasos/archivo/traspaso_cierre_v37.md | 9dfacf124286be43f0717f0db3626e1c |

## Secciones aprobadas

| Sección | md5 del texto aprobado | Fecha de aprobación |
|---|---|---|
| 0 | 3dba6f785e3a96dd16d7f18880281c0c | 2026-12-31 |
| 1 | bc9c6bf7b81acd6af66886fcafbb2aff | 2026-12-31 |
| 2 | 6b6a185747f3a0e306f4dd18eb92332a | 2026-12-31 |
| 3 | f1ce778a0b3ffdef744dd7807cabaa4e | 2026-12-31 |
| 4 | f89a03f5fc41fc202977c3ea54fbdcf3 | 2026-12-31 |
| 5 | fbad561681e19ad2855997fb65ee646e | 2026-12-31 |
| 6 | 55f7812ff42655ff536ca7e3ed019a77 | 2026-12-31 |
| 7 | 12d69bc3bc7cda60b6dc31596e1fa13e | 2026-12-31 |
| 8 | 36042d784b55c20933fd530e332c49d2 | 2026-12-31 |
| 9 | c2b1d35f7d61fa0250e53f8d0784a53a | 2026-12-31 |
| 10 | ea04e88191fdda755b9d3c52bfb27480 | 2026-12-31 |
| 11 | c86c99d9bd10c3181063cc0dfb92c35a | 2026-12-31 |
| 12 | f0b45d1ed4b9a53330ff9f187003eee4 | 2026-12-31 |
| 13 | cbea49dc4957d4d80a4d2f22b4653ca5 | 2026-12-31 |
| 14 | 976ce575c8a2f8bf70e51e2b7b92ae9b | 2026-12-31 |
| 15 | e3f98d938fda4b987662742b83951b83 | 2026-12-31 |

## Cobertura

| Medida | Valor |
|---|---|
| Secciones presentes / exigidas | 16 / 16 |
| Scripts con ficha / existentes | 22 / 22 |
| Decisiones metodológicas con ficha / seleccionadas | 14 / 14 |
| Identificadores del índice con registro / citados | 59 / 138 |

## Tasa de edición

Contra el commit `2c677af`, el último anterior a las correcciones del equipo: palabras_base: 22310 | palabras_aprobada: 22593 | quitadas: 714 | agregadas: 997 | tasa: 0.038 | cambios: 62. Por sección, en `50_t3_tasa_edicion_tecnico.md`.
