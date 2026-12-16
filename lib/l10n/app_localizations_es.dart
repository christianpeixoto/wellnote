// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get myProfile => 'Mi perfil';

  @override
  String get language => 'Idioma';

  @override
  String get appLanguage => 'Idioma de la aplicación';

  @override
  String get useDeviceLanguage => 'Usar el idioma del dispositivo';

  @override
  String languageChangeFailed(String error) {
    return 'No se pudo guardar la preferencia de idioma: $error';
  }

  @override
  String get overview => 'Resumen';

  @override
  String get results => 'Resultados';

  @override
  String get trends => 'Tendencias';

  @override
  String get visitSummary => 'Resumen de la consulta';

  @override
  String get appGuide => 'Pestañas y perfiles';

  @override
  String get appGuideTitle => 'Guía rápida';

  @override
  String get appGuideProfilesTitle => 'Perfiles y resumen';

  @override
  String get appGuideProfilesBody =>
      'Cada perfil mantiene separados los resultados de una persona. Usa el nombre del perfil debajo del título para cambiar o añadir perfiles. Los perfiles no son cuentas independientes. El resumen ofrece una vista rápida del perfil seleccionado.';

  @override
  String get appGuideResultsTitle => 'Resultados';

  @override
  String get appGuideResultsBody =>
      'Busca en la lista completa del perfil seleccionado. Añade un resultado o importa un CSV aquí; la importación se guarda en el perfil seleccionado.';

  @override
  String get appGuideTrendsTitle => 'Tendencias';

  @override
  String get appGuideTrendsBody =>
      'Sigue los valores de una prueba numérica a lo largo del tiempo. Solo se representan resultados con las mismas unidades; el gráfico no los interpreta.';

  @override
  String get appGuideVisitTitle => 'Resumen de la consulta';

  @override
  String get appGuideVisitBody =>
      'Consulta los resultados de este perfil agrupados por prueba, del más reciente al más antiguo. Copia el resumen o expórtalo en PDF para la consulta.';

  @override
  String get appGuideSkip => 'Omitir';

  @override
  String get appGuideNext => 'Siguiente';

  @override
  String get appGuideDone => 'Listo';

  @override
  String appGuideStep(int current, int total) {
    return 'Página $current de $total';
  }

  @override
  String appGuideSaveFailed(String error) {
    return 'No se pudo guardar la preferencia de la guía: $error';
  }

  @override
  String get savedOnPhone => '· Guardado en este móvil';

  @override
  String get switchProfile => 'Cambiar de perfil';

  @override
  String get addProfile => 'Añadir perfil';

  @override
  String get profileName => 'Nombre del perfil';

  @override
  String get cancel => 'Cancelar';

  @override
  String get create => 'Crear';

  @override
  String get profileCreated => 'Perfil creado. Sus registros están separados.';

  @override
  String profileSwitchFailed(String error) {
    return 'No se pudo cambiar de perfil: $error';
  }

  @override
  String profileCreateFailed(String error) {
    return 'No se pudo crear el perfil: $error';
  }

  @override
  String profileLoadFailed(String error) {
    return 'No se pudieron abrir los perfiles o resultados guardados: $error';
  }

  @override
  String get importCsv => 'Importar CSV';

  @override
  String get importTitle => '¿Importar resultados de laboratorio?';

  @override
  String importReady(int count, String profile) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# filas están listas',
      one: '# fila está lista',
    );
    return '$_temp0 para importarse en $profile. Se omitirán los resultados coincidentes que ya estén en este dispositivo. El CSV permanece en este móvil.';
  }

  @override
  String get import => 'Importar';

  @override
  String importSummary(int added, int duplicates) {
    String _temp0 = intl.Intl.pluralLogic(
      added,
      locale: localeName,
      other: '# resultados añadidos',
      one: '# resultado añadido',
    );
    String _temp1 = intl.Intl.pluralLogic(
      duplicates,
      locale: localeName,
      other: '# filas duplicadas omitidas',
      one: '# fila duplicada omitida',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String csvNotImported(String error) {
    return 'No se ha importado el CSV: $error';
  }

  @override
  String csvImportFailed(String error) {
    return 'Error al importar el CSV: $error';
  }

  @override
  String get csvEmpty => 'El archivo CSV está vacío.';

  @override
  String csvMissingColumn(String column) {
    return 'Falta la columna \"$column\" en el CSV.';
  }

  @override
  String csvRowMissingFields(int row) {
    return 'La fila $row necesita fecha, marcador y valor.';
  }

  @override
  String csvRowInvalidDate(int row) {
    return 'La fecha de la fila $row no es válida. Usa YYYY-MM-DD.';
  }

  @override
  String csvRowInvalidCalendarDate(int row) {
    return 'La fecha del calendario de la fila $row no es válida.';
  }

  @override
  String get csvNoRows => 'No se han encontrado filas de resultados en el CSV.';

  @override
  String get csvInvalidQuote => 'El CSV contiene comillas no válidas.';

  @override
  String get csvUnclosedQuote =>
      'El CSV contiene un campo entrecomillado sin cerrar.';

  @override
  String csvInvalidQuoteFallback(String error) {
    return 'El CSV tiene un formato no válido: $error';
  }

  @override
  String get addResult => 'Añadir resultado';

  @override
  String get addLabResult => 'Añadir un resultado de laboratorio';

  @override
  String get testMarker => 'Prueba o marcador *';

  @override
  String get testMarkerHint => 'p. ej., HbA1c, glucosa, LDL';

  @override
  String get value => 'Valor *';

  @override
  String get valueHint => 'Escríbelo tal como aparece';

  @override
  String get unit => 'Unidad';

  @override
  String get testDate => 'Fecha de la prueba';

  @override
  String get labOrHospital => 'Laboratorio u hospital';

  @override
  String get referenceRange => 'Intervalo de referencia (tal como aparece)';

  @override
  String get notes => 'Notas';

  @override
  String get saveResult => 'Guardar resultado';

  @override
  String get required => 'Obligatorio';

  @override
  String get resultSaved => 'Resultado guardado en este móvil.';

  @override
  String resultSaveFailed(String error) {
    return 'No se pudo guardar el resultado: $error';
  }

  @override
  String clearProfileTitle(String profile) {
    return '¿Borrar los datos de $profile?';
  }

  @override
  String clearProfileBody(String profile) {
    return 'Esto eliminará de este móvil los resultados de laboratorio guardados para $profile. Los demás perfiles no se modificarán. Esta acción no se puede deshacer.';
  }

  @override
  String get clearData => 'Borrar datos';

  @override
  String get profileDataCleared =>
      'Se han borrado los datos guardados de este perfil.';

  @override
  String clearFailed(String error) {
    return 'No se pudieron borrar los datos guardados: $error';
  }

  @override
  String get visitCopied => 'Resumen de la consulta copiado.';

  @override
  String get moreOptions => 'Más opciones';

  @override
  String get privacyStorage => 'Privacidad y almacenamiento';

  @override
  String get clearProfileData => 'Borrar datos del perfil';

  @override
  String get useDarkTheme => 'Usar tema oscuro';

  @override
  String get useLightTheme => 'Usar tema claro';

  @override
  String themeChangeFailed(String error) {
    return 'No se pudo guardar la preferencia del tema: $error';
  }

  @override
  String get tryAgain => 'Volver a intentarlo';

  @override
  String get overviewHeadline => 'Una visión más clara a lo largo del tiempo.';

  @override
  String get overviewIntro =>
      'Reúne resultados de distintos laboratorios y llévalos a tu próxima consulta.';

  @override
  String get resultsStat => 'Resultados';

  @override
  String get testTypes => 'Tipos de prueba';

  @override
  String get latest => 'Más reciente';

  @override
  String get yourTrends => 'Tus tendencias';

  @override
  String get numericResultsSameUnit => 'Resultados numéricos · misma unidad';

  @override
  String get timelineStarts => 'Tu cronología empieza aquí';

  @override
  String get importOrAddTimeline =>
      'Importa tu CSV o añade un resultado para ver su historial.';

  @override
  String get chartRecordedOnly =>
      'El gráfico solo muestra los valores registrados; no los interpreta.';

  @override
  String get recentResults => 'Resultados recientes';

  @override
  String get asEntered => 'Tal como se introdujeron';

  @override
  String get noResultsYet => 'Todavía no hay resultados';

  @override
  String get resultsAppearHere =>
      'Tus resultados de salud aparecerán aquí después de importarlos.';

  @override
  String get welcomeHeadline => 'Reúne tus informes';

  @override
  String get welcomeBody =>
      'Importa desde este móvil el CSV de laboratorio de este perfil. Sus registros permanecen separados de los demás perfiles.';

  @override
  String get searchHint => 'Buscar pruebas, laboratorios o notas';

  @override
  String get clearSearch => 'Borrar búsqueda';

  @override
  String resultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# resultados',
      one: '# resultado',
    );
    return '$_temp0';
  }

  @override
  String get noResultsImported =>
      'No se han importado resultados de laboratorio';

  @override
  String get noMatches => 'No hay coincidencias';

  @override
  String get useUpload => 'Usa el botón de importación para importar tu CSV.';

  @override
  String get tryDifferentSearch => 'Prueba con otro término de búsqueda.';

  @override
  String get compareResults =>
      'Compara tus valores registrados a lo largo del tiempo.';

  @override
  String get noNumericResults => 'No hay resultados numéricos para mostrar';

  @override
  String get noNumericResultsMessage =>
      'Importa resultados numéricos para ver su cronología. Los valores de texto, como «Negativo», seguirán en la lista de resultados.';

  @override
  String get testAndUnit => 'Prueba y unidad';

  @override
  String numericResultsRange(int count, String start, String end) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# resultados numéricos',
      one: '# resultado numérico',
    );
    return '$_temp0 · del $start al $end';
  }

  @override
  String get trendDisclaimer =>
      'Los valores se muestran tal como se registraron. Las unidades distintas se representan por separado; este gráfico no evalúa la salud ni la evolución del tratamiento.';

  @override
  String get visitIntro =>
      'Lleva a tu consulta un registro de lo que has introducido.';

  @override
  String get healthVisitSummary => 'Resumen de salud para la consulta';

  @override
  String visitSummaryMeta(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# resultados',
      one: '# resultado',
    );
    return '$_temp0 · preparado el $date';
  }

  @override
  String get copySummary => 'Copiar resumen';

  @override
  String get exportPdf => 'Exportar PDF';

  @override
  String get pdfExportTitle => '¿Exportar el resumen de la consulta?';

  @override
  String pdfExportNotice(String profile) {
    return 'El PDF incluye todos los resultados de $profile y puede contener información sanitaria sensible. Después de generarlo, podrás guardarlo, compartirlo o imprimirlo. Cualquier persona que acceda al PDF podrá ver esa información.';
  }

  @override
  String get pdfExportContinue => 'Continuar';

  @override
  String get pdfExportActionsTitle => '¿Qué quieres hacer con el PDF?';

  @override
  String get pdfSave => 'Guardar en el dispositivo';

  @override
  String get pdfShare => 'Compartir PDF';

  @override
  String get pdfPrint => 'Imprimir PDF';

  @override
  String get pdfSaved => 'PDF guardado.';

  @override
  String pdfExportFailed(String error) {
    return 'No se pudo generar o abrir el PDF: $error';
  }

  @override
  String get notesColumn => 'Notas';

  @override
  String get noResultsToSummarize => 'No hay resultados que resumir';

  @override
  String get importOrAddSummary =>
      'Importa tu CSV o añade resultados para preparar un resumen de la consulta.';

  @override
  String get summaryDisclaimer =>
      'El resumen refleja la información introducida o importada en Wellnote. Compruébala con los informes originales y consulta los resultados con tu profesional sanitario.';

  @override
  String range(String value) {
    return 'Intervalo: $value';
  }

  @override
  String get privacyCard =>
      'Los registros están cifrados en este móvil y el acceso a la aplicación está protegido por el bloqueo del dispositivo. Los perfiles no tienen accesos independientes.';

  @override
  String get privacyTitle => 'Privacidad y almacenamiento';

  @override
  String get privacyDetails =>
      'Los resultados y nombres de los perfiles están cifrados en este móvil. Wellnote no tiene cuenta, servidor ni servicio de sincronización. Para abrir la aplicación se requiere la autenticación del dispositivo, pero los perfiles no tienen accesos independientes. La copia de seguridad automática de Android está desactivada. Las copias cifradas requieren tu frase de recuperación. Los PDF exportados y los resúmenes copiados no están protegidos por la aplicación. Estas medidas, por sí solas, no garantizan el cumplimiento del RGPD ni de HIPAA.';

  @override
  String get close => 'Cerrar';

  @override
  String get recoverySetupTitle => 'Guarda tu frase de recuperación';

  @override
  String get recoverySetupBody =>
      'Esta frase permite recuperar la clave de cifrado si se pierde la clave del dispositivo. Para restaurar los registros en otro dispositivo, también necesitas una copia cifrada. Anótala y guárdala en un lugar privado y seguro.';

  @override
  String get recoveryPhraseWarning =>
      'Cualquiera que tenga esta frase y una copia cifrada podrá acceder a tus registros. No compartas la frase ni la guardes junto a la copia.';

  @override
  String get recoveryConfirmHint =>
      'Escribe las 24 palabras para confirmar que las has guardado';

  @override
  String get recoveryConfirmButton => 'Confirmar frase';

  @override
  String get recoveryEnterTitle => 'Recuperar acceso';

  @override
  String get recoveryRestoreBody =>
      'Los datos cifrados están presentes, pero la clave de este dispositivo no está disponible. Escribe la frase de recuperación que guardaste al configurar Wellnote.';

  @override
  String get recoveryPhraseLabel => 'Frase de recuperación';

  @override
  String get recoveryRestoreButton => 'Recuperar acceso';

  @override
  String get appLockedTitle => 'Wellnote está bloqueado';

  @override
  String get appLockedBody =>
      'Autentícate con el bloqueo de pantalla del dispositivo para abrir tus registros de salud.';

  @override
  String get unlockButton => 'Desbloquear';

  @override
  String get unlockReason =>
      'Desbloquea Wellnote para ver los registros de salud';

  @override
  String get unlockFailed => 'No se completó la autenticación.';

  @override
  String get securitySetupFailed =>
      'Wellnote no ha podido abrir tus registros de forma segura.';

  @override
  String get backupExportMenu => 'Crear copia cifrada';

  @override
  String get backupRestoreMenu => 'Restaurar copia cifrada';

  @override
  String get backupExportTitle => '¿Crear una copia cifrada?';

  @override
  String get backupExportNotice =>
      'La copia incluye todos los perfiles y resultados, cifrados con tu frase de recuperación. Guarda el archivo y la frase en lugares seguros y separados. Quien tenga ambos podrá acceder a los registros.';

  @override
  String get backupExportButton => 'Crear copia';

  @override
  String get backupSaveTitle => 'Guardar copia cifrada';

  @override
  String get backupExportComplete => 'Copia cifrada guardada.';

  @override
  String get backupRestoreTitle => '¿Restaurar una copia cifrada?';

  @override
  String get backupRestoreNotice =>
      'Los registros se combinarán con los de esta aplicación. Se conservarán los perfiles y resultados existentes; se omitirán los resultados coincidentes. Escribe la frase utilizada al crear la copia.';

  @override
  String get backupRestoreButton => 'Restaurar y combinar';

  @override
  String backupRestoreComplete(int added, int duplicates) {
    return 'Copia combinada: $added resultados añadidos; $duplicates coincidentes omitidos.';
  }

  @override
  String backupFailed(String error) {
    return 'Error en la operación de copia: $error';
  }

  @override
  String get summaryHeader => 'Wellnote — Resumen de salud para la consulta';

  @override
  String profileLabel(String profile) {
    return 'Perfil: $profile';
  }

  @override
  String preparedDate(String date) {
    return 'Preparado el $date';
  }

  @override
  String get valuesAsEntered =>
      'Valores tal como se introdujeron; compruébalos con los informes originales.';

  @override
  String get dateColumn => 'Fecha';

  @override
  String get testColumn => 'Prueba';

  @override
  String get valueColumn => 'Valor';

  @override
  String get unitColumn => 'Unidad';

  @override
  String get labColumn => 'Laboratorio';

  @override
  String get referenceColumn => 'Intervalo de referencia';
}

/// The translations for Spanish Castilian, as used in Spain (`es_ES`).
class AppLocalizationsEsEs extends AppLocalizationsEs {
  AppLocalizationsEsEs() : super('es_ES');

  @override
  String get myProfile => 'Mi perfil';

  @override
  String get language => 'Idioma';

  @override
  String get appLanguage => 'Idioma de la aplicación';

  @override
  String get useDeviceLanguage => 'Usar el idioma del dispositivo';

  @override
  String languageChangeFailed(String error) {
    return 'No se pudo guardar la preferencia de idioma: $error';
  }

  @override
  String get overview => 'Resumen';

  @override
  String get results => 'Resultados';

  @override
  String get trends => 'Tendencias';

  @override
  String get visitSummary => 'Resumen de la consulta';

  @override
  String get appGuide => 'Pestañas y perfiles';

  @override
  String get appGuideTitle => 'Guía rápida';

  @override
  String get appGuideProfilesTitle => 'Perfiles y resumen';

  @override
  String get appGuideProfilesBody =>
      'Cada perfil mantiene separados los resultados de una persona. Usa el nombre del perfil debajo del título para cambiar o añadir perfiles. Los perfiles no son cuentas independientes. El resumen ofrece una vista rápida del perfil seleccionado.';

  @override
  String get appGuideResultsTitle => 'Resultados';

  @override
  String get appGuideResultsBody =>
      'Busca en la lista completa del perfil seleccionado. Añade un resultado o importa un CSV aquí; la importación se guarda en el perfil seleccionado.';

  @override
  String get appGuideTrendsTitle => 'Tendencias';

  @override
  String get appGuideTrendsBody =>
      'Sigue los valores de una prueba numérica a lo largo del tiempo. Solo se representan resultados con las mismas unidades; el gráfico no los interpreta.';

  @override
  String get appGuideVisitTitle => 'Resumen de la consulta';

  @override
  String get appGuideVisitBody =>
      'Consulta los resultados de este perfil agrupados por prueba, del más reciente al más antiguo. Copia el resumen o expórtalo en PDF para la consulta.';

  @override
  String get appGuideSkip => 'Omitir';

  @override
  String get appGuideNext => 'Siguiente';

  @override
  String get appGuideDone => 'Listo';

  @override
  String appGuideStep(int current, int total) {
    return 'Página $current de $total';
  }

  @override
  String appGuideSaveFailed(String error) {
    return 'No se pudo guardar la preferencia de la guía: $error';
  }

  @override
  String get savedOnPhone => '· Guardado en este móvil';

  @override
  String get switchProfile => 'Cambiar de perfil';

  @override
  String get addProfile => 'Añadir perfil';

  @override
  String get profileName => 'Nombre del perfil';

  @override
  String get cancel => 'Cancelar';

  @override
  String get create => 'Crear';

  @override
  String get profileCreated => 'Perfil creado. Sus registros están separados.';

  @override
  String profileSwitchFailed(String error) {
    return 'No se pudo cambiar de perfil: $error';
  }

  @override
  String profileCreateFailed(String error) {
    return 'No se pudo crear el perfil: $error';
  }

  @override
  String profileLoadFailed(String error) {
    return 'No se pudieron abrir los perfiles o resultados guardados: $error';
  }

  @override
  String get importCsv => 'Importar CSV';

  @override
  String get importTitle => '¿Importar resultados de laboratorio?';

  @override
  String importReady(int count, String profile) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# filas están listas',
      one: '# fila está lista',
    );
    return '$_temp0 para importarse en $profile. Se omitirán los resultados coincidentes que ya estén en este dispositivo. El CSV permanece en este móvil.';
  }

  @override
  String get import => 'Importar';

  @override
  String importSummary(int added, int duplicates) {
    String _temp0 = intl.Intl.pluralLogic(
      added,
      locale: localeName,
      other: '# resultados añadidos',
      one: '# resultado añadido',
    );
    String _temp1 = intl.Intl.pluralLogic(
      duplicates,
      locale: localeName,
      other: '# filas duplicadas omitidas',
      one: '# fila duplicada omitida',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String csvNotImported(String error) {
    return 'No se ha importado el CSV: $error';
  }

  @override
  String csvImportFailed(String error) {
    return 'Error al importar el CSV: $error';
  }

  @override
  String get csvEmpty => 'El archivo CSV está vacío.';

  @override
  String csvMissingColumn(String column) {
    return 'Falta la columna \"$column\" en el CSV.';
  }

  @override
  String csvRowMissingFields(int row) {
    return 'La fila $row necesita fecha, marcador y valor.';
  }

  @override
  String csvRowInvalidDate(int row) {
    return 'La fecha de la fila $row no es válida. Usa YYYY-MM-DD.';
  }

  @override
  String csvRowInvalidCalendarDate(int row) {
    return 'La fecha del calendario de la fila $row no es válida.';
  }

  @override
  String get csvNoRows => 'No se han encontrado filas de resultados en el CSV.';

  @override
  String get csvInvalidQuote => 'El CSV contiene comillas no válidas.';

  @override
  String get csvUnclosedQuote =>
      'El CSV contiene un campo entrecomillado sin cerrar.';

  @override
  String csvInvalidQuoteFallback(String error) {
    return 'El CSV tiene un formato no válido: $error';
  }

  @override
  String get addResult => 'Añadir resultado';

  @override
  String get addLabResult => 'Añadir un resultado de laboratorio';

  @override
  String get testMarker => 'Prueba o marcador *';

  @override
  String get testMarkerHint => 'p. ej., HbA1c, glucosa, LDL';

  @override
  String get value => 'Valor *';

  @override
  String get valueHint => 'Escríbelo tal como aparece';

  @override
  String get unit => 'Unidad';

  @override
  String get testDate => 'Fecha de la prueba';

  @override
  String get labOrHospital => 'Laboratorio u hospital';

  @override
  String get referenceRange => 'Intervalo de referencia (tal como aparece)';

  @override
  String get notes => 'Notas';

  @override
  String get saveResult => 'Guardar resultado';

  @override
  String get required => 'Obligatorio';

  @override
  String get resultSaved => 'Resultado guardado en este móvil.';

  @override
  String resultSaveFailed(String error) {
    return 'No se pudo guardar el resultado: $error';
  }

  @override
  String clearProfileTitle(String profile) {
    return '¿Borrar los datos de $profile?';
  }

  @override
  String clearProfileBody(String profile) {
    return 'Esto eliminará de este móvil los resultados de laboratorio guardados para $profile. Los demás perfiles no se modificarán. Esta acción no se puede deshacer.';
  }

  @override
  String get clearData => 'Borrar datos';

  @override
  String get profileDataCleared =>
      'Se han borrado los datos guardados de este perfil.';

  @override
  String clearFailed(String error) {
    return 'No se pudieron borrar los datos guardados: $error';
  }

  @override
  String get visitCopied => 'Resumen de la consulta copiado.';

  @override
  String get moreOptions => 'Más opciones';

  @override
  String get privacyStorage => 'Privacidad y almacenamiento';

  @override
  String get clearProfileData => 'Borrar datos del perfil';

  @override
  String get useDarkTheme => 'Usar tema oscuro';

  @override
  String get useLightTheme => 'Usar tema claro';

  @override
  String themeChangeFailed(String error) {
    return 'No se pudo guardar la preferencia del tema: $error';
  }

  @override
  String get tryAgain => 'Volver a intentarlo';

  @override
  String get overviewHeadline => 'Una visión más clara a lo largo del tiempo.';

  @override
  String get overviewIntro =>
      'Reúne resultados de distintos laboratorios y llévalos a tu próxima consulta.';

  @override
  String get resultsStat => 'Resultados';

  @override
  String get testTypes => 'Tipos de prueba';

  @override
  String get latest => 'Más reciente';

  @override
  String get yourTrends => 'Tus tendencias';

  @override
  String get numericResultsSameUnit => 'Resultados numéricos · misma unidad';

  @override
  String get timelineStarts => 'Tu cronología empieza aquí';

  @override
  String get importOrAddTimeline =>
      'Importa tu CSV o añade un resultado para ver su historial.';

  @override
  String get chartRecordedOnly =>
      'El gráfico solo muestra los valores registrados; no los interpreta.';

  @override
  String get recentResults => 'Resultados recientes';

  @override
  String get asEntered => 'Tal como se introdujeron';

  @override
  String get noResultsYet => 'Todavía no hay resultados';

  @override
  String get resultsAppearHere =>
      'Tus resultados de salud aparecerán aquí después de importarlos.';

  @override
  String get welcomeHeadline => 'Reúne tus informes';

  @override
  String get welcomeBody =>
      'Importa desde este móvil el CSV de laboratorio de este perfil. Sus registros permanecen separados de los demás perfiles.';

  @override
  String get searchHint => 'Buscar pruebas, laboratorios o notas';

  @override
  String get clearSearch => 'Borrar búsqueda';

  @override
  String resultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# resultados',
      one: '# resultado',
    );
    return '$_temp0';
  }

  @override
  String get noResultsImported =>
      'No se han importado resultados de laboratorio';

  @override
  String get noMatches => 'No hay coincidencias';

  @override
  String get useUpload => 'Usa el botón de importación para importar tu CSV.';

  @override
  String get tryDifferentSearch => 'Prueba con otro término de búsqueda.';

  @override
  String get compareResults =>
      'Compara tus valores registrados a lo largo del tiempo.';

  @override
  String get noNumericResults => 'No hay resultados numéricos para mostrar';

  @override
  String get noNumericResultsMessage =>
      'Importa resultados numéricos para ver su cronología. Los valores de texto, como «Negativo», seguirán en la lista de resultados.';

  @override
  String get testAndUnit => 'Prueba y unidad';

  @override
  String numericResultsRange(int count, String start, String end) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# resultados numéricos',
      one: '# resultado numérico',
    );
    return '$_temp0 · del $start al $end';
  }

  @override
  String get trendDisclaimer =>
      'Los valores se muestran tal como se registraron. Las unidades distintas se representan por separado; este gráfico no evalúa la salud ni la evolución del tratamiento.';

  @override
  String get visitIntro =>
      'Lleva a tu consulta un registro de lo que has introducido.';

  @override
  String get healthVisitSummary => 'Resumen de salud para la consulta';

  @override
  String visitSummaryMeta(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# resultados',
      one: '# resultado',
    );
    return '$_temp0 · preparado el $date';
  }

  @override
  String get copySummary => 'Copiar resumen';

  @override
  String get exportPdf => 'Exportar PDF';

  @override
  String get pdfExportTitle => '¿Exportar el resumen de la consulta?';

  @override
  String pdfExportNotice(String profile) {
    return 'El PDF incluye todos los resultados de $profile y puede contener información sanitaria sensible. Después de generarlo, podrás guardarlo, compartirlo o imprimirlo. Cualquier persona que acceda al PDF podrá ver esa información.';
  }

  @override
  String get pdfExportContinue => 'Continuar';

  @override
  String get pdfExportActionsTitle => '¿Qué quieres hacer con el PDF?';

  @override
  String get pdfSave => 'Guardar en el dispositivo';

  @override
  String get pdfShare => 'Compartir PDF';

  @override
  String get pdfPrint => 'Imprimir PDF';

  @override
  String get pdfSaved => 'PDF guardado.';

  @override
  String pdfExportFailed(String error) {
    return 'No se pudo generar o abrir el PDF: $error';
  }

  @override
  String get notesColumn => 'Notas';

  @override
  String get noResultsToSummarize => 'No hay resultados que resumir';

  @override
  String get importOrAddSummary =>
      'Importa tu CSV o añade resultados para preparar un resumen de la consulta.';

  @override
  String get summaryDisclaimer =>
      'El resumen refleja la información introducida o importada en Wellnote. Compruébala con los informes originales y consulta los resultados con tu profesional sanitario.';

  @override
  String range(String value) {
    return 'Intervalo: $value';
  }

  @override
  String get privacyCard =>
      'Los registros están cifrados en este móvil y el acceso a la aplicación está protegido por el bloqueo del dispositivo. Los perfiles no tienen accesos independientes.';

  @override
  String get privacyTitle => 'Privacidad y almacenamiento';

  @override
  String get privacyDetails =>
      'Los resultados y nombres de los perfiles están cifrados en este móvil. Wellnote no tiene cuenta, servidor ni servicio de sincronización. Para abrir la aplicación se requiere la autenticación del dispositivo, pero los perfiles no tienen accesos independientes. La copia de seguridad automática de Android está desactivada. Las copias cifradas requieren tu frase de recuperación. Los PDF exportados y los resúmenes copiados no están protegidos por la aplicación. Estas medidas, por sí solas, no garantizan el cumplimiento del RGPD ni de HIPAA.';

  @override
  String get close => 'Cerrar';

  @override
  String get recoverySetupTitle => 'Guarda tu frase de recuperación';

  @override
  String get recoverySetupBody =>
      'Esta frase permite recuperar la clave de cifrado si se pierde la clave del dispositivo. Para restaurar los registros en otro dispositivo, también necesitas una copia cifrada. Anótala y guárdala en un lugar privado y seguro.';

  @override
  String get recoveryPhraseWarning =>
      'Cualquiera que tenga esta frase y una copia cifrada podrá acceder a tus registros. No compartas la frase ni la guardes junto a la copia.';

  @override
  String get recoveryConfirmHint =>
      'Escribe las 24 palabras para confirmar que las has guardado';

  @override
  String get recoveryConfirmButton => 'Confirmar frase';

  @override
  String get recoveryEnterTitle => 'Recuperar acceso';

  @override
  String get recoveryRestoreBody =>
      'Los datos cifrados están presentes, pero la clave de este dispositivo no está disponible. Escribe la frase de recuperación que guardaste al configurar Wellnote.';

  @override
  String get recoveryPhraseLabel => 'Frase de recuperación';

  @override
  String get recoveryRestoreButton => 'Recuperar acceso';

  @override
  String get appLockedTitle => 'Wellnote está bloqueado';

  @override
  String get appLockedBody =>
      'Autentícate con el bloqueo de pantalla del dispositivo para abrir tus registros de salud.';

  @override
  String get unlockButton => 'Desbloquear';

  @override
  String get unlockReason =>
      'Desbloquea Wellnote para ver los registros de salud';

  @override
  String get unlockFailed => 'No se completó la autenticación.';

  @override
  String get securitySetupFailed =>
      'Wellnote no ha podido abrir tus registros de forma segura.';

  @override
  String get backupExportMenu => 'Crear copia cifrada';

  @override
  String get backupRestoreMenu => 'Restaurar copia cifrada';

  @override
  String get backupExportTitle => '¿Crear una copia cifrada?';

  @override
  String get backupExportNotice =>
      'La copia incluye todos los perfiles y resultados, cifrados con tu frase de recuperación. Guarda el archivo y la frase en lugares seguros y separados. Quien tenga ambos podrá acceder a los registros.';

  @override
  String get backupExportButton => 'Crear copia';

  @override
  String get backupSaveTitle => 'Guardar copia cifrada';

  @override
  String get backupExportComplete => 'Copia cifrada guardada.';

  @override
  String get backupRestoreTitle => '¿Restaurar una copia cifrada?';

  @override
  String get backupRestoreNotice =>
      'Los registros se combinarán con los de esta aplicación. Se conservarán los perfiles y resultados existentes; se omitirán los resultados coincidentes. Escribe la frase utilizada al crear la copia.';

  @override
  String get backupRestoreButton => 'Restaurar y combinar';

  @override
  String backupRestoreComplete(int added, int duplicates) {
    return 'Copia combinada: $added resultados añadidos; $duplicates coincidentes omitidos.';
  }

  @override
  String backupFailed(String error) {
    return 'Error en la operación de copia: $error';
  }

  @override
  String get summaryHeader => 'Wellnote — Resumen de salud para la consulta';

  @override
  String profileLabel(String profile) {
    return 'Perfil: $profile';
  }

  @override
  String preparedDate(String date) {
    return 'Preparado el $date';
  }

  @override
  String get valuesAsEntered =>
      'Valores tal como se introdujeron; compruébalos con los informes originales.';

  @override
  String get dateColumn => 'Fecha';

  @override
  String get testColumn => 'Prueba';

  @override
  String get valueColumn => 'Valor';

  @override
  String get unitColumn => 'Unidad';

  @override
  String get labColumn => 'Laboratorio';

  @override
  String get referenceColumn => 'Intervalo de referencia';
}
