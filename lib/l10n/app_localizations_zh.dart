// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get myProfile => '我的档案';

  @override
  String get language => '语言';

  @override
  String get appLanguage => '应用语言';

  @override
  String get useDeviceLanguage => '使用设备语言';

  @override
  String languageChangeFailed(String error) {
    return '无法保存语言偏好设置：$error';
  }

  @override
  String get overview => '概览';

  @override
  String get results => '检验结果';

  @override
  String get trends => '趋势';

  @override
  String get visitSummary => '就诊摘要';

  @override
  String get appGuide => '标签页与档案说明';

  @override
  String get appGuideTitle => '快速了解 Wellnote';

  @override
  String get appGuideProfilesTitle => '档案与概览';

  @override
  String get appGuideProfilesBody =>
      '每个档案分别保存一个人的记录。点击页面标题下方的档案名称即可切换或添加档案。档案是独立的记录集合，不是独立账号。概览会显示当前档案的摘要。';

  @override
  String get appGuideResultsTitle => '检验结果';

  @override
  String get appGuideResultsBody =>
      '搜索当前档案中的所有结果，也可以在此添加结果或导入 CSV。导入内容会保存到当前选中的档案。';

  @override
  String get appGuideTrendsTitle => '趋势';

  @override
  String get appGuideTrendsBody =>
      '查看某项数值检验随时间的变化。只有单位相同的结果才会显示在同一图表中；图表不会解读结果。';

  @override
  String get appGuideVisitTitle => '就诊摘要';

  @override
  String get appGuideVisitBody =>
      '按检验项目分组查看当前档案的结果，并按日期从新到旧排列。可复制摘要或导出 PDF 以便就诊时查看。';

  @override
  String get appGuideSkip => '跳过';

  @override
  String get appGuideNext => '下一步';

  @override
  String get appGuideDone => '完成';

  @override
  String appGuideStep(int current, int total) {
    return '第 $current 页，共 $total 页';
  }

  @override
  String appGuideSaveFailed(String error) {
    return '无法保存应用指南设置：$error';
  }

  @override
  String get savedOnPhone => '· 仅保存在此手机';

  @override
  String get switchProfile => '切换档案';

  @override
  String get addProfile => '添加档案';

  @override
  String get profileName => '档案名称';

  @override
  String get cancel => '取消';

  @override
  String get create => '创建';

  @override
  String get profileCreated => '档案已创建。各档案记录彼此分开。';

  @override
  String profileSwitchFailed(String error) {
    return '无法切换档案：$error';
  }

  @override
  String profileCreateFailed(String error) {
    return '无法创建档案：$error';
  }

  @override
  String profileLoadFailed(String error) {
    return '无法打开已保存的档案或结果：$error';
  }

  @override
  String get importCsv => '导入 CSV';

  @override
  String get importTitle => '导入检验结果？';

  @override
  String importReady(int count, String profile) {
    return '有 $count 行准备导入到“$profile”。此设备中已有的重复结果将被跳过。CSV 文件仍保存在此手机上。';
  }

  @override
  String get import => '导入';

  @override
  String importSummary(int added, int duplicates) {
    return '已添加 $added 项 · 已跳过 $duplicates 条重复记录';
  }

  @override
  String csvNotImported(String error) {
    return '未导入 CSV：$error';
  }

  @override
  String csvImportFailed(String error) {
    return 'CSV 导入失败：$error';
  }

  @override
  String get csvEmpty => 'CSV 文件为空。';

  @override
  String csvMissingColumn(String column) {
    return 'CSV 缺少“$column”列。';
  }

  @override
  String csvRowMissingFields(int row) {
    return '第 $row 行需要包含日期、项目和数值。';
  }

  @override
  String csvRowInvalidDate(int row) {
    return '第 $row 行的日期无效。请使用 YYYY-MM-DD 格式。';
  }

  @override
  String csvRowInvalidCalendarDate(int row) {
    return '第 $row 行的日历日期无效。';
  }

  @override
  String get csvNoRows => 'CSV 中没有找到结果行。';

  @override
  String get csvInvalidQuote => 'CSV 中包含无效的引号。';

  @override
  String get csvUnclosedQuote => 'CSV 中有未闭合的带引号字段。';

  @override
  String csvInvalidQuoteFallback(String error) {
    return 'CSV 格式无效：$error';
  }

  @override
  String get addResult => '添加结果';

  @override
  String get addLabResult => '添加检验结果';

  @override
  String get testMarker => '检验项目或指标 *';

  @override
  String get testMarkerHint => '例如：糖化血红蛋白、葡萄糖、LDL';

  @override
  String get value => '数值 *';

  @override
  String get valueHint => '按报告上的内容填写';

  @override
  String get unit => '单位';

  @override
  String get testDate => '检验日期';

  @override
  String get labOrHospital => '实验室或医院';

  @override
  String get referenceRange => '参考范围（按报告填写）';

  @override
  String get notes => '备注';

  @override
  String get saveResult => '保存结果';

  @override
  String get required => '必填';

  @override
  String get resultSaved => '结果已保存在此手机上。';

  @override
  String resultSaveFailed(String error) {
    return '无法保存结果：$error';
  }

  @override
  String clearProfileTitle(String profile) {
    return '清除此档案（$profile）的数据？';
  }

  @override
  String clearProfileBody(String profile) {
    return '此操作会从本手机中删除档案“$profile”的已保存检验结果，不会更改其他档案。此操作无法撤销。';
  }

  @override
  String get clearData => '清除数据';

  @override
  String get profileDataCleared => '此档案的已保存数据已清除。';

  @override
  String clearFailed(String error) {
    return '无法清除已保存的数据：$error';
  }

  @override
  String get visitCopied => '就诊摘要已复制到剪贴板。';

  @override
  String get moreOptions => '更多选项';

  @override
  String get privacyStorage => '隐私与存储';

  @override
  String get clearProfileData => '清除此档案的数据';

  @override
  String get useDarkTheme => '使用深色主题';

  @override
  String get useLightTheme => '使用浅色主题';

  @override
  String themeChangeFailed(String error) {
    return '无法保存主题偏好设置：$error';
  }

  @override
  String get tryAgain => '重试';

  @override
  String get overviewHeadline => '持续了解健康变化。';

  @override
  String get overviewIntro => '汇总不同实验室的检验结果，并在下次就诊时查看。';

  @override
  String get resultsStat => '结果数';

  @override
  String get testTypes => '检验项目';

  @override
  String get latest => '最近日期';

  @override
  String get yourTrends => '变化趋势';

  @override
  String get numericResultsSameUnit => '数值结果 · 相同单位';

  @override
  String get timelineStarts => '从这里开始记录';

  @override
  String get importOrAddTimeline => '导入 CSV 或添加结果以查看历史记录。';

  @override
  String get chartRecordedOnly => '图表仅显示记录的数值，不会对其进行解读。';

  @override
  String get recentResults => '最近结果';

  @override
  String get asEntered => '按原样记录';

  @override
  String get noResultsYet => '暂无结果';

  @override
  String get resultsAppearHere => '导入后，您的健康检验结果会显示在这里。';

  @override
  String get welcomeHeadline => '汇总您的检验记录';

  @override
  String get welcomeBody => '在此手机上导入当前档案的检验 CSV。各档案的记录彼此分开保存。';

  @override
  String get searchHint => '搜索检验项目、实验室或备注';

  @override
  String get clearSearch => '清除搜索';

  @override
  String resultCount(int count) {
    return '$count 条结果';
  }

  @override
  String get noResultsImported => '尚未导入检验结果';

  @override
  String get noMatches => '没有匹配项';

  @override
  String get useUpload => '点击上传按钮导入 CSV。';

  @override
  String get tryDifferentSearch => '请尝试其他搜索词。';

  @override
  String get compareResults => '查看记录数值随时间的变化。';

  @override
  String get noNumericResults => '没有可绘制的数值结果';

  @override
  String get noNumericResultsMessage =>
      '导入数值检验结果以查看变化趋势。像“阴性”这样的文本结果仍会保留在结果列表中。';

  @override
  String get testAndUnit => '检验项目和单位';

  @override
  String numericResultsRange(int count, String start, String end) {
    return '$start 至 $end · $count 条数值结果';
  }

  @override
  String get trendDisclaimer => '数值按记录内容显示。不同单位会分别绘制；此图表不会评估健康状况或治疗进展。';

  @override
  String get visitIntro => '将您记录的内容带到就诊时查看。';

  @override
  String get healthVisitSummary => '就诊健康摘要';

  @override
  String visitSummaryMeta(int count, String date) {
    return '$date 制作 · $count 条结果';
  }

  @override
  String get copySummary => '复制摘要';

  @override
  String get exportPdf => '导出 PDF';

  @override
  String get pdfExportTitle => '导出就诊摘要？';

  @override
  String pdfExportNotice(String profile) {
    return 'PDF 将包含档案“$profile”的所有结果，可能包含敏感健康信息。生成后，您可以保存、分享或打印。任何能够访问 PDF 的人都可能查看其中的信息。';
  }

  @override
  String get pdfExportContinue => '继续';

  @override
  String get pdfExportActionsTitle => '您想如何处理 PDF？';

  @override
  String get pdfSave => '保存到设备';

  @override
  String get pdfShare => '分享 PDF';

  @override
  String get pdfPrint => '打印 PDF';

  @override
  String get pdfSaved => 'PDF 已保存。';

  @override
  String pdfExportFailed(String error) {
    return '无法生成或打开 PDF：$error';
  }

  @override
  String get notesColumn => '备注';

  @override
  String get noResultsToSummarize => '没有可汇总的结果';

  @override
  String get importOrAddSummary => '导入 CSV 或添加结果以准备就诊摘要。';

  @override
  String get summaryDisclaimer =>
      '摘要仅包含在 Wellnote 中输入或导入的信息。请与原始报告核对，并向医务人员咨询。';

  @override
  String range(String value) {
    return '参考范围：$value';
  }

  @override
  String get privacyCard => '记录在此手机上加密保存，打开应用需要通过设备锁验证。不同档案没有单独的登录方式。';

  @override
  String get privacyTitle => '隐私与存储';

  @override
  String get privacyDetails =>
      '各档案的检验结果和名称均在此手机上加密保存。Wellnote 没有账户、服务器或同步服务。打开应用需要通过设备身份验证，但不同档案没有单独的登录方式。Android 自动备份已关闭。加密备份需要恢复短语。导出的 PDF 和复制的摘要不受应用保护。这些措施本身并不代表 Wellnote 符合 GDPR 或 HIPAA。';

  @override
  String get close => '关闭';

  @override
  String get recoverySetupTitle => '保存恢复短语';

  @override
  String get recoverySetupBody =>
      '如果设备密钥丢失，此短语可用于恢复加密密钥。若要在其他设备上恢复记录，还需要加密备份。请将短语写下来并存放在安全、私密的地方。';

  @override
  String get recoveryPhraseWarning =>
      '同时拥有此短语和加密备份的人可以访问记录。请勿分享短语，也不要将短语与备份存放在一起。';

  @override
  String get recoveryConfirmHint => '输入这 24 个单词，确认已妥善保存';

  @override
  String get recoveryConfirmButton => '确认短语';

  @override
  String get recoveryEnterTitle => '恢复访问权限';

  @override
  String get recoveryRestoreBody =>
      '检测到加密数据，但此设备的密钥不可用。请输入设置 Wellnote 时保存的恢复短语。';

  @override
  String get recoveryPhraseLabel => '恢复短语';

  @override
  String get recoveryRestoreButton => '恢复访问权限';

  @override
  String get appLockedTitle => 'Wellnote 已锁定';

  @override
  String get appLockedBody => '请通过设备屏幕锁验证身份，以查看健康记录。';

  @override
  String get unlockButton => '解锁';

  @override
  String get unlockReason => '解锁 Wellnote 以查看健康记录';

  @override
  String get unlockFailed => '身份验证未完成。';

  @override
  String get securitySetupFailed => 'Wellnote 无法安全地打开记录。';

  @override
  String get backupExportMenu => '创建加密备份';

  @override
  String get backupRestoreMenu => '恢复加密备份';

  @override
  String get backupExportTitle => '创建加密备份？';

  @override
  String get backupExportNotice =>
      '备份包含所有档案和检验结果，并使用恢复短语对应的密钥加密。请将备份文件和短语分别存放在安全的地方。两者同时被获取后，记录可能会被访问。';

  @override
  String get backupExportButton => '创建备份';

  @override
  String get backupSaveTitle => '保存加密备份';

  @override
  String get backupExportComplete => '加密备份已保存。';

  @override
  String get backupRestoreTitle => '恢复加密备份？';

  @override
  String get backupRestoreNotice =>
      '备份记录将与此应用中的数据合并。现有档案和结果会保留，重复结果将跳过。请输入创建该备份时使用的短语。';

  @override
  String get backupRestoreButton => '恢复并合并';

  @override
  String backupRestoreComplete(int added, int duplicates) {
    return '备份已合并：新增 $added 项结果，跳过 $duplicates 项重复结果。';
  }

  @override
  String backupFailed(String error) {
    return '备份操作失败：$error';
  }

  @override
  String get summaryHeader => 'Wellnote — 就诊健康摘要';

  @override
  String profileLabel(String profile) {
    return '档案：$profile';
  }

  @override
  String preparedDate(String date) {
    return '制作日期：$date';
  }

  @override
  String get valuesAsEntered => '数值按原样记录；请与原始报告核对。';

  @override
  String get dateColumn => '日期';

  @override
  String get testColumn => '检验项目';

  @override
  String get valueColumn => '数值';

  @override
  String get unitColumn => '单位';

  @override
  String get labColumn => '实验室';

  @override
  String get referenceColumn => '参考范围';
}

/// The translations for Chinese, as used in China (`zh_CN`).
class AppLocalizationsZhCn extends AppLocalizationsZh {
  AppLocalizationsZhCn() : super('zh_CN');

  @override
  String get myProfile => '我的档案';

  @override
  String get language => '语言';

  @override
  String get appLanguage => '应用语言';

  @override
  String get useDeviceLanguage => '使用设备语言';

  @override
  String languageChangeFailed(String error) {
    return '无法保存语言偏好设置：$error';
  }

  @override
  String get overview => '概览';

  @override
  String get results => '检验结果';

  @override
  String get trends => '趋势';

  @override
  String get visitSummary => '就诊摘要';

  @override
  String get appGuide => '标签页与档案说明';

  @override
  String get appGuideTitle => '快速了解 Wellnote';

  @override
  String get appGuideProfilesTitle => '档案与概览';

  @override
  String get appGuideProfilesBody =>
      '每个档案分别保存一个人的记录。点击页面标题下方的档案名称即可切换或添加档案。档案是独立的记录集合，不是独立账号。概览会显示当前档案的摘要。';

  @override
  String get appGuideResultsTitle => '检验结果';

  @override
  String get appGuideResultsBody =>
      '搜索当前档案中的所有结果，也可以在此添加结果或导入 CSV。导入内容会保存到当前选中的档案。';

  @override
  String get appGuideTrendsTitle => '趋势';

  @override
  String get appGuideTrendsBody =>
      '查看某项数值检验随时间的变化。只有单位相同的结果才会显示在同一图表中；图表不会解读结果。';

  @override
  String get appGuideVisitTitle => '就诊摘要';

  @override
  String get appGuideVisitBody =>
      '按检验项目分组查看当前档案的结果，并按日期从新到旧排列。可复制摘要或导出 PDF 以便就诊时查看。';

  @override
  String get appGuideSkip => '跳过';

  @override
  String get appGuideNext => '下一步';

  @override
  String get appGuideDone => '完成';

  @override
  String appGuideStep(int current, int total) {
    return '第 $current 页，共 $total 页';
  }

  @override
  String appGuideSaveFailed(String error) {
    return '无法保存应用指南设置：$error';
  }

  @override
  String get savedOnPhone => '· 仅保存在此手机';

  @override
  String get switchProfile => '切换档案';

  @override
  String get addProfile => '添加档案';

  @override
  String get profileName => '档案名称';

  @override
  String get cancel => '取消';

  @override
  String get create => '创建';

  @override
  String get profileCreated => '档案已创建。各档案记录彼此分开。';

  @override
  String profileSwitchFailed(String error) {
    return '无法切换档案：$error';
  }

  @override
  String profileCreateFailed(String error) {
    return '无法创建档案：$error';
  }

  @override
  String profileLoadFailed(String error) {
    return '无法打开已保存的档案或结果：$error';
  }

  @override
  String get importCsv => '导入 CSV';

  @override
  String get importTitle => '导入检验结果？';

  @override
  String importReady(int count, String profile) {
    return '有 $count 行准备导入到“$profile”。此设备中已有的重复结果将被跳过。CSV 文件仍保存在此手机上。';
  }

  @override
  String get import => '导入';

  @override
  String importSummary(int added, int duplicates) {
    return '已添加 $added 项 · 已跳过 $duplicates 条重复记录';
  }

  @override
  String csvNotImported(String error) {
    return '未导入 CSV：$error';
  }

  @override
  String csvImportFailed(String error) {
    return 'CSV 导入失败：$error';
  }

  @override
  String get csvEmpty => 'CSV 文件为空。';

  @override
  String csvMissingColumn(String column) {
    return 'CSV 缺少“$column”列。';
  }

  @override
  String csvRowMissingFields(int row) {
    return '第 $row 行需要包含日期、项目和数值。';
  }

  @override
  String csvRowInvalidDate(int row) {
    return '第 $row 行的日期无效。请使用 YYYY-MM-DD 格式。';
  }

  @override
  String csvRowInvalidCalendarDate(int row) {
    return '第 $row 行的日历日期无效。';
  }

  @override
  String get csvNoRows => 'CSV 中没有找到结果行。';

  @override
  String get csvInvalidQuote => 'CSV 中包含无效的引号。';

  @override
  String get csvUnclosedQuote => 'CSV 中有未闭合的带引号字段。';

  @override
  String csvInvalidQuoteFallback(String error) {
    return 'CSV 格式无效：$error';
  }

  @override
  String get addResult => '添加结果';

  @override
  String get addLabResult => '添加检验结果';

  @override
  String get testMarker => '检验项目或指标 *';

  @override
  String get testMarkerHint => '例如：糖化血红蛋白、葡萄糖、LDL';

  @override
  String get value => '数值 *';

  @override
  String get valueHint => '按报告上的内容填写';

  @override
  String get unit => '单位';

  @override
  String get testDate => '检验日期';

  @override
  String get labOrHospital => '实验室或医院';

  @override
  String get referenceRange => '参考范围（按报告填写）';

  @override
  String get notes => '备注';

  @override
  String get saveResult => '保存结果';

  @override
  String get required => '必填';

  @override
  String get resultSaved => '结果已保存在此手机上。';

  @override
  String resultSaveFailed(String error) {
    return '无法保存结果：$error';
  }

  @override
  String clearProfileTitle(String profile) {
    return '清除此档案（$profile）的数据？';
  }

  @override
  String clearProfileBody(String profile) {
    return '此操作会从本手机中删除档案“$profile”的已保存检验结果，不会更改其他档案。此操作无法撤销。';
  }

  @override
  String get clearData => '清除数据';

  @override
  String get profileDataCleared => '此档案的已保存数据已清除。';

  @override
  String clearFailed(String error) {
    return '无法清除已保存的数据：$error';
  }

  @override
  String get visitCopied => '就诊摘要已复制到剪贴板。';

  @override
  String get moreOptions => '更多选项';

  @override
  String get privacyStorage => '隐私与存储';

  @override
  String get clearProfileData => '清除此档案的数据';

  @override
  String get useDarkTheme => '使用深色主题';

  @override
  String get useLightTheme => '使用浅色主题';

  @override
  String themeChangeFailed(String error) {
    return '无法保存主题偏好设置：$error';
  }

  @override
  String get tryAgain => '重试';

  @override
  String get overviewHeadline => '持续了解健康变化。';

  @override
  String get overviewIntro => '汇总不同实验室的检验结果，并在下次就诊时查看。';

  @override
  String get resultsStat => '结果数';

  @override
  String get testTypes => '检验项目';

  @override
  String get latest => '最近日期';

  @override
  String get yourTrends => '变化趋势';

  @override
  String get numericResultsSameUnit => '数值结果 · 相同单位';

  @override
  String get timelineStarts => '从这里开始记录';

  @override
  String get importOrAddTimeline => '导入 CSV 或添加结果以查看历史记录。';

  @override
  String get chartRecordedOnly => '图表仅显示记录的数值，不会对其进行解读。';

  @override
  String get recentResults => '最近结果';

  @override
  String get asEntered => '按原样记录';

  @override
  String get noResultsYet => '暂无结果';

  @override
  String get resultsAppearHere => '导入后，您的健康检验结果会显示在这里。';

  @override
  String get welcomeHeadline => '汇总您的检验记录';

  @override
  String get welcomeBody => '在此手机上导入当前档案的检验 CSV。各档案的记录彼此分开保存。';

  @override
  String get searchHint => '搜索检验项目、实验室或备注';

  @override
  String get clearSearch => '清除搜索';

  @override
  String resultCount(int count) {
    return '$count 条结果';
  }

  @override
  String get noResultsImported => '尚未导入检验结果';

  @override
  String get noMatches => '没有匹配项';

  @override
  String get useUpload => '点击上传按钮导入 CSV。';

  @override
  String get tryDifferentSearch => '请尝试其他搜索词。';

  @override
  String get compareResults => '查看记录数值随时间的变化。';

  @override
  String get noNumericResults => '没有可绘制的数值结果';

  @override
  String get noNumericResultsMessage =>
      '导入数值检验结果以查看变化趋势。像“阴性”这样的文本结果仍会保留在结果列表中。';

  @override
  String get testAndUnit => '检验项目和单位';

  @override
  String numericResultsRange(int count, String start, String end) {
    return '$start 至 $end · $count 条数值结果';
  }

  @override
  String get trendDisclaimer => '数值按记录内容显示。不同单位会分别绘制；此图表不会评估健康状况或治疗进展。';

  @override
  String get visitIntro => '将您记录的内容带到就诊时查看。';

  @override
  String get healthVisitSummary => '就诊健康摘要';

  @override
  String visitSummaryMeta(int count, String date) {
    return '$date 制作 · $count 条结果';
  }

  @override
  String get copySummary => '复制摘要';

  @override
  String get exportPdf => '导出 PDF';

  @override
  String get pdfExportTitle => '导出就诊摘要？';

  @override
  String pdfExportNotice(String profile) {
    return 'PDF 将包含档案“$profile”的所有结果，可能包含敏感健康信息。生成后，您可以保存、分享或打印。任何能够访问 PDF 的人都可能查看其中的信息。';
  }

  @override
  String get pdfExportContinue => '继续';

  @override
  String get pdfExportActionsTitle => '您想如何处理 PDF？';

  @override
  String get pdfSave => '保存到设备';

  @override
  String get pdfShare => '分享 PDF';

  @override
  String get pdfPrint => '打印 PDF';

  @override
  String get pdfSaved => 'PDF 已保存。';

  @override
  String pdfExportFailed(String error) {
    return '无法生成或打开 PDF：$error';
  }

  @override
  String get notesColumn => '备注';

  @override
  String get noResultsToSummarize => '没有可汇总的结果';

  @override
  String get importOrAddSummary => '导入 CSV 或添加结果以准备就诊摘要。';

  @override
  String get summaryDisclaimer =>
      '摘要仅包含在 Wellnote 中输入或导入的信息。请与原始报告核对，并向医务人员咨询。';

  @override
  String range(String value) {
    return '参考范围：$value';
  }

  @override
  String get privacyCard => '记录在此手机上加密保存，打开应用需要通过设备锁验证。不同档案没有单独的登录方式。';

  @override
  String get privacyTitle => '隐私与存储';

  @override
  String get privacyDetails =>
      '各档案的检验结果和名称均在此手机上加密保存。Wellnote 没有账户、服务器或同步服务。打开应用需要通过设备身份验证，但不同档案没有单独的登录方式。Android 自动备份已关闭。加密备份需要恢复短语。导出的 PDF 和复制的摘要不受应用保护。这些措施本身并不代表 Wellnote 符合 GDPR 或 HIPAA。';

  @override
  String get close => '关闭';

  @override
  String get recoverySetupTitle => '保存恢复短语';

  @override
  String get recoverySetupBody =>
      '如果设备密钥丢失，此短语可用于恢复加密密钥。若要在其他设备上恢复记录，还需要加密备份。请将短语写下来并存放在安全、私密的地方。';

  @override
  String get recoveryPhraseWarning =>
      '同时拥有此短语和加密备份的人可以访问记录。请勿分享短语，也不要将短语与备份存放在一起。';

  @override
  String get recoveryConfirmHint => '输入这 24 个单词，确认已妥善保存';

  @override
  String get recoveryConfirmButton => '确认短语';

  @override
  String get recoveryEnterTitle => '恢复访问权限';

  @override
  String get recoveryRestoreBody =>
      '检测到加密数据，但此设备的密钥不可用。请输入设置 Wellnote 时保存的恢复短语。';

  @override
  String get recoveryPhraseLabel => '恢复短语';

  @override
  String get recoveryRestoreButton => '恢复访问权限';

  @override
  String get appLockedTitle => 'Wellnote 已锁定';

  @override
  String get appLockedBody => '请通过设备屏幕锁验证身份，以查看健康记录。';

  @override
  String get unlockButton => '解锁';

  @override
  String get unlockReason => '解锁 Wellnote 以查看健康记录';

  @override
  String get unlockFailed => '身份验证未完成。';

  @override
  String get securitySetupFailed => 'Wellnote 无法安全地打开记录。';

  @override
  String get backupExportMenu => '创建加密备份';

  @override
  String get backupRestoreMenu => '恢复加密备份';

  @override
  String get backupExportTitle => '创建加密备份？';

  @override
  String get backupExportNotice =>
      '备份包含所有档案和检验结果，并使用恢复短语对应的密钥加密。请将备份文件和短语分别存放在安全的地方。两者同时被获取后，记录可能会被访问。';

  @override
  String get backupExportButton => '创建备份';

  @override
  String get backupSaveTitle => '保存加密备份';

  @override
  String get backupExportComplete => '加密备份已保存。';

  @override
  String get backupRestoreTitle => '恢复加密备份？';

  @override
  String get backupRestoreNotice =>
      '备份记录将与此应用中的数据合并。现有档案和结果会保留，重复结果将跳过。请输入创建该备份时使用的短语。';

  @override
  String get backupRestoreButton => '恢复并合并';

  @override
  String backupRestoreComplete(int added, int duplicates) {
    return '备份已合并：新增 $added 项结果，跳过 $duplicates 项重复结果。';
  }

  @override
  String backupFailed(String error) {
    return '备份操作失败：$error';
  }

  @override
  String get summaryHeader => 'Wellnote — 就诊健康摘要';

  @override
  String profileLabel(String profile) {
    return '档案：$profile';
  }

  @override
  String preparedDate(String date) {
    return '制作日期：$date';
  }

  @override
  String get valuesAsEntered => '数值按原样记录；请与原始报告核对。';

  @override
  String get dateColumn => '日期';

  @override
  String get testColumn => '检验项目';

  @override
  String get valueColumn => '数值';

  @override
  String get unitColumn => '单位';

  @override
  String get labColumn => '实验室';

  @override
  String get referenceColumn => '参考范围';
}
