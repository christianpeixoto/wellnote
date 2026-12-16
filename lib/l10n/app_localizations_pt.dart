// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get myProfile => 'O meu perfil';

  @override
  String get language => 'Idioma';

  @override
  String get appLanguage => 'Idioma da aplicação';

  @override
  String get useDeviceLanguage => 'Utilizar o idioma do dispositivo';

  @override
  String languageChangeFailed(String error) {
    return 'Não foi possível guardar a preferência de idioma: $error';
  }

  @override
  String get overview => 'Visão geral';

  @override
  String get results => 'Resultados';

  @override
  String get trends => 'Tendências';

  @override
  String get visitSummary => 'Resumo da consulta';

  @override
  String get appGuide => 'Separadores e perfis';

  @override
  String get appGuideTitle => 'Um guia rápido';

  @override
  String get appGuideProfilesTitle => 'Perfis e visão geral';

  @override
  String get appGuideProfilesBody =>
      'Cada perfil mantém separados os registos de uma pessoa. Use o nome do perfil abaixo do título para mudar ou adicionar perfis. Os perfis são coleções, não contas separadas. A visão geral resume o perfil selecionado.';

  @override
  String get appGuideResultsTitle => 'Resultados de análises';

  @override
  String get appGuideResultsBody =>
      'Pesquise a lista completa do perfil selecionado. Adicione um resultado ou importe um CSV aqui; a importação é feita para o perfil selecionado.';

  @override
  String get appGuideTrendsTitle => 'Tendências';

  @override
  String get appGuideTrendsBody =>
      'Acompanhe uma análise numérica ao longo do tempo. O gráfico mostra apenas resultados com a mesma unidade e não os interpreta.';

  @override
  String get appGuideVisitTitle => 'Resumo da consulta';

  @override
  String get appGuideVisitBody =>
      'Veja os resultados deste perfil agrupados por análise, dos mais recentes aos mais antigos. Copie o resumo ou exporte um PDF para a consulta.';

  @override
  String get appGuideSkip => 'Ignorar';

  @override
  String get appGuideNext => 'Seguinte';

  @override
  String get appGuideDone => 'Concluir';

  @override
  String appGuideStep(int current, int total) {
    return 'Página $current de $total';
  }

  @override
  String appGuideSaveFailed(String error) {
    return 'Não foi possível guardar a preferência do guia: $error';
  }

  @override
  String get savedOnPhone => '· Guardado neste telemóvel';

  @override
  String get switchProfile => 'Mudar de perfil';

  @override
  String get addProfile => 'Adicionar perfil';

  @override
  String get profileName => 'Nome do perfil';

  @override
  String get cancel => 'Cancelar';

  @override
  String get create => 'Criar';

  @override
  String get profileCreated => 'Perfil criado. Os registos ficam separados.';

  @override
  String profileSwitchFailed(String error) {
    return 'Não foi possível mudar de perfil: $error';
  }

  @override
  String profileCreateFailed(String error) {
    return 'Não foi possível criar o perfil: $error';
  }

  @override
  String profileLoadFailed(String error) {
    return 'Não foi possível abrir os perfis ou resultados guardados: $error';
  }

  @override
  String get importCsv => 'Importar CSV';

  @override
  String get importTitle => 'Importar resultados de análises?';

  @override
  String importReady(int count, String profile) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# linhas estão prontas',
      one: '# linha está pronta',
    );
    return '$_temp0 para importar para $profile. Os resultados correspondentes já guardados neste dispositivo serão ignorados. O CSV permanece neste telemóvel.';
  }

  @override
  String get import => 'Importar';

  @override
  String importSummary(int added, int duplicates) {
    String _temp0 = intl.Intl.pluralLogic(
      added,
      locale: localeName,
      other: '# resultados adicionados',
      one: '# resultado adicionado',
    );
    String _temp1 = intl.Intl.pluralLogic(
      duplicates,
      locale: localeName,
      other: '# linhas repetidas ignoradas',
      one: '# linha repetida ignorada',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String csvNotImported(String error) {
    return 'CSV não importado: $error';
  }

  @override
  String csvImportFailed(String error) {
    return 'Falha ao importar o CSV: $error';
  }

  @override
  String get csvEmpty => 'O ficheiro CSV está vazio.';

  @override
  String csvMissingColumn(String column) {
    return 'Falta a coluna \"$column\" no CSV.';
  }

  @override
  String csvRowMissingFields(int row) {
    return 'A linha $row precisa de data, marcador e valor.';
  }

  @override
  String csvRowInvalidDate(int row) {
    return 'A data da linha $row é inválida. Utilize YYYY-MM-DD.';
  }

  @override
  String csvRowInvalidCalendarDate(int row) {
    return 'A data do calendário na linha $row é inválida.';
  }

  @override
  String get csvNoRows => 'Não foram encontradas linhas de resultados no CSV.';

  @override
  String get csvInvalidQuote => 'O CSV contém aspas inválidas.';

  @override
  String get csvUnclosedQuote =>
      'O CSV contém um campo entre aspas que não foi fechado.';

  @override
  String csvInvalidQuoteFallback(String error) {
    return 'O CSV contém um formato inválido: $error';
  }

  @override
  String get addResult => 'Adicionar resultado';

  @override
  String get addLabResult => 'Adicionar resultado de análise';

  @override
  String get testMarker => 'Análise ou marcador *';

  @override
  String get testMarkerHint => 'ex.: HbA1c, glicose, LDL';

  @override
  String get value => 'Valor *';

  @override
  String get valueHint => 'Introduza como aparece no relatório';

  @override
  String get unit => 'Unidade';

  @override
  String get testDate => 'Data da análise';

  @override
  String get labOrHospital => 'Laboratório ou hospital';

  @override
  String get referenceRange => 'Intervalo de referência (como impresso)';

  @override
  String get notes => 'Notas';

  @override
  String get saveResult => 'Guardar resultado';

  @override
  String get required => 'Obrigatório';

  @override
  String get resultSaved => 'Resultado guardado neste telemóvel.';

  @override
  String resultSaveFailed(String error) {
    return 'Não foi possível guardar o resultado: $error';
  }

  @override
  String clearProfileTitle(String profile) {
    return 'Apagar os dados de $profile?';
  }

  @override
  String clearProfileBody(String profile) {
    return 'Isto remove deste telemóvel os resultados de análises guardados para $profile. Os outros perfis não são alterados. Esta ação não pode ser anulada.';
  }

  @override
  String get clearData => 'Apagar dados';

  @override
  String get profileDataCleared =>
      'Os dados guardados deste perfil foram apagados.';

  @override
  String clearFailed(String error) {
    return 'Não foi possível apagar os dados guardados: $error';
  }

  @override
  String get visitCopied => 'Resumo da consulta copiado.';

  @override
  String get moreOptions => 'Mais opções';

  @override
  String get privacyStorage => 'Privacidade e armazenamento';

  @override
  String get clearProfileData => 'Apagar dados do perfil';

  @override
  String get useDarkTheme => 'Usar tema escuro';

  @override
  String get useLightTheme => 'Usar tema claro';

  @override
  String themeChangeFailed(String error) {
    return 'Não foi possível guardar a preferência de tema: $error';
  }

  @override
  String get tryAgain => 'Tentar novamente';

  @override
  String get overviewHeadline => 'Uma visão mais clara ao longo do tempo.';

  @override
  String get overviewIntro =>
      'Reúna resultados de diferentes laboratórios e leve-os à sua próxima consulta.';

  @override
  String get resultsStat => 'Resultados';

  @override
  String get testTypes => 'Tipos de análise';

  @override
  String get latest => 'Mais recente';

  @override
  String get yourTrends => 'As suas tendências';

  @override
  String get numericResultsSameUnit => 'Resultados numéricos · mesma unidade';

  @override
  String get timelineStarts => 'O seu histórico começa aqui';

  @override
  String get importOrAddTimeline =>
      'Importe o seu CSV ou adicione um resultado para ver o histórico.';

  @override
  String get chartRecordedOnly =>
      'O gráfico mostra apenas os valores registados; não os interpreta.';

  @override
  String get recentResults => 'Resultados recentes';

  @override
  String get asEntered => 'Conforme introduzido';

  @override
  String get noResultsYet => 'Ainda não existem resultados';

  @override
  String get resultsAppearHere =>
      'Os seus resultados de saúde aparecem aqui após a importação.';

  @override
  String get welcomeHeadline => 'Reúna os seus registos';

  @override
  String get welcomeBody =>
      'Importe o CSV de análises deste perfil através deste telemóvel. Os registos ficam separados dos outros perfis.';

  @override
  String get searchHint => 'Pesquisar análises, laboratórios ou notas';

  @override
  String get clearSearch => 'Limpar pesquisa';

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
  String get noResultsImported => 'Nenhum resultado de análise importado';

  @override
  String get noMatches => 'Sem correspondências';

  @override
  String get useUpload =>
      'Utilize o botão de importação para importar o seu CSV.';

  @override
  String get tryDifferentSearch => 'Experimente outro termo de pesquisa.';

  @override
  String get compareResults =>
      'Compare os seus valores registados ao longo do tempo.';

  @override
  String get noNumericResults => 'Não há resultados numéricos para apresentar';

  @override
  String get noNumericResultsMessage =>
      'Importe resultados numéricos para ver o histórico. Valores em texto, como “Negativo”, continuam na lista de resultados.';

  @override
  String get testAndUnit => 'Análise e unidade';

  @override
  String numericResultsRange(int count, String start, String end) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# resultados numéricos',
      one: '# resultado numérico',
    );
    return '$_temp0 · $start a $end';
  }

  @override
  String get trendDisclaimer =>
      'Os valores são apresentados como registados. Unidades diferentes são representadas separadamente; este gráfico não avalia a saúde nem a evolução do tratamento.';

  @override
  String get visitIntro => 'Leve à consulta um registo do que introduziu.';

  @override
  String get healthVisitSummary => 'Resumo de saúde para consulta';

  @override
  String visitSummaryMeta(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# resultados',
      one: '# resultado',
    );
    return '$_temp0 · preparado em $date';
  }

  @override
  String get copySummary => 'Copiar resumo';

  @override
  String get exportPdf => 'Exportar PDF';

  @override
  String get pdfExportTitle => 'Exportar resumo da consulta?';

  @override
  String pdfExportNotice(String profile) {
    return 'O PDF inclui todos os resultados de $profile e pode conter informações de saúde sensíveis. Depois de o gerar, pode guardá-lo, partilhá-lo ou imprimi-lo. Qualquer pessoa com acesso ao PDF poderá ver estas informações.';
  }

  @override
  String get pdfExportContinue => 'Continuar';

  @override
  String get pdfExportActionsTitle => 'O que pretende fazer com o PDF?';

  @override
  String get pdfSave => 'Guardar no dispositivo';

  @override
  String get pdfShare => 'Partilhar PDF';

  @override
  String get pdfPrint => 'Imprimir PDF';

  @override
  String get pdfSaved => 'PDF guardado.';

  @override
  String pdfExportFailed(String error) {
    return 'Não foi possível gerar ou abrir o PDF: $error';
  }

  @override
  String get notesColumn => 'Notas';

  @override
  String get noResultsToSummarize => 'Não há resultados para resumir';

  @override
  String get importOrAddSummary =>
      'Importe o seu CSV ou adicione resultados para preparar um resumo da consulta.';

  @override
  String get summaryDisclaimer =>
      'O resumo reflete as informações introduzidas ou importadas no Wellnote. Confira os relatórios originais e fale sobre os resultados com o seu profissional de saúde.';

  @override
  String range(String value) {
    return 'Referência: $value';
  }

  @override
  String get privacyCard =>
      'Os registos são encriptados neste telemóvel e o acesso à aplicação é protegido pelo bloqueio do dispositivo. Os perfis não têm inícios de sessão separados.';

  @override
  String get privacyTitle => 'Privacidade e armazenamento';

  @override
  String get privacyDetails =>
      'Os resultados e nomes dos perfis são encriptados neste telemóvel. O Wellnote não tem conta, servidor nem sincronização. Para abrir a aplicação, é necessário autenticar com o bloqueio do dispositivo, mas os perfis não têm inícios de sessão separados. A cópia de segurança automática do Android está desativada. As cópias de segurança encriptadas exigem a frase de recuperação. Os PDFs exportados e os resumos copiados não são protegidos pela aplicação. Estas medidas, por si só, não tornam o Wellnote compatível com o RGPD ou a HIPAA.';

  @override
  String get close => 'Fechar';

  @override
  String get recoverySetupTitle => 'Guarde a frase de recuperação';

  @override
  String get recoverySetupBody =>
      'Esta frase pode recuperar a chave de encriptação se a chave do dispositivo se perder. Para restaurar os registos noutro dispositivo, também precisa de uma cópia de segurança encriptada. Anote a frase e guarde-a num local privado e seguro.';

  @override
  String get recoveryPhraseWarning =>
      'Quem tiver esta frase e uma cópia de segurança encriptada poderá aceder aos seus registos. Não partilhe a frase nem a guarde junto da cópia.';

  @override
  String get recoveryConfirmHint =>
      'Introduza as 24 palavras para confirmar que as guardou';

  @override
  String get recoveryConfirmButton => 'Confirmar frase';

  @override
  String get recoveryEnterTitle => 'Recuperar acesso';

  @override
  String get recoveryRestoreBody =>
      'Os dados encriptados estão presentes, mas a chave deste dispositivo não está disponível. Introduza a frase de recuperação que guardou ao configurar o Wellnote.';

  @override
  String get recoveryPhraseLabel => 'Frase de recuperação';

  @override
  String get recoveryRestoreButton => 'Recuperar acesso';

  @override
  String get appLockedTitle => 'Wellnote está bloqueado';

  @override
  String get appLockedBody =>
      'Autentique-se com o bloqueio de ecrã do dispositivo para abrir os seus registos de saúde.';

  @override
  String get unlockButton => 'Desbloquear';

  @override
  String get unlockReason =>
      'Desbloqueie o Wellnote para ver os registos de saúde';

  @override
  String get unlockFailed => 'A autenticação não foi concluída.';

  @override
  String get securitySetupFailed =>
      'O Wellnote não conseguiu abrir os seus registos em segurança.';

  @override
  String get backupExportMenu => 'Criar cópia de segurança encriptada';

  @override
  String get backupRestoreMenu => 'Restaurar cópia de segurança encriptada';

  @override
  String get backupExportTitle => 'Criar cópia de segurança encriptada?';

  @override
  String get backupExportNotice =>
      'A cópia contém todos os perfis e resultados de análises, encriptados com a sua frase de recuperação. Guarde o ficheiro e a frase em locais seguros e separados. Quem tiver ambos poderá aceder aos registos.';

  @override
  String get backupExportButton => 'Criar cópia';

  @override
  String get backupSaveTitle => 'Guardar cópia encriptada';

  @override
  String get backupExportComplete => 'Cópia de segurança encriptada guardada.';

  @override
  String get backupRestoreTitle => 'Restaurar cópia de segurança encriptada?';

  @override
  String get backupRestoreNotice =>
      'Os registos serão unidos aos desta aplicação. Os perfis e resultados existentes serão mantidos; os resultados correspondentes serão ignorados. Introduza a frase usada quando a cópia foi criada.';

  @override
  String get backupRestoreButton => 'Restaurar e unir';

  @override
  String backupRestoreComplete(int added, int duplicates) {
    return 'Cópia unida: $added resultados adicionados; $duplicates correspondentes ignorados.';
  }

  @override
  String backupFailed(String error) {
    return 'Falha na operação de cópia de segurança: $error';
  }

  @override
  String get summaryHeader => 'Wellnote — Resumo de saúde para consulta';

  @override
  String profileLabel(String profile) {
    return 'Perfil: $profile';
  }

  @override
  String preparedDate(String date) {
    return 'Preparado em $date';
  }

  @override
  String get valuesAsEntered =>
      'Valores conforme introduzidos; confirme nos relatórios originais.';

  @override
  String get dateColumn => 'Data';

  @override
  String get testColumn => 'Análise';

  @override
  String get valueColumn => 'Valor';

  @override
  String get unitColumn => 'Unidade';

  @override
  String get labColumn => 'Laboratório';

  @override
  String get referenceColumn => 'Intervalo de referência';
}

/// The translations for Portuguese, as used in Brazil (`pt_BR`).
class AppLocalizationsPtBr extends AppLocalizationsPt {
  AppLocalizationsPtBr() : super('pt_BR');

  @override
  String get myProfile => 'Meu perfil';

  @override
  String get language => 'Idioma';

  @override
  String get appLanguage => 'Idioma do aplicativo';

  @override
  String get useDeviceLanguage => 'Usar idioma do dispositivo';

  @override
  String languageChangeFailed(String error) {
    return 'Não foi possível salvar a preferência de idioma: $error';
  }

  @override
  String get overview => 'Visão geral';

  @override
  String get results => 'Resultados';

  @override
  String get trends => 'Tendências';

  @override
  String get visitSummary => 'Resumo da consulta';

  @override
  String get appGuide => 'Abas e perfis';

  @override
  String get appGuideTitle => 'Um guia rápido';

  @override
  String get appGuideProfilesTitle => 'Perfis e visão geral';

  @override
  String get appGuideProfilesBody =>
      'Cada perfil mantém separados os registros de uma pessoa. Use o nome do perfil abaixo do título para trocar ou adicionar perfis. Perfis são coleções, não contas separadas. A visão geral resume o perfil selecionado.';

  @override
  String get appGuideResultsTitle => 'Resultados de exames';

  @override
  String get appGuideResultsBody =>
      'Pesquise a lista completa do perfil selecionado. Adicione um resultado ou importe um CSV aqui; a importação vai para o perfil selecionado.';

  @override
  String get appGuideTrendsTitle => 'Tendências';

  @override
  String get appGuideTrendsBody =>
      'Acompanhe um exame numérico ao longo do tempo. O gráfico mostra apenas resultados com a mesma unidade e não os interpreta.';

  @override
  String get appGuideVisitTitle => 'Resumo da consulta';

  @override
  String get appGuideVisitBody =>
      'Veja os resultados deste perfil agrupados por exame, dos mais recentes aos mais antigos. Copie o resumo ou exporte um PDF para a consulta.';

  @override
  String get appGuideSkip => 'Pular';

  @override
  String get appGuideNext => 'Avançar';

  @override
  String get appGuideDone => 'Concluir';

  @override
  String appGuideStep(int current, int total) {
    return 'Página $current de $total';
  }

  @override
  String appGuideSaveFailed(String error) {
    return 'Não foi possível salvar a preferência do guia: $error';
  }

  @override
  String get savedOnPhone => '· Salvo neste celular';

  @override
  String get switchProfile => 'Trocar perfil';

  @override
  String get addProfile => 'Adicionar perfil';

  @override
  String get profileName => 'Nome do perfil';

  @override
  String get cancel => 'Cancelar';

  @override
  String get create => 'Criar';

  @override
  String get profileCreated => 'Perfil criado. Os registros ficam separados.';

  @override
  String profileSwitchFailed(String error) {
    return 'Não foi possível trocar de perfil: $error';
  }

  @override
  String profileCreateFailed(String error) {
    return 'Não foi possível criar o perfil: $error';
  }

  @override
  String profileLoadFailed(String error) {
    return 'Não foi possível abrir os perfis ou resultados salvos: $error';
  }

  @override
  String get importCsv => 'Importar CSV';

  @override
  String get importTitle => 'Importar resultados de exames?';

  @override
  String importReady(int count, String profile) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# linhas estão prontas',
      one: '# linha está pronta',
    );
    return '$_temp0 para importar para $profile. Resultados correspondentes já salvos neste dispositivo serão ignorados. O CSV permanece neste celular.';
  }

  @override
  String get import => 'Importar';

  @override
  String importSummary(int added, int duplicates) {
    String _temp0 = intl.Intl.pluralLogic(
      added,
      locale: localeName,
      other: '# resultados adicionados',
      one: '# resultado adicionado',
    );
    String _temp1 = intl.Intl.pluralLogic(
      duplicates,
      locale: localeName,
      other: '# linhas repetidas ignoradas',
      one: '# linha repetida ignorada',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String csvNotImported(String error) {
    return 'CSV não importado: $error';
  }

  @override
  String csvImportFailed(String error) {
    return 'Falha ao importar CSV: $error';
  }

  @override
  String get csvEmpty => 'O arquivo CSV está vazio.';

  @override
  String csvMissingColumn(String column) {
    return 'Está faltando a coluna \"$column\" no CSV.';
  }

  @override
  String csvRowMissingFields(int row) {
    return 'A linha $row precisa de data, marcador e valor.';
  }

  @override
  String csvRowInvalidDate(int row) {
    return 'A data da linha $row é inválida. Use YYYY-MM-DD.';
  }

  @override
  String csvRowInvalidCalendarDate(int row) {
    return 'A data do calendário na linha $row é inválida.';
  }

  @override
  String get csvNoRows => 'Não foram encontradas linhas de resultados no CSV.';

  @override
  String get csvInvalidQuote => 'O CSV contém aspas inválidas.';

  @override
  String get csvUnclosedQuote =>
      'O CSV contém um campo entre aspas que não foi fechado.';

  @override
  String csvInvalidQuoteFallback(String error) {
    return 'O CSV contém um formato inválido: $error';
  }

  @override
  String get addResult => 'Adicionar resultado';

  @override
  String get addLabResult => 'Adicionar resultado de exame';

  @override
  String get testMarker => 'Exame ou marcador *';

  @override
  String get testMarkerHint => 'ex.: HbA1c, glicose, LDL';

  @override
  String get value => 'Valor *';

  @override
  String get valueHint => 'Digite como aparece no laudo';

  @override
  String get unit => 'Unidade';

  @override
  String get testDate => 'Data do exame';

  @override
  String get labOrHospital => 'Laboratório ou hospital';

  @override
  String get referenceRange => 'Faixa de referência (como impressa)';

  @override
  String get notes => 'Observações';

  @override
  String get saveResult => 'Salvar resultado';

  @override
  String get required => 'Obrigatório';

  @override
  String get resultSaved => 'Resultado salvo neste celular.';

  @override
  String resultSaveFailed(String error) {
    return 'Não foi possível salvar o resultado: $error';
  }

  @override
  String clearProfileTitle(String profile) {
    return 'Apagar os dados de $profile?';
  }

  @override
  String clearProfileBody(String profile) {
    return 'Isso removerá deste celular os resultados de exames salvos para $profile. Os outros perfis não serão alterados. Esta ação não pode ser desfeita.';
  }

  @override
  String get clearData => 'Apagar dados';

  @override
  String get profileDataCleared =>
      'Os dados salvos deste perfil foram apagados.';

  @override
  String clearFailed(String error) {
    return 'Não foi possível apagar os dados salvos: $error';
  }

  @override
  String get visitCopied => 'Resumo da consulta copiado.';

  @override
  String get moreOptions => 'Mais opções';

  @override
  String get privacyStorage => 'Privacidade e armazenamento';

  @override
  String get clearProfileData => 'Apagar dados do perfil';

  @override
  String get useDarkTheme => 'Usar tema escuro';

  @override
  String get useLightTheme => 'Usar tema claro';

  @override
  String themeChangeFailed(String error) {
    return 'Não foi possível salvar a preferência de tema: $error';
  }

  @override
  String get tryAgain => 'Tentar novamente';

  @override
  String get overviewHeadline => 'Uma visão mais clara ao longo do tempo.';

  @override
  String get overviewIntro =>
      'Reúna resultados de diferentes laboratórios e leve-os à sua próxima consulta.';

  @override
  String get resultsStat => 'Resultados';

  @override
  String get testTypes => 'Tipos de exame';

  @override
  String get latest => 'Mais recente';

  @override
  String get yourTrends => 'Suas tendências';

  @override
  String get numericResultsSameUnit => 'Resultados numéricos · mesma unidade';

  @override
  String get timelineStarts => 'Seu histórico começa aqui';

  @override
  String get importOrAddTimeline =>
      'Importe seu CSV ou adicione um resultado para ver o histórico.';

  @override
  String get chartRecordedOnly =>
      'O gráfico mostra apenas os valores registrados; ele não os interpreta.';

  @override
  String get recentResults => 'Resultados recentes';

  @override
  String get asEntered => 'Como informado';

  @override
  String get noResultsYet => 'Ainda não há resultados';

  @override
  String get resultsAppearHere =>
      'Seus resultados de saúde aparecerão aqui após a importação.';

  @override
  String get welcomeHeadline => 'Reúna seus registros';

  @override
  String get welcomeBody =>
      'Importe o CSV de exames deste perfil pelo celular. Os registros ficam separados dos outros perfis.';

  @override
  String get searchHint => 'Buscar exames, laboratórios ou observações';

  @override
  String get clearSearch => 'Limpar busca';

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
  String get noResultsImported => 'Nenhum resultado de exame importado';

  @override
  String get noMatches => 'Nenhum resultado encontrado';

  @override
  String get useUpload => 'Use o botão de importação para importar seu CSV.';

  @override
  String get tryDifferentSearch => 'Tente outro termo de busca.';

  @override
  String get compareResults =>
      'Compare seus valores registrados ao longo do tempo.';

  @override
  String get noNumericResults => 'Não há resultados numéricos para mostrar';

  @override
  String get noNumericResultsMessage =>
      'Importe resultados numéricos para ver o histórico. Valores em texto, como “Negativo”, continuam na lista de resultados.';

  @override
  String get testAndUnit => 'Exame e unidade';

  @override
  String numericResultsRange(int count, String start, String end) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# resultados numéricos',
      one: '# resultado numérico',
    );
    return '$_temp0 · $start a $end';
  }

  @override
  String get trendDisclaimer =>
      'Os valores são exibidos como registrados. Unidades diferentes são mostradas separadamente; este gráfico não avalia a saúde nem a evolução do tratamento.';

  @override
  String get visitIntro =>
      'Leve um registro do que você informou à sua consulta.';

  @override
  String get healthVisitSummary => 'Resumo de saúde para consulta';

  @override
  String visitSummaryMeta(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# resultados',
      one: '# resultado',
    );
    return '$_temp0 · preparado em $date';
  }

  @override
  String get copySummary => 'Copiar resumo';

  @override
  String get exportPdf => 'Exportar PDF';

  @override
  String get pdfExportTitle => 'Exportar resumo da consulta?';

  @override
  String pdfExportNotice(String profile) {
    return 'O PDF inclui todos os resultados de $profile e pode conter informações de saúde sensíveis. Depois de gerá-lo, você poderá salvar, compartilhar ou imprimir. Qualquer pessoa com acesso ao PDF poderá ver essas informações.';
  }

  @override
  String get pdfExportContinue => 'Continuar';

  @override
  String get pdfExportActionsTitle => 'O que você quer fazer com o PDF?';

  @override
  String get pdfSave => 'Salvar no dispositivo';

  @override
  String get pdfShare => 'Compartilhar PDF';

  @override
  String get pdfPrint => 'Imprimir PDF';

  @override
  String get pdfSaved => 'PDF salvo.';

  @override
  String pdfExportFailed(String error) {
    return 'Não foi possível gerar ou abrir o PDF: $error';
  }

  @override
  String get notesColumn => 'Observações';

  @override
  String get noResultsToSummarize => 'Não há resultados para resumir';

  @override
  String get importOrAddSummary =>
      'Importe seu CSV ou adicione resultados para preparar um resumo da consulta.';

  @override
  String get summaryDisclaimer =>
      'O resumo reflete as informações inseridas ou importadas no Wellnote. Confira os laudos originais e converse com seu profissional de saúde.';

  @override
  String range(String value) {
    return 'Referência: $value';
  }

  @override
  String get privacyCard =>
      'Os registros são criptografados neste celular e o acesso ao aplicativo é protegido pelo bloqueio do dispositivo. Os perfis não têm logins separados.';

  @override
  String get privacyTitle => 'Privacidade e armazenamento';

  @override
  String get privacyDetails =>
      'Os resultados e nomes dos perfis são criptografados neste celular. O Wellnote não tem conta, servidor nem sincronização. Para abrir o aplicativo, é necessário autenticar com o bloqueio do dispositivo, mas os perfis não têm logins separados. O backup automático do Android está desativado. Backups criptografados exigem sua frase de recuperação. PDFs exportados e resumos copiados não são protegidos pelo aplicativo. Essas medidas, por si só, não tornam o Wellnote compatível com a LGPD ou a HIPAA.';

  @override
  String get close => 'Fechar';

  @override
  String get recoverySetupTitle => 'Guarde sua frase de recuperação';

  @override
  String get recoverySetupBody =>
      'Esta frase pode recuperar a chave de criptografia se a chave do dispositivo for perdida. Para restaurar os registros em outro dispositivo, você também precisa de um backup criptografado. Anote a frase e guarde-a em um lugar privado e seguro.';

  @override
  String get recoveryPhraseWarning =>
      'Quem tiver esta frase e um backup criptografado poderá acessar seus registros. Não compartilhe nem guarde a frase junto ao backup.';

  @override
  String get recoveryConfirmHint =>
      'Digite as 24 palavras para confirmar que as guardou';

  @override
  String get recoveryConfirmButton => 'Confirmar frase';

  @override
  String get recoveryEnterTitle => 'Recuperar acesso';

  @override
  String get recoveryRestoreBody =>
      'Os dados criptografados estão presentes, mas a chave deste dispositivo não está disponível. Digite a frase de recuperação que você guardou ao configurar o Wellnote.';

  @override
  String get recoveryPhraseLabel => 'Frase de recuperação';

  @override
  String get recoveryRestoreButton => 'Recuperar acesso';

  @override
  String get appLockedTitle => 'Wellnote está bloqueado';

  @override
  String get appLockedBody =>
      'Autentique com o bloqueio de tela do dispositivo para abrir seus registros de saúde.';

  @override
  String get unlockButton => 'Desbloquear';

  @override
  String get unlockReason =>
      'Desbloqueie o Wellnote para ver os registros de saúde';

  @override
  String get unlockFailed => 'A autenticação não foi concluída.';

  @override
  String get securitySetupFailed =>
      'O Wellnote não conseguiu abrir seus registros com segurança.';

  @override
  String get backupExportMenu => 'Criar backup criptografado';

  @override
  String get backupRestoreMenu => 'Restaurar backup criptografado';

  @override
  String get backupExportTitle => 'Criar backup criptografado?';

  @override
  String get backupExportNotice =>
      'O backup contém todos os perfis e resultados de exames, criptografados com sua frase de recuperação. Guarde o arquivo e a frase em locais seguros e separados. Quem tiver ambos poderá acessar os registros.';

  @override
  String get backupExportButton => 'Criar backup';

  @override
  String get backupSaveTitle => 'Salvar backup criptografado';

  @override
  String get backupExportComplete => 'Backup criptografado salvo.';

  @override
  String get backupRestoreTitle => 'Restaurar backup criptografado?';

  @override
  String get backupRestoreNotice =>
      'Os registros serão mesclados com os deste aplicativo. Os perfis e resultados existentes serão mantidos; resultados correspondentes serão ignorados. Digite a frase usada ao criar o backup.';

  @override
  String get backupRestoreButton => 'Restaurar e mesclar';

  @override
  String backupRestoreComplete(int added, int duplicates) {
    return 'Backup mesclado: $added resultados adicionados; $duplicates correspondentes ignorados.';
  }

  @override
  String backupFailed(String error) {
    return 'Falha na operação de backup: $error';
  }

  @override
  String get summaryHeader => 'Wellnote — Resumo de saúde para consulta';

  @override
  String profileLabel(String profile) {
    return 'Perfil: $profile';
  }

  @override
  String preparedDate(String date) {
    return 'Preparado em $date';
  }

  @override
  String get valuesAsEntered =>
      'Valores conforme informados; confira nos laudos originais.';

  @override
  String get dateColumn => 'Data';

  @override
  String get testColumn => 'Exame';

  @override
  String get valueColumn => 'Valor';

  @override
  String get unitColumn => 'Unidade';

  @override
  String get labColumn => 'Laboratório';

  @override
  String get referenceColumn => 'Faixa de referência';
}

/// The translations for Portuguese, as used in Portugal (`pt_PT`).
class AppLocalizationsPtPt extends AppLocalizationsPt {
  AppLocalizationsPtPt() : super('pt_PT');

  @override
  String get myProfile => 'O meu perfil';

  @override
  String get language => 'Idioma';

  @override
  String get appLanguage => 'Idioma da aplicação';

  @override
  String get useDeviceLanguage => 'Utilizar o idioma do dispositivo';

  @override
  String languageChangeFailed(String error) {
    return 'Não foi possível guardar a preferência de idioma: $error';
  }

  @override
  String get overview => 'Visão geral';

  @override
  String get results => 'Resultados';

  @override
  String get trends => 'Tendências';

  @override
  String get visitSummary => 'Resumo da consulta';

  @override
  String get appGuide => 'Separadores e perfis';

  @override
  String get appGuideTitle => 'Um guia rápido';

  @override
  String get appGuideProfilesTitle => 'Perfis e visão geral';

  @override
  String get appGuideProfilesBody =>
      'Cada perfil mantém separados os registos de uma pessoa. Use o nome do perfil abaixo do título para mudar ou adicionar perfis. Os perfis são coleções, não contas separadas. A visão geral resume o perfil selecionado.';

  @override
  String get appGuideResultsTitle => 'Resultados de análises';

  @override
  String get appGuideResultsBody =>
      'Pesquise a lista completa do perfil selecionado. Adicione um resultado ou importe um CSV aqui; a importação é feita para o perfil selecionado.';

  @override
  String get appGuideTrendsTitle => 'Tendências';

  @override
  String get appGuideTrendsBody =>
      'Acompanhe uma análise numérica ao longo do tempo. O gráfico mostra apenas resultados com a mesma unidade e não os interpreta.';

  @override
  String get appGuideVisitTitle => 'Resumo da consulta';

  @override
  String get appGuideVisitBody =>
      'Veja os resultados deste perfil agrupados por análise, dos mais recentes aos mais antigos. Copie o resumo ou exporte um PDF para a consulta.';

  @override
  String get appGuideSkip => 'Ignorar';

  @override
  String get appGuideNext => 'Seguinte';

  @override
  String get appGuideDone => 'Concluir';

  @override
  String appGuideStep(int current, int total) {
    return 'Página $current de $total';
  }

  @override
  String appGuideSaveFailed(String error) {
    return 'Não foi possível guardar a preferência do guia: $error';
  }

  @override
  String get savedOnPhone => '· Guardado neste telemóvel';

  @override
  String get switchProfile => 'Mudar de perfil';

  @override
  String get addProfile => 'Adicionar perfil';

  @override
  String get profileName => 'Nome do perfil';

  @override
  String get cancel => 'Cancelar';

  @override
  String get create => 'Criar';

  @override
  String get profileCreated => 'Perfil criado. Os registos ficam separados.';

  @override
  String profileSwitchFailed(String error) {
    return 'Não foi possível mudar de perfil: $error';
  }

  @override
  String profileCreateFailed(String error) {
    return 'Não foi possível criar o perfil: $error';
  }

  @override
  String profileLoadFailed(String error) {
    return 'Não foi possível abrir os perfis ou resultados guardados: $error';
  }

  @override
  String get importCsv => 'Importar CSV';

  @override
  String get importTitle => 'Importar resultados de análises?';

  @override
  String importReady(int count, String profile) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# linhas estão prontas',
      one: '# linha está pronta',
    );
    return '$_temp0 para importar para $profile. Os resultados correspondentes já guardados neste dispositivo serão ignorados. O CSV permanece neste telemóvel.';
  }

  @override
  String get import => 'Importar';

  @override
  String importSummary(int added, int duplicates) {
    String _temp0 = intl.Intl.pluralLogic(
      added,
      locale: localeName,
      other: '# resultados adicionados',
      one: '# resultado adicionado',
    );
    String _temp1 = intl.Intl.pluralLogic(
      duplicates,
      locale: localeName,
      other: '# linhas repetidas ignoradas',
      one: '# linha repetida ignorada',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String csvNotImported(String error) {
    return 'CSV não importado: $error';
  }

  @override
  String csvImportFailed(String error) {
    return 'Falha ao importar o CSV: $error';
  }

  @override
  String get csvEmpty => 'O ficheiro CSV está vazio.';

  @override
  String csvMissingColumn(String column) {
    return 'Falta a coluna \"$column\" no CSV.';
  }

  @override
  String csvRowMissingFields(int row) {
    return 'A linha $row precisa de data, marcador e valor.';
  }

  @override
  String csvRowInvalidDate(int row) {
    return 'A data da linha $row é inválida. Utilize YYYY-MM-DD.';
  }

  @override
  String csvRowInvalidCalendarDate(int row) {
    return 'A data do calendário na linha $row é inválida.';
  }

  @override
  String get csvNoRows => 'Não foram encontradas linhas de resultados no CSV.';

  @override
  String get csvInvalidQuote => 'O CSV contém aspas inválidas.';

  @override
  String get csvUnclosedQuote =>
      'O CSV contém um campo entre aspas que não foi fechado.';

  @override
  String csvInvalidQuoteFallback(String error) {
    return 'O CSV contém um formato inválido: $error';
  }

  @override
  String get addResult => 'Adicionar resultado';

  @override
  String get addLabResult => 'Adicionar resultado de análise';

  @override
  String get testMarker => 'Análise ou marcador *';

  @override
  String get testMarkerHint => 'ex.: HbA1c, glicose, LDL';

  @override
  String get value => 'Valor *';

  @override
  String get valueHint => 'Introduza como aparece no relatório';

  @override
  String get unit => 'Unidade';

  @override
  String get testDate => 'Data da análise';

  @override
  String get labOrHospital => 'Laboratório ou hospital';

  @override
  String get referenceRange => 'Intervalo de referência (como impresso)';

  @override
  String get notes => 'Notas';

  @override
  String get saveResult => 'Guardar resultado';

  @override
  String get required => 'Obrigatório';

  @override
  String get resultSaved => 'Resultado guardado neste telemóvel.';

  @override
  String resultSaveFailed(String error) {
    return 'Não foi possível guardar o resultado: $error';
  }

  @override
  String clearProfileTitle(String profile) {
    return 'Apagar os dados de $profile?';
  }

  @override
  String clearProfileBody(String profile) {
    return 'Isto remove deste telemóvel os resultados de análises guardados para $profile. Os outros perfis não são alterados. Esta ação não pode ser anulada.';
  }

  @override
  String get clearData => 'Apagar dados';

  @override
  String get profileDataCleared =>
      'Os dados guardados deste perfil foram apagados.';

  @override
  String clearFailed(String error) {
    return 'Não foi possível apagar os dados guardados: $error';
  }

  @override
  String get visitCopied => 'Resumo da consulta copiado.';

  @override
  String get moreOptions => 'Mais opções';

  @override
  String get privacyStorage => 'Privacidade e armazenamento';

  @override
  String get clearProfileData => 'Apagar dados do perfil';

  @override
  String get useDarkTheme => 'Usar tema escuro';

  @override
  String get useLightTheme => 'Usar tema claro';

  @override
  String themeChangeFailed(String error) {
    return 'Não foi possível guardar a preferência de tema: $error';
  }

  @override
  String get tryAgain => 'Tentar novamente';

  @override
  String get overviewHeadline => 'Uma visão mais clara ao longo do tempo.';

  @override
  String get overviewIntro =>
      'Reúna resultados de diferentes laboratórios e leve-os à sua próxima consulta.';

  @override
  String get resultsStat => 'Resultados';

  @override
  String get testTypes => 'Tipos de análise';

  @override
  String get latest => 'Mais recente';

  @override
  String get yourTrends => 'As suas tendências';

  @override
  String get numericResultsSameUnit => 'Resultados numéricos · mesma unidade';

  @override
  String get timelineStarts => 'O seu histórico começa aqui';

  @override
  String get importOrAddTimeline =>
      'Importe o seu CSV ou adicione um resultado para ver o histórico.';

  @override
  String get chartRecordedOnly =>
      'O gráfico mostra apenas os valores registados; não os interpreta.';

  @override
  String get recentResults => 'Resultados recentes';

  @override
  String get asEntered => 'Conforme introduzido';

  @override
  String get noResultsYet => 'Ainda não existem resultados';

  @override
  String get resultsAppearHere =>
      'Os seus resultados de saúde aparecem aqui após a importação.';

  @override
  String get welcomeHeadline => 'Reúna os seus registos';

  @override
  String get welcomeBody =>
      'Importe o CSV de análises deste perfil através deste telemóvel. Os registos ficam separados dos outros perfis.';

  @override
  String get searchHint => 'Pesquisar análises, laboratórios ou notas';

  @override
  String get clearSearch => 'Limpar pesquisa';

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
  String get noResultsImported => 'Nenhum resultado de análise importado';

  @override
  String get noMatches => 'Sem correspondências';

  @override
  String get useUpload =>
      'Utilize o botão de importação para importar o seu CSV.';

  @override
  String get tryDifferentSearch => 'Experimente outro termo de pesquisa.';

  @override
  String get compareResults =>
      'Compare os seus valores registados ao longo do tempo.';

  @override
  String get noNumericResults => 'Não há resultados numéricos para apresentar';

  @override
  String get noNumericResultsMessage =>
      'Importe resultados numéricos para ver o histórico. Valores em texto, como “Negativo”, continuam na lista de resultados.';

  @override
  String get testAndUnit => 'Análise e unidade';

  @override
  String numericResultsRange(int count, String start, String end) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# resultados numéricos',
      one: '# resultado numérico',
    );
    return '$_temp0 · $start a $end';
  }

  @override
  String get trendDisclaimer =>
      'Os valores são apresentados como registados. Unidades diferentes são representadas separadamente; este gráfico não avalia a saúde nem a evolução do tratamento.';

  @override
  String get visitIntro => 'Leve à consulta um registo do que introduziu.';

  @override
  String get healthVisitSummary => 'Resumo de saúde para consulta';

  @override
  String visitSummaryMeta(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# resultados',
      one: '# resultado',
    );
    return '$_temp0 · preparado em $date';
  }

  @override
  String get copySummary => 'Copiar resumo';

  @override
  String get exportPdf => 'Exportar PDF';

  @override
  String get pdfExportTitle => 'Exportar resumo da consulta?';

  @override
  String pdfExportNotice(String profile) {
    return 'O PDF inclui todos os resultados de $profile e pode conter informações de saúde sensíveis. Depois de o gerar, pode guardá-lo, partilhá-lo ou imprimi-lo. Qualquer pessoa com acesso ao PDF poderá ver estas informações.';
  }

  @override
  String get pdfExportContinue => 'Continuar';

  @override
  String get pdfExportActionsTitle => 'O que pretende fazer com o PDF?';

  @override
  String get pdfSave => 'Guardar no dispositivo';

  @override
  String get pdfShare => 'Partilhar PDF';

  @override
  String get pdfPrint => 'Imprimir PDF';

  @override
  String get pdfSaved => 'PDF guardado.';

  @override
  String pdfExportFailed(String error) {
    return 'Não foi possível gerar ou abrir o PDF: $error';
  }

  @override
  String get notesColumn => 'Notas';

  @override
  String get noResultsToSummarize => 'Não há resultados para resumir';

  @override
  String get importOrAddSummary =>
      'Importe o seu CSV ou adicione resultados para preparar um resumo da consulta.';

  @override
  String get summaryDisclaimer =>
      'O resumo reflete as informações introduzidas ou importadas no Wellnote. Confira os relatórios originais e fale sobre os resultados com o seu profissional de saúde.';

  @override
  String range(String value) {
    return 'Referência: $value';
  }

  @override
  String get privacyCard =>
      'Os registos são encriptados neste telemóvel e o acesso à aplicação é protegido pelo bloqueio do dispositivo. Os perfis não têm inícios de sessão separados.';

  @override
  String get privacyTitle => 'Privacidade e armazenamento';

  @override
  String get privacyDetails =>
      'Os resultados e nomes dos perfis são encriptados neste telemóvel. O Wellnote não tem conta, servidor nem sincronização. Para abrir a aplicação, é necessário autenticar com o bloqueio do dispositivo, mas os perfis não têm inícios de sessão separados. A cópia de segurança automática do Android está desativada. As cópias de segurança encriptadas exigem a frase de recuperação. Os PDFs exportados e os resumos copiados não são protegidos pela aplicação. Estas medidas, por si só, não tornam o Wellnote compatível com o RGPD ou a HIPAA.';

  @override
  String get close => 'Fechar';

  @override
  String get recoverySetupTitle => 'Guarde a frase de recuperação';

  @override
  String get recoverySetupBody =>
      'Esta frase pode recuperar a chave de encriptação se a chave do dispositivo se perder. Para restaurar os registos noutro dispositivo, também precisa de uma cópia de segurança encriptada. Anote a frase e guarde-a num local privado e seguro.';

  @override
  String get recoveryPhraseWarning =>
      'Quem tiver esta frase e uma cópia de segurança encriptada poderá aceder aos seus registos. Não partilhe a frase nem a guarde junto da cópia.';

  @override
  String get recoveryConfirmHint =>
      'Introduza as 24 palavras para confirmar que as guardou';

  @override
  String get recoveryConfirmButton => 'Confirmar frase';

  @override
  String get recoveryEnterTitle => 'Recuperar acesso';

  @override
  String get recoveryRestoreBody =>
      'Os dados encriptados estão presentes, mas a chave deste dispositivo não está disponível. Introduza a frase de recuperação que guardou ao configurar o Wellnote.';

  @override
  String get recoveryPhraseLabel => 'Frase de recuperação';

  @override
  String get recoveryRestoreButton => 'Recuperar acesso';

  @override
  String get appLockedTitle => 'Wellnote está bloqueado';

  @override
  String get appLockedBody =>
      'Autentique-se com o bloqueio de ecrã do dispositivo para abrir os seus registos de saúde.';

  @override
  String get unlockButton => 'Desbloquear';

  @override
  String get unlockReason =>
      'Desbloqueie o Wellnote para ver os registos de saúde';

  @override
  String get unlockFailed => 'A autenticação não foi concluída.';

  @override
  String get securitySetupFailed =>
      'O Wellnote não conseguiu abrir os seus registos em segurança.';

  @override
  String get backupExportMenu => 'Criar cópia de segurança encriptada';

  @override
  String get backupRestoreMenu => 'Restaurar cópia de segurança encriptada';

  @override
  String get backupExportTitle => 'Criar cópia de segurança encriptada?';

  @override
  String get backupExportNotice =>
      'A cópia contém todos os perfis e resultados de análises, encriptados com a sua frase de recuperação. Guarde o ficheiro e a frase em locais seguros e separados. Quem tiver ambos poderá aceder aos registos.';

  @override
  String get backupExportButton => 'Criar cópia';

  @override
  String get backupSaveTitle => 'Guardar cópia encriptada';

  @override
  String get backupExportComplete => 'Cópia de segurança encriptada guardada.';

  @override
  String get backupRestoreTitle => 'Restaurar cópia de segurança encriptada?';

  @override
  String get backupRestoreNotice =>
      'Os registos serão unidos aos desta aplicação. Os perfis e resultados existentes serão mantidos; os resultados correspondentes serão ignorados. Introduza a frase usada quando a cópia foi criada.';

  @override
  String get backupRestoreButton => 'Restaurar e unir';

  @override
  String backupRestoreComplete(int added, int duplicates) {
    return 'Cópia unida: $added resultados adicionados; $duplicates correspondentes ignorados.';
  }

  @override
  String backupFailed(String error) {
    return 'Falha na operação de cópia de segurança: $error';
  }

  @override
  String get summaryHeader => 'Wellnote — Resumo de saúde para consulta';

  @override
  String profileLabel(String profile) {
    return 'Perfil: $profile';
  }

  @override
  String preparedDate(String date) {
    return 'Preparado em $date';
  }

  @override
  String get valuesAsEntered =>
      'Valores conforme introduzidos; confirme nos relatórios originais.';

  @override
  String get dateColumn => 'Data';

  @override
  String get testColumn => 'Análise';

  @override
  String get valueColumn => 'Valor';

  @override
  String get unitColumn => 'Unidade';

  @override
  String get labColumn => 'Laboratório';

  @override
  String get referenceColumn => 'Intervalo de referência';
}
