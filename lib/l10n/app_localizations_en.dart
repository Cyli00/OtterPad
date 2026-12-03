// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get sharedFilesImportFailed =>
      'Could not import the shared files, please try again from the library';

  @override
  String get sharedFilesSkipped =>
      'Some shared files are not readable PDFs and were skipped';

  @override
  String readerTranslationIncomplete(int count) {
    return '$count paragraphs remain untranslated. Retry to continue.';
  }

  @override
  String get appTitle => 'OtterPad';

  @override
  String get home => 'Home';

  @override
  String get library => 'Library';

  @override
  String get outline => 'Outline';

  @override
  String get notes => 'Notes';

  @override
  String get appearance => 'Appearance';

  @override
  String get translate => 'Translate';

  @override
  String get retryTranslation => 'Retry Translation';

  @override
  String get bilingual => 'Bilingual';

  @override
  String get original => 'Original';

  @override
  String get translated => 'Translated';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get delete => 'Delete';

  @override
  String get confirm => 'Confirm';

  @override
  String get retry => 'Retry';

  @override
  String get close => 'Close';

  @override
  String get back => 'Back';

  @override
  String get copy => 'Copy';

  @override
  String get more => 'More';

  @override
  String get add => 'Add';

  @override
  String get edit => 'Edit';

  @override
  String get remove => 'Remove';

  @override
  String get done => 'Done';

  @override
  String get search => 'Search';

  @override
  String get test => 'Test';

  @override
  String get create => 'Create';

  @override
  String get refresh => 'Refresh';

  @override
  String get processing => 'Processing...';

  @override
  String get cancelAll => 'Cancel All';

  @override
  String get goToSettings => 'Go to Settings';

  @override
  String get configurationRequired => 'Configuration Required';

  @override
  String get cancelled => 'Cancelled';

  @override
  String get copiedToClipboard => 'Copied to clipboard';

  @override
  String get settings => 'Settings';

  @override
  String get navShowLabels => 'Show labels';

  @override
  String get navHideLabels => 'Hide labels';

  @override
  String get readerShowNavigation => 'Show navigation';

  @override
  String get readerHideNavigation => 'Hide navigation';

  @override
  String get networkSettings => 'Network';

  @override
  String get networkSettingsSubtitle => 'Proxy · Connectivity Test';

  @override
  String get aiSettings => 'AI Settings';

  @override
  String get aiSettingsSubtitle => 'Model API · Translation · Image Gen';

  @override
  String get ocrSettings => 'OCR Settings';

  @override
  String get ocrSettingsSubtitle =>
      'OCR Interface · Output Control · Recognition · Correction';

  @override
  String get appearanceSettings => 'Display';

  @override
  String get appearanceSettingsSubtitle => 'Theme · Colors · Reading';

  @override
  String get dataManagement => 'Data Management';

  @override
  String get dataManagementSubtitle =>
      'Remote Backup · Local Backup · Zotero Sync';

  @override
  String get systemSettings => 'System';

  @override
  String get about => 'About';

  @override
  String get themeMode => 'Theme Mode';

  @override
  String get autoMode => 'Auto';

  @override
  String get lightMode => 'Light';

  @override
  String get darkMode => 'Dark';

  @override
  String get systemMode => 'System';

  @override
  String get themeColor => 'Theme Color';

  @override
  String get readingSettings => 'Reading';

  @override
  String get defaultReadingMode => 'Default Reading Mode';

  @override
  String get defaultReadingModeHint =>
      'When Markdown is selected, documents without extraction results will fall back to PDF view';

  @override
  String get textSize => 'Font';

  @override
  String get appLanguage => 'App Language';

  @override
  String get appLanguageDesc =>
      'Override the display language of the app interface';

  @override
  String get systemTextScale => 'System Text Scale';

  @override
  String get textSizeStandard => 'Standard';

  @override
  String get textSizeLarge => 'Large';

  @override
  String get textSizeExtraLarge => 'xLarge';

  @override
  String get textSizeHint =>
      'Affects text size throughout the app, persists after restart';

  @override
  String get readerThemeWhite => 'White';

  @override
  String get readerThemeSepia => 'Sepia';

  @override
  String get readerThemeGreen => 'Green';

  @override
  String get readerThemeNight => 'Night';

  @override
  String get readerThemeDark => 'Dark';

  @override
  String get readerThemeWhiteShort => 'White';

  @override
  String get readerThemeSepiaShort => 'Sepia';

  @override
  String get readerThemeGreenShort => 'Green';

  @override
  String get readerThemeNightShort => 'Night';

  @override
  String get readerThemeDarkShort => 'Dark';

  @override
  String get fontSize => 'Font Size';

  @override
  String get fontFamily => 'Font';

  @override
  String get appFont => 'App font';

  @override
  String get appFontSans => 'Sans';

  @override
  String get appFontSerif => 'Serif';

  @override
  String get appFontPreview => 'Aa 123 · 中文 · 日本語 · 한국어 · العربية';

  @override
  String get appFontHint =>
      'Applies to the app interface. Reader fonts are configured separately. Missing characters use system fallback fonts.';

  @override
  String get appFontLoadFailed =>
      'Could not list system fonts. You can still choose Sans or Serif.';

  @override
  String get appFontSaveFailed =>
      'Could not save the font selection, please try again';

  @override
  String get paginationMode => 'Pagination';

  @override
  String get verticalPagination => 'Vertical';

  @override
  String get horizontalPagination => 'Horizontal';

  @override
  String get translationStyle => 'Translation Style';

  @override
  String get highlightsAndNotes => 'Highlights & Notes';

  @override
  String get noHighlights => 'No highlights yet';

  @override
  String get noHighlightsHint =>
      'Select text and tap a color dot to create one';

  @override
  String get editNote => 'Edit Note';

  @override
  String get editNoteTitle => 'Edit Note';

  @override
  String get writeYourThoughts => 'Write your thoughts...';

  @override
  String highlightCount(int count) {
    return '$count items';
  }

  @override
  String get justNow => 'Just now';

  @override
  String minutesAgo(int count) {
    return '$count min ago';
  }

  @override
  String hoursAgo(int count) {
    return '$count hr ago';
  }

  @override
  String daysAgo(int count) {
    return '$count days ago';
  }

  @override
  String get color => 'Color';

  @override
  String get background => 'Background';

  @override
  String get translationDone => 'Translation complete';

  @override
  String get translationCacheUsed => 'Loaded from cache';

  @override
  String get language => 'Language';

  @override
  String get languageSystem => 'System';

  @override
  String get languageChinese => 'Chinese (Simplified)';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageTraditionalChinese => 'Chinese (Traditional)';

  @override
  String get recommend => 'Discover';

  @override
  String get documentLibrary => 'Library';

  @override
  String get recommendContent => 'Discover';

  @override
  String get batchDelete => 'Batch Delete';

  @override
  String get searchDocumentsHint => 'Search documents...';

  @override
  String get searchDocumentsHintDesktop =>
      'Search documents, authors, keywords...';

  @override
  String get enterKeywordToSearch => 'Enter keywords to search';

  @override
  String get noDocumentsFound => 'No matching documents';

  @override
  String get noDocuments => 'No documents';

  @override
  String get listView => 'List view';

  @override
  String get gridView => 'Grid view';

  @override
  String get tools => 'Tools';

  @override
  String get addFiles => 'Add Files';

  @override
  String get addByIdentifier => 'Add by Identifier';

  @override
  String get rebuildLibrary => 'Rebuild Library';

  @override
  String get addByIdentifierTitle => 'Add Entry by Identifier';

  @override
  String get batchExtracting => 'Extracting in batch';

  @override
  String get extractionDone => 'Extraction done';

  @override
  String get cancelExtraction => 'Cancel Extraction';

  @override
  String get waitingSubmit => 'Waiting';

  @override
  String get extractionComplete => 'Extraction complete';

  @override
  String extractionCompletePages(int totalPages) {
    return 'Done ($totalPages pages)';
  }

  @override
  String get extractionFailed => 'Extraction failed';

  @override
  String get extractionCancelled => 'Extraction cancelled';

  @override
  String failedCount(int failed) {
    return 'Done ($failed failed)';
  }

  @override
  String get exitMultiSelect => 'Exit selection';

  @override
  String get deselectAll => 'Deselect all';

  @override
  String get selectAll => 'Select all';

  @override
  String get textExtraction => 'Text Extraction';

  @override
  String get addToFavorite => 'Add to Favorite';

  @override
  String get removeFromFavorite => 'Remove from Favorite';

  @override
  String get openInReader => 'Open';

  @override
  String get enterSelection => 'Enter selection';

  @override
  String get deleteFavorite => 'Delete Favorite';

  @override
  String get myLibrary => 'My Library';

  @override
  String get readingHistory => 'Reading History';

  @override
  String get noFileEntries => 'No File Entries';

  @override
  String get favorites => 'Favorites';

  @override
  String get addDocument => 'Add Document';

  @override
  String get addDocuments => 'Add Documents';

  @override
  String get allDocumentsHaveFiles => 'All documents have files';

  @override
  String get attachFile => 'Attach File';

  @override
  String get viewInBrowser => 'View in Browser';

  @override
  String get redownload => 'Redownload';

  @override
  String get entryDeleted => 'Entry deleted';

  @override
  String get fileAttached => 'File attached';

  @override
  String get clearHistory => 'Clear History';

  @override
  String get noReadingHistory => 'No reading history';

  @override
  String get removedFromHistory => 'Removed from history';

  @override
  String get clearReadingHistory => 'Clear Reading History';

  @override
  String get readingHistoryCleared => 'Reading history cleared';

  @override
  String get alreadyInFavorite => 'Already in favorite';

  @override
  String get createFavorite => 'Create Favorite';

  @override
  String get createThenSelect => 'Create, then select below';

  @override
  String get editFavorite => 'Edit Favorite';

  @override
  String get selectIcon => 'Select Icon';

  @override
  String get favoriteName => 'Favorite name';

  @override
  String get unnamed => 'Unnamed';

  @override
  String get enterFavoriteName => 'Enter a name';

  @override
  String get documentNotInFavorite => 'Document not in any favorite';

  @override
  String get moveToFavorite => 'Add to Favorite';

  @override
  String get libraryEmpty => 'Library is empty';

  @override
  String selectedCount(int count) {
    return 'Confirm ($count)';
  }

  @override
  String get alreadyInThisFavorite => 'Already in this favorite';

  @override
  String get reformatDone => 'Reformatted';

  @override
  String get viewPdf => 'View PDF';

  @override
  String get viewExtractResult => 'View Extract Result';

  @override
  String get documentExtract => 'Extract';

  @override
  String get loadFailed => 'Load Failed';

  @override
  String get extractResultEmpty => 'No extraction result';

  @override
  String get copyAll => 'Copy All';

  @override
  String get share => 'Share';

  @override
  String get generateSummary => 'Generate Summary';

  @override
  String get reExtract => 'Re-extract';

  @override
  String get documentInfo => 'Document Info';

  @override
  String get viewSummary => 'View Summary';

  @override
  String get reformat => 'Reformat';

  @override
  String get reTranslate => 'Re-translate';

  @override
  String get searchContent => 'Search content';

  @override
  String get exitSearch => 'Exit search';

  @override
  String get matchCase => 'Match case';

  @override
  String get matchWholeWord => 'Match whole word';

  @override
  String get noMatchFound => 'No matches found';

  @override
  String get previousResult => 'Previous result';

  @override
  String get nextResult => 'Next result';

  @override
  String get translateText => 'Translate';

  @override
  String get deleteHighlight => 'Delete Highlight';

  @override
  String get saveNote => 'Save';

  @override
  String get streaming => 'Receiving...';

  @override
  String get copied => 'Copied';

  @override
  String get addToNote => 'Add to notes';

  @override
  String get copyTranslation => 'Copy translation';

  @override
  String get copyOriginal => 'Copy original';

  @override
  String get closeImage => 'Close';

  @override
  String get copyImage => 'Copy Image';

  @override
  String get shareImage => 'Share Image';

  @override
  String get saveImage => 'Save Image';

  @override
  String get imageNotFound => 'Image file not found';

  @override
  String get saveImageTitle => 'Save Image';

  @override
  String get savedToGallery => 'Saved to gallery';

  @override
  String get galleryAccessDenied => 'Photo library access denied';

  @override
  String get showOriginal => 'Show original';

  @override
  String get showTranslation => 'Show translation';

  @override
  String get viewInDocument => 'View in document';

  @override
  String get viewOriginalImage => 'View original';

  @override
  String get generatingSummary => 'Generating summary...';

  @override
  String get referencesNotFound => 'No references found';

  @override
  String get author => 'Author';

  @override
  String get journal => 'Journal';

  @override
  String get year => 'Year';

  @override
  String get modelApi => 'Model API';

  @override
  String get translationSettings => 'Translation';

  @override
  String get imageGenSettings => 'Image Gen';

  @override
  String get deleteProvider => 'Delete Provider';

  @override
  String get providers => 'Providers';

  @override
  String get addProvider => 'Add Provider';

  @override
  String get selectProtocol => 'Select Protocol';

  @override
  String get manageModels => 'Manage Models';

  @override
  String get addApiKeyFirst => 'Add API key to manage models';

  @override
  String get models => 'Models';

  @override
  String get globalModelRoles => 'Global Model Roles';

  @override
  String get expertModel => 'Expert Model';

  @override
  String get fastModel => 'Fast Model';

  @override
  String get imageModel => 'Image-Gen Model';

  @override
  String get notSet => 'Not set';

  @override
  String get pleaseAddImageModel =>
      'Please add a model that supports image output first';

  @override
  String get pleaseAddMultimodalModel => 'Please add a multimodal model first';

  @override
  String get pleaseAddModels => 'Please add models under providers first';

  @override
  String get providerName => 'Provider name';

  @override
  String get nameField => 'Name';

  @override
  String get detectModel => 'Detect model';

  @override
  String get modelType => 'Model Type';

  @override
  String get chat => 'Chat';

  @override
  String get embedding => 'Embedding';

  @override
  String get inputMode => 'Input';

  @override
  String get text => 'Text';

  @override
  String get image => 'Multimodal';

  @override
  String get outputMode => 'Output';

  @override
  String get capabilities => 'Capabilities';

  @override
  String get reasoning => 'Reasoning';

  @override
  String get resetToAuto => 'Reset to auto-detect';

  @override
  String get defaultLevel => 'Default';

  @override
  String get off => 'Off';

  @override
  String get low => 'Low';

  @override
  String get medium => 'Medium';

  @override
  String get high => 'High';

  @override
  String get ultraHigh => 'Ultra High';

  @override
  String get thinkingIntensity => 'Thinking Intensity';

  @override
  String get fetchModelsFailed => 'Failed to fetch models';

  @override
  String get showAllModels => 'Show all models';

  @override
  String get showImageGenModels => 'Show image-gen models only';

  @override
  String get showMultimodalModels => 'Show multimodal models only';

  @override
  String get noImageGenModels => 'No models with image output detected';

  @override
  String get noMultimodalModels => 'No multimodal models detected';

  @override
  String get noResults => 'No results';

  @override
  String get expert => 'Expert';

  @override
  String get fast => 'Fast';

  @override
  String get imageGen => 'Image';

  @override
  String get addModel => 'Add';

  @override
  String addModelById(String id) {
    return 'Add \"$id\"';
  }

  @override
  String get removeModel => 'Remove';

  @override
  String get addModelTitle => 'Add Model';

  @override
  String get restoreDefaults => 'Restore defaults';

  @override
  String get targetLanguage => 'Target Language';

  @override
  String get translationStyleSetting => 'Translation Style';

  @override
  String get translationIgnore => 'Translation Ignore';

  @override
  String get temperature => 'Temperature';

  @override
  String get systemPrompt => 'System Prompt';

  @override
  String get userPrompt => 'User Prompt';

  @override
  String get classicPhotography => 'Classic Photography';

  @override
  String get referenceImageCount => 'Reference Image Count';

  @override
  String get aspectRatio => 'Aspect Ratio';

  @override
  String get resolution => 'Resolution';

  @override
  String get proxy => 'Proxy';

  @override
  String get customProxy => 'Custom Proxy';

  @override
  String get customProxySubtitle => 'Manually specify proxy address';

  @override
  String get hostAddress => 'Host';

  @override
  String get port => 'Port';

  @override
  String get systemProxy => 'System Proxy';

  @override
  String get systemProxySubtitle => 'Use system environment proxy settings';

  @override
  String get noProxy => 'No Proxy';

  @override
  String get noProxySubtitle => 'Connect directly';

  @override
  String get connectivityTest => 'Connectivity Test';

  @override
  String get testAddress => 'Test Address';

  @override
  String get connectionTimeout => 'Connection timeout';

  @override
  String get connectionOk => 'Connected';

  @override
  String get connectionFailed => 'Connection failed';

  @override
  String get remoteBackup => 'Remote Backup';

  @override
  String get backupMethod => 'Backup Method';

  @override
  String get localBackup => 'Local Backup';

  @override
  String get exportBackup => 'Export Backup';

  @override
  String get restoreFromBackup => 'Restore from Backup';

  @override
  String get storage => 'Storage';

  @override
  String get clearCache => 'Clear Cache';

  @override
  String get clearAllData => 'Clear All Data';

  @override
  String get clearAllDataConfirm =>
      'This will delete all documents, databases, and cache. This action cannot be undone';

  @override
  String get storageSpace => 'Storage Space';

  @override
  String get storageSpaceTotal => 'Total';

  @override
  String get storageSpaceDetails => 'Details';

  @override
  String get storageSpaceLoadFailed => 'Failed to load storage info';

  @override
  String storageSpaceClearable(String size) {
    return 'Clearable: $size';
  }

  @override
  String storageSpaceFilesCount(int count) {
    return '$count files';
  }

  @override
  String get storageGroupPapers => 'Papers';

  @override
  String get storageCategoryImages => 'Images';

  @override
  String get storageCategoryFiles => 'Files';

  @override
  String get storageCategoryChat => 'Chat History';

  @override
  String get storageCategoryCache => 'Cache';

  @override
  String get storageCategoryLogs => 'Logs';

  @override
  String get storageCategoryDatabase => 'Database';

  @override
  String get storageSpaceSelected => 'Selected';

  @override
  String get storageSpaceCleared => 'Selected data cleared';

  @override
  String get clearData => 'Clear Data';

  @override
  String clearDataConfirm(String names) {
    return 'The following data will be permanently deleted: $names';
  }

  @override
  String get listSeparator => ', ';

  @override
  String get resetAndReimport => 'Reset and Re-import';

  @override
  String get reimport => 'Re-import';

  @override
  String get detecting => 'Detecting...';

  @override
  String get configure => 'Configure';

  @override
  String get cacheCleared => 'Cache cleared';

  @override
  String get allDataCleared => 'All data cleared';

  @override
  String get saveBackupFile => 'Save Backup File';

  @override
  String get selectBackupFile => 'Select Backup File';

  @override
  String get restoreSettingsTitle => 'Restore Settings';

  @override
  String get restoreMethod => 'Restore Method';

  @override
  String get restoreScope => 'Restore Scope';

  @override
  String get startMerge => 'Start Merge';

  @override
  String get startRestore => 'Start Restore';

  @override
  String get clearField => 'Clear';

  @override
  String get address => 'Address';

  @override
  String get account => 'Account';

  @override
  String get password => 'Password';

  @override
  String get region => 'Region';

  @override
  String get objectPath => 'Object Path';

  @override
  String get usePathStyle => 'Use path-style URL';

  @override
  String get remote => 'Remote';

  @override
  String get zoteroSync => 'Zotero Sync';

  @override
  String get fullResync => 'Full Resync';

  @override
  String get layoutAnalysis => 'Layout Analysis';

  @override
  String get layoutGeometry => 'Layout Geometry';

  @override
  String get layoutGeometryHelp => 'Geometry for layout detection boxes';

  @override
  String get outputControl => 'Output Control';

  @override
  String get repetitionPenalty => 'Repetition Suppression';

  @override
  String get repetitionPenaltyHint =>
      'Raise it when results contain repeated text or table content';

  @override
  String get crossPageTableMerge => 'Cross-page Table Merging';

  @override
  String get crossPageTableMergeDesc =>
      'Detects tables spanning pages and merges them into one';

  @override
  String get recognitionStability => 'Recognition Stability';

  @override
  String get recognitionStabilityHint =>
      'Lower it when results are unstable or show obvious hallucinations; raise slightly when there are omissions or excessive repetition';

  @override
  String get recognitionEnhancement => 'Recognition Enhancement';

  @override
  String get documentCorrection => 'Document Correction';

  @override
  String get ocrAuto => 'Auto';

  @override
  String get ocrRectangle => 'Rectangle';

  @override
  String get ocrQuadrilateral => 'Quadrilateral';

  @override
  String get ocrPolygon => 'Polygon';

  @override
  String get chartRecognition => 'Chart Recognition';

  @override
  String get stampRecognition => 'Stamp Recognition';

  @override
  String get imageAreaOcr => 'Image Text Recognition';

  @override
  String get orientationCorrection => 'Orientation Correction';

  @override
  String get curvatureCorrection => 'Curvature Correction';

  @override
  String get deduplicateBoxes => 'NMS Post-processing';

  @override
  String get multiPageReconstruction => 'Multi-page Reconstruction';

  @override
  String get ocrHeader => 'Header';

  @override
  String get ocrHeaderImage => 'Header Image';

  @override
  String get ocrFooter => 'Footer';

  @override
  String get ocrFooterImage => 'Footer Image';

  @override
  String get ocrPageNumber => 'Page Number';

  @override
  String get ocrFootnote => 'Footnote';

  @override
  String get ocrSideNote => 'Side Note';

  @override
  String get searchToolLabel => 'Search';

  @override
  String get streamOutput => 'Streaming output';

  @override
  String get tavilySearchSection => 'Web Search Fallback (Tavily)';

  @override
  String get tavilySearchDesc =>
      'Provides web search for models without native search (e.g. DeepSeek, Doubao). Once the key is set, the search toggle in chat works for these models';

  @override
  String get tavilyNotConfiguredHint =>
      'This model has no native web search. Set a Tavily API Key in AI settings to enable it';

  @override
  String get mimoSearchPluginTitle => 'Enable web search plugin';

  @override
  String get mimoSearchPluginHint =>
      'MiMo web search requires enabling the plugin in the platform console first';

  @override
  String get mimoSearchPluginOpenConsole => 'Open plugin console';

  @override
  String get taskInProgress =>
      'This document already has a task running, please wait';

  @override
  String get savingResult => 'Saving result';

  @override
  String get saveResultFailed => 'Failed to save result';

  @override
  String get summaryCancelled => 'Summary generation cancelled';

  @override
  String get preparingContent => 'Preparing content';

  @override
  String get requestingImageModel => 'Requesting image model';

  @override
  String get summaryGenerated => 'Summary generated';

  @override
  String get downloadCancelled => 'Download cancelled';

  @override
  String get summaryNotFound => 'Summary image not found';

  @override
  String get generateSummaryTitle => 'Generate Summary';

  @override
  String get exportAll => 'Export All';

  @override
  String get roleBadgeEmbedding => 'Embed';

  @override
  String get roleBadgeVision => 'Vision';

  @override
  String get roleBadgeImageGen => 'Image';

  @override
  String get roleBadgeTools => 'Tools';

  @override
  String get roleBadgeReasoning => 'Reason';

  @override
  String storageUsage(String size) {
    return 'Using $size';
  }

  @override
  String backupTo(String target) {
    return 'Backup to $target';
  }

  @override
  String uploadBackupTo(String target) {
    return 'Upload full backup to $target';
  }

  @override
  String pleaseConfigureFirst(String target) {
    return 'Please configure $target connection first';
  }

  @override
  String restoreFromRemote(String target) {
    return 'Restore from $target';
  }

  @override
  String downloadAndRestore(String target) {
    return 'Download from $target and restore';
  }

  @override
  String get generateZipAndSave => 'Generate zip backup and save locally';

  @override
  String get selectLocalZipRestore => 'Select local zip backup file to restore';

  @override
  String get thumbnailsAndTemp => 'Thumbnails, temp files, etc';

  @override
  String get allDataWillBeDeleted => 'Library and databases will be deleted';

  @override
  String get getToken => 'Get Token';

  @override
  String get syncZoteroLibrary => 'Sync Zotero Library';

  @override
  String zoteroImportedPull(int count) {
    return 'Imported $count · Pull new entries';
  }

  @override
  String get pleaseFillApiKey => 'Please fill in API Key first';

  @override
  String get zoteroImportHint =>
      'Import documents from Zotero personal library';

  @override
  String get zoteroResetHint =>
      'Clear import records and re-pull from library (recover deleted entries)';

  @override
  String get resetZoteroSync => 'Reset Zotero Sync';

  @override
  String get resetZoteroConfirm =>
      'This will clear local Zotero import records and re-pull from library: deleted entries will reappear, existing ones won\'t duplicate. Continue?';

  @override
  String get s3Config => 'S3 Configuration';

  @override
  String get webDavConfig => 'WebDAV Configuration';

  @override
  String remoteNotConfigured(String target) {
    return '$target remote backup not configured';
  }

  @override
  String s3BucketInfo(String bucket, String region) {
    return 'Bucket: $bucket  ·  Region: $region';
  }

  @override
  String s3ObjectInfo(String key) {
    return 'Object: $key';
  }

  @override
  String webDavAccountInfo(String username) {
    return 'Account: $username';
  }

  @override
  String webDavPathInfo(String path) {
    return 'Path: $path';
  }

  @override
  String get clearingCache => 'Clearing cache...';

  @override
  String get confirmDeleteAllDataBody =>
      'This will delete all document files and databases irreversibly. Continue?';

  @override
  String get clearingData => 'Clearing data...';

  @override
  String get generatingLocalBackup => 'Generating local backup...';

  @override
  String backupExportedTo(String path) {
    return 'Backup exported to $path';
  }

  @override
  String exportBackupFailed(String error) {
    return 'Export backup failed: $error';
  }

  @override
  String get mergingBackup => 'Merging backup...';

  @override
  String get restoringBackup => 'Restoring backup...';

  @override
  String get backupInvalidData =>
      'The backup is incomplete or damaged. Your current data has not been replaced.';

  @override
  String get backupUnsupportedVersion =>
      'This backup uses an unsupported version. Please update OtterPad before restoring it.';

  @override
  String get backupPendingRestore =>
      'Files from an earlier recovery are still present. They have been kept; resolve the earlier recovery before trying again.';

  @override
  String get backupActiveTasks =>
      'Background tasks have not finished. Please wait before restoring.';

  @override
  String get backupChangedDuringCreation =>
      'Data changed while the backup was being created. Please try again after editing and background tasks have finished.';

  @override
  String get backupOperationInProgress =>
      'A backup or restore is already in progress. Please wait for it to finish.';

  @override
  String restoreFailed(String error) {
    return 'Restore failed: $error';
  }

  @override
  String get generatingAndUploading => 'Generating and uploading remote backup';

  @override
  String get backupScopeTitle => 'Backup Scope';

  @override
  String get backupScopeFull => 'Full backup';

  @override
  String get backupScopeFullDesc =>
      'Includes PDFs and extracted files; archive can be large';

  @override
  String get backupScopeData => 'Data only';

  @override
  String get backupScopeDataDesc =>
      'Settings, metadata, highlights, translations and chats; excludes PDFs and extracted files';

  @override
  String get startBackup => 'Start Backup';

  @override
  String get autoBackup => 'Auto Backup';

  @override
  String get autoBackupOff => 'Off';

  @override
  String get autoBackupDaily => 'Daily';

  @override
  String get autoBackupWeekly => 'Weekly';

  @override
  String get autoBackupHint =>
      'Backs up to the remote in the background when due, only if content has changed';

  @override
  String get cloudSync => 'Cloud Sync';

  @override
  String get syncBackupNow => 'Back Up Now';

  @override
  String syncLastBackup(String info) {
    return 'Last backup: $info';
  }

  @override
  String get syncLastBackupNever => 'No backup yet';

  @override
  String get syncRemoteNotConfigured => 'Remote backup not configured';

  @override
  String get syncRemoteNotConfiguredDesc =>
      'Configure S3 or WebDAV to back up and see sync status here';

  @override
  String get syncGroupChanged => 'Changed since last backup';

  @override
  String get syncGroupNever => 'Never backed up';

  @override
  String get syncGroupSynced => 'Backed up';

  @override
  String get syncReasonAdded => 'New';

  @override
  String get syncReasonContent => 'File changed';

  @override
  String get syncReasonMeta => 'Metadata / highlights';

  @override
  String get syncReasonFiles => 'Translations / chats';

  @override
  String remoteBackupUploaded(String target) {
    return 'Remote backup uploaded to $target';
  }

  @override
  String uploadRemoteFailed(String error) {
    return 'Upload remote backup failed: $error';
  }

  @override
  String get downloadingRemoteBackup => 'Downloading remote backup...';

  @override
  String get mergingRemoteBackup => 'Merging remote backup...';

  @override
  String get restoringRemoteBackup => 'Restoring remote backup...';

  @override
  String remoteRestoreFailed(String error) {
    return 'Remote restore failed: $error';
  }

  @override
  String restoreCompleteRefreshed(String prefix) {
    return '${prefix}Restore complete, page state synced';
  }

  @override
  String mergeCompleteUpToDate(String prefix) {
    return '${prefix}Merge complete, local data is up to date';
  }

  @override
  String mergeDocumentsAdded(int count) {
    return 'Added $count documents';
  }

  @override
  String mergeHighlightsAdded(int count) {
    return 'Added $count highlights';
  }

  @override
  String mergeFilesCopied(int count) {
    return 'Copied $count files';
  }

  @override
  String mergeSettingsAdded(int count) {
    return 'Added $count settings';
  }

  @override
  String mergeCompleteSummary(String prefix, String details) {
    return '${prefix}Merge complete: $details';
  }

  @override
  String get webDavServerAddress => 'WebDAV server address';

  @override
  String get s3Endpoint => 'S3 / R2 / MinIO Endpoint';

  @override
  String get s3ObjectPathDefault => 'Default: otter-pad/otter_pad_backup.zip';

  @override
  String get s3PathStyleHint =>
      'MinIO / R2 / S3-compatible usually recommended';

  @override
  String get selectImageModelFirst =>
      'Please select an image model in AI Settings first';

  @override
  String get summaryUploadFailed => 'Failed to upload summary image';

  @override
  String estimatedCost(String dollar, String cost) {
    return 'Estimated cost ~\$$dollar$cost per image';
  }

  @override
  String get useAppImageGen =>
      'To use App image gen, tap App Image Gen and upload manually';

  @override
  String get appImageGen => 'App Image Gen';

  @override
  String get markdownNotFound =>
      'Markdown file not found, please extract first';

  @override
  String promptGenerationFailed(String error) {
    return 'Prompt generation failed: $error';
  }

  @override
  String get saveExportZip => 'Save export ZIP';

  @override
  String exportedWithPromptCopied(String name) {
    return 'Exported to $name, prompt copied';
  }

  @override
  String exportFailed(String error) {
    return 'Export failed: $error';
  }

  @override
  String get exportToAppImageGen => 'Export to App Image Gen';

  @override
  String get exportToAppImageGenHint =>
      'Export document materials, then upload manually in ChatGPT / Gemini etc';

  @override
  String get exportShareHint =>
      'Share figures + Markdown, prompt auto-copied to clipboard';

  @override
  String get exportZipHint =>
      'Pack figures + article.md + prompt.md into ZIP, prompt auto-copied to clipboard';

  @override
  String get ocrChartRecognitionDesc => 'Parse charts into tables';

  @override
  String get ocrStampRecognitionDesc => 'Recognize stamps in documents';

  @override
  String get ocrImageAreaDesc => 'Recognizes text within image layout elements';

  @override
  String get ocrOrientationDesc => 'Auto-correct 0°/90°/180°/270° rotation';

  @override
  String get ocrCurvatureDesc => 'Correct curved or wrinkled documents';

  @override
  String get ocrDeduplicateDesc =>
      'Effective only when layout analysis is enabled. Automatically removes duplicate or highly overlapping region boxes';

  @override
  String get ocrMultiPageDesc => 'Reconstruct multi-page document structure';

  @override
  String get ocrFilterHelp =>
      'Checked label regions will not appear in Markdown output. All ignored by default';

  @override
  String get resetOcrSettings => 'Reset Settings';

  @override
  String get resetOcrSettingsConfirm =>
      'This resets all OCR options to their defaults except the API Key. Continue?';

  @override
  String get reset => 'Reset';

  @override
  String get ocrSettingsReset => 'OCR settings reset';

  @override
  String get ocrInterface => 'OCR Interface';

  @override
  String get ocrProvider => 'Provider';

  @override
  String get ocrProviderHelp =>
      'PaddleOCR and MinerU each store their own token; switching providers does not affect configured extraction options';

  @override
  String get mineruOptions => 'MinerU Parsing Options';

  @override
  String get mineruScannedOcr => 'Scanned Document OCR';

  @override
  String get mineruScannedOcrDesc => 'Enable for scanned / image-only PDFs';

  @override
  String get mineruFormulaRecognition => 'Formula Recognition';

  @override
  String get mineruFormulaRecognitionDesc =>
      'Enabled by default. Controls inline formulas only with VLM, and formula recognition with Pipeline.';

  @override
  String get mineruTableRecognition => 'Table Recognition';

  @override
  String get mineruTableRecognitionDesc => 'Parse tables into HTML';

  @override
  String get ocrLanguage => 'Document Language';

  @override
  String get ocrLanguageHelp =>
      'Choose the main document language or language family. Defaults to Chinese and English.';

  @override
  String get ocrLangChinese => 'Chinese and English';

  @override
  String get ocrLangEnglish => 'English';

  @override
  String get ocrUsageTitle => 'Daily Quota';

  @override
  String ocrUsagePages(int used, int limit) {
    return '$used / $limit pages parsed today';
  }

  @override
  String get ocrUsageHardLimitNote =>
      'Hard daily cap; overage is rejected. Local estimate only — the provider\'s actual accounting prevails';

  @override
  String get ocrUsagePriorityNote =>
      'Priority quota; overage continues at lower priority. Local estimate only — the provider\'s actual accounting prevails';

  @override
  String ocrUsageLimitsLine(int sizeMB, int pages, int batch) {
    return 'Per file ≤ ${sizeMB}MB / $pages pages · Batch ≤ $batch files';
  }

  @override
  String ocrUsageLimitsLineChunked(int sizeMB, int pages, int batch) {
    return 'Per file ≤ ${sizeMB}MB · $pages pages per request · Batch ≤ $batch files';
  }

  @override
  String extractFileTooLarge(int maxMB, int count) {
    return '$count file(s) exceed the ${maxMB}MB limit and were skipped';
  }

  @override
  String extractFileTooLargeSingle(int maxMB) {
    return 'File exceeds the ${maxMB}MB size limit';
  }

  @override
  String extractTooManyPages(int maxPages) {
    return 'File exceeds the $maxPages-page limit';
  }

  @override
  String batchExtractTooManyFiles(int max) {
    return 'Batch extraction accepts at most $max files at a time';
  }

  @override
  String get aspectSquare => 'Square · Social media';

  @override
  String get aspectClassic => 'Classic print · Document layout';

  @override
  String get aspectWide => 'Landscape · Desktop wallpaper';

  @override
  String get aspectUltraWide => 'Ultra-wide · Cinema';

  @override
  String get aspectTall => 'Portrait · Phone wallpaper';

  @override
  String get imageRefCountHint =>
      'Select up to 10 reference figures in document order; supplementary figures (Supplementary / Extended Data, etc.) are dropped first when over the limit';

  @override
  String get aspectRatioHint =>
      'OpenAI maps to the nearest output size, preserving aspect ratio in the prompt';

  @override
  String get summaryPromptHint =>
      'Controls the visual style and information layout; title, metadata, Markdown and figures are appended at runtime';

  @override
  String get summaryPromptLabel => 'Summary Prompt';

  @override
  String get summaryPromptFieldHint =>
      'Describe layout, colors, density and style for the summary image';

  @override
  String estimatedCostShort(String dollar, String cost) {
    return 'Est. \$$dollar$cost';
  }

  @override
  String get translationTargetLangDesc =>
      'Actual value of the targetLanguage variable in prompts';

  @override
  String get translationStyleDesc =>
      'Visual style for translations in full-document translation';

  @override
  String get translationIgnoreDesc =>
      'Checked sections are skipped during translation; unchecked sections merge into full paragraphs';

  @override
  String get temperatureDesc =>
      'Lower is more conservative, higher is more creative';

  @override
  String get systemPromptDesc => 'Translation system prompt';

  @override
  String get systemPromptHint => 'e.g.: You are a professional translator...';

  @override
  String get userPromptDesc => 'Translation user prompt';

  @override
  String promptPlaceholdersAvailable(String placeholders) {
    return 'Available placeholders: $placeholders';
  }

  @override
  String documentsAddedCount(int added) {
    return 'Added $added documents';
  }

  @override
  String documentsAddedSkipped(int added, int skipped) {
    return 'Added $added documents, $skipped already existed';
  }

  @override
  String confirmDeleteDocuments(int count) {
    return 'Delete $count documents? This cannot be undone';
  }

  @override
  String deletedDocuments(int count) {
    return 'Deleted $count documents';
  }

  @override
  String get configureExtractToken =>
      'Please configure document extraction Access Token in Settings';

  @override
  String get noPdfFilesSelected =>
      'No local PDF files in selection, cannot extract';

  @override
  String get pdfNotFound => 'PDF file not found';

  @override
  String get reformatting => 'Reformatting';

  @override
  String reformatFailed(String error) {
    return 'Reformat failed: $error';
  }

  @override
  String addedToFavorite(String name) {
    return 'Added to \"$name\"';
  }

  @override
  String addedToFavorites(int count) {
    return 'Added to $count favorites';
  }

  @override
  String removedFromFavoriteSingle(String name) {
    return 'Removed from \"$name\"';
  }

  @override
  String removedFromFavorites(int count) {
    return 'Removed from $count favorites';
  }

  @override
  String translationFailed(String error) {
    return 'Translation failed: $error';
  }

  @override
  String get pdfFileNotFoundTitle => 'PDF file not found for this document';

  @override
  String removedFromFavoriteCount(int count) {
    return 'Removed $count documents from favorite';
  }

  @override
  String confirmDeleteEntries(int count) {
    return 'Delete $count entries without files?';
  }

  @override
  String deletedEntries(int count) {
    return 'Deleted $count entries';
  }

  @override
  String attachFileFailed(String error) {
    return 'Attach file failed: $error';
  }

  @override
  String addingDocumentsTo(int total) {
    return 'Adding $total documents to...';
  }

  @override
  String allSelectedAlreadyHere(int count) {
    return 'All $count selected already in this favorite';
  }

  @override
  String currentDocumentCount(int count) {
    return 'Currently $count documents';
  }

  @override
  String overlapAndNew(int overlap, int newCount) {
    return 'Contains $overlap · Will add $newCount';
  }

  @override
  String confirmDeleteFavorite(String name) {
    return 'Delete \"$name\"? Documents inside will not be deleted';
  }

  @override
  String favoriteDocumentCount(int count) {
    return '$count documents';
  }

  @override
  String get clearReadingHistoryConfirm =>
      'This will clear all reading history. Documents will not be deleted. This cannot be undone';

  @override
  String get noReadingHistoryHint =>
      'Open any document and it will appear here by date';

  @override
  String get identifierInputHint =>
      'Enter ISBN, DOI, PMID or arXiv ID to add entries:';

  @override
  String get identifierExample => 'e.g.: 10.1038/s41586-021-03811-w';

  @override
  String get addFilesSubtitle =>
      'Import local PDFs, extract title, author, journal, year and DOI';

  @override
  String get addByIdentifierSubtitle =>
      'Enter DOI, PMID, arXiv ID or ISBN to create entries directly';

  @override
  String get rebuildLibrarySubtitle =>
      'Rescan directory, recover PDFs and retry core metadata extraction';

  @override
  String get downloadPdf => 'Download PDF';

  @override
  String viewLibraryTotal(int count) {
    return 'Library · $count items';
  }

  @override
  String addedDocumentsToFavorite(int count) {
    return 'Added $count documents';
  }

  @override
  String get searchDocumentHint => 'Search title / author / journal';

  @override
  String get noDocumentsInLibrary =>
      'No documents, please add PDF files to library';

  @override
  String get providerDescOpenai => 'gpt / o series · Image gen via gpt-image';

  @override
  String get providerDescAnthropic => 'Claude series';

  @override
  String get providerDescGemini => 'Google AI · Multimodal';

  @override
  String get providerDescOpenaiCompatible =>
      'DeepSeek / self-hosted OpenAI-compatible API';

  @override
  String confirmDeleteProvider(String name) {
    return 'Delete \"$name\"? API Key, URL and models will be cleared';
  }

  @override
  String modelConnected(String modelId) {
    return '$modelId connected';
  }

  @override
  String get apiAddress => 'API Address';

  @override
  String get apiKey => 'API Key';

  @override
  String previewUrl(String url) {
    return 'Preview: $url';
  }

  @override
  String selectRole(String role) {
    return 'Select $role';
  }

  @override
  String addProtocol(String protocol) {
    return 'Add $protocol';
  }

  @override
  String get assignRoleHint => 'Assign a scene role for this model (optional)';

  @override
  String willReplace(String current) {
    return 'Will replace $current';
  }

  @override
  String providerModels(String provider) {
    return '$provider Models';
  }

  @override
  String get searchModelHint => 'Search model ID or name';

  @override
  String connectionOkMs(String ms) {
    return 'Connected, $ms ms';
  }

  @override
  String get cannotConnectCheckProxy => 'Cannot connect, check proxy settings';

  @override
  String requestFailed(String error) {
    return 'Request failed: $error';
  }

  @override
  String testFailed(String error) {
    return 'Test failed: $error';
  }

  @override
  String copyFailed(String error) {
    return 'Copy failed: $error';
  }

  @override
  String shareFailed(String error) {
    return 'Share failed: $error';
  }

  @override
  String saveFailed(String error) {
    return 'Save failed: $error';
  }

  @override
  String savedToPath(String path) {
    return 'Saved to $path';
  }

  @override
  String get figuresNotFoundHint => 'No figures found\nPlease extract first';

  @override
  String copiedReference(int number, String snippet) {
    return 'Copied [$number] $snippet';
  }

  @override
  String searchMatchesFound(int count) {
    return 'Found $count matches';
  }

  @override
  String get searchPdfContentHint => 'Search PDF content';

  @override
  String get markdownIgnoreLabels => 'Markdown Ignore Labels';

  @override
  String get resolutionHint =>
      'OpenAI maps to quality; Gemini maps to imageSize';

  @override
  String get translationStyleThemed => 'Themed';

  @override
  String get translationStyleBold => 'Bold';

  @override
  String get translationStyleItalic => 'Italic';

  @override
  String get translationStyleWeakened => 'Weakened';

  @override
  String get translationStyleDashed => 'Dashed Underline';

  @override
  String get translationStyleHighlight => 'Highlight';

  @override
  String get translationStyleBlur => 'Blur';

  @override
  String get translationStyleQuote => 'Quote';

  @override
  String get skipSectionReferences => 'References';

  @override
  String get skipSectionAcknowledgments => 'Acknowledgments';

  @override
  String get skipSectionAuthorsContributions => 'Authors / Conflicts';

  @override
  String get skipSectionFundingData => 'Funding / Data';

  @override
  String get skipSectionSupplementaryAppendix => 'Appendix / Supplements';

  @override
  String get skipSectionEthicsLegends => 'Ethics / Legends';

  @override
  String get fidelityAuto => 'Auto';

  @override
  String get fidelityStandard => 'Standard';

  @override
  String get fidelityHigh => 'High';

  @override
  String tasksInProgress(int count) {
    return '$count tasks in progress';
  }

  @override
  String get aiSettingsSelectTextModel =>
      'Please select a fast or expert model in AI Settings';

  @override
  String get aiSettingsFillApiKey => 'Please fill in API Key in AI Settings';

  @override
  String get aiSettingsFillImageApiKey =>
      'Please fill in image model API Key in AI Settings';

  @override
  String get targetLanguageChangedRetranslate =>
      'Target language changed, please re-translate';

  @override
  String get preparingTranslation => 'Preparing translation';

  @override
  String get noTranslatableParagraphs => 'No translatable paragraphs detected';

  @override
  String waitingExtractTitle(String title) {
    return 'Waiting to extract · $title';
  }

  @override
  String submittingTaskTitle(String title) {
    return 'Submitting task · $title';
  }

  @override
  String extractionCompleteTitle(String title) {
    return 'Extracted \"$title\"';
  }

  @override
  String networkError(String message) {
    return 'Network error: $message';
  }

  @override
  String extractionFailedDetail(String error) {
    return 'Extraction failed: $error';
  }

  @override
  String waitingSubmitTitle(String title) {
    return 'Waiting to submit · $title';
  }

  @override
  String submittedWaitingTitle(String title) {
    return 'Waiting for processing · $title';
  }

  @override
  String extractingTitle(String title) {
    return 'Extracting · $title';
  }

  @override
  String waitingSummaryTitle(String title) {
    return 'Waiting to generate summary · $title';
  }

  @override
  String generatingSummaryTitle(String title) {
    return 'Generating summary · $title';
  }

  @override
  String summaryGenerationFailed(String error) {
    return 'Summary generation failed: $error';
  }

  @override
  String waitingDownloadTitle(String title) {
    return 'Waiting to download · $title';
  }

  @override
  String downloadingTitle(String title) {
    return 'Downloading · $title';
  }

  @override
  String downloadSuccessTitle(String title) {
    return 'Downloaded \"$title\"';
  }

  @override
  String get downloadFailedNoSource =>
      'Download failed, no available PDF source';

  @override
  String downloadFailed(String error) {
    return 'Download failed: $error';
  }

  @override
  String get downloadingPdf => 'Downloading PDF';

  @override
  String downloadCancelledPartial(int count) {
    return 'Download cancelled, $count succeeded';
  }

  @override
  String downloadCompleteAll(int count) {
    return 'Download complete, $count succeeded';
  }

  @override
  String downloadCompletePartial(int ok, int fail) {
    return 'Download complete, $ok succeeded, $fail failed';
  }

  @override
  String get preparingImport => 'Preparing import';

  @override
  String get importingFilesBusy => 'Importing files, please wait';

  @override
  String importingFile(String fileName) {
    return 'Importing · $fileName';
  }

  @override
  String get documentAlreadyExists => 'This document already exists in library';

  @override
  String addedDocumentNoPdf(String title) {
    return 'Added \"$title\", but no associated PDF found';
  }

  @override
  String get goAdd => 'Go add';

  @override
  String addedDocumentTitle(String title) {
    return 'Added \"$title\"';
  }

  @override
  String get networkRequestFailedRetry =>
      'Network request failed, please try again later';

  @override
  String addFailedError(String error) {
    return 'Add failed: $error';
  }

  @override
  String resolvingIdentifier(String identifier) {
    return 'Resolving identifier · $identifier';
  }

  @override
  String get resolvingIdentifierBusy => 'Resolving identifier, please wait';

  @override
  String get preparingRebuild => 'Preparing library rebuild';

  @override
  String get rebuildInProgress => 'Rebuilding library, please wait';

  @override
  String get rebuildCancelled => 'Library rebuild cancelled';

  @override
  String get rebuildComplete => 'Library rebuild complete';

  @override
  String rebuildAdded(int count) {
    return 'Added $count';
  }

  @override
  String rebuildRemoved(int count) {
    return 'Removed $count';
  }

  @override
  String rebuildRepaired(int count) {
    return 'Repaired metadata for $count';
  }

  @override
  String rebuildUnresolved(int count) {
    return '$count still need metadata';
  }

  @override
  String rebuildNoFile(int count) {
    return '$count entries without files';
  }

  @override
  String get rebuildNormal => ', library status normal';

  @override
  String get fetchingZoteroItems => 'Fetching Zotero items';

  @override
  String get zoteroSyncInProgress => 'Syncing Zotero, please wait';

  @override
  String get zoteroSyncCancelled => 'Zotero sync cancelled';

  @override
  String get fetchingZoteroProgress => 'Fetching Zotero items';

  @override
  String get importingDocuments => 'Importing documents';

  @override
  String zoteroSyncCompleteAdded(int count) {
    return 'Zotero sync complete, added $count';
  }

  @override
  String get zoteroSyncCompleteNoNew => 'Zotero sync complete, no new items';

  @override
  String zoteroSyncFailed(String error) {
    return 'Zotero sync failed: $error';
  }

  @override
  String get zoteroSyncNetworkFailed =>
      'Zotero sync failed: network request failed';

  @override
  String existsInLibrary(String title) {
    return 'Already in library: \"$title\"';
  }

  @override
  String importedCountPart(int count) {
    return 'Imported $count';
  }

  @override
  String duplicateCountPart(int count) {
    return 'Duplicate $count';
  }

  @override
  String importedFile(String title) {
    return 'Imported \"$title\"';
  }

  @override
  String get importCancelledLabel => 'Import cancelled';

  @override
  String get noFilesImported => 'No files imported';

  @override
  String get importCompleteLabel => 'Import complete';

  @override
  String get taskBusy => 'A task is already running, please wait';

  @override
  String promptMissingPlaceholders(String placeholders) {
    return 'Missing required placeholder: $placeholders';
  }

  @override
  String get expertRequiresVision => 'Expert model must support image input';

  @override
  String get switchedToExpertForImage =>
      'Fast model doesn\'t support images; switched to expert model';

  @override
  String get askAi => 'Ask AI';

  @override
  String get newChat => 'New chat';

  @override
  String get chatHistory => 'Chat history';

  @override
  String get chatNoHistory => 'No chats yet';

  @override
  String get chatInputHint => 'Ask about this document…';

  @override
  String get chatEmptyHint =>
      'Ask anything about this document — answers are grounded in the extracted full text and figures';

  @override
  String chatMessageCount(int count) {
    return '$count messages';
  }

  @override
  String get chatSend => 'Send';

  @override
  String get chatRemoveQuote => 'Remove quote';

  @override
  String get chatLocateSource => 'Locate in document';

  @override
  String get chatReturnToAi => 'Return to Ask AI';

  @override
  String chatNewSessionHint(String title) {
    return 'The new chat will still be grounded in the full text and figures of \"$title\"';
  }

  @override
  String get chatCopyMessage => 'Copy message';

  @override
  String get chatSelectText => 'Select text';

  @override
  String get chatEditingMessage => 'Editing message';

  @override
  String get chatEditHint =>
      'Editing will restart the conversation from this point';

  @override
  String get chatFork => 'Fork';

  @override
  String get dontRemindAgain => 'Don\'t remind me again';

  @override
  String get aboutSubtitle => 'Open Source AI Literature Reading Assistant';

  @override
  String get aboutVersion => 'Version';

  @override
  String get aboutSystem => 'System';

  @override
  String get aboutSystemCopyHint => 'Tap to copy system specs';

  @override
  String get aboutReportIssue => 'Report an Issue';

  @override
  String get aboutReportIssueDesc => 'Copy specs and open the GitHub bug form';

  @override
  String get aboutSpecsCopied =>
      'System specs copied — paste into the issue form';

  @override
  String get aboutOpenIssueFailed => 'Could not open GitHub';

  @override
  String get aboutProject => 'Repository';

  @override
  String get aboutCheckUpdate => 'Check for Updates';

  @override
  String get aboutLicense => 'Open Source License';

  @override
  String get aboutDisclaimer => 'Disclaimer';

  @override
  String get aboutDisclaimerContent =>
      'This software is intended solely for non-commercial purposes such as learning, communication, and scientific research. Commercial use of this software is strictly prohibited. Any commercial activities are unrelated to this software';

  @override
  String get aboutAgree => 'Agree';

  @override
  String get aboutDisagree => 'Disagree';

  @override
  String get aboutLicenseContent =>
      'This software is released under the GNU General Public License v3.0 (GPL-3.0).\n\nYou are free to use, modify, and distribute this software, provided that modified versions are released under the same license with source code made available.\n\nSee the LICENSE file in the project repository for full terms';

  @override
  String get aboutViewFullLicense => 'View Full Text';

  @override
  String get generalSettings => 'General';

  @override
  String get generalSettingsSubtitle =>
      'Logging, cache, and system preferences';

  @override
  String get generalSystem => 'System';

  @override
  String get generalLogRecording => 'Log Recording';

  @override
  String get generalLogRecordingDesc =>
      'Record logs to local files for troubleshooting';

  @override
  String get generalLogLevel => 'Minimum Log Level';

  @override
  String get generalLogLevelInfo => 'Info';

  @override
  String get generalLogLevelWarning => 'Warning';

  @override
  String get generalLogLevelError => 'Error';

  @override
  String get generalExportTodayLog => 'Export Today\'s Log';

  @override
  String get generalExportTodayLogDesc =>
      'Share or save today\'s log file for bug reports';

  @override
  String get generalExportLogEmpty =>
      'No log file yet. Enable logging, reproduce the issue, then export';

  @override
  String get generalExportLogFailed => 'Failed to export log';

  @override
  String generalExportLogSaved(String path) {
    return 'Log saved to $path';
  }

  @override
  String get generalReportIssue => 'Report an Issue';

  @override
  String get generalReportIssueDesc =>
      'Copy system specs and open the GitHub bug form';

  @override
  String get generalHapticFeedback => 'Haptic Feedback';

  @override
  String get generalHapticFeedbackDesc =>
      'Vibration feedback for taps and interactions';

  @override
  String get generalCacheAutoCleanup => 'Auto Cleanup Cache';

  @override
  String get generalCacheAutoCleanupDesc =>
      'Clean up WebView and thumbnail caches on app startup';

  @override
  String get generalAutoCheckUpdate => 'Check for Updates on Startup';

  @override
  String get generalAutoCheckUpdateDesc =>
      'Automatically check for new versions when the app launches';

  @override
  String get updateNewVersionFound => 'New Version Available';

  @override
  String get updateViewFullChangelog => 'View Full Changelog';

  @override
  String get updateNow => 'Update Now';

  @override
  String get updateIgnoreVersion => 'Ignore This Version';

  @override
  String get updateLater => 'Later';

  @override
  String get updateOpenReleasePage => 'Open Release Page';

  @override
  String get updateUpToDate => 'You\'re up to date';

  @override
  String get updateCheckFailed => 'Failed to check for updates';

  @override
  String get updateDownloading => 'Downloading update';

  @override
  String get updateDownloadFailed => 'Failed to download update';

  @override
  String get generalEnableHttp2 => 'HTTP/2';

  @override
  String get generalEnableHttp2Desc =>
      'Multiplexes concurrent API requests over a single connection, reducing overhead for parallel tasks like translation';

  @override
  String get onboardingWelcomeTitle => 'Welcome to OtterPad';

  @override
  String get onboardingWelcomeBody =>
      'Let\'s set up a few things to get started. You can always change these later in Settings';

  @override
  String get onboardingStart => 'Start Setup';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingOcrTitle => 'Set Up Document OCR';

  @override
  String get onboardingOcrBody =>
      'OtterPad uses PaddleOCR to extract text from PDF documents. You\'ll need an API token to get started';

  @override
  String get onboardingOcrGuide => 'Go to Settings';

  @override
  String get onboardingToolsHint =>
      'Use this button to add PDF files and run OCR text extraction';

  @override
  String get onboardingAiTitle => 'Set Up AI Models';

  @override
  String get onboardingAiBody =>
      'Configure AI models to unlock document chat, translation, and more. You can skip this and set up later';

  @override
  String get onboardingAiGuide => 'Set Up Models';

  @override
  String get onboardingExpertHint =>
      'Configure a multimodal model for in-document chat and OCR proofreading';

  @override
  String get onboardingFastHint =>
      'Configure a fast model for translation, quick Q&A, and title renaming';

  @override
  String get onboardingImageGenHint =>
      'Configure an image generation model for generating document summary images';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingFinish => 'Finish';

  @override
  String get onboardingGotIt => 'Got It';

  @override
  String get emptyLibraryTitle => 'Your library is empty';

  @override
  String get emptyLibraryBody =>
      'Set up OCR and AI models, then add your first PDF to start reading';

  @override
  String get emptyLibraryAction => 'Initial Setup';

  @override
  String get emptyLibraryDropHint =>
      'You can also drop PDF files here to import';

  @override
  String get dropPdfToImport => 'Drop PDF files to import';

  @override
  String get dropPdfOnly => 'Only PDF files can be imported';

  @override
  String get mineruModel => 'Parsing model';

  @override
  String get mineruModelHelp =>
      'VLM parsing is currently enabled; Pipeline is temporarily unavailable.';

  @override
  String get mineruModelVlm => 'VLM';

  @override
  String get paddleModel => 'Recognition model';

  @override
  String get paddleModelHelp =>
      'PaddleOCR-VL 1.8 recognizes heading levels, code and formulas more accurately. While the cloud service doesn\'t offer 1.8 yet, extraction automatically uses 1.6.';

  @override
  String get paddleModelV18Desc =>
      'Finer heading levels; uses 1.6 if the cloud lacks it';

  @override
  String get paddleModelV16Desc => 'Previous model';

  @override
  String get layoutDeformCorrection => 'Layout Deformation Correction';

  @override
  String get ocrLayoutDeformDesc =>
      'Straighten skewed or warped layout regions before recognition (PaddleOCR-VL 1.8 only)';

  @override
  String get mineruExtraFormats => 'Additional export formats';

  @override
  String get mineruExtraFormatsHelp =>
      'Markdown and JSON are always generated. Additional formats are retained in mineru.exports.zip in the document folder.';

  @override
  String get mineruLangChServer => 'Traditional and handwritten';

  @override
  String get mineruLangJapan => 'Japanese';

  @override
  String get mineruLangKorean => 'Korean';

  @override
  String get mineruLangChineseCht => 'Traditional Chinese';

  @override
  String get mineruLangTa => 'Tamil';

  @override
  String get mineruLangTe => 'Telugu';

  @override
  String get mineruLangKa => 'Kannada';

  @override
  String get mineruLangEl => 'Greek';

  @override
  String get mineruLangTh => 'Thai';

  @override
  String get mineruLangLatin => 'Latin scripts';

  @override
  String get mineruLangArabic => 'Arabic scripts';

  @override
  String get mineruLangCyrillic => 'Cyrillic scripts';

  @override
  String get mineruLangEastSlavic => 'East Slavic';

  @override
  String get mineruLangDevanagari => 'Devanagari scripts';

  @override
  String get reformatSourceChoice => 'Choose reformatting source';

  @override
  String get reformatSourceChoiceHelp =>
      'Choose the OCR result to use for text and figures.';

  @override
  String get extractProviderChoiceHelp =>
      'Choose the OCR provider for this extraction. Its parsing settings apply; your default provider stays unchanged.';

  @override
  String get mineruProgressRequestingUpload => 'Requesting upload';

  @override
  String get mineruProgressUploading => 'Uploading';

  @override
  String get mineruProgressQueued => 'Queued';

  @override
  String get mineruProgressParsing => 'Parsing';

  @override
  String get mineruProgressConverting => 'Converting format';

  @override
  String get mineruProgressDownloading => 'Downloading result';

  @override
  String mineruErrInvalidParams(String msg) {
    return 'Invalid parameter: $msg';
  }

  @override
  String get mineruErrUnsupportedFormat => 'Unsupported file format';

  @override
  String get mineruErrFileUnreadable => 'File is unreadable or empty';

  @override
  String get mineruErrFileTooLarge => 'File exceeds the 200MB size limit';

  @override
  String get mineruErrTooManyPages => 'File exceeds the 200-page limit';

  @override
  String get mineruErrFileTimeout => 'Timed out reading the file';

  @override
  String get mineruErrParseFailed => 'Failed to parse the document';

  @override
  String get mineruErrConvertFailed => 'File / format conversion failed';

  @override
  String get mineruErrQuotaExhausted =>
      'Daily parsing quota is used up. Try again tomorrow.';

  @override
  String mineruErrUnknown(String code) {
    return 'Unknown error ($code)';
  }

  @override
  String get mineruErrTokenInvalid => 'Invalid API token (A0202)';

  @override
  String get mineruErrTokenExpired => 'API token expired (A0211)';

  @override
  String mineruErrRequestRejected(String code, String msg) {
    return 'Request rejected ($code): $msg';
  }

  @override
  String mineruErrRequestUploadFailed(String detail) {
    return 'Failed to request the upload URL: $detail';
  }

  @override
  String get mineruErrMissingFileUrls =>
      'Upload response is missing batch_id / file_urls';

  @override
  String mineruErrUploadFailed(String file, String detail) {
    return 'Failed to upload $file: $detail';
  }

  @override
  String mineruErrPollFailed(String detail) {
    return 'Failed to query the result: $detail';
  }

  @override
  String mineruErrDownloadFailed(String detail) {
    return 'Failed to download the result: $detail';
  }

  @override
  String get mineruErrMissingResultUrl =>
      'The task finished but returned no result URL';

  @override
  String get mineruErrTaskFailed => 'Parsing failed';

  @override
  String mineruErrChunkFailed(String range, String message) {
    return 'Pages $range failed to parse: $message';
  }

  @override
  String mineruErrSaveResultFailed(String detail) {
    return 'Failed to save the result: $detail';
  }

  @override
  String get mineruErrResultPackageIncomplete =>
      'The MinerU result package is missing full.md or structured results';

  @override
  String get zoteroLocalTitle => 'Local Zotero';

  @override
  String get zoteroLocalEntryHint =>
      'Import metadata and PDFs from Zotero on this computer';

  @override
  String get zoteroLocalHint =>
      'Open Zotero and allow other applications to communicate with it in Advanced settings.';

  @override
  String get zoteroLocalPort => 'Connection port';

  @override
  String get zoteroLocalConnect => 'Read library';

  @override
  String get zoteroLocalInvalidPort => 'Enter a port between 1 and 65535.';

  @override
  String get zoteroLocalDirectory => 'Choose Zotero data folder';

  @override
  String get zoteroLocalDirectorySelected => 'Change Zotero data folder';

  @override
  String get zoteroLocalDirectoryHint =>
      'This Zotero version needs a data folder to identify the library. Choose the folder containing zotero.sqlite; choose again if you switch libraries.';

  @override
  String zoteroLocalLoading(int fetched, int total) {
    return 'Reading $fetched / $total items';
  }

  @override
  String zoteroLocalSelection(int selected, int total) {
    return 'Selected $selected of $total documents';
  }

  @override
  String get zoteroLocalEmpty =>
      'No importable documents in the personal library.';

  @override
  String get zoteroLocalMetadataOnly => 'Metadata only';

  @override
  String get zoteroLocalChoosePdf => 'Choose PDF';

  @override
  String get zoteroLocalNoPdf =>
      'No PDF attachment; metadata will still be imported.';

  @override
  String get zoteroLocalImport => 'Import selected';

  @override
  String get zoteroLocalUnavailable =>
      'Cannot connect to Zotero. Open Zotero and check the port.';

  @override
  String get zoteroLocalDisabled =>
      'In Zotero Advanced settings, allow other applications on this computer to communicate with Zotero.';

  @override
  String get zoteroLocalIncompatible =>
      'This Zotero client does not support the required local interface. Update Zotero and try again.';

  @override
  String get zoteroLocalChanged =>
      'The Zotero library changed while reading. Read the library again before importing.';

  @override
  String get zoteroLocalInvalidResponse =>
      'Zotero returned an incomplete or unrecognized response. Read the library again.';

  @override
  String get zoteroLocalInvalidFile =>
      'The attachment is not a local PDF file.';

  @override
  String get zoteroLocalFailed =>
      'Local Zotero import failed. Check the connection and folder access, then try again.';

  @override
  String get zoteroLocalStopped =>
      'Import did not finish. Completed documents are kept; you can retry.';

  @override
  String zoteroLocalResult(
    int added,
    int updated,
    int copied,
    int missing,
    int kept,
    int failed,
  ) {
    return 'Documents: $added added, $updated updated. PDFs: $copied copied, $missing unavailable locally, $kept kept. $failed documents failed.';
  }

  @override
  String get readerFontSerif => 'Serif';

  @override
  String get readerFontSans => 'Sans serif';

  @override
  String get readerWidthFluid => 'Fit window';

  @override
  String get readerHorizontalMargin => 'Horizontal margin';

  @override
  String get readerVerticalMargin => 'Vertical margin';

  @override
  String get readerReadingProgress => 'Reading progress';

  @override
  String get readerTextAppearance => 'Text & background';

  @override
  String get readerPageLayout => 'Page layout';

  @override
  String get readerReadingOptions => 'Reading options';

  @override
  String get readerFontSizeHint =>
      'Adjust the text size in the flowing reader.';

  @override
  String get readerMarginHint =>
      'Adjust the reading area margins. Shared between PDF and flowing views.';

  @override
  String get readerAutoLayoutHint =>
      'Read with continuous scrolling. On wide screens, bilingual text pairs paragraphs side by side; bilingual PDFs pair the same page. Layout adapts in narrow windows.';

  @override
  String get restoreModeOverwrite => 'Overwrite';

  @override
  String get restoreModeOverwriteDescription =>
      'Replace local data with the backup';

  @override
  String get restoreModeMerge => 'Merge';

  @override
  String get restoreModeMergeDescription =>
      'Keep local data and add missing content from the backup';

  @override
  String get restoreScopeFull => 'Full restore';

  @override
  String get restoreScopeFullDescription => 'Restore the library and settings';

  @override
  String get restoreScopeLibrary => 'Library only';

  @override
  String get restoreScopeLibraryDescription =>
      'Restore documents, collections, annotations and document files';

  @override
  String get restoreScopeSettings => 'Settings only';

  @override
  String get restoreScopeSettingsDescription => 'Restore application settings';

  @override
  String get historyToday => 'Today';

  @override
  String get historyYesterday => 'Yesterday';

  @override
  String get historyThisWeek => 'This week';

  @override
  String get historyThisMonth => 'This month';

  @override
  String historyMonth(DateTime month) {
    final intl.DateFormat monthDateFormat = intl.DateFormat.yMMMM(localeName);
    final String monthString = monthDateFormat.format(month);

    return '$monthString';
  }

  @override
  String get libraryName => 'OtterPad library';

  @override
  String get rebuildScanningFiles => 'Scanning PDF files';

  @override
  String get rebuildCheckingFiles => 'Checking file integrity';

  @override
  String get rebuildExtractingMetadata => 'Extracting PDF metadata';

  @override
  String get zoteroLocalConnection => 'Connect to your local library';

  @override
  String get zoteroLocalDocuments => 'Choose documents and PDFs';

  @override
  String get zoteroLocalSelectionHint =>
      'Fill in missing PDFs while keeping existing PDFs and manually edited metadata. Choose a PDF when an item has multiple attachments.';

  @override
  String get webSearchSettingsTitle => 'Web search service';

  @override
  String get webSearchSettingsDesc =>
      'Native model search takes priority. When unavailable, use the selected service. API keys are saved separately and retained when switching.';

  @override
  String get webSearchNotConfigured =>
      'Configure an API key for the selected web search service in AI settings';

  @override
  String get aiRequestRefused =>
      'The model declined this request under its safety policy. Try rephrasing or switching to another model.';

  @override
  String get chatToggleKeyVisibility => 'Show or hide API key';

  @override
  String get chatSelectModel => 'Select model';

  @override
  String get chatNoModels => 'Add a chat model in AI settings first';

  @override
  String get chatFastTextOnly =>
      'Fast models receive text only. Figures are omitted; document text and captions are kept';

  @override
  String get chatModelTextOnly =>
      'This model does not support images. Only document text and captions are sent';

  @override
  String get chatProcess => 'ReAct chain';

  @override
  String get chatProcessRunning => 'ReAct chain running';

  @override
  String get chatReasoning => 'Thinking';

  @override
  String get chatStepRunning => 'In progress';

  @override
  String get chatStepCompleted => 'Completed';

  @override
  String get chatStepFailed => 'Failed';

  @override
  String get chatStepCancelled => 'Stopped';

  @override
  String chatStepDuration(int seconds) {
    return '${seconds}s';
  }

  @override
  String get chatImageUnavailable => 'Image unavailable';

  @override
  String get chatPreviewFigure => 'View image and caption';

  @override
  String get chatReadLink => 'Read link';

  @override
  String get chatExpandQuote => 'Expand quote';

  @override
  String get chatCollapseQuote => 'Collapse quote';

  @override
  String get chatSourceNotFound =>
      'The quoted source could not be found. The document may have changed';

  @override
  String get metadataCertificateFailed =>
      'Cannot verify the metadata service TLS certificate. Check system trust and proxy settings';

  @override
  String get metadataProxyFailed =>
      'Proxy connection or authentication failed. Check proxy and network settings';

  @override
  String get metadataRequestTimedOut =>
      'Metadata request timed out. Please try again later';

  @override
  String get metadataNotFound => 'No matching document metadata found';

  @override
  String get metadataConnectionFailed =>
      'Cannot connect to the metadata service. Check your network';

  @override
  String get tableCopyTsv => 'Copy for spreadsheet (TSV)';

  @override
  String get tableCopyMarkdown => 'Copy Markdown';

  @override
  String get tableFlattenNote =>
      'TSV and Markdown flatten merged cells; text appears only in the first cell.';

  @override
  String tableSourcePages(String pages) {
    return 'Source pages: $pages';
  }

  @override
  String figureFallback(String kind, int page) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'table': 'Table',
      'chart': 'Chart',
      'other': 'Figure',
    });
    return '$_temp0 · Page $page';
  }

  @override
  String get figureDataLayer => 'Parsed overlay';

  @override
  String get figureDataSource =>
      'From the document’s extraction JSON · No AI request';

  @override
  String get figureDataUnavailable =>
      'No parsed table or chart content is available for this image. The original remains available.';

  @override
  String get figureDataLoadFailed =>
      'Could not read the extraction JSON. You can still view and export the original.';

  @override
  String get figureDataStale =>
      'The extraction JSON no longer matches this image’s source version. Re-extract the figures before viewing parsed data.';

  @override
  String get figureDataIncomplete =>
      'Some source blocks have no usable data. This overlay and its exports contain only the available parts.';

  @override
  String get figureFitImage => 'Fit image';

  @override
  String get figureOverlayOpacity => 'Overlay opacity';

  @override
  String get figureCopyCaption => 'Copy caption';

  @override
  String get figureExport => 'Export';

  @override
  String get figureExportHtml => 'Table data (.html)';

  @override
  String get figureExportTsv => 'Spreadsheet data (.tsv)';

  @override
  String get figureExportMarkdown => 'Table data (.md)';

  @override
  String get figurePrevious => 'Previous figure';

  @override
  String get figureNext => 'Next figure';

  @override
  String get figureCaption => 'Caption';

  @override
  String get figureHideCaption => 'Collapse caption';

  @override
  String get figureShowCaption => 'Expand caption';

  @override
  String get websiteTitle => 'OtterPad · A little closer to the paper';

  @override
  String get websiteDocsTitle => 'Getting started · OtterPad guide';

  @override
  String get websiteDescription =>
      'Read and manage academic papers on mobile and desktop. PDF reflow, bilingual reading, figure extraction, and full-text AI chat.';

  @override
  String get websiteSkip => 'Skip to content';

  @override
  String get websiteNavigation => 'Main navigation';

  @override
  String get websiteFeatures => 'Features';

  @override
  String get websiteGuide => 'Docs';

  @override
  String get websiteDownload => 'Download';

  @override
  String get websiteDownloadApp => 'Download OtterPad';

  @override
  String get websiteGetStarted => 'Getting started';

  @override
  String get websiteResources => 'Resources';

  @override
  String get websiteFooterDescription =>
      'Made for reading papers, on your phone and at your desk.';

  @override
  String get websiteReleases => 'Releases';

  @override
  String get websiteFeedback => 'Report an issue';

  @override
  String get websiteOpenSource => 'Open source';

  @override
  String get websiteEyebrow => 'A home for your academic reading';

  @override
  String get websiteHeroFirst => 'A little closer';

  @override
  String get websiteHeroSecond => 'to the paper.';

  @override
  String get websiteHeroDescription =>
      'Turn a dense PDF into a paper you can settle into. Reflow, translation, figures, and answers, together in one reading space.';

  @override
  String get websitePreview => 'Reading interface preview';

  @override
  String get websiteBilingual => 'Bilingual reflow';

  @override
  String get websitePdf => 'Side-by-side PDF';

  @override
  String get websiteLibrary => 'Library';

  @override
  String get websiteDesktopPreview => 'Desktop · Theme preview';

  @override
  String get websiteReadingAlt =>
      'OtterPad desktop reader with the original text, Chinese translation, and a figure in context';

  @override
  String get websitePdfAlt =>
      'Original and translated PDF pages side by side in OtterPad';

  @override
  String get websiteLibraryAlt =>
      'Paper covers, journal information, and reading progress in the OtterPad library';

  @override
  String get websiteReadingCaption =>
      'Original and translation side by side. Figures stay in context.';

  @override
  String get websitePdfCaption =>
      'Keep the original PDF layout while reading its translation.';

  @override
  String get websiteLibraryCaption =>
      'Covers, journals, and reading progress help you find your next paper.';

  @override
  String get websiteReadingGuide => 'Reading guide';

  @override
  String get websiteLibraryGuide => 'Explore the library';

  @override
  String get websiteSummaryRead => 'Read comfortably';

  @override
  String get websiteSummaryReadBody =>
      'Reflow complex layouts, compare translations, and set the type and theme to suit you.';

  @override
  String get websiteSummaryUnderstand => 'Stay with the paper';

  @override
  String get websiteSummaryUnderstandBody =>
      'Open a figure and ask questions with the full text in context. Return to the source to check.';

  @override
  String get websiteSummaryOrganize => 'Keep things together';

  @override
  String get websiteSummaryOrganizeBody =>
      'Search, organize, sync with Zotero, and back up the papers you want to keep.';

  @override
  String get websiteReadingLabel => 'Reading & understanding';

  @override
  String get websiteMobileTitle => 'A whole paper. A smaller screen.';

  @override
  String get websiteMobileBody =>
      'From a two-column PDF to a continuous page. Keep the figures, translation, and questions close to what you are reading.';

  @override
  String get websiteMobileReadingAlt =>
      'Bilingual reflow on mobile with original paragraphs and their translations';

  @override
  String get websiteMobileFiguresAlt =>
      'Extracted paper figures available to open individually on mobile';

  @override
  String get websiteReflow => 'Reflow for smaller screens';

  @override
  String get websiteReflowBody =>
      'Use PaddleOCR or MinerU to turn paragraphs, formulas, and figures into a continuous reading view.';

  @override
  String get websiteFigures => 'Figures & tables';

  @override
  String get websiteFiguresBody =>
      'Open, zoom, copy, and share extracted figures. See the details, then return to the text.';

  @override
  String get websiteChat => 'Full-text AI chat';

  @override
  String get websiteScreenshotNote =>
      'Based on actual app screenshots, with colors adapted to the website theme. The interface may vary by version.';

  @override
  String get websiteLibraryLabel => 'Library & workflow';

  @override
  String get websiteWorkspaceTitle => 'What you have read. What comes next.';

  @override
  String get websiteSearchTitle => 'Find a paper. Keep it in order.';

  @override
  String get websiteSearchBody =>
      'Search across sources, resolve metadata, and organize your library with categories, tags, and AI file naming.';

  @override
  String get websiteZoteroTitle => 'Connect your existing library';

  @override
  String get websiteZoteroBody =>
      'Import a local Zotero library or use two-way sync to keep your existing workflow.';

  @override
  String get websiteBackupTitle => 'Back up to your own storage';

  @override
  String get websiteBackupBody =>
      'Connect S3 or WebDAV to back up and restore your data, with optional automatic backups.';

  @override
  String get websiteModelTitle => 'Ask with the paper in context';

  @override
  String get websiteModelBody =>
      'Ask about extracted text and figures, or translate a paragraph. Connect OpenAI, Anthropic, Google, or a compatible provider.';

  @override
  String get websiteServiceNote =>
      'Papers are stored locally. OCR, translation, and AI chat use your configured services. Sync and backups require separate setup.';

  @override
  String get websiteLearnMore => 'Services & data';

  @override
  String get websiteDownloadTitle => 'Start with your next paper.';

  @override
  String get websiteDownloadBody =>
      'Choose the package for your device. Source code and release notes are available on GitHub.';

  @override
  String get websiteViewDownloads => 'View GitHub Releases';

  @override
  String get websiteWindowsPackage => 'x64 · Installer or portable ZIP';

  @override
  String get websiteMacNote =>
      'The macOS build is for Apple silicon and is unsigned. Allow it in Privacy & Security on first launch. Linux is not supported yet.';

  @override
  String get websiteInstallation => 'Installation';

  @override
  String get websiteOverview => 'Overview';

  @override
  String get websiteFirstPaper => 'Your first paper';

  @override
  String get websiteReadingAndTranslation => 'Reading & translation';

  @override
  String get websiteSync => 'Sync & backup';

  @override
  String get websiteServices => 'Services & data';

  @override
  String get websiteViewSource => 'View source';

  @override
  String get websiteDocsIntro =>
      'OtterPad is an open-source academic reader and library manager for Android, Windows, and macOS.';

  @override
  String get websiteDocsIntroBody =>
      'This guide starts with importing a PDF, then covers reflow, translation, figures, AI chat, and keeping your library in sync.';

  @override
  String get websiteBeforeStart => 'Before you begin';

  @override
  String get websiteBeforeStartBody =>
      'You can start by importing and reading a PDF. Reflow requires an OCR service; translation and chat require an AI provider and model. These are configured separately.';

  @override
  String get websiteInstallBody =>
      'Open GitHub Releases and choose the package for your device and architecture. You can back up your library in the app before upgrading.';

  @override
  String get websitePlatform => 'Platform';

  @override
  String get websitePackage => 'Package';

  @override
  String get websiteAndroidInstall =>
      'Choose arm64-v8a for modern devices, or armeabi-v7a for older 32-bit devices.';

  @override
  String get websiteStepImport => 'Import a PDF';

  @override
  String get websiteStepImportBody =>
      'Use the import action in the library to select a local PDF, then open it. Start in PDF mode to read the original layout.';

  @override
  String get websiteStepExtract => 'Set up OCR and extract the content';

  @override
  String get websiteStepExtractBody =>
      'In OCR settings, choose PaddleOCR or MinerU and enter the service token. Return to the paper and extract its content to use reflow and extracted figures.';

  @override
  String get websiteStepRead => 'Choose how to read';

  @override
  String get websiteStepReadBody =>
      'Switch between the original PDF and reflow. To read a translation, add a provider and model in AI settings, then translate the paper and use bilingual view.';

  @override
  String get websiteReadingDoc =>
      'PDF mode preserves pages and layout. Reflow creates continuous paragraphs for smaller screens. On desktop, you can read the original and translation side by side.';

  @override
  String get websiteTranslationTitle =>
      'Paragraph translation & bilingual reading';

  @override
  String get websiteTranslationDoc =>
      'Translation works paragraph by paragraph and protects formulas, code blocks, and citation markers. Completed translations are cached, and unfinished paragraphs can be retried.';

  @override
  String get websiteAppearanceDoc =>
      'Adjust font size, typeface, and theme in reading appearance settings. Highlight text, add annotations, and navigate sections through the outline.';

  @override
  String get websiteFiguresDoc =>
      'After extraction, open images and tables from the figure list, zoom in, and use the available copy or share actions.';

  @override
  String get websiteFiguresDetail =>
      'Extraction depends on the PDF and OCR service. Check the original page when verifying captions, values, or the relationship between a figure and its text.';

  @override
  String get websiteAiDoc =>
      'Add OpenAI, Anthropic, Google, or a compatible provider in AI settings, configure the connection, and select a model. After extracting the paper, open chat in the reader to ask questions about it.';

  @override
  String get websiteAiTipTitle => 'Start with a specific question';

  @override
  String get websiteAiTipBody =>
      'Try “How did the authors set up the control group?” or “Which conclusion does Figure 2 support?” A specific question makes it easier to check the answer against the paper.';

  @override
  String get websiteAiVerify =>
      'Chat uses extracted text and figures as context, but model responses can still be wrong. Check the source before citing a conclusion.';

  @override
  String get websiteLibraryDoc =>
      'Search and resolve metadata through DOI, PubMed, Crossref, Semantic Scholar, and other sources to fill in titles, authors, and journals.';

  @override
  String get websiteLibraryDetail =>
      'Organize topics with categories and tags, and find papers by their covers and reading progress. With an AI provider configured, you can also use automatic file naming.';

  @override
  String get websiteZoteroDoc =>
      'Configure a Zotero API key in data management to sync your library. You can also import from an existing local Zotero library.';

  @override
  String get websiteBackupDoc =>
      'Choose S3 or WebDAV in data management, configure your storage, and run a backup or restore. Enable automatic backups if you want a regular schedule.';

  @override
  String get websiteServicesIntro =>
      'Different features use different data. External service calls depend on the features you use and the services you configure.';

  @override
  String get websiteLocalFiles => 'Local reading';

  @override
  String get websiteLocalFilesBody =>
      'Imported papers and generated reading content are stored on your device.';

  @override
  String get websiteOcrService =>
      'Document extraction sends the paper to your selected PaddleOCR or MinerU service.';

  @override
  String get websiteAiServiceTitle => 'Translation & chat';

  @override
  String get websiteAiService =>
      'Relevant text or figures are sent to your configured model provider. Availability, quotas, and costs depend on that provider.';

  @override
  String get websiteSyncService =>
      'When enabled, data is transferred to your configured Zotero, S3, or WebDAV service.';

  @override
  String get websiteNeedHelp =>
      'Found an issue or something missing from this guide?';

  @override
  String get websiteOnThisPage => 'On this page';

  @override
  String get websiteMobilePdfAlt =>
      'Original PDF reading on mobile, preserving columns and figures';

  @override
  String get websiteOriginalPdf => 'Return to the original';

  @override
  String get websiteOriginalPdfBody =>
      'Keep the original pages and layout. Return to the PDF to check formulas, citations, or context.';

  @override
  String taskFailed(String error) {
    return 'Task failed: $error';
  }

  @override
  String get extractStageSubmitting => 'Submitting task';

  @override
  String get extractStageExtracting => 'Extracting';

  @override
  String get translatingDocument => 'Translating';

  @override
  String get autoBackupRunning => 'Backing up automatically';

  @override
  String autoBackupFailed(String error) {
    return 'Auto backup failed: $error';
  }

  @override
  String migratingData(int done, int total) {
    return 'Migrating data $done/$total';
  }

  @override
  String dataStartFailed(String code) {
    return 'Unable to open app data ($code)';
  }

  @override
  String get otterErrorInvalidArgument =>
      'The request is invalid. Check the input and try again.';

  @override
  String get otterErrorInvalidData =>
      'The data is damaged or in an unsupported format.';

  @override
  String get otterErrorIo => 'Could not read or write local files.';

  @override
  String get otterErrorDatabase => 'The library database could not be updated.';

  @override
  String get otterErrorConflict =>
      'The data changed meanwhile. Please try again.';

  @override
  String get otterErrorUnsupportedDatabase =>
      'This library was created by a newer version of OtterPad.';

  @override
  String get otterErrorCancelled => 'Cancelled';

  @override
  String get otterErrorNetwork =>
      'Network request failed. Check the connection and try again.';

  @override
  String get otterErrorAuthentication =>
      'Authentication failed. Check the API key or account.';

  @override
  String get otterErrorRateLimited =>
      'Too many requests. Please wait and try again.';

  @override
  String get otterErrorQuotaExceeded => 'The service quota is used up.';

  @override
  String get otterErrorRemote => 'The service returned an error.';

  @override
  String get otterErrorNotFound => 'Not found';

  @override
  String get otterErrorUnsupported => 'This operation is not supported.';

  @override
  String get otterErrorPdf => 'The PDF could not be opened.';

  @override
  String get otterErrorLayoutOverflow =>
      'The text does not fit in the available space.';

  @override
  String get otterErrorRefused => 'The model refused the request.';

  @override
  String get otterErrorIncompleteResponse =>
      'The response was cut off. Please try again.';

  @override
  String get otterErrorToolLimit => 'The tool call limit was reached.';

  @override
  String get outlineContents => 'Contents';

  @override
  String get outlineContentsEmpty => 'No section headings found';

  @override
  String get outlineFigures => 'Figures';

  @override
  String get outlineReferences => 'References';

  @override
  String get graphicalSummary => 'Graphical Summary';

  @override
  String get backupCredentials => 'Back up credentials';

  @override
  String get backupCredentialsOn => 'Included, encrypted with your password';

  @override
  String get backupCredentialsOff => 'API keys and passwords are not included';

  @override
  String get backupCredentialsMessage =>
      'Backups will include API keys and passwords, encrypted with this password. You need it to restore them, and it cannot be recovered if forgotten.';

  @override
  String get confirmPassword => 'Confirm password';

  @override
  String get passwordMismatch => 'Passwords do not match';

  @override
  String passwordTooShort(int count) {
    return 'Use at least $count characters';
  }

  @override
  String get turnOff => 'Turn off';

  @override
  String get restoreCredentialsTitle => 'Restore credentials';

  @override
  String get restoreCredentialsMessage =>
      'This backup includes encrypted API keys and passwords. Enter the password set when backing up to restore them as well.';

  @override
  String get wrongPassword => 'Incorrect password';

  @override
  String get skip => 'Skip';

  @override
  String get themeStyle => 'Theme style';

  @override
  String get themeStylePaper => 'Paper';

  @override
  String get themeStyleVivid => 'Vivid';

  @override
  String get themeStyleMist => 'Mist';

  @override
  String get themeStyleMoss => 'Moss';

  @override
  String get themeStyleDusk => 'Dusk';

  @override
  String get themeStyleGraphite => 'Graphite';

  @override
  String get themeStyleHint =>
      'Style sets the tone of pages and text; theme color sets the accent.';

  @override
  String get ambientBackdrop => 'Ambient glow';

  @override
  String get ambientBackdropDesc =>
      'A soft wash of your theme color behind the main pages';

  @override
  String get generalInterface => 'Interface';

  @override
  String get floatingBars => 'Floating glass bars';

  @override
  String get floatingBarsDesc =>
      'Bottom bars float above the content as frosted glass';

  @override
  String get chatEmptyTitle => 'What would you like to know about this paper?';

  @override
  String get chatStarterSummary => 'Summarize the key contributions';

  @override
  String get chatStarterMethod => 'Walk me through the method and setup';

  @override
  String get chatStarterLimits => 'What are the limitations?';

  @override
  String get chatStarterPlain => 'Explain the abstract in plain language';

  @override
  String get chatThinking => 'Thinking';

  @override
  String get aiIntentExplain => 'Explain';

  @override
  String get aiIntentSimplify => 'Simplify';

  @override
  String get aiIntentExample => 'Example';

  @override
  String get aiIntentChallenge => 'Challenge';

  @override
  String get aiIntentFree => 'Ask anything';

  @override
  String get aiPromptExplain => 'Explain what this passage means in context.';

  @override
  String get aiPromptSimplify => 'Say this again in plain language.';

  @override
  String get aiPromptExample => 'Give me a concrete example of this.';

  @override
  String get aiPromptChallenge => 'What could be questioned in this argument?';
}
