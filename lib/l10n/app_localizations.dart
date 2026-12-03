import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('zh'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
  ];

  /// No description provided for @sharedFilesImportFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not import the shared files, please try again from the library'**
  String get sharedFilesImportFailed;

  /// No description provided for @sharedFilesSkipped.
  ///
  /// In en, this message translates to:
  /// **'Some shared files are not readable PDFs and were skipped'**
  String get sharedFilesSkipped;

  /// No description provided for @readerTranslationIncomplete.
  ///
  /// In en, this message translates to:
  /// **'{count} paragraphs remain untranslated. Retry to continue.'**
  String readerTranslationIncomplete(int count);

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'OtterPad'**
  String get appTitle;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @library.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get library;

  /// No description provided for @outline.
  ///
  /// In en, this message translates to:
  /// **'Outline'**
  String get outline;

  /// No description provided for @notes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notes;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @translate.
  ///
  /// In en, this message translates to:
  /// **'Translate'**
  String get translate;

  /// No description provided for @retryTranslation.
  ///
  /// In en, this message translates to:
  /// **'Retry Translation'**
  String get retryTranslation;

  /// No description provided for @bilingual.
  ///
  /// In en, this message translates to:
  /// **'Bilingual'**
  String get bilingual;

  /// No description provided for @original.
  ///
  /// In en, this message translates to:
  /// **'Original'**
  String get original;

  /// No description provided for @translated.
  ///
  /// In en, this message translates to:
  /// **'Translated'**
  String get translated;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copy;

  /// No description provided for @more.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get more;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @test.
  ///
  /// In en, this message translates to:
  /// **'Test'**
  String get test;

  /// No description provided for @create.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get create;

  /// No description provided for @refresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// No description provided for @processing.
  ///
  /// In en, this message translates to:
  /// **'Processing...'**
  String get processing;

  /// No description provided for @cancelAll.
  ///
  /// In en, this message translates to:
  /// **'Cancel All'**
  String get cancelAll;

  /// No description provided for @goToSettings.
  ///
  /// In en, this message translates to:
  /// **'Go to Settings'**
  String get goToSettings;

  /// No description provided for @configurationRequired.
  ///
  /// In en, this message translates to:
  /// **'Configuration Required'**
  String get configurationRequired;

  /// No description provided for @cancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get cancelled;

  /// No description provided for @copiedToClipboard.
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard'**
  String get copiedToClipboard;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @navShowLabels.
  ///
  /// In en, this message translates to:
  /// **'Show labels'**
  String get navShowLabels;

  /// No description provided for @navHideLabels.
  ///
  /// In en, this message translates to:
  /// **'Hide labels'**
  String get navHideLabels;

  /// No description provided for @readerShowNavigation.
  ///
  /// In en, this message translates to:
  /// **'Show navigation'**
  String get readerShowNavigation;

  /// No description provided for @readerHideNavigation.
  ///
  /// In en, this message translates to:
  /// **'Hide navigation'**
  String get readerHideNavigation;

  /// No description provided for @networkSettings.
  ///
  /// In en, this message translates to:
  /// **'Network'**
  String get networkSettings;

  /// No description provided for @networkSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Proxy · Connectivity Test'**
  String get networkSettingsSubtitle;

  /// No description provided for @aiSettings.
  ///
  /// In en, this message translates to:
  /// **'AI Settings'**
  String get aiSettings;

  /// No description provided for @aiSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Model API · Translation · Image Gen'**
  String get aiSettingsSubtitle;

  /// No description provided for @ocrSettings.
  ///
  /// In en, this message translates to:
  /// **'OCR Settings'**
  String get ocrSettings;

  /// No description provided for @ocrSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'OCR Interface · Output Control · Recognition · Correction'**
  String get ocrSettingsSubtitle;

  /// No description provided for @appearanceSettings.
  ///
  /// In en, this message translates to:
  /// **'Display'**
  String get appearanceSettings;

  /// No description provided for @appearanceSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Theme · Colors · Reading'**
  String get appearanceSettingsSubtitle;

  /// No description provided for @dataManagement.
  ///
  /// In en, this message translates to:
  /// **'Data Management'**
  String get dataManagement;

  /// No description provided for @dataManagementSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Remote Backup · Local Backup · Zotero Sync'**
  String get dataManagementSubtitle;

  /// No description provided for @systemSettings.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get systemSettings;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @themeMode.
  ///
  /// In en, this message translates to:
  /// **'Theme Mode'**
  String get themeMode;

  /// No description provided for @autoMode.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get autoMode;

  /// No description provided for @lightMode.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get lightMode;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get darkMode;

  /// No description provided for @systemMode.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get systemMode;

  /// No description provided for @themeColor.
  ///
  /// In en, this message translates to:
  /// **'Theme Color'**
  String get themeColor;

  /// No description provided for @readingSettings.
  ///
  /// In en, this message translates to:
  /// **'Reading'**
  String get readingSettings;

  /// No description provided for @defaultReadingMode.
  ///
  /// In en, this message translates to:
  /// **'Default Reading Mode'**
  String get defaultReadingMode;

  /// No description provided for @defaultReadingModeHint.
  ///
  /// In en, this message translates to:
  /// **'When Markdown is selected, documents without extraction results will fall back to PDF view'**
  String get defaultReadingModeHint;

  /// No description provided for @textSize.
  ///
  /// In en, this message translates to:
  /// **'Font'**
  String get textSize;

  /// No description provided for @appLanguage.
  ///
  /// In en, this message translates to:
  /// **'App Language'**
  String get appLanguage;

  /// No description provided for @appLanguageDesc.
  ///
  /// In en, this message translates to:
  /// **'Override the display language of the app interface'**
  String get appLanguageDesc;

  /// No description provided for @systemTextScale.
  ///
  /// In en, this message translates to:
  /// **'System Text Scale'**
  String get systemTextScale;

  /// No description provided for @textSizeStandard.
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get textSizeStandard;

  /// No description provided for @textSizeLarge.
  ///
  /// In en, this message translates to:
  /// **'Large'**
  String get textSizeLarge;

  /// No description provided for @textSizeExtraLarge.
  ///
  /// In en, this message translates to:
  /// **'xLarge'**
  String get textSizeExtraLarge;

  /// No description provided for @textSizeHint.
  ///
  /// In en, this message translates to:
  /// **'Affects text size throughout the app, persists after restart'**
  String get textSizeHint;

  /// No description provided for @readerThemeWhite.
  ///
  /// In en, this message translates to:
  /// **'White'**
  String get readerThemeWhite;

  /// No description provided for @readerThemeSepia.
  ///
  /// In en, this message translates to:
  /// **'Sepia'**
  String get readerThemeSepia;

  /// No description provided for @readerThemeGreen.
  ///
  /// In en, this message translates to:
  /// **'Green'**
  String get readerThemeGreen;

  /// No description provided for @readerThemeNight.
  ///
  /// In en, this message translates to:
  /// **'Night'**
  String get readerThemeNight;

  /// No description provided for @readerThemeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get readerThemeDark;

  /// No description provided for @readerThemeWhiteShort.
  ///
  /// In en, this message translates to:
  /// **'White'**
  String get readerThemeWhiteShort;

  /// No description provided for @readerThemeSepiaShort.
  ///
  /// In en, this message translates to:
  /// **'Sepia'**
  String get readerThemeSepiaShort;

  /// No description provided for @readerThemeGreenShort.
  ///
  /// In en, this message translates to:
  /// **'Green'**
  String get readerThemeGreenShort;

  /// No description provided for @readerThemeNightShort.
  ///
  /// In en, this message translates to:
  /// **'Night'**
  String get readerThemeNightShort;

  /// No description provided for @readerThemeDarkShort.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get readerThemeDarkShort;

  /// No description provided for @fontSize.
  ///
  /// In en, this message translates to:
  /// **'Font Size'**
  String get fontSize;

  /// No description provided for @fontFamily.
  ///
  /// In en, this message translates to:
  /// **'Font'**
  String get fontFamily;

  /// No description provided for @appFont.
  ///
  /// In en, this message translates to:
  /// **'App font'**
  String get appFont;

  /// No description provided for @appFontSans.
  ///
  /// In en, this message translates to:
  /// **'Sans'**
  String get appFontSans;

  /// No description provided for @appFontSerif.
  ///
  /// In en, this message translates to:
  /// **'Serif'**
  String get appFontSerif;

  /// No description provided for @appFontPreview.
  ///
  /// In en, this message translates to:
  /// **'Aa 123 · 中文 · 日本語 · 한국어 · العربية'**
  String get appFontPreview;

  /// No description provided for @appFontHint.
  ///
  /// In en, this message translates to:
  /// **'Applies to the app interface. Reader fonts are configured separately. Missing characters use system fallback fonts.'**
  String get appFontHint;

  /// No description provided for @appFontLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not list system fonts. You can still choose Sans or Serif.'**
  String get appFontLoadFailed;

  /// No description provided for @appFontSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the font selection, please try again'**
  String get appFontSaveFailed;

  /// No description provided for @paginationMode.
  ///
  /// In en, this message translates to:
  /// **'Pagination'**
  String get paginationMode;

  /// No description provided for @verticalPagination.
  ///
  /// In en, this message translates to:
  /// **'Vertical'**
  String get verticalPagination;

  /// No description provided for @horizontalPagination.
  ///
  /// In en, this message translates to:
  /// **'Horizontal'**
  String get horizontalPagination;

  /// No description provided for @translationStyle.
  ///
  /// In en, this message translates to:
  /// **'Translation Style'**
  String get translationStyle;

  /// No description provided for @highlightsAndNotes.
  ///
  /// In en, this message translates to:
  /// **'Highlights & Notes'**
  String get highlightsAndNotes;

  /// No description provided for @noHighlights.
  ///
  /// In en, this message translates to:
  /// **'No highlights yet'**
  String get noHighlights;

  /// No description provided for @noHighlightsHint.
  ///
  /// In en, this message translates to:
  /// **'Select text and tap a color dot to create one'**
  String get noHighlightsHint;

  /// No description provided for @editNote.
  ///
  /// In en, this message translates to:
  /// **'Edit Note'**
  String get editNote;

  /// No description provided for @editNoteTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Note'**
  String get editNoteTitle;

  /// No description provided for @writeYourThoughts.
  ///
  /// In en, this message translates to:
  /// **'Write your thoughts...'**
  String get writeYourThoughts;

  /// No description provided for @highlightCount.
  ///
  /// In en, this message translates to:
  /// **'{count} items'**
  String highlightCount(int count);

  /// No description provided for @justNow.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get justNow;

  /// No description provided for @minutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{count} min ago'**
  String minutesAgo(int count);

  /// No description provided for @hoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{count} hr ago'**
  String hoursAgo(int count);

  /// No description provided for @daysAgo.
  ///
  /// In en, this message translates to:
  /// **'{count} days ago'**
  String daysAgo(int count);

  /// No description provided for @color.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get color;

  /// No description provided for @background.
  ///
  /// In en, this message translates to:
  /// **'Background'**
  String get background;

  /// No description provided for @translationDone.
  ///
  /// In en, this message translates to:
  /// **'Translation complete'**
  String get translationDone;

  /// No description provided for @translationCacheUsed.
  ///
  /// In en, this message translates to:
  /// **'Loaded from cache'**
  String get translationCacheUsed;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @languageSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get languageSystem;

  /// No description provided for @languageChinese.
  ///
  /// In en, this message translates to:
  /// **'Chinese (Simplified)'**
  String get languageChinese;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageTraditionalChinese.
  ///
  /// In en, this message translates to:
  /// **'Chinese (Traditional)'**
  String get languageTraditionalChinese;

  /// No description provided for @recommend.
  ///
  /// In en, this message translates to:
  /// **'Discover'**
  String get recommend;

  /// No description provided for @documentLibrary.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get documentLibrary;

  /// No description provided for @recommendContent.
  ///
  /// In en, this message translates to:
  /// **'Discover'**
  String get recommendContent;

  /// No description provided for @batchDelete.
  ///
  /// In en, this message translates to:
  /// **'Batch Delete'**
  String get batchDelete;

  /// No description provided for @searchDocumentsHint.
  ///
  /// In en, this message translates to:
  /// **'Search documents...'**
  String get searchDocumentsHint;

  /// No description provided for @searchDocumentsHintDesktop.
  ///
  /// In en, this message translates to:
  /// **'Search documents, authors, keywords...'**
  String get searchDocumentsHintDesktop;

  /// No description provided for @enterKeywordToSearch.
  ///
  /// In en, this message translates to:
  /// **'Enter keywords to search'**
  String get enterKeywordToSearch;

  /// No description provided for @noDocumentsFound.
  ///
  /// In en, this message translates to:
  /// **'No matching documents'**
  String get noDocumentsFound;

  /// No description provided for @noDocuments.
  ///
  /// In en, this message translates to:
  /// **'No documents'**
  String get noDocuments;

  /// No description provided for @listView.
  ///
  /// In en, this message translates to:
  /// **'List view'**
  String get listView;

  /// No description provided for @gridView.
  ///
  /// In en, this message translates to:
  /// **'Grid view'**
  String get gridView;

  /// No description provided for @tools.
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get tools;

  /// No description provided for @addFiles.
  ///
  /// In en, this message translates to:
  /// **'Add Files'**
  String get addFiles;

  /// No description provided for @addByIdentifier.
  ///
  /// In en, this message translates to:
  /// **'Add by Identifier'**
  String get addByIdentifier;

  /// No description provided for @rebuildLibrary.
  ///
  /// In en, this message translates to:
  /// **'Rebuild Library'**
  String get rebuildLibrary;

  /// No description provided for @addByIdentifierTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Entry by Identifier'**
  String get addByIdentifierTitle;

  /// No description provided for @batchExtracting.
  ///
  /// In en, this message translates to:
  /// **'Extracting in batch'**
  String get batchExtracting;

  /// No description provided for @extractionDone.
  ///
  /// In en, this message translates to:
  /// **'Extraction done'**
  String get extractionDone;

  /// No description provided for @cancelExtraction.
  ///
  /// In en, this message translates to:
  /// **'Cancel Extraction'**
  String get cancelExtraction;

  /// No description provided for @waitingSubmit.
  ///
  /// In en, this message translates to:
  /// **'Waiting'**
  String get waitingSubmit;

  /// No description provided for @extractionComplete.
  ///
  /// In en, this message translates to:
  /// **'Extraction complete'**
  String get extractionComplete;

  /// No description provided for @extractionCompletePages.
  ///
  /// In en, this message translates to:
  /// **'Done ({totalPages} pages)'**
  String extractionCompletePages(int totalPages);

  /// No description provided for @extractionFailed.
  ///
  /// In en, this message translates to:
  /// **'Extraction failed'**
  String get extractionFailed;

  /// No description provided for @extractionCancelled.
  ///
  /// In en, this message translates to:
  /// **'Extraction cancelled'**
  String get extractionCancelled;

  /// No description provided for @failedCount.
  ///
  /// In en, this message translates to:
  /// **'Done ({failed} failed)'**
  String failedCount(int failed);

  /// No description provided for @exitMultiSelect.
  ///
  /// In en, this message translates to:
  /// **'Exit selection'**
  String get exitMultiSelect;

  /// No description provided for @deselectAll.
  ///
  /// In en, this message translates to:
  /// **'Deselect all'**
  String get deselectAll;

  /// No description provided for @selectAll.
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get selectAll;

  /// No description provided for @textExtraction.
  ///
  /// In en, this message translates to:
  /// **'Text Extraction'**
  String get textExtraction;

  /// No description provided for @addToFavorite.
  ///
  /// In en, this message translates to:
  /// **'Add to Favorite'**
  String get addToFavorite;

  /// No description provided for @removeFromFavorite.
  ///
  /// In en, this message translates to:
  /// **'Remove from Favorite'**
  String get removeFromFavorite;

  /// No description provided for @openInReader.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get openInReader;

  /// No description provided for @enterSelection.
  ///
  /// In en, this message translates to:
  /// **'Enter selection'**
  String get enterSelection;

  /// No description provided for @deleteFavorite.
  ///
  /// In en, this message translates to:
  /// **'Delete Favorite'**
  String get deleteFavorite;

  /// No description provided for @myLibrary.
  ///
  /// In en, this message translates to:
  /// **'My Library'**
  String get myLibrary;

  /// No description provided for @readingHistory.
  ///
  /// In en, this message translates to:
  /// **'Reading History'**
  String get readingHistory;

  /// No description provided for @noFileEntries.
  ///
  /// In en, this message translates to:
  /// **'No File Entries'**
  String get noFileEntries;

  /// No description provided for @favorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get favorites;

  /// No description provided for @addDocument.
  ///
  /// In en, this message translates to:
  /// **'Add Document'**
  String get addDocument;

  /// No description provided for @addDocuments.
  ///
  /// In en, this message translates to:
  /// **'Add Documents'**
  String get addDocuments;

  /// No description provided for @allDocumentsHaveFiles.
  ///
  /// In en, this message translates to:
  /// **'All documents have files'**
  String get allDocumentsHaveFiles;

  /// No description provided for @attachFile.
  ///
  /// In en, this message translates to:
  /// **'Attach File'**
  String get attachFile;

  /// No description provided for @viewInBrowser.
  ///
  /// In en, this message translates to:
  /// **'View in Browser'**
  String get viewInBrowser;

  /// No description provided for @redownload.
  ///
  /// In en, this message translates to:
  /// **'Redownload'**
  String get redownload;

  /// No description provided for @entryDeleted.
  ///
  /// In en, this message translates to:
  /// **'Entry deleted'**
  String get entryDeleted;

  /// No description provided for @fileAttached.
  ///
  /// In en, this message translates to:
  /// **'File attached'**
  String get fileAttached;

  /// No description provided for @clearHistory.
  ///
  /// In en, this message translates to:
  /// **'Clear History'**
  String get clearHistory;

  /// No description provided for @noReadingHistory.
  ///
  /// In en, this message translates to:
  /// **'No reading history'**
  String get noReadingHistory;

  /// No description provided for @removedFromHistory.
  ///
  /// In en, this message translates to:
  /// **'Removed from history'**
  String get removedFromHistory;

  /// No description provided for @clearReadingHistory.
  ///
  /// In en, this message translates to:
  /// **'Clear Reading History'**
  String get clearReadingHistory;

  /// No description provided for @readingHistoryCleared.
  ///
  /// In en, this message translates to:
  /// **'Reading history cleared'**
  String get readingHistoryCleared;

  /// No description provided for @alreadyInFavorite.
  ///
  /// In en, this message translates to:
  /// **'Already in favorite'**
  String get alreadyInFavorite;

  /// No description provided for @createFavorite.
  ///
  /// In en, this message translates to:
  /// **'Create Favorite'**
  String get createFavorite;

  /// No description provided for @createThenSelect.
  ///
  /// In en, this message translates to:
  /// **'Create, then select below'**
  String get createThenSelect;

  /// No description provided for @editFavorite.
  ///
  /// In en, this message translates to:
  /// **'Edit Favorite'**
  String get editFavorite;

  /// No description provided for @selectIcon.
  ///
  /// In en, this message translates to:
  /// **'Select Icon'**
  String get selectIcon;

  /// No description provided for @favoriteName.
  ///
  /// In en, this message translates to:
  /// **'Favorite name'**
  String get favoriteName;

  /// No description provided for @unnamed.
  ///
  /// In en, this message translates to:
  /// **'Unnamed'**
  String get unnamed;

  /// No description provided for @enterFavoriteName.
  ///
  /// In en, this message translates to:
  /// **'Enter a name'**
  String get enterFavoriteName;

  /// No description provided for @documentNotInFavorite.
  ///
  /// In en, this message translates to:
  /// **'Document not in any favorite'**
  String get documentNotInFavorite;

  /// No description provided for @moveToFavorite.
  ///
  /// In en, this message translates to:
  /// **'Add to Favorite'**
  String get moveToFavorite;

  /// No description provided for @libraryEmpty.
  ///
  /// In en, this message translates to:
  /// **'Library is empty'**
  String get libraryEmpty;

  /// No description provided for @selectedCount.
  ///
  /// In en, this message translates to:
  /// **'Confirm ({count})'**
  String selectedCount(int count);

  /// No description provided for @alreadyInThisFavorite.
  ///
  /// In en, this message translates to:
  /// **'Already in this favorite'**
  String get alreadyInThisFavorite;

  /// No description provided for @reformatDone.
  ///
  /// In en, this message translates to:
  /// **'Reformatted'**
  String get reformatDone;

  /// No description provided for @viewPdf.
  ///
  /// In en, this message translates to:
  /// **'View PDF'**
  String get viewPdf;

  /// No description provided for @viewExtractResult.
  ///
  /// In en, this message translates to:
  /// **'View Extract Result'**
  String get viewExtractResult;

  /// No description provided for @documentExtract.
  ///
  /// In en, this message translates to:
  /// **'Extract'**
  String get documentExtract;

  /// No description provided for @loadFailed.
  ///
  /// In en, this message translates to:
  /// **'Load Failed'**
  String get loadFailed;

  /// No description provided for @extractResultEmpty.
  ///
  /// In en, this message translates to:
  /// **'No extraction result'**
  String get extractResultEmpty;

  /// No description provided for @copyAll.
  ///
  /// In en, this message translates to:
  /// **'Copy All'**
  String get copyAll;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @generateSummary.
  ///
  /// In en, this message translates to:
  /// **'Generate Summary'**
  String get generateSummary;

  /// No description provided for @reExtract.
  ///
  /// In en, this message translates to:
  /// **'Re-extract'**
  String get reExtract;

  /// No description provided for @documentInfo.
  ///
  /// In en, this message translates to:
  /// **'Document Info'**
  String get documentInfo;

  /// No description provided for @viewSummary.
  ///
  /// In en, this message translates to:
  /// **'View Summary'**
  String get viewSummary;

  /// No description provided for @reformat.
  ///
  /// In en, this message translates to:
  /// **'Reformat'**
  String get reformat;

  /// No description provided for @reTranslate.
  ///
  /// In en, this message translates to:
  /// **'Re-translate'**
  String get reTranslate;

  /// No description provided for @searchContent.
  ///
  /// In en, this message translates to:
  /// **'Search content'**
  String get searchContent;

  /// No description provided for @exitSearch.
  ///
  /// In en, this message translates to:
  /// **'Exit search'**
  String get exitSearch;

  /// No description provided for @matchCase.
  ///
  /// In en, this message translates to:
  /// **'Match case'**
  String get matchCase;

  /// No description provided for @matchWholeWord.
  ///
  /// In en, this message translates to:
  /// **'Match whole word'**
  String get matchWholeWord;

  /// No description provided for @noMatchFound.
  ///
  /// In en, this message translates to:
  /// **'No matches found'**
  String get noMatchFound;

  /// No description provided for @previousResult.
  ///
  /// In en, this message translates to:
  /// **'Previous result'**
  String get previousResult;

  /// No description provided for @nextResult.
  ///
  /// In en, this message translates to:
  /// **'Next result'**
  String get nextResult;

  /// No description provided for @translateText.
  ///
  /// In en, this message translates to:
  /// **'Translate'**
  String get translateText;

  /// No description provided for @deleteHighlight.
  ///
  /// In en, this message translates to:
  /// **'Delete Highlight'**
  String get deleteHighlight;

  /// No description provided for @saveNote.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get saveNote;

  /// No description provided for @streaming.
  ///
  /// In en, this message translates to:
  /// **'Receiving...'**
  String get streaming;

  /// No description provided for @copied.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get copied;

  /// No description provided for @addToNote.
  ///
  /// In en, this message translates to:
  /// **'Add to notes'**
  String get addToNote;

  /// No description provided for @copyTranslation.
  ///
  /// In en, this message translates to:
  /// **'Copy translation'**
  String get copyTranslation;

  /// No description provided for @copyOriginal.
  ///
  /// In en, this message translates to:
  /// **'Copy original'**
  String get copyOriginal;

  /// No description provided for @closeImage.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get closeImage;

  /// No description provided for @copyImage.
  ///
  /// In en, this message translates to:
  /// **'Copy Image'**
  String get copyImage;

  /// No description provided for @shareImage.
  ///
  /// In en, this message translates to:
  /// **'Share Image'**
  String get shareImage;

  /// No description provided for @saveImage.
  ///
  /// In en, this message translates to:
  /// **'Save Image'**
  String get saveImage;

  /// No description provided for @imageNotFound.
  ///
  /// In en, this message translates to:
  /// **'Image file not found'**
  String get imageNotFound;

  /// No description provided for @saveImageTitle.
  ///
  /// In en, this message translates to:
  /// **'Save Image'**
  String get saveImageTitle;

  /// No description provided for @savedToGallery.
  ///
  /// In en, this message translates to:
  /// **'Saved to gallery'**
  String get savedToGallery;

  /// No description provided for @galleryAccessDenied.
  ///
  /// In en, this message translates to:
  /// **'Photo library access denied'**
  String get galleryAccessDenied;

  /// No description provided for @showOriginal.
  ///
  /// In en, this message translates to:
  /// **'Show original'**
  String get showOriginal;

  /// No description provided for @showTranslation.
  ///
  /// In en, this message translates to:
  /// **'Show translation'**
  String get showTranslation;

  /// No description provided for @viewInDocument.
  ///
  /// In en, this message translates to:
  /// **'View in document'**
  String get viewInDocument;

  /// No description provided for @viewOriginalImage.
  ///
  /// In en, this message translates to:
  /// **'View original'**
  String get viewOriginalImage;

  /// No description provided for @generatingSummary.
  ///
  /// In en, this message translates to:
  /// **'Generating summary...'**
  String get generatingSummary;

  /// No description provided for @referencesNotFound.
  ///
  /// In en, this message translates to:
  /// **'No references found'**
  String get referencesNotFound;

  /// No description provided for @author.
  ///
  /// In en, this message translates to:
  /// **'Author'**
  String get author;

  /// No description provided for @journal.
  ///
  /// In en, this message translates to:
  /// **'Journal'**
  String get journal;

  /// No description provided for @year.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get year;

  /// No description provided for @modelApi.
  ///
  /// In en, this message translates to:
  /// **'Model API'**
  String get modelApi;

  /// No description provided for @translationSettings.
  ///
  /// In en, this message translates to:
  /// **'Translation'**
  String get translationSettings;

  /// No description provided for @imageGenSettings.
  ///
  /// In en, this message translates to:
  /// **'Image Gen'**
  String get imageGenSettings;

  /// No description provided for @deleteProvider.
  ///
  /// In en, this message translates to:
  /// **'Delete Provider'**
  String get deleteProvider;

  /// No description provided for @providers.
  ///
  /// In en, this message translates to:
  /// **'Providers'**
  String get providers;

  /// No description provided for @addProvider.
  ///
  /// In en, this message translates to:
  /// **'Add Provider'**
  String get addProvider;

  /// No description provided for @selectProtocol.
  ///
  /// In en, this message translates to:
  /// **'Select Protocol'**
  String get selectProtocol;

  /// No description provided for @manageModels.
  ///
  /// In en, this message translates to:
  /// **'Manage Models'**
  String get manageModels;

  /// No description provided for @addApiKeyFirst.
  ///
  /// In en, this message translates to:
  /// **'Add API key to manage models'**
  String get addApiKeyFirst;

  /// No description provided for @models.
  ///
  /// In en, this message translates to:
  /// **'Models'**
  String get models;

  /// No description provided for @globalModelRoles.
  ///
  /// In en, this message translates to:
  /// **'Global Model Roles'**
  String get globalModelRoles;

  /// No description provided for @expertModel.
  ///
  /// In en, this message translates to:
  /// **'Expert Model'**
  String get expertModel;

  /// No description provided for @fastModel.
  ///
  /// In en, this message translates to:
  /// **'Fast Model'**
  String get fastModel;

  /// No description provided for @imageModel.
  ///
  /// In en, this message translates to:
  /// **'Image-Gen Model'**
  String get imageModel;

  /// No description provided for @notSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get notSet;

  /// No description provided for @pleaseAddImageModel.
  ///
  /// In en, this message translates to:
  /// **'Please add a model that supports image output first'**
  String get pleaseAddImageModel;

  /// No description provided for @pleaseAddMultimodalModel.
  ///
  /// In en, this message translates to:
  /// **'Please add a multimodal model first'**
  String get pleaseAddMultimodalModel;

  /// No description provided for @pleaseAddModels.
  ///
  /// In en, this message translates to:
  /// **'Please add models under providers first'**
  String get pleaseAddModels;

  /// No description provided for @providerName.
  ///
  /// In en, this message translates to:
  /// **'Provider name'**
  String get providerName;

  /// No description provided for @nameField.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get nameField;

  /// No description provided for @detectModel.
  ///
  /// In en, this message translates to:
  /// **'Detect model'**
  String get detectModel;

  /// No description provided for @modelType.
  ///
  /// In en, this message translates to:
  /// **'Model Type'**
  String get modelType;

  /// No description provided for @chat.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get chat;

  /// No description provided for @embedding.
  ///
  /// In en, this message translates to:
  /// **'Embedding'**
  String get embedding;

  /// No description provided for @inputMode.
  ///
  /// In en, this message translates to:
  /// **'Input'**
  String get inputMode;

  /// No description provided for @text.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get text;

  /// No description provided for @image.
  ///
  /// In en, this message translates to:
  /// **'Multimodal'**
  String get image;

  /// No description provided for @outputMode.
  ///
  /// In en, this message translates to:
  /// **'Output'**
  String get outputMode;

  /// No description provided for @capabilities.
  ///
  /// In en, this message translates to:
  /// **'Capabilities'**
  String get capabilities;

  /// No description provided for @reasoning.
  ///
  /// In en, this message translates to:
  /// **'Reasoning'**
  String get reasoning;

  /// No description provided for @resetToAuto.
  ///
  /// In en, this message translates to:
  /// **'Reset to auto-detect'**
  String get resetToAuto;

  /// No description provided for @defaultLevel.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get defaultLevel;

  /// No description provided for @off.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get off;

  /// No description provided for @low.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get low;

  /// No description provided for @medium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get medium;

  /// No description provided for @high.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get high;

  /// No description provided for @ultraHigh.
  ///
  /// In en, this message translates to:
  /// **'Ultra High'**
  String get ultraHigh;

  /// No description provided for @thinkingIntensity.
  ///
  /// In en, this message translates to:
  /// **'Thinking Intensity'**
  String get thinkingIntensity;

  /// No description provided for @fetchModelsFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to fetch models'**
  String get fetchModelsFailed;

  /// No description provided for @showAllModels.
  ///
  /// In en, this message translates to:
  /// **'Show all models'**
  String get showAllModels;

  /// No description provided for @showImageGenModels.
  ///
  /// In en, this message translates to:
  /// **'Show image-gen models only'**
  String get showImageGenModels;

  /// No description provided for @showMultimodalModels.
  ///
  /// In en, this message translates to:
  /// **'Show multimodal models only'**
  String get showMultimodalModels;

  /// No description provided for @noImageGenModels.
  ///
  /// In en, this message translates to:
  /// **'No models with image output detected'**
  String get noImageGenModels;

  /// No description provided for @noMultimodalModels.
  ///
  /// In en, this message translates to:
  /// **'No multimodal models detected'**
  String get noMultimodalModels;

  /// No description provided for @noResults.
  ///
  /// In en, this message translates to:
  /// **'No results'**
  String get noResults;

  /// No description provided for @expert.
  ///
  /// In en, this message translates to:
  /// **'Expert'**
  String get expert;

  /// No description provided for @fast.
  ///
  /// In en, this message translates to:
  /// **'Fast'**
  String get fast;

  /// No description provided for @imageGen.
  ///
  /// In en, this message translates to:
  /// **'Image'**
  String get imageGen;

  /// No description provided for @addModel.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get addModel;

  /// No description provided for @addModelById.
  ///
  /// In en, this message translates to:
  /// **'Add \"{id}\"'**
  String addModelById(String id);

  /// No description provided for @removeModel.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get removeModel;

  /// No description provided for @addModelTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Model'**
  String get addModelTitle;

  /// No description provided for @restoreDefaults.
  ///
  /// In en, this message translates to:
  /// **'Restore defaults'**
  String get restoreDefaults;

  /// No description provided for @targetLanguage.
  ///
  /// In en, this message translates to:
  /// **'Target Language'**
  String get targetLanguage;

  /// No description provided for @translationStyleSetting.
  ///
  /// In en, this message translates to:
  /// **'Translation Style'**
  String get translationStyleSetting;

  /// No description provided for @translationIgnore.
  ///
  /// In en, this message translates to:
  /// **'Translation Ignore'**
  String get translationIgnore;

  /// No description provided for @temperature.
  ///
  /// In en, this message translates to:
  /// **'Temperature'**
  String get temperature;

  /// No description provided for @systemPrompt.
  ///
  /// In en, this message translates to:
  /// **'System Prompt'**
  String get systemPrompt;

  /// No description provided for @userPrompt.
  ///
  /// In en, this message translates to:
  /// **'User Prompt'**
  String get userPrompt;

  /// No description provided for @classicPhotography.
  ///
  /// In en, this message translates to:
  /// **'Classic Photography'**
  String get classicPhotography;

  /// No description provided for @referenceImageCount.
  ///
  /// In en, this message translates to:
  /// **'Reference Image Count'**
  String get referenceImageCount;

  /// No description provided for @aspectRatio.
  ///
  /// In en, this message translates to:
  /// **'Aspect Ratio'**
  String get aspectRatio;

  /// No description provided for @resolution.
  ///
  /// In en, this message translates to:
  /// **'Resolution'**
  String get resolution;

  /// No description provided for @proxy.
  ///
  /// In en, this message translates to:
  /// **'Proxy'**
  String get proxy;

  /// No description provided for @customProxy.
  ///
  /// In en, this message translates to:
  /// **'Custom Proxy'**
  String get customProxy;

  /// No description provided for @customProxySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manually specify proxy address'**
  String get customProxySubtitle;

  /// No description provided for @hostAddress.
  ///
  /// In en, this message translates to:
  /// **'Host'**
  String get hostAddress;

  /// No description provided for @port.
  ///
  /// In en, this message translates to:
  /// **'Port'**
  String get port;

  /// No description provided for @systemProxy.
  ///
  /// In en, this message translates to:
  /// **'System Proxy'**
  String get systemProxy;

  /// No description provided for @systemProxySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Use system environment proxy settings'**
  String get systemProxySubtitle;

  /// No description provided for @noProxy.
  ///
  /// In en, this message translates to:
  /// **'No Proxy'**
  String get noProxy;

  /// No description provided for @noProxySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Connect directly'**
  String get noProxySubtitle;

  /// No description provided for @connectivityTest.
  ///
  /// In en, this message translates to:
  /// **'Connectivity Test'**
  String get connectivityTest;

  /// No description provided for @testAddress.
  ///
  /// In en, this message translates to:
  /// **'Test Address'**
  String get testAddress;

  /// No description provided for @connectionTimeout.
  ///
  /// In en, this message translates to:
  /// **'Connection timeout'**
  String get connectionTimeout;

  /// No description provided for @connectionOk.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get connectionOk;

  /// No description provided for @connectionFailed.
  ///
  /// In en, this message translates to:
  /// **'Connection failed'**
  String get connectionFailed;

  /// No description provided for @remoteBackup.
  ///
  /// In en, this message translates to:
  /// **'Remote Backup'**
  String get remoteBackup;

  /// No description provided for @backupMethod.
  ///
  /// In en, this message translates to:
  /// **'Backup Method'**
  String get backupMethod;

  /// No description provided for @localBackup.
  ///
  /// In en, this message translates to:
  /// **'Local Backup'**
  String get localBackup;

  /// No description provided for @exportBackup.
  ///
  /// In en, this message translates to:
  /// **'Export Backup'**
  String get exportBackup;

  /// No description provided for @restoreFromBackup.
  ///
  /// In en, this message translates to:
  /// **'Restore from Backup'**
  String get restoreFromBackup;

  /// No description provided for @storage.
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get storage;

  /// No description provided for @clearCache.
  ///
  /// In en, this message translates to:
  /// **'Clear Cache'**
  String get clearCache;

  /// No description provided for @clearAllData.
  ///
  /// In en, this message translates to:
  /// **'Clear All Data'**
  String get clearAllData;

  /// No description provided for @clearAllDataConfirm.
  ///
  /// In en, this message translates to:
  /// **'This will delete all documents, databases, and cache. This action cannot be undone'**
  String get clearAllDataConfirm;

  /// No description provided for @storageSpace.
  ///
  /// In en, this message translates to:
  /// **'Storage Space'**
  String get storageSpace;

  /// No description provided for @storageSpaceTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get storageSpaceTotal;

  /// No description provided for @storageSpaceDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get storageSpaceDetails;

  /// No description provided for @storageSpaceLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load storage info'**
  String get storageSpaceLoadFailed;

  /// No description provided for @storageSpaceClearable.
  ///
  /// In en, this message translates to:
  /// **'Clearable: {size}'**
  String storageSpaceClearable(String size);

  /// No description provided for @storageSpaceFilesCount.
  ///
  /// In en, this message translates to:
  /// **'{count} files'**
  String storageSpaceFilesCount(int count);

  /// No description provided for @storageGroupPapers.
  ///
  /// In en, this message translates to:
  /// **'Papers'**
  String get storageGroupPapers;

  /// No description provided for @storageCategoryImages.
  ///
  /// In en, this message translates to:
  /// **'Images'**
  String get storageCategoryImages;

  /// No description provided for @storageCategoryFiles.
  ///
  /// In en, this message translates to:
  /// **'Files'**
  String get storageCategoryFiles;

  /// No description provided for @storageCategoryChat.
  ///
  /// In en, this message translates to:
  /// **'Chat History'**
  String get storageCategoryChat;

  /// No description provided for @storageCategoryCache.
  ///
  /// In en, this message translates to:
  /// **'Cache'**
  String get storageCategoryCache;

  /// No description provided for @storageCategoryLogs.
  ///
  /// In en, this message translates to:
  /// **'Logs'**
  String get storageCategoryLogs;

  /// No description provided for @storageCategoryDatabase.
  ///
  /// In en, this message translates to:
  /// **'Database'**
  String get storageCategoryDatabase;

  /// No description provided for @storageSpaceSelected.
  ///
  /// In en, this message translates to:
  /// **'Selected'**
  String get storageSpaceSelected;

  /// No description provided for @storageSpaceCleared.
  ///
  /// In en, this message translates to:
  /// **'Selected data cleared'**
  String get storageSpaceCleared;

  /// No description provided for @clearData.
  ///
  /// In en, this message translates to:
  /// **'Clear Data'**
  String get clearData;

  /// No description provided for @clearDataConfirm.
  ///
  /// In en, this message translates to:
  /// **'The following data will be permanently deleted: {names}'**
  String clearDataConfirm(String names);

  /// No description provided for @listSeparator.
  ///
  /// In en, this message translates to:
  /// **', '**
  String get listSeparator;

  /// No description provided for @resetAndReimport.
  ///
  /// In en, this message translates to:
  /// **'Reset and Re-import'**
  String get resetAndReimport;

  /// No description provided for @reimport.
  ///
  /// In en, this message translates to:
  /// **'Re-import'**
  String get reimport;

  /// No description provided for @detecting.
  ///
  /// In en, this message translates to:
  /// **'Detecting...'**
  String get detecting;

  /// No description provided for @configure.
  ///
  /// In en, this message translates to:
  /// **'Configure'**
  String get configure;

  /// No description provided for @cacheCleared.
  ///
  /// In en, this message translates to:
  /// **'Cache cleared'**
  String get cacheCleared;

  /// No description provided for @allDataCleared.
  ///
  /// In en, this message translates to:
  /// **'All data cleared'**
  String get allDataCleared;

  /// No description provided for @saveBackupFile.
  ///
  /// In en, this message translates to:
  /// **'Save Backup File'**
  String get saveBackupFile;

  /// No description provided for @selectBackupFile.
  ///
  /// In en, this message translates to:
  /// **'Select Backup File'**
  String get selectBackupFile;

  /// No description provided for @restoreSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore Settings'**
  String get restoreSettingsTitle;

  /// No description provided for @restoreMethod.
  ///
  /// In en, this message translates to:
  /// **'Restore Method'**
  String get restoreMethod;

  /// No description provided for @restoreScope.
  ///
  /// In en, this message translates to:
  /// **'Restore Scope'**
  String get restoreScope;

  /// No description provided for @startMerge.
  ///
  /// In en, this message translates to:
  /// **'Start Merge'**
  String get startMerge;

  /// No description provided for @startRestore.
  ///
  /// In en, this message translates to:
  /// **'Start Restore'**
  String get startRestore;

  /// No description provided for @clearField.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clearField;

  /// No description provided for @address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address;

  /// No description provided for @account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @region.
  ///
  /// In en, this message translates to:
  /// **'Region'**
  String get region;

  /// No description provided for @objectPath.
  ///
  /// In en, this message translates to:
  /// **'Object Path'**
  String get objectPath;

  /// No description provided for @usePathStyle.
  ///
  /// In en, this message translates to:
  /// **'Use path-style URL'**
  String get usePathStyle;

  /// No description provided for @remote.
  ///
  /// In en, this message translates to:
  /// **'Remote'**
  String get remote;

  /// No description provided for @zoteroSync.
  ///
  /// In en, this message translates to:
  /// **'Zotero Sync'**
  String get zoteroSync;

  /// No description provided for @fullResync.
  ///
  /// In en, this message translates to:
  /// **'Full Resync'**
  String get fullResync;

  /// No description provided for @layoutAnalysis.
  ///
  /// In en, this message translates to:
  /// **'Layout Analysis'**
  String get layoutAnalysis;

  /// No description provided for @layoutGeometry.
  ///
  /// In en, this message translates to:
  /// **'Layout Geometry'**
  String get layoutGeometry;

  /// No description provided for @layoutGeometryHelp.
  ///
  /// In en, this message translates to:
  /// **'Geometry for layout detection boxes'**
  String get layoutGeometryHelp;

  /// No description provided for @outputControl.
  ///
  /// In en, this message translates to:
  /// **'Output Control'**
  String get outputControl;

  /// No description provided for @repetitionPenalty.
  ///
  /// In en, this message translates to:
  /// **'Repetition Suppression'**
  String get repetitionPenalty;

  /// No description provided for @repetitionPenaltyHint.
  ///
  /// In en, this message translates to:
  /// **'Raise it when results contain repeated text or table content'**
  String get repetitionPenaltyHint;

  /// No description provided for @crossPageTableMerge.
  ///
  /// In en, this message translates to:
  /// **'Cross-page Table Merging'**
  String get crossPageTableMerge;

  /// No description provided for @crossPageTableMergeDesc.
  ///
  /// In en, this message translates to:
  /// **'Detects tables spanning pages and merges them into one'**
  String get crossPageTableMergeDesc;

  /// No description provided for @recognitionStability.
  ///
  /// In en, this message translates to:
  /// **'Recognition Stability'**
  String get recognitionStability;

  /// No description provided for @recognitionStabilityHint.
  ///
  /// In en, this message translates to:
  /// **'Lower it when results are unstable or show obvious hallucinations; raise slightly when there are omissions or excessive repetition'**
  String get recognitionStabilityHint;

  /// No description provided for @recognitionEnhancement.
  ///
  /// In en, this message translates to:
  /// **'Recognition Enhancement'**
  String get recognitionEnhancement;

  /// No description provided for @documentCorrection.
  ///
  /// In en, this message translates to:
  /// **'Document Correction'**
  String get documentCorrection;

  /// No description provided for @ocrAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get ocrAuto;

  /// No description provided for @ocrRectangle.
  ///
  /// In en, this message translates to:
  /// **'Rectangle'**
  String get ocrRectangle;

  /// No description provided for @ocrQuadrilateral.
  ///
  /// In en, this message translates to:
  /// **'Quadrilateral'**
  String get ocrQuadrilateral;

  /// No description provided for @ocrPolygon.
  ///
  /// In en, this message translates to:
  /// **'Polygon'**
  String get ocrPolygon;

  /// No description provided for @chartRecognition.
  ///
  /// In en, this message translates to:
  /// **'Chart Recognition'**
  String get chartRecognition;

  /// No description provided for @stampRecognition.
  ///
  /// In en, this message translates to:
  /// **'Stamp Recognition'**
  String get stampRecognition;

  /// No description provided for @imageAreaOcr.
  ///
  /// In en, this message translates to:
  /// **'Image Text Recognition'**
  String get imageAreaOcr;

  /// No description provided for @orientationCorrection.
  ///
  /// In en, this message translates to:
  /// **'Orientation Correction'**
  String get orientationCorrection;

  /// No description provided for @curvatureCorrection.
  ///
  /// In en, this message translates to:
  /// **'Curvature Correction'**
  String get curvatureCorrection;

  /// No description provided for @deduplicateBoxes.
  ///
  /// In en, this message translates to:
  /// **'NMS Post-processing'**
  String get deduplicateBoxes;

  /// No description provided for @multiPageReconstruction.
  ///
  /// In en, this message translates to:
  /// **'Multi-page Reconstruction'**
  String get multiPageReconstruction;

  /// No description provided for @ocrHeader.
  ///
  /// In en, this message translates to:
  /// **'Header'**
  String get ocrHeader;

  /// No description provided for @ocrHeaderImage.
  ///
  /// In en, this message translates to:
  /// **'Header Image'**
  String get ocrHeaderImage;

  /// No description provided for @ocrFooter.
  ///
  /// In en, this message translates to:
  /// **'Footer'**
  String get ocrFooter;

  /// No description provided for @ocrFooterImage.
  ///
  /// In en, this message translates to:
  /// **'Footer Image'**
  String get ocrFooterImage;

  /// No description provided for @ocrPageNumber.
  ///
  /// In en, this message translates to:
  /// **'Page Number'**
  String get ocrPageNumber;

  /// No description provided for @ocrFootnote.
  ///
  /// In en, this message translates to:
  /// **'Footnote'**
  String get ocrFootnote;

  /// No description provided for @ocrSideNote.
  ///
  /// In en, this message translates to:
  /// **'Side Note'**
  String get ocrSideNote;

  /// No description provided for @searchToolLabel.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get searchToolLabel;

  /// No description provided for @streamOutput.
  ///
  /// In en, this message translates to:
  /// **'Streaming output'**
  String get streamOutput;

  /// No description provided for @tavilySearchSection.
  ///
  /// In en, this message translates to:
  /// **'Web Search Fallback (Tavily)'**
  String get tavilySearchSection;

  /// No description provided for @tavilySearchDesc.
  ///
  /// In en, this message translates to:
  /// **'Provides web search for models without native search (e.g. DeepSeek, Doubao). Once the key is set, the search toggle in chat works for these models'**
  String get tavilySearchDesc;

  /// No description provided for @tavilyNotConfiguredHint.
  ///
  /// In en, this message translates to:
  /// **'This model has no native web search. Set a Tavily API Key in AI settings to enable it'**
  String get tavilyNotConfiguredHint;

  /// No description provided for @mimoSearchPluginTitle.
  ///
  /// In en, this message translates to:
  /// **'Enable web search plugin'**
  String get mimoSearchPluginTitle;

  /// No description provided for @mimoSearchPluginHint.
  ///
  /// In en, this message translates to:
  /// **'MiMo web search requires enabling the plugin in the platform console first'**
  String get mimoSearchPluginHint;

  /// No description provided for @mimoSearchPluginOpenConsole.
  ///
  /// In en, this message translates to:
  /// **'Open plugin console'**
  String get mimoSearchPluginOpenConsole;

  /// No description provided for @taskInProgress.
  ///
  /// In en, this message translates to:
  /// **'This document already has a task running, please wait'**
  String get taskInProgress;

  /// No description provided for @savingResult.
  ///
  /// In en, this message translates to:
  /// **'Saving result'**
  String get savingResult;

  /// No description provided for @saveResultFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to save result'**
  String get saveResultFailed;

  /// No description provided for @summaryCancelled.
  ///
  /// In en, this message translates to:
  /// **'Summary generation cancelled'**
  String get summaryCancelled;

  /// No description provided for @preparingContent.
  ///
  /// In en, this message translates to:
  /// **'Preparing content'**
  String get preparingContent;

  /// No description provided for @requestingImageModel.
  ///
  /// In en, this message translates to:
  /// **'Requesting image model'**
  String get requestingImageModel;

  /// No description provided for @summaryGenerated.
  ///
  /// In en, this message translates to:
  /// **'Summary generated'**
  String get summaryGenerated;

  /// No description provided for @downloadCancelled.
  ///
  /// In en, this message translates to:
  /// **'Download cancelled'**
  String get downloadCancelled;

  /// No description provided for @summaryNotFound.
  ///
  /// In en, this message translates to:
  /// **'Summary image not found'**
  String get summaryNotFound;

  /// No description provided for @generateSummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Generate Summary'**
  String get generateSummaryTitle;

  /// No description provided for @exportAll.
  ///
  /// In en, this message translates to:
  /// **'Export All'**
  String get exportAll;

  /// No description provided for @roleBadgeEmbedding.
  ///
  /// In en, this message translates to:
  /// **'Embed'**
  String get roleBadgeEmbedding;

  /// No description provided for @roleBadgeVision.
  ///
  /// In en, this message translates to:
  /// **'Vision'**
  String get roleBadgeVision;

  /// No description provided for @roleBadgeImageGen.
  ///
  /// In en, this message translates to:
  /// **'Image'**
  String get roleBadgeImageGen;

  /// No description provided for @roleBadgeTools.
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get roleBadgeTools;

  /// No description provided for @roleBadgeReasoning.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get roleBadgeReasoning;

  /// No description provided for @storageUsage.
  ///
  /// In en, this message translates to:
  /// **'Using {size}'**
  String storageUsage(String size);

  /// No description provided for @backupTo.
  ///
  /// In en, this message translates to:
  /// **'Backup to {target}'**
  String backupTo(String target);

  /// No description provided for @uploadBackupTo.
  ///
  /// In en, this message translates to:
  /// **'Upload full backup to {target}'**
  String uploadBackupTo(String target);

  /// No description provided for @pleaseConfigureFirst.
  ///
  /// In en, this message translates to:
  /// **'Please configure {target} connection first'**
  String pleaseConfigureFirst(String target);

  /// No description provided for @restoreFromRemote.
  ///
  /// In en, this message translates to:
  /// **'Restore from {target}'**
  String restoreFromRemote(String target);

  /// No description provided for @downloadAndRestore.
  ///
  /// In en, this message translates to:
  /// **'Download from {target} and restore'**
  String downloadAndRestore(String target);

  /// No description provided for @generateZipAndSave.
  ///
  /// In en, this message translates to:
  /// **'Generate zip backup and save locally'**
  String get generateZipAndSave;

  /// No description provided for @selectLocalZipRestore.
  ///
  /// In en, this message translates to:
  /// **'Select local zip backup file to restore'**
  String get selectLocalZipRestore;

  /// No description provided for @thumbnailsAndTemp.
  ///
  /// In en, this message translates to:
  /// **'Thumbnails, temp files, etc'**
  String get thumbnailsAndTemp;

  /// No description provided for @allDataWillBeDeleted.
  ///
  /// In en, this message translates to:
  /// **'Library and databases will be deleted'**
  String get allDataWillBeDeleted;

  /// No description provided for @getToken.
  ///
  /// In en, this message translates to:
  /// **'Get Token'**
  String get getToken;

  /// No description provided for @syncZoteroLibrary.
  ///
  /// In en, this message translates to:
  /// **'Sync Zotero Library'**
  String get syncZoteroLibrary;

  /// No description provided for @zoteroImportedPull.
  ///
  /// In en, this message translates to:
  /// **'Imported {count} · Pull new entries'**
  String zoteroImportedPull(int count);

  /// No description provided for @pleaseFillApiKey.
  ///
  /// In en, this message translates to:
  /// **'Please fill in API Key first'**
  String get pleaseFillApiKey;

  /// No description provided for @zoteroImportHint.
  ///
  /// In en, this message translates to:
  /// **'Import documents from Zotero personal library'**
  String get zoteroImportHint;

  /// No description provided for @zoteroResetHint.
  ///
  /// In en, this message translates to:
  /// **'Clear import records and re-pull from library (recover deleted entries)'**
  String get zoteroResetHint;

  /// No description provided for @resetZoteroSync.
  ///
  /// In en, this message translates to:
  /// **'Reset Zotero Sync'**
  String get resetZoteroSync;

  /// No description provided for @resetZoteroConfirm.
  ///
  /// In en, this message translates to:
  /// **'This will clear local Zotero import records and re-pull from library: deleted entries will reappear, existing ones won\'t duplicate. Continue?'**
  String get resetZoteroConfirm;

  /// No description provided for @s3Config.
  ///
  /// In en, this message translates to:
  /// **'S3 Configuration'**
  String get s3Config;

  /// No description provided for @webDavConfig.
  ///
  /// In en, this message translates to:
  /// **'WebDAV Configuration'**
  String get webDavConfig;

  /// No description provided for @remoteNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'{target} remote backup not configured'**
  String remoteNotConfigured(String target);

  /// No description provided for @s3BucketInfo.
  ///
  /// In en, this message translates to:
  /// **'Bucket: {bucket}  ·  Region: {region}'**
  String s3BucketInfo(String bucket, String region);

  /// No description provided for @s3ObjectInfo.
  ///
  /// In en, this message translates to:
  /// **'Object: {key}'**
  String s3ObjectInfo(String key);

  /// No description provided for @webDavAccountInfo.
  ///
  /// In en, this message translates to:
  /// **'Account: {username}'**
  String webDavAccountInfo(String username);

  /// No description provided for @webDavPathInfo.
  ///
  /// In en, this message translates to:
  /// **'Path: {path}'**
  String webDavPathInfo(String path);

  /// No description provided for @clearingCache.
  ///
  /// In en, this message translates to:
  /// **'Clearing cache...'**
  String get clearingCache;

  /// No description provided for @confirmDeleteAllDataBody.
  ///
  /// In en, this message translates to:
  /// **'This will delete all document files and databases irreversibly. Continue?'**
  String get confirmDeleteAllDataBody;

  /// No description provided for @clearingData.
  ///
  /// In en, this message translates to:
  /// **'Clearing data...'**
  String get clearingData;

  /// No description provided for @generatingLocalBackup.
  ///
  /// In en, this message translates to:
  /// **'Generating local backup...'**
  String get generatingLocalBackup;

  /// No description provided for @backupExportedTo.
  ///
  /// In en, this message translates to:
  /// **'Backup exported to {path}'**
  String backupExportedTo(String path);

  /// No description provided for @exportBackupFailed.
  ///
  /// In en, this message translates to:
  /// **'Export backup failed: {error}'**
  String exportBackupFailed(String error);

  /// No description provided for @mergingBackup.
  ///
  /// In en, this message translates to:
  /// **'Merging backup...'**
  String get mergingBackup;

  /// No description provided for @restoringBackup.
  ///
  /// In en, this message translates to:
  /// **'Restoring backup...'**
  String get restoringBackup;

  /// No description provided for @backupInvalidData.
  ///
  /// In en, this message translates to:
  /// **'The backup is incomplete or damaged. Your current data has not been replaced.'**
  String get backupInvalidData;

  /// No description provided for @backupUnsupportedVersion.
  ///
  /// In en, this message translates to:
  /// **'This backup uses an unsupported version. Please update OtterPad before restoring it.'**
  String get backupUnsupportedVersion;

  /// No description provided for @backupPendingRestore.
  ///
  /// In en, this message translates to:
  /// **'Files from an earlier recovery are still present. They have been kept; resolve the earlier recovery before trying again.'**
  String get backupPendingRestore;

  /// No description provided for @backupActiveTasks.
  ///
  /// In en, this message translates to:
  /// **'Background tasks have not finished. Please wait before restoring.'**
  String get backupActiveTasks;

  /// No description provided for @backupChangedDuringCreation.
  ///
  /// In en, this message translates to:
  /// **'Data changed while the backup was being created. Please try again after editing and background tasks have finished.'**
  String get backupChangedDuringCreation;

  /// No description provided for @backupOperationInProgress.
  ///
  /// In en, this message translates to:
  /// **'A backup or restore is already in progress. Please wait for it to finish.'**
  String get backupOperationInProgress;

  /// No description provided for @restoreFailed.
  ///
  /// In en, this message translates to:
  /// **'Restore failed: {error}'**
  String restoreFailed(String error);

  /// No description provided for @generatingAndUploading.
  ///
  /// In en, this message translates to:
  /// **'Generating and uploading remote backup'**
  String get generatingAndUploading;

  /// No description provided for @backupScopeTitle.
  ///
  /// In en, this message translates to:
  /// **'Backup Scope'**
  String get backupScopeTitle;

  /// No description provided for @backupScopeFull.
  ///
  /// In en, this message translates to:
  /// **'Full backup'**
  String get backupScopeFull;

  /// No description provided for @backupScopeFullDesc.
  ///
  /// In en, this message translates to:
  /// **'Includes PDFs and extracted files; archive can be large'**
  String get backupScopeFullDesc;

  /// No description provided for @backupScopeData.
  ///
  /// In en, this message translates to:
  /// **'Data only'**
  String get backupScopeData;

  /// No description provided for @backupScopeDataDesc.
  ///
  /// In en, this message translates to:
  /// **'Settings, metadata, highlights, translations and chats; excludes PDFs and extracted files'**
  String get backupScopeDataDesc;

  /// No description provided for @startBackup.
  ///
  /// In en, this message translates to:
  /// **'Start Backup'**
  String get startBackup;

  /// No description provided for @autoBackup.
  ///
  /// In en, this message translates to:
  /// **'Auto Backup'**
  String get autoBackup;

  /// No description provided for @autoBackupOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get autoBackupOff;

  /// No description provided for @autoBackupDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get autoBackupDaily;

  /// No description provided for @autoBackupWeekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get autoBackupWeekly;

  /// No description provided for @autoBackupHint.
  ///
  /// In en, this message translates to:
  /// **'Backs up to the remote in the background when due, only if content has changed'**
  String get autoBackupHint;

  /// No description provided for @cloudSync.
  ///
  /// In en, this message translates to:
  /// **'Cloud Sync'**
  String get cloudSync;

  /// No description provided for @syncBackupNow.
  ///
  /// In en, this message translates to:
  /// **'Back Up Now'**
  String get syncBackupNow;

  /// No description provided for @syncLastBackup.
  ///
  /// In en, this message translates to:
  /// **'Last backup: {info}'**
  String syncLastBackup(String info);

  /// No description provided for @syncLastBackupNever.
  ///
  /// In en, this message translates to:
  /// **'No backup yet'**
  String get syncLastBackupNever;

  /// No description provided for @syncRemoteNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'Remote backup not configured'**
  String get syncRemoteNotConfigured;

  /// No description provided for @syncRemoteNotConfiguredDesc.
  ///
  /// In en, this message translates to:
  /// **'Configure S3 or WebDAV to back up and see sync status here'**
  String get syncRemoteNotConfiguredDesc;

  /// No description provided for @syncGroupChanged.
  ///
  /// In en, this message translates to:
  /// **'Changed since last backup'**
  String get syncGroupChanged;

  /// No description provided for @syncGroupNever.
  ///
  /// In en, this message translates to:
  /// **'Never backed up'**
  String get syncGroupNever;

  /// No description provided for @syncGroupSynced.
  ///
  /// In en, this message translates to:
  /// **'Backed up'**
  String get syncGroupSynced;

  /// No description provided for @syncReasonAdded.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get syncReasonAdded;

  /// No description provided for @syncReasonContent.
  ///
  /// In en, this message translates to:
  /// **'File changed'**
  String get syncReasonContent;

  /// No description provided for @syncReasonMeta.
  ///
  /// In en, this message translates to:
  /// **'Metadata / highlights'**
  String get syncReasonMeta;

  /// No description provided for @syncReasonFiles.
  ///
  /// In en, this message translates to:
  /// **'Translations / chats'**
  String get syncReasonFiles;

  /// No description provided for @remoteBackupUploaded.
  ///
  /// In en, this message translates to:
  /// **'Remote backup uploaded to {target}'**
  String remoteBackupUploaded(String target);

  /// No description provided for @uploadRemoteFailed.
  ///
  /// In en, this message translates to:
  /// **'Upload remote backup failed: {error}'**
  String uploadRemoteFailed(String error);

  /// No description provided for @downloadingRemoteBackup.
  ///
  /// In en, this message translates to:
  /// **'Downloading remote backup...'**
  String get downloadingRemoteBackup;

  /// No description provided for @mergingRemoteBackup.
  ///
  /// In en, this message translates to:
  /// **'Merging remote backup...'**
  String get mergingRemoteBackup;

  /// No description provided for @restoringRemoteBackup.
  ///
  /// In en, this message translates to:
  /// **'Restoring remote backup...'**
  String get restoringRemoteBackup;

  /// No description provided for @remoteRestoreFailed.
  ///
  /// In en, this message translates to:
  /// **'Remote restore failed: {error}'**
  String remoteRestoreFailed(String error);

  /// No description provided for @restoreCompleteRefreshed.
  ///
  /// In en, this message translates to:
  /// **'{prefix}Restore complete, page state synced'**
  String restoreCompleteRefreshed(String prefix);

  /// No description provided for @mergeCompleteUpToDate.
  ///
  /// In en, this message translates to:
  /// **'{prefix}Merge complete, local data is up to date'**
  String mergeCompleteUpToDate(String prefix);

  /// No description provided for @mergeDocumentsAdded.
  ///
  /// In en, this message translates to:
  /// **'Added {count} documents'**
  String mergeDocumentsAdded(int count);

  /// No description provided for @mergeHighlightsAdded.
  ///
  /// In en, this message translates to:
  /// **'Added {count} highlights'**
  String mergeHighlightsAdded(int count);

  /// No description provided for @mergeFilesCopied.
  ///
  /// In en, this message translates to:
  /// **'Copied {count} files'**
  String mergeFilesCopied(int count);

  /// No description provided for @mergeSettingsAdded.
  ///
  /// In en, this message translates to:
  /// **'Added {count} settings'**
  String mergeSettingsAdded(int count);

  /// No description provided for @mergeCompleteSummary.
  ///
  /// In en, this message translates to:
  /// **'{prefix}Merge complete: {details}'**
  String mergeCompleteSummary(String prefix, String details);

  /// No description provided for @webDavServerAddress.
  ///
  /// In en, this message translates to:
  /// **'WebDAV server address'**
  String get webDavServerAddress;

  /// No description provided for @s3Endpoint.
  ///
  /// In en, this message translates to:
  /// **'S3 / R2 / MinIO Endpoint'**
  String get s3Endpoint;

  /// No description provided for @s3ObjectPathDefault.
  ///
  /// In en, this message translates to:
  /// **'Default: otter-pad/otter_pad_backup.zip'**
  String get s3ObjectPathDefault;

  /// No description provided for @s3PathStyleHint.
  ///
  /// In en, this message translates to:
  /// **'MinIO / R2 / S3-compatible usually recommended'**
  String get s3PathStyleHint;

  /// No description provided for @selectImageModelFirst.
  ///
  /// In en, this message translates to:
  /// **'Please select an image model in AI Settings first'**
  String get selectImageModelFirst;

  /// No description provided for @summaryUploadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to upload summary image'**
  String get summaryUploadFailed;

  /// No description provided for @estimatedCost.
  ///
  /// In en, this message translates to:
  /// **'Estimated cost ~\${dollar}{cost} per image'**
  String estimatedCost(String dollar, String cost);

  /// No description provided for @useAppImageGen.
  ///
  /// In en, this message translates to:
  /// **'To use App image gen, tap App Image Gen and upload manually'**
  String get useAppImageGen;

  /// No description provided for @appImageGen.
  ///
  /// In en, this message translates to:
  /// **'App Image Gen'**
  String get appImageGen;

  /// No description provided for @markdownNotFound.
  ///
  /// In en, this message translates to:
  /// **'Markdown file not found, please extract first'**
  String get markdownNotFound;

  /// No description provided for @promptGenerationFailed.
  ///
  /// In en, this message translates to:
  /// **'Prompt generation failed: {error}'**
  String promptGenerationFailed(String error);

  /// No description provided for @saveExportZip.
  ///
  /// In en, this message translates to:
  /// **'Save export ZIP'**
  String get saveExportZip;

  /// No description provided for @exportedWithPromptCopied.
  ///
  /// In en, this message translates to:
  /// **'Exported to {name}, prompt copied'**
  String exportedWithPromptCopied(String name);

  /// No description provided for @exportFailed.
  ///
  /// In en, this message translates to:
  /// **'Export failed: {error}'**
  String exportFailed(String error);

  /// No description provided for @exportToAppImageGen.
  ///
  /// In en, this message translates to:
  /// **'Export to App Image Gen'**
  String get exportToAppImageGen;

  /// No description provided for @exportToAppImageGenHint.
  ///
  /// In en, this message translates to:
  /// **'Export document materials, then upload manually in ChatGPT / Gemini etc'**
  String get exportToAppImageGenHint;

  /// No description provided for @exportShareHint.
  ///
  /// In en, this message translates to:
  /// **'Share figures + Markdown, prompt auto-copied to clipboard'**
  String get exportShareHint;

  /// No description provided for @exportZipHint.
  ///
  /// In en, this message translates to:
  /// **'Pack figures + article.md + prompt.md into ZIP, prompt auto-copied to clipboard'**
  String get exportZipHint;

  /// No description provided for @ocrChartRecognitionDesc.
  ///
  /// In en, this message translates to:
  /// **'Parse charts into tables'**
  String get ocrChartRecognitionDesc;

  /// No description provided for @ocrStampRecognitionDesc.
  ///
  /// In en, this message translates to:
  /// **'Recognize stamps in documents'**
  String get ocrStampRecognitionDesc;

  /// No description provided for @ocrImageAreaDesc.
  ///
  /// In en, this message translates to:
  /// **'Recognizes text within image layout elements'**
  String get ocrImageAreaDesc;

  /// No description provided for @ocrOrientationDesc.
  ///
  /// In en, this message translates to:
  /// **'Auto-correct 0°/90°/180°/270° rotation'**
  String get ocrOrientationDesc;

  /// No description provided for @ocrCurvatureDesc.
  ///
  /// In en, this message translates to:
  /// **'Correct curved or wrinkled documents'**
  String get ocrCurvatureDesc;

  /// No description provided for @ocrDeduplicateDesc.
  ///
  /// In en, this message translates to:
  /// **'Effective only when layout analysis is enabled. Automatically removes duplicate or highly overlapping region boxes'**
  String get ocrDeduplicateDesc;

  /// No description provided for @ocrMultiPageDesc.
  ///
  /// In en, this message translates to:
  /// **'Reconstruct multi-page document structure'**
  String get ocrMultiPageDesc;

  /// No description provided for @ocrFilterHelp.
  ///
  /// In en, this message translates to:
  /// **'Checked label regions will not appear in Markdown output. All ignored by default'**
  String get ocrFilterHelp;

  /// No description provided for @resetOcrSettings.
  ///
  /// In en, this message translates to:
  /// **'Reset Settings'**
  String get resetOcrSettings;

  /// No description provided for @resetOcrSettingsConfirm.
  ///
  /// In en, this message translates to:
  /// **'This resets all OCR options to their defaults except the API Key. Continue?'**
  String get resetOcrSettingsConfirm;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @ocrSettingsReset.
  ///
  /// In en, this message translates to:
  /// **'OCR settings reset'**
  String get ocrSettingsReset;

  /// No description provided for @ocrInterface.
  ///
  /// In en, this message translates to:
  /// **'OCR Interface'**
  String get ocrInterface;

  /// No description provided for @ocrProvider.
  ///
  /// In en, this message translates to:
  /// **'Provider'**
  String get ocrProvider;

  /// No description provided for @ocrProviderHelp.
  ///
  /// In en, this message translates to:
  /// **'PaddleOCR and MinerU each store their own token; switching providers does not affect configured extraction options'**
  String get ocrProviderHelp;

  /// No description provided for @mineruOptions.
  ///
  /// In en, this message translates to:
  /// **'MinerU Parsing Options'**
  String get mineruOptions;

  /// No description provided for @mineruScannedOcr.
  ///
  /// In en, this message translates to:
  /// **'Scanned Document OCR'**
  String get mineruScannedOcr;

  /// No description provided for @mineruScannedOcrDesc.
  ///
  /// In en, this message translates to:
  /// **'Enable for scanned / image-only PDFs'**
  String get mineruScannedOcrDesc;

  /// No description provided for @mineruFormulaRecognition.
  ///
  /// In en, this message translates to:
  /// **'Formula Recognition'**
  String get mineruFormulaRecognition;

  /// No description provided for @mineruFormulaRecognitionDesc.
  ///
  /// In en, this message translates to:
  /// **'Enabled by default. Controls inline formulas only with VLM, and formula recognition with Pipeline.'**
  String get mineruFormulaRecognitionDesc;

  /// No description provided for @mineruTableRecognition.
  ///
  /// In en, this message translates to:
  /// **'Table Recognition'**
  String get mineruTableRecognition;

  /// No description provided for @mineruTableRecognitionDesc.
  ///
  /// In en, this message translates to:
  /// **'Parse tables into HTML'**
  String get mineruTableRecognitionDesc;

  /// No description provided for @ocrLanguage.
  ///
  /// In en, this message translates to:
  /// **'Document Language'**
  String get ocrLanguage;

  /// No description provided for @ocrLanguageHelp.
  ///
  /// In en, this message translates to:
  /// **'Choose the main document language or language family. Defaults to Chinese and English.'**
  String get ocrLanguageHelp;

  /// No description provided for @ocrLangChinese.
  ///
  /// In en, this message translates to:
  /// **'Chinese and English'**
  String get ocrLangChinese;

  /// No description provided for @ocrLangEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get ocrLangEnglish;

  /// No description provided for @ocrUsageTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily Quota'**
  String get ocrUsageTitle;

  /// No description provided for @ocrUsagePages.
  ///
  /// In en, this message translates to:
  /// **'{used} / {limit} pages parsed today'**
  String ocrUsagePages(int used, int limit);

  /// No description provided for @ocrUsageHardLimitNote.
  ///
  /// In en, this message translates to:
  /// **'Hard daily cap; overage is rejected. Local estimate only — the provider\'s actual accounting prevails'**
  String get ocrUsageHardLimitNote;

  /// No description provided for @ocrUsagePriorityNote.
  ///
  /// In en, this message translates to:
  /// **'Priority quota; overage continues at lower priority. Local estimate only — the provider\'s actual accounting prevails'**
  String get ocrUsagePriorityNote;

  /// No description provided for @ocrUsageLimitsLine.
  ///
  /// In en, this message translates to:
  /// **'Per file ≤ {sizeMB}MB / {pages} pages · Batch ≤ {batch} files'**
  String ocrUsageLimitsLine(int sizeMB, int pages, int batch);

  /// No description provided for @ocrUsageLimitsLineChunked.
  ///
  /// In en, this message translates to:
  /// **'Per file ≤ {sizeMB}MB · {pages} pages per request · Batch ≤ {batch} files'**
  String ocrUsageLimitsLineChunked(int sizeMB, int pages, int batch);

  /// No description provided for @extractFileTooLarge.
  ///
  /// In en, this message translates to:
  /// **'{count} file(s) exceed the {maxMB}MB limit and were skipped'**
  String extractFileTooLarge(int maxMB, int count);

  /// No description provided for @extractFileTooLargeSingle.
  ///
  /// In en, this message translates to:
  /// **'File exceeds the {maxMB}MB size limit'**
  String extractFileTooLargeSingle(int maxMB);

  /// No description provided for @extractTooManyPages.
  ///
  /// In en, this message translates to:
  /// **'File exceeds the {maxPages}-page limit'**
  String extractTooManyPages(int maxPages);

  /// No description provided for @batchExtractTooManyFiles.
  ///
  /// In en, this message translates to:
  /// **'Batch extraction accepts at most {max} files at a time'**
  String batchExtractTooManyFiles(int max);

  /// No description provided for @aspectSquare.
  ///
  /// In en, this message translates to:
  /// **'Square · Social media'**
  String get aspectSquare;

  /// No description provided for @aspectClassic.
  ///
  /// In en, this message translates to:
  /// **'Classic print · Document layout'**
  String get aspectClassic;

  /// No description provided for @aspectWide.
  ///
  /// In en, this message translates to:
  /// **'Landscape · Desktop wallpaper'**
  String get aspectWide;

  /// No description provided for @aspectUltraWide.
  ///
  /// In en, this message translates to:
  /// **'Ultra-wide · Cinema'**
  String get aspectUltraWide;

  /// No description provided for @aspectTall.
  ///
  /// In en, this message translates to:
  /// **'Portrait · Phone wallpaper'**
  String get aspectTall;

  /// No description provided for @imageRefCountHint.
  ///
  /// In en, this message translates to:
  /// **'Select up to 10 reference figures in document order; supplementary figures (Supplementary / Extended Data, etc.) are dropped first when over the limit'**
  String get imageRefCountHint;

  /// No description provided for @aspectRatioHint.
  ///
  /// In en, this message translates to:
  /// **'OpenAI maps to the nearest output size, preserving aspect ratio in the prompt'**
  String get aspectRatioHint;

  /// No description provided for @summaryPromptHint.
  ///
  /// In en, this message translates to:
  /// **'Controls the visual style and information layout; title, metadata, Markdown and figures are appended at runtime'**
  String get summaryPromptHint;

  /// No description provided for @summaryPromptLabel.
  ///
  /// In en, this message translates to:
  /// **'Summary Prompt'**
  String get summaryPromptLabel;

  /// No description provided for @summaryPromptFieldHint.
  ///
  /// In en, this message translates to:
  /// **'Describe layout, colors, density and style for the summary image'**
  String get summaryPromptFieldHint;

  /// No description provided for @estimatedCostShort.
  ///
  /// In en, this message translates to:
  /// **'Est. \${dollar}{cost}'**
  String estimatedCostShort(String dollar, String cost);

  /// No description provided for @translationTargetLangDesc.
  ///
  /// In en, this message translates to:
  /// **'Actual value of the targetLanguage variable in prompts'**
  String get translationTargetLangDesc;

  /// No description provided for @translationStyleDesc.
  ///
  /// In en, this message translates to:
  /// **'Visual style for translations in full-document translation'**
  String get translationStyleDesc;

  /// No description provided for @translationIgnoreDesc.
  ///
  /// In en, this message translates to:
  /// **'Checked sections are skipped during translation; unchecked sections merge into full paragraphs'**
  String get translationIgnoreDesc;

  /// No description provided for @temperatureDesc.
  ///
  /// In en, this message translates to:
  /// **'Lower is more conservative, higher is more creative'**
  String get temperatureDesc;

  /// No description provided for @systemPromptDesc.
  ///
  /// In en, this message translates to:
  /// **'Translation system prompt'**
  String get systemPromptDesc;

  /// No description provided for @systemPromptHint.
  ///
  /// In en, this message translates to:
  /// **'e.g.: You are a professional translator...'**
  String get systemPromptHint;

  /// No description provided for @userPromptDesc.
  ///
  /// In en, this message translates to:
  /// **'Translation user prompt'**
  String get userPromptDesc;

  /// No description provided for @promptPlaceholdersAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available placeholders: {placeholders}'**
  String promptPlaceholdersAvailable(String placeholders);

  /// No description provided for @documentsAddedCount.
  ///
  /// In en, this message translates to:
  /// **'Added {added} documents'**
  String documentsAddedCount(int added);

  /// No description provided for @documentsAddedSkipped.
  ///
  /// In en, this message translates to:
  /// **'Added {added} documents, {skipped} already existed'**
  String documentsAddedSkipped(int added, int skipped);

  /// No description provided for @confirmDeleteDocuments.
  ///
  /// In en, this message translates to:
  /// **'Delete {count} documents? This cannot be undone'**
  String confirmDeleteDocuments(int count);

  /// No description provided for @deletedDocuments.
  ///
  /// In en, this message translates to:
  /// **'Deleted {count} documents'**
  String deletedDocuments(int count);

  /// No description provided for @configureExtractToken.
  ///
  /// In en, this message translates to:
  /// **'Please configure document extraction Access Token in Settings'**
  String get configureExtractToken;

  /// No description provided for @noPdfFilesSelected.
  ///
  /// In en, this message translates to:
  /// **'No local PDF files in selection, cannot extract'**
  String get noPdfFilesSelected;

  /// No description provided for @pdfNotFound.
  ///
  /// In en, this message translates to:
  /// **'PDF file not found'**
  String get pdfNotFound;

  /// No description provided for @reformatting.
  ///
  /// In en, this message translates to:
  /// **'Reformatting'**
  String get reformatting;

  /// No description provided for @reformatFailed.
  ///
  /// In en, this message translates to:
  /// **'Reformat failed: {error}'**
  String reformatFailed(String error);

  /// No description provided for @addedToFavorite.
  ///
  /// In en, this message translates to:
  /// **'Added to \"{name}\"'**
  String addedToFavorite(String name);

  /// No description provided for @addedToFavorites.
  ///
  /// In en, this message translates to:
  /// **'Added to {count} favorites'**
  String addedToFavorites(int count);

  /// No description provided for @removedFromFavoriteSingle.
  ///
  /// In en, this message translates to:
  /// **'Removed from \"{name}\"'**
  String removedFromFavoriteSingle(String name);

  /// No description provided for @removedFromFavorites.
  ///
  /// In en, this message translates to:
  /// **'Removed from {count} favorites'**
  String removedFromFavorites(int count);

  /// No description provided for @translationFailed.
  ///
  /// In en, this message translates to:
  /// **'Translation failed: {error}'**
  String translationFailed(String error);

  /// No description provided for @pdfFileNotFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'PDF file not found for this document'**
  String get pdfFileNotFoundTitle;

  /// No description provided for @removedFromFavoriteCount.
  ///
  /// In en, this message translates to:
  /// **'Removed {count} documents from favorite'**
  String removedFromFavoriteCount(int count);

  /// No description provided for @confirmDeleteEntries.
  ///
  /// In en, this message translates to:
  /// **'Delete {count} entries without files?'**
  String confirmDeleteEntries(int count);

  /// No description provided for @deletedEntries.
  ///
  /// In en, this message translates to:
  /// **'Deleted {count} entries'**
  String deletedEntries(int count);

  /// No description provided for @attachFileFailed.
  ///
  /// In en, this message translates to:
  /// **'Attach file failed: {error}'**
  String attachFileFailed(String error);

  /// No description provided for @addingDocumentsTo.
  ///
  /// In en, this message translates to:
  /// **'Adding {total} documents to...'**
  String addingDocumentsTo(int total);

  /// No description provided for @allSelectedAlreadyHere.
  ///
  /// In en, this message translates to:
  /// **'All {count} selected already in this favorite'**
  String allSelectedAlreadyHere(int count);

  /// No description provided for @currentDocumentCount.
  ///
  /// In en, this message translates to:
  /// **'Currently {count} documents'**
  String currentDocumentCount(int count);

  /// No description provided for @overlapAndNew.
  ///
  /// In en, this message translates to:
  /// **'Contains {overlap} · Will add {newCount}'**
  String overlapAndNew(int overlap, int newCount);

  /// No description provided for @confirmDeleteFavorite.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{name}\"? Documents inside will not be deleted'**
  String confirmDeleteFavorite(String name);

  /// No description provided for @favoriteDocumentCount.
  ///
  /// In en, this message translates to:
  /// **'{count} documents'**
  String favoriteDocumentCount(int count);

  /// No description provided for @clearReadingHistoryConfirm.
  ///
  /// In en, this message translates to:
  /// **'This will clear all reading history. Documents will not be deleted. This cannot be undone'**
  String get clearReadingHistoryConfirm;

  /// No description provided for @noReadingHistoryHint.
  ///
  /// In en, this message translates to:
  /// **'Open any document and it will appear here by date'**
  String get noReadingHistoryHint;

  /// No description provided for @identifierInputHint.
  ///
  /// In en, this message translates to:
  /// **'Enter ISBN, DOI, PMID or arXiv ID to add entries:'**
  String get identifierInputHint;

  /// No description provided for @identifierExample.
  ///
  /// In en, this message translates to:
  /// **'e.g.: 10.1038/s41586-021-03811-w'**
  String get identifierExample;

  /// No description provided for @addFilesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Import local PDFs, extract title, author, journal, year and DOI'**
  String get addFilesSubtitle;

  /// No description provided for @addByIdentifierSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter DOI, PMID, arXiv ID or ISBN to create entries directly'**
  String get addByIdentifierSubtitle;

  /// No description provided for @rebuildLibrarySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Rescan directory, recover PDFs and retry core metadata extraction'**
  String get rebuildLibrarySubtitle;

  /// No description provided for @downloadPdf.
  ///
  /// In en, this message translates to:
  /// **'Download PDF'**
  String get downloadPdf;

  /// No description provided for @viewLibraryTotal.
  ///
  /// In en, this message translates to:
  /// **'Library · {count} items'**
  String viewLibraryTotal(int count);

  /// No description provided for @addedDocumentsToFavorite.
  ///
  /// In en, this message translates to:
  /// **'Added {count} documents'**
  String addedDocumentsToFavorite(int count);

  /// No description provided for @searchDocumentHint.
  ///
  /// In en, this message translates to:
  /// **'Search title / author / journal'**
  String get searchDocumentHint;

  /// No description provided for @noDocumentsInLibrary.
  ///
  /// In en, this message translates to:
  /// **'No documents, please add PDF files to library'**
  String get noDocumentsInLibrary;

  /// No description provided for @providerDescOpenai.
  ///
  /// In en, this message translates to:
  /// **'gpt / o series · Image gen via gpt-image'**
  String get providerDescOpenai;

  /// No description provided for @providerDescAnthropic.
  ///
  /// In en, this message translates to:
  /// **'Claude series'**
  String get providerDescAnthropic;

  /// No description provided for @providerDescGemini.
  ///
  /// In en, this message translates to:
  /// **'Google AI · Multimodal'**
  String get providerDescGemini;

  /// No description provided for @providerDescOpenaiCompatible.
  ///
  /// In en, this message translates to:
  /// **'DeepSeek / self-hosted OpenAI-compatible API'**
  String get providerDescOpenaiCompatible;

  /// No description provided for @confirmDeleteProvider.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{name}\"? API Key, URL and models will be cleared'**
  String confirmDeleteProvider(String name);

  /// No description provided for @modelConnected.
  ///
  /// In en, this message translates to:
  /// **'{modelId} connected'**
  String modelConnected(String modelId);

  /// No description provided for @apiAddress.
  ///
  /// In en, this message translates to:
  /// **'API Address'**
  String get apiAddress;

  /// No description provided for @apiKey.
  ///
  /// In en, this message translates to:
  /// **'API Key'**
  String get apiKey;

  /// No description provided for @previewUrl.
  ///
  /// In en, this message translates to:
  /// **'Preview: {url}'**
  String previewUrl(String url);

  /// No description provided for @selectRole.
  ///
  /// In en, this message translates to:
  /// **'Select {role}'**
  String selectRole(String role);

  /// No description provided for @addProtocol.
  ///
  /// In en, this message translates to:
  /// **'Add {protocol}'**
  String addProtocol(String protocol);

  /// No description provided for @assignRoleHint.
  ///
  /// In en, this message translates to:
  /// **'Assign a scene role for this model (optional)'**
  String get assignRoleHint;

  /// No description provided for @willReplace.
  ///
  /// In en, this message translates to:
  /// **'Will replace {current}'**
  String willReplace(String current);

  /// No description provided for @providerModels.
  ///
  /// In en, this message translates to:
  /// **'{provider} Models'**
  String providerModels(String provider);

  /// No description provided for @searchModelHint.
  ///
  /// In en, this message translates to:
  /// **'Search model ID or name'**
  String get searchModelHint;

  /// No description provided for @connectionOkMs.
  ///
  /// In en, this message translates to:
  /// **'Connected, {ms} ms'**
  String connectionOkMs(String ms);

  /// No description provided for @cannotConnectCheckProxy.
  ///
  /// In en, this message translates to:
  /// **'Cannot connect, check proxy settings'**
  String get cannotConnectCheckProxy;

  /// No description provided for @requestFailed.
  ///
  /// In en, this message translates to:
  /// **'Request failed: {error}'**
  String requestFailed(String error);

  /// No description provided for @testFailed.
  ///
  /// In en, this message translates to:
  /// **'Test failed: {error}'**
  String testFailed(String error);

  /// No description provided for @copyFailed.
  ///
  /// In en, this message translates to:
  /// **'Copy failed: {error}'**
  String copyFailed(String error);

  /// No description provided for @shareFailed.
  ///
  /// In en, this message translates to:
  /// **'Share failed: {error}'**
  String shareFailed(String error);

  /// No description provided for @saveFailed.
  ///
  /// In en, this message translates to:
  /// **'Save failed: {error}'**
  String saveFailed(String error);

  /// No description provided for @savedToPath.
  ///
  /// In en, this message translates to:
  /// **'Saved to {path}'**
  String savedToPath(String path);

  /// No description provided for @figuresNotFoundHint.
  ///
  /// In en, this message translates to:
  /// **'No figures found\nPlease extract first'**
  String get figuresNotFoundHint;

  /// No description provided for @copiedReference.
  ///
  /// In en, this message translates to:
  /// **'Copied [{number}] {snippet}'**
  String copiedReference(int number, String snippet);

  /// No description provided for @searchMatchesFound.
  ///
  /// In en, this message translates to:
  /// **'Found {count} matches'**
  String searchMatchesFound(int count);

  /// No description provided for @searchPdfContentHint.
  ///
  /// In en, this message translates to:
  /// **'Search PDF content'**
  String get searchPdfContentHint;

  /// No description provided for @markdownIgnoreLabels.
  ///
  /// In en, this message translates to:
  /// **'Markdown Ignore Labels'**
  String get markdownIgnoreLabels;

  /// No description provided for @resolutionHint.
  ///
  /// In en, this message translates to:
  /// **'OpenAI maps to quality; Gemini maps to imageSize'**
  String get resolutionHint;

  /// No description provided for @translationStyleThemed.
  ///
  /// In en, this message translates to:
  /// **'Themed'**
  String get translationStyleThemed;

  /// No description provided for @translationStyleBold.
  ///
  /// In en, this message translates to:
  /// **'Bold'**
  String get translationStyleBold;

  /// No description provided for @translationStyleItalic.
  ///
  /// In en, this message translates to:
  /// **'Italic'**
  String get translationStyleItalic;

  /// No description provided for @translationStyleWeakened.
  ///
  /// In en, this message translates to:
  /// **'Weakened'**
  String get translationStyleWeakened;

  /// No description provided for @translationStyleDashed.
  ///
  /// In en, this message translates to:
  /// **'Dashed Underline'**
  String get translationStyleDashed;

  /// No description provided for @translationStyleHighlight.
  ///
  /// In en, this message translates to:
  /// **'Highlight'**
  String get translationStyleHighlight;

  /// No description provided for @translationStyleBlur.
  ///
  /// In en, this message translates to:
  /// **'Blur'**
  String get translationStyleBlur;

  /// No description provided for @translationStyleQuote.
  ///
  /// In en, this message translates to:
  /// **'Quote'**
  String get translationStyleQuote;

  /// No description provided for @skipSectionReferences.
  ///
  /// In en, this message translates to:
  /// **'References'**
  String get skipSectionReferences;

  /// No description provided for @skipSectionAcknowledgments.
  ///
  /// In en, this message translates to:
  /// **'Acknowledgments'**
  String get skipSectionAcknowledgments;

  /// No description provided for @skipSectionAuthorsContributions.
  ///
  /// In en, this message translates to:
  /// **'Authors / Conflicts'**
  String get skipSectionAuthorsContributions;

  /// No description provided for @skipSectionFundingData.
  ///
  /// In en, this message translates to:
  /// **'Funding / Data'**
  String get skipSectionFundingData;

  /// No description provided for @skipSectionSupplementaryAppendix.
  ///
  /// In en, this message translates to:
  /// **'Appendix / Supplements'**
  String get skipSectionSupplementaryAppendix;

  /// No description provided for @skipSectionEthicsLegends.
  ///
  /// In en, this message translates to:
  /// **'Ethics / Legends'**
  String get skipSectionEthicsLegends;

  /// No description provided for @fidelityAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get fidelityAuto;

  /// No description provided for @fidelityStandard.
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get fidelityStandard;

  /// No description provided for @fidelityHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get fidelityHigh;

  /// No description provided for @tasksInProgress.
  ///
  /// In en, this message translates to:
  /// **'{count} tasks in progress'**
  String tasksInProgress(int count);

  /// No description provided for @aiSettingsSelectTextModel.
  ///
  /// In en, this message translates to:
  /// **'Please select a fast or expert model in AI Settings'**
  String get aiSettingsSelectTextModel;

  /// No description provided for @aiSettingsFillApiKey.
  ///
  /// In en, this message translates to:
  /// **'Please fill in API Key in AI Settings'**
  String get aiSettingsFillApiKey;

  /// No description provided for @aiSettingsFillImageApiKey.
  ///
  /// In en, this message translates to:
  /// **'Please fill in image model API Key in AI Settings'**
  String get aiSettingsFillImageApiKey;

  /// No description provided for @targetLanguageChangedRetranslate.
  ///
  /// In en, this message translates to:
  /// **'Target language changed, please re-translate'**
  String get targetLanguageChangedRetranslate;

  /// No description provided for @preparingTranslation.
  ///
  /// In en, this message translates to:
  /// **'Preparing translation'**
  String get preparingTranslation;

  /// No description provided for @noTranslatableParagraphs.
  ///
  /// In en, this message translates to:
  /// **'No translatable paragraphs detected'**
  String get noTranslatableParagraphs;

  /// No description provided for @waitingExtractTitle.
  ///
  /// In en, this message translates to:
  /// **'Waiting to extract · {title}'**
  String waitingExtractTitle(String title);

  /// No description provided for @submittingTaskTitle.
  ///
  /// In en, this message translates to:
  /// **'Submitting task · {title}'**
  String submittingTaskTitle(String title);

  /// No description provided for @extractionCompleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Extracted \"{title}\"'**
  String extractionCompleteTitle(String title);

  /// No description provided for @networkError.
  ///
  /// In en, this message translates to:
  /// **'Network error: {message}'**
  String networkError(String message);

  /// No description provided for @extractionFailedDetail.
  ///
  /// In en, this message translates to:
  /// **'Extraction failed: {error}'**
  String extractionFailedDetail(String error);

  /// No description provided for @waitingSubmitTitle.
  ///
  /// In en, this message translates to:
  /// **'Waiting to submit · {title}'**
  String waitingSubmitTitle(String title);

  /// No description provided for @submittedWaitingTitle.
  ///
  /// In en, this message translates to:
  /// **'Waiting for processing · {title}'**
  String submittedWaitingTitle(String title);

  /// No description provided for @extractingTitle.
  ///
  /// In en, this message translates to:
  /// **'Extracting · {title}'**
  String extractingTitle(String title);

  /// No description provided for @waitingSummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Waiting to generate summary · {title}'**
  String waitingSummaryTitle(String title);

  /// No description provided for @generatingSummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Generating summary · {title}'**
  String generatingSummaryTitle(String title);

  /// No description provided for @summaryGenerationFailed.
  ///
  /// In en, this message translates to:
  /// **'Summary generation failed: {error}'**
  String summaryGenerationFailed(String error);

  /// No description provided for @waitingDownloadTitle.
  ///
  /// In en, this message translates to:
  /// **'Waiting to download · {title}'**
  String waitingDownloadTitle(String title);

  /// No description provided for @downloadingTitle.
  ///
  /// In en, this message translates to:
  /// **'Downloading · {title}'**
  String downloadingTitle(String title);

  /// No description provided for @downloadSuccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Downloaded \"{title}\"'**
  String downloadSuccessTitle(String title);

  /// No description provided for @downloadFailedNoSource.
  ///
  /// In en, this message translates to:
  /// **'Download failed, no available PDF source'**
  String get downloadFailedNoSource;

  /// No description provided for @downloadFailed.
  ///
  /// In en, this message translates to:
  /// **'Download failed: {error}'**
  String downloadFailed(String error);

  /// No description provided for @downloadingPdf.
  ///
  /// In en, this message translates to:
  /// **'Downloading PDF'**
  String get downloadingPdf;

  /// No description provided for @downloadCancelledPartial.
  ///
  /// In en, this message translates to:
  /// **'Download cancelled, {count} succeeded'**
  String downloadCancelledPartial(int count);

  /// No description provided for @downloadCompleteAll.
  ///
  /// In en, this message translates to:
  /// **'Download complete, {count} succeeded'**
  String downloadCompleteAll(int count);

  /// No description provided for @downloadCompletePartial.
  ///
  /// In en, this message translates to:
  /// **'Download complete, {ok} succeeded, {fail} failed'**
  String downloadCompletePartial(int ok, int fail);

  /// No description provided for @preparingImport.
  ///
  /// In en, this message translates to:
  /// **'Preparing import'**
  String get preparingImport;

  /// No description provided for @importingFilesBusy.
  ///
  /// In en, this message translates to:
  /// **'Importing files, please wait'**
  String get importingFilesBusy;

  /// No description provided for @importingFile.
  ///
  /// In en, this message translates to:
  /// **'Importing · {fileName}'**
  String importingFile(String fileName);

  /// No description provided for @documentAlreadyExists.
  ///
  /// In en, this message translates to:
  /// **'This document already exists in library'**
  String get documentAlreadyExists;

  /// No description provided for @addedDocumentNoPdf.
  ///
  /// In en, this message translates to:
  /// **'Added \"{title}\", but no associated PDF found'**
  String addedDocumentNoPdf(String title);

  /// No description provided for @goAdd.
  ///
  /// In en, this message translates to:
  /// **'Go add'**
  String get goAdd;

  /// No description provided for @addedDocumentTitle.
  ///
  /// In en, this message translates to:
  /// **'Added \"{title}\"'**
  String addedDocumentTitle(String title);

  /// No description provided for @networkRequestFailedRetry.
  ///
  /// In en, this message translates to:
  /// **'Network request failed, please try again later'**
  String get networkRequestFailedRetry;

  /// No description provided for @addFailedError.
  ///
  /// In en, this message translates to:
  /// **'Add failed: {error}'**
  String addFailedError(String error);

  /// No description provided for @resolvingIdentifier.
  ///
  /// In en, this message translates to:
  /// **'Resolving identifier · {identifier}'**
  String resolvingIdentifier(String identifier);

  /// No description provided for @resolvingIdentifierBusy.
  ///
  /// In en, this message translates to:
  /// **'Resolving identifier, please wait'**
  String get resolvingIdentifierBusy;

  /// No description provided for @preparingRebuild.
  ///
  /// In en, this message translates to:
  /// **'Preparing library rebuild'**
  String get preparingRebuild;

  /// No description provided for @rebuildInProgress.
  ///
  /// In en, this message translates to:
  /// **'Rebuilding library, please wait'**
  String get rebuildInProgress;

  /// No description provided for @rebuildCancelled.
  ///
  /// In en, this message translates to:
  /// **'Library rebuild cancelled'**
  String get rebuildCancelled;

  /// No description provided for @rebuildComplete.
  ///
  /// In en, this message translates to:
  /// **'Library rebuild complete'**
  String get rebuildComplete;

  /// No description provided for @rebuildAdded.
  ///
  /// In en, this message translates to:
  /// **'Added {count}'**
  String rebuildAdded(int count);

  /// No description provided for @rebuildRemoved.
  ///
  /// In en, this message translates to:
  /// **'Removed {count}'**
  String rebuildRemoved(int count);

  /// No description provided for @rebuildRepaired.
  ///
  /// In en, this message translates to:
  /// **'Repaired metadata for {count}'**
  String rebuildRepaired(int count);

  /// No description provided for @rebuildUnresolved.
  ///
  /// In en, this message translates to:
  /// **'{count} still need metadata'**
  String rebuildUnresolved(int count);

  /// No description provided for @rebuildNoFile.
  ///
  /// In en, this message translates to:
  /// **'{count} entries without files'**
  String rebuildNoFile(int count);

  /// No description provided for @rebuildNormal.
  ///
  /// In en, this message translates to:
  /// **', library status normal'**
  String get rebuildNormal;

  /// No description provided for @fetchingZoteroItems.
  ///
  /// In en, this message translates to:
  /// **'Fetching Zotero items'**
  String get fetchingZoteroItems;

  /// No description provided for @zoteroSyncInProgress.
  ///
  /// In en, this message translates to:
  /// **'Syncing Zotero, please wait'**
  String get zoteroSyncInProgress;

  /// No description provided for @zoteroSyncCancelled.
  ///
  /// In en, this message translates to:
  /// **'Zotero sync cancelled'**
  String get zoteroSyncCancelled;

  /// No description provided for @fetchingZoteroProgress.
  ///
  /// In en, this message translates to:
  /// **'Fetching Zotero items'**
  String get fetchingZoteroProgress;

  /// No description provided for @importingDocuments.
  ///
  /// In en, this message translates to:
  /// **'Importing documents'**
  String get importingDocuments;

  /// No description provided for @zoteroSyncCompleteAdded.
  ///
  /// In en, this message translates to:
  /// **'Zotero sync complete, added {count}'**
  String zoteroSyncCompleteAdded(int count);

  /// No description provided for @zoteroSyncCompleteNoNew.
  ///
  /// In en, this message translates to:
  /// **'Zotero sync complete, no new items'**
  String get zoteroSyncCompleteNoNew;

  /// No description provided for @zoteroSyncFailed.
  ///
  /// In en, this message translates to:
  /// **'Zotero sync failed: {error}'**
  String zoteroSyncFailed(String error);

  /// No description provided for @zoteroSyncNetworkFailed.
  ///
  /// In en, this message translates to:
  /// **'Zotero sync failed: network request failed'**
  String get zoteroSyncNetworkFailed;

  /// No description provided for @existsInLibrary.
  ///
  /// In en, this message translates to:
  /// **'Already in library: \"{title}\"'**
  String existsInLibrary(String title);

  /// No description provided for @importedCountPart.
  ///
  /// In en, this message translates to:
  /// **'Imported {count}'**
  String importedCountPart(int count);

  /// No description provided for @duplicateCountPart.
  ///
  /// In en, this message translates to:
  /// **'Duplicate {count}'**
  String duplicateCountPart(int count);

  /// No description provided for @importedFile.
  ///
  /// In en, this message translates to:
  /// **'Imported \"{title}\"'**
  String importedFile(String title);

  /// No description provided for @importCancelledLabel.
  ///
  /// In en, this message translates to:
  /// **'Import cancelled'**
  String get importCancelledLabel;

  /// No description provided for @noFilesImported.
  ///
  /// In en, this message translates to:
  /// **'No files imported'**
  String get noFilesImported;

  /// No description provided for @importCompleteLabel.
  ///
  /// In en, this message translates to:
  /// **'Import complete'**
  String get importCompleteLabel;

  /// No description provided for @taskBusy.
  ///
  /// In en, this message translates to:
  /// **'A task is already running, please wait'**
  String get taskBusy;

  /// No description provided for @promptMissingPlaceholders.
  ///
  /// In en, this message translates to:
  /// **'Missing required placeholder: {placeholders}'**
  String promptMissingPlaceholders(String placeholders);

  /// No description provided for @expertRequiresVision.
  ///
  /// In en, this message translates to:
  /// **'Expert model must support image input'**
  String get expertRequiresVision;

  /// No description provided for @switchedToExpertForImage.
  ///
  /// In en, this message translates to:
  /// **'Fast model doesn\'t support images; switched to expert model'**
  String get switchedToExpertForImage;

  /// No description provided for @askAi.
  ///
  /// In en, this message translates to:
  /// **'Ask AI'**
  String get askAi;

  /// No description provided for @newChat.
  ///
  /// In en, this message translates to:
  /// **'New chat'**
  String get newChat;

  /// No description provided for @chatHistory.
  ///
  /// In en, this message translates to:
  /// **'Chat history'**
  String get chatHistory;

  /// No description provided for @chatNoHistory.
  ///
  /// In en, this message translates to:
  /// **'No chats yet'**
  String get chatNoHistory;

  /// No description provided for @chatInputHint.
  ///
  /// In en, this message translates to:
  /// **'Ask about this document…'**
  String get chatInputHint;

  /// No description provided for @chatEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Ask anything about this document — answers are grounded in the extracted full text and figures'**
  String get chatEmptyHint;

  /// No description provided for @chatMessageCount.
  ///
  /// In en, this message translates to:
  /// **'{count} messages'**
  String chatMessageCount(int count);

  /// No description provided for @chatSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get chatSend;

  /// No description provided for @chatRemoveQuote.
  ///
  /// In en, this message translates to:
  /// **'Remove quote'**
  String get chatRemoveQuote;

  /// No description provided for @chatLocateSource.
  ///
  /// In en, this message translates to:
  /// **'Locate in document'**
  String get chatLocateSource;

  /// No description provided for @chatReturnToAi.
  ///
  /// In en, this message translates to:
  /// **'Return to Ask AI'**
  String get chatReturnToAi;

  /// No description provided for @chatNewSessionHint.
  ///
  /// In en, this message translates to:
  /// **'The new chat will still be grounded in the full text and figures of \"{title}\"'**
  String chatNewSessionHint(String title);

  /// No description provided for @chatCopyMessage.
  ///
  /// In en, this message translates to:
  /// **'Copy message'**
  String get chatCopyMessage;

  /// No description provided for @chatSelectText.
  ///
  /// In en, this message translates to:
  /// **'Select text'**
  String get chatSelectText;

  /// No description provided for @chatEditingMessage.
  ///
  /// In en, this message translates to:
  /// **'Editing message'**
  String get chatEditingMessage;

  /// No description provided for @chatEditHint.
  ///
  /// In en, this message translates to:
  /// **'Editing will restart the conversation from this point'**
  String get chatEditHint;

  /// No description provided for @chatFork.
  ///
  /// In en, this message translates to:
  /// **'Fork'**
  String get chatFork;

  /// No description provided for @dontRemindAgain.
  ///
  /// In en, this message translates to:
  /// **'Don\'t remind me again'**
  String get dontRemindAgain;

  /// No description provided for @aboutSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Open Source AI Literature Reading Assistant'**
  String get aboutSubtitle;

  /// No description provided for @aboutVersion.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get aboutVersion;

  /// No description provided for @aboutSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get aboutSystem;

  /// No description provided for @aboutSystemCopyHint.
  ///
  /// In en, this message translates to:
  /// **'Tap to copy system specs'**
  String get aboutSystemCopyHint;

  /// No description provided for @aboutReportIssue.
  ///
  /// In en, this message translates to:
  /// **'Report an Issue'**
  String get aboutReportIssue;

  /// No description provided for @aboutReportIssueDesc.
  ///
  /// In en, this message translates to:
  /// **'Copy specs and open the GitHub bug form'**
  String get aboutReportIssueDesc;

  /// No description provided for @aboutSpecsCopied.
  ///
  /// In en, this message translates to:
  /// **'System specs copied — paste into the issue form'**
  String get aboutSpecsCopied;

  /// No description provided for @aboutOpenIssueFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open GitHub'**
  String get aboutOpenIssueFailed;

  /// No description provided for @aboutProject.
  ///
  /// In en, this message translates to:
  /// **'Repository'**
  String get aboutProject;

  /// No description provided for @aboutCheckUpdate.
  ///
  /// In en, this message translates to:
  /// **'Check for Updates'**
  String get aboutCheckUpdate;

  /// No description provided for @aboutLicense.
  ///
  /// In en, this message translates to:
  /// **'Open Source License'**
  String get aboutLicense;

  /// No description provided for @aboutDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Disclaimer'**
  String get aboutDisclaimer;

  /// No description provided for @aboutDisclaimerContent.
  ///
  /// In en, this message translates to:
  /// **'This software is intended solely for non-commercial purposes such as learning, communication, and scientific research. Commercial use of this software is strictly prohibited. Any commercial activities are unrelated to this software'**
  String get aboutDisclaimerContent;

  /// No description provided for @aboutAgree.
  ///
  /// In en, this message translates to:
  /// **'Agree'**
  String get aboutAgree;

  /// No description provided for @aboutDisagree.
  ///
  /// In en, this message translates to:
  /// **'Disagree'**
  String get aboutDisagree;

  /// No description provided for @aboutLicenseContent.
  ///
  /// In en, this message translates to:
  /// **'This software is released under the GNU General Public License v3.0 (GPL-3.0).\n\nYou are free to use, modify, and distribute this software, provided that modified versions are released under the same license with source code made available.\n\nSee the LICENSE file in the project repository for full terms'**
  String get aboutLicenseContent;

  /// No description provided for @aboutViewFullLicense.
  ///
  /// In en, this message translates to:
  /// **'View Full Text'**
  String get aboutViewFullLicense;

  /// No description provided for @generalSettings.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get generalSettings;

  /// No description provided for @generalSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Logging, cache, and system preferences'**
  String get generalSettingsSubtitle;

  /// No description provided for @generalSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get generalSystem;

  /// No description provided for @generalLogRecording.
  ///
  /// In en, this message translates to:
  /// **'Log Recording'**
  String get generalLogRecording;

  /// No description provided for @generalLogRecordingDesc.
  ///
  /// In en, this message translates to:
  /// **'Record logs to local files for troubleshooting'**
  String get generalLogRecordingDesc;

  /// No description provided for @generalLogLevel.
  ///
  /// In en, this message translates to:
  /// **'Minimum Log Level'**
  String get generalLogLevel;

  /// No description provided for @generalLogLevelInfo.
  ///
  /// In en, this message translates to:
  /// **'Info'**
  String get generalLogLevelInfo;

  /// No description provided for @generalLogLevelWarning.
  ///
  /// In en, this message translates to:
  /// **'Warning'**
  String get generalLogLevelWarning;

  /// No description provided for @generalLogLevelError.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get generalLogLevelError;

  /// No description provided for @generalExportTodayLog.
  ///
  /// In en, this message translates to:
  /// **'Export Today\'s Log'**
  String get generalExportTodayLog;

  /// No description provided for @generalExportTodayLogDesc.
  ///
  /// In en, this message translates to:
  /// **'Share or save today\'s log file for bug reports'**
  String get generalExportTodayLogDesc;

  /// No description provided for @generalExportLogEmpty.
  ///
  /// In en, this message translates to:
  /// **'No log file yet. Enable logging, reproduce the issue, then export'**
  String get generalExportLogEmpty;

  /// No description provided for @generalExportLogFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to export log'**
  String get generalExportLogFailed;

  /// No description provided for @generalExportLogSaved.
  ///
  /// In en, this message translates to:
  /// **'Log saved to {path}'**
  String generalExportLogSaved(String path);

  /// No description provided for @generalReportIssue.
  ///
  /// In en, this message translates to:
  /// **'Report an Issue'**
  String get generalReportIssue;

  /// No description provided for @generalReportIssueDesc.
  ///
  /// In en, this message translates to:
  /// **'Copy system specs and open the GitHub bug form'**
  String get generalReportIssueDesc;

  /// No description provided for @generalHapticFeedback.
  ///
  /// In en, this message translates to:
  /// **'Haptic Feedback'**
  String get generalHapticFeedback;

  /// No description provided for @generalHapticFeedbackDesc.
  ///
  /// In en, this message translates to:
  /// **'Vibration feedback for taps and interactions'**
  String get generalHapticFeedbackDesc;

  /// No description provided for @generalCacheAutoCleanup.
  ///
  /// In en, this message translates to:
  /// **'Auto Cleanup Cache'**
  String get generalCacheAutoCleanup;

  /// No description provided for @generalCacheAutoCleanupDesc.
  ///
  /// In en, this message translates to:
  /// **'Clean up WebView and thumbnail caches on app startup'**
  String get generalCacheAutoCleanupDesc;

  /// No description provided for @generalAutoCheckUpdate.
  ///
  /// In en, this message translates to:
  /// **'Check for Updates on Startup'**
  String get generalAutoCheckUpdate;

  /// No description provided for @generalAutoCheckUpdateDesc.
  ///
  /// In en, this message translates to:
  /// **'Automatically check for new versions when the app launches'**
  String get generalAutoCheckUpdateDesc;

  /// No description provided for @updateNewVersionFound.
  ///
  /// In en, this message translates to:
  /// **'New Version Available'**
  String get updateNewVersionFound;

  /// No description provided for @updateViewFullChangelog.
  ///
  /// In en, this message translates to:
  /// **'View Full Changelog'**
  String get updateViewFullChangelog;

  /// No description provided for @updateNow.
  ///
  /// In en, this message translates to:
  /// **'Update Now'**
  String get updateNow;

  /// No description provided for @updateIgnoreVersion.
  ///
  /// In en, this message translates to:
  /// **'Ignore This Version'**
  String get updateIgnoreVersion;

  /// No description provided for @updateLater.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get updateLater;

  /// No description provided for @updateOpenReleasePage.
  ///
  /// In en, this message translates to:
  /// **'Open Release Page'**
  String get updateOpenReleasePage;

  /// No description provided for @updateUpToDate.
  ///
  /// In en, this message translates to:
  /// **'You\'re up to date'**
  String get updateUpToDate;

  /// No description provided for @updateCheckFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to check for updates'**
  String get updateCheckFailed;

  /// No description provided for @updateDownloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading update'**
  String get updateDownloading;

  /// No description provided for @updateDownloadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to download update'**
  String get updateDownloadFailed;

  /// No description provided for @generalEnableHttp2.
  ///
  /// In en, this message translates to:
  /// **'HTTP/2'**
  String get generalEnableHttp2;

  /// No description provided for @generalEnableHttp2Desc.
  ///
  /// In en, this message translates to:
  /// **'Multiplexes concurrent API requests over a single connection, reducing overhead for parallel tasks like translation'**
  String get generalEnableHttp2Desc;

  /// No description provided for @onboardingWelcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to OtterPad'**
  String get onboardingWelcomeTitle;

  /// No description provided for @onboardingWelcomeBody.
  ///
  /// In en, this message translates to:
  /// **'Let\'s set up a few things to get started. You can always change these later in Settings'**
  String get onboardingWelcomeBody;

  /// No description provided for @onboardingStart.
  ///
  /// In en, this message translates to:
  /// **'Start Setup'**
  String get onboardingStart;

  /// No description provided for @onboardingSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get onboardingSkip;

  /// No description provided for @onboardingOcrTitle.
  ///
  /// In en, this message translates to:
  /// **'Set Up Document OCR'**
  String get onboardingOcrTitle;

  /// No description provided for @onboardingOcrBody.
  ///
  /// In en, this message translates to:
  /// **'OtterPad uses PaddleOCR to extract text from PDF documents. You\'ll need an API token to get started'**
  String get onboardingOcrBody;

  /// No description provided for @onboardingOcrGuide.
  ///
  /// In en, this message translates to:
  /// **'Go to Settings'**
  String get onboardingOcrGuide;

  /// No description provided for @onboardingToolsHint.
  ///
  /// In en, this message translates to:
  /// **'Use this button to add PDF files and run OCR text extraction'**
  String get onboardingToolsHint;

  /// No description provided for @onboardingAiTitle.
  ///
  /// In en, this message translates to:
  /// **'Set Up AI Models'**
  String get onboardingAiTitle;

  /// No description provided for @onboardingAiBody.
  ///
  /// In en, this message translates to:
  /// **'Configure AI models to unlock document chat, translation, and more. You can skip this and set up later'**
  String get onboardingAiBody;

  /// No description provided for @onboardingAiGuide.
  ///
  /// In en, this message translates to:
  /// **'Set Up Models'**
  String get onboardingAiGuide;

  /// No description provided for @onboardingExpertHint.
  ///
  /// In en, this message translates to:
  /// **'Configure a multimodal model for in-document chat and OCR proofreading'**
  String get onboardingExpertHint;

  /// No description provided for @onboardingFastHint.
  ///
  /// In en, this message translates to:
  /// **'Configure a fast model for translation, quick Q&A, and title renaming'**
  String get onboardingFastHint;

  /// No description provided for @onboardingImageGenHint.
  ///
  /// In en, this message translates to:
  /// **'Configure an image generation model for generating document summary images'**
  String get onboardingImageGenHint;

  /// No description provided for @onboardingNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get onboardingNext;

  /// No description provided for @onboardingFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get onboardingFinish;

  /// No description provided for @onboardingGotIt.
  ///
  /// In en, this message translates to:
  /// **'Got It'**
  String get onboardingGotIt;

  /// No description provided for @emptyLibraryTitle.
  ///
  /// In en, this message translates to:
  /// **'Your library is empty'**
  String get emptyLibraryTitle;

  /// No description provided for @emptyLibraryBody.
  ///
  /// In en, this message translates to:
  /// **'Set up OCR and AI models, then add your first PDF to start reading'**
  String get emptyLibraryBody;

  /// No description provided for @emptyLibraryAction.
  ///
  /// In en, this message translates to:
  /// **'Initial Setup'**
  String get emptyLibraryAction;

  /// No description provided for @emptyLibraryDropHint.
  ///
  /// In en, this message translates to:
  /// **'You can also drop PDF files here to import'**
  String get emptyLibraryDropHint;

  /// No description provided for @dropPdfToImport.
  ///
  /// In en, this message translates to:
  /// **'Drop PDF files to import'**
  String get dropPdfToImport;

  /// No description provided for @dropPdfOnly.
  ///
  /// In en, this message translates to:
  /// **'Only PDF files can be imported'**
  String get dropPdfOnly;

  /// No description provided for @mineruModel.
  ///
  /// In en, this message translates to:
  /// **'Parsing model'**
  String get mineruModel;

  /// No description provided for @mineruModelHelp.
  ///
  /// In en, this message translates to:
  /// **'VLM parsing is currently enabled; Pipeline is temporarily unavailable.'**
  String get mineruModelHelp;

  /// No description provided for @mineruModelVlm.
  ///
  /// In en, this message translates to:
  /// **'VLM'**
  String get mineruModelVlm;

  /// No description provided for @paddleModel.
  ///
  /// In en, this message translates to:
  /// **'Recognition model'**
  String get paddleModel;

  /// No description provided for @paddleModelHelp.
  ///
  /// In en, this message translates to:
  /// **'PaddleOCR-VL 1.8 recognizes heading levels, code and formulas more accurately. While the cloud service doesn\'t offer 1.8 yet, extraction automatically uses 1.6.'**
  String get paddleModelHelp;

  /// No description provided for @paddleModelV18Desc.
  ///
  /// In en, this message translates to:
  /// **'Finer heading levels; uses 1.6 if the cloud lacks it'**
  String get paddleModelV18Desc;

  /// No description provided for @paddleModelV16Desc.
  ///
  /// In en, this message translates to:
  /// **'Previous model'**
  String get paddleModelV16Desc;

  /// No description provided for @layoutDeformCorrection.
  ///
  /// In en, this message translates to:
  /// **'Layout Deformation Correction'**
  String get layoutDeformCorrection;

  /// No description provided for @ocrLayoutDeformDesc.
  ///
  /// In en, this message translates to:
  /// **'Straighten skewed or warped layout regions before recognition (PaddleOCR-VL 1.8 only)'**
  String get ocrLayoutDeformDesc;

  /// No description provided for @mineruExtraFormats.
  ///
  /// In en, this message translates to:
  /// **'Additional export formats'**
  String get mineruExtraFormats;

  /// No description provided for @mineruExtraFormatsHelp.
  ///
  /// In en, this message translates to:
  /// **'Markdown and JSON are always generated. Additional formats are retained in mineru.exports.zip in the document folder.'**
  String get mineruExtraFormatsHelp;

  /// No description provided for @mineruLangChServer.
  ///
  /// In en, this message translates to:
  /// **'Traditional and handwritten'**
  String get mineruLangChServer;

  /// No description provided for @mineruLangJapan.
  ///
  /// In en, this message translates to:
  /// **'Japanese'**
  String get mineruLangJapan;

  /// No description provided for @mineruLangKorean.
  ///
  /// In en, this message translates to:
  /// **'Korean'**
  String get mineruLangKorean;

  /// No description provided for @mineruLangChineseCht.
  ///
  /// In en, this message translates to:
  /// **'Traditional Chinese'**
  String get mineruLangChineseCht;

  /// No description provided for @mineruLangTa.
  ///
  /// In en, this message translates to:
  /// **'Tamil'**
  String get mineruLangTa;

  /// No description provided for @mineruLangTe.
  ///
  /// In en, this message translates to:
  /// **'Telugu'**
  String get mineruLangTe;

  /// No description provided for @mineruLangKa.
  ///
  /// In en, this message translates to:
  /// **'Kannada'**
  String get mineruLangKa;

  /// No description provided for @mineruLangEl.
  ///
  /// In en, this message translates to:
  /// **'Greek'**
  String get mineruLangEl;

  /// No description provided for @mineruLangTh.
  ///
  /// In en, this message translates to:
  /// **'Thai'**
  String get mineruLangTh;

  /// No description provided for @mineruLangLatin.
  ///
  /// In en, this message translates to:
  /// **'Latin scripts'**
  String get mineruLangLatin;

  /// No description provided for @mineruLangArabic.
  ///
  /// In en, this message translates to:
  /// **'Arabic scripts'**
  String get mineruLangArabic;

  /// No description provided for @mineruLangCyrillic.
  ///
  /// In en, this message translates to:
  /// **'Cyrillic scripts'**
  String get mineruLangCyrillic;

  /// No description provided for @mineruLangEastSlavic.
  ///
  /// In en, this message translates to:
  /// **'East Slavic'**
  String get mineruLangEastSlavic;

  /// No description provided for @mineruLangDevanagari.
  ///
  /// In en, this message translates to:
  /// **'Devanagari scripts'**
  String get mineruLangDevanagari;

  /// No description provided for @reformatSourceChoice.
  ///
  /// In en, this message translates to:
  /// **'Choose reformatting source'**
  String get reformatSourceChoice;

  /// No description provided for @reformatSourceChoiceHelp.
  ///
  /// In en, this message translates to:
  /// **'Choose the OCR result to use for text and figures.'**
  String get reformatSourceChoiceHelp;

  /// No description provided for @extractProviderChoiceHelp.
  ///
  /// In en, this message translates to:
  /// **'Choose the OCR provider for this extraction. Its parsing settings apply; your default provider stays unchanged.'**
  String get extractProviderChoiceHelp;

  /// No description provided for @mineruProgressRequestingUpload.
  ///
  /// In en, this message translates to:
  /// **'Requesting upload'**
  String get mineruProgressRequestingUpload;

  /// No description provided for @mineruProgressUploading.
  ///
  /// In en, this message translates to:
  /// **'Uploading'**
  String get mineruProgressUploading;

  /// No description provided for @mineruProgressQueued.
  ///
  /// In en, this message translates to:
  /// **'Queued'**
  String get mineruProgressQueued;

  /// No description provided for @mineruProgressParsing.
  ///
  /// In en, this message translates to:
  /// **'Parsing'**
  String get mineruProgressParsing;

  /// No description provided for @mineruProgressConverting.
  ///
  /// In en, this message translates to:
  /// **'Converting format'**
  String get mineruProgressConverting;

  /// No description provided for @mineruProgressDownloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading result'**
  String get mineruProgressDownloading;

  /// No description provided for @mineruErrInvalidParams.
  ///
  /// In en, this message translates to:
  /// **'Invalid parameter: {msg}'**
  String mineruErrInvalidParams(String msg);

  /// No description provided for @mineruErrUnsupportedFormat.
  ///
  /// In en, this message translates to:
  /// **'Unsupported file format'**
  String get mineruErrUnsupportedFormat;

  /// No description provided for @mineruErrFileUnreadable.
  ///
  /// In en, this message translates to:
  /// **'File is unreadable or empty'**
  String get mineruErrFileUnreadable;

  /// No description provided for @mineruErrFileTooLarge.
  ///
  /// In en, this message translates to:
  /// **'File exceeds the 200MB size limit'**
  String get mineruErrFileTooLarge;

  /// No description provided for @mineruErrTooManyPages.
  ///
  /// In en, this message translates to:
  /// **'File exceeds the 200-page limit'**
  String get mineruErrTooManyPages;

  /// No description provided for @mineruErrFileTimeout.
  ///
  /// In en, this message translates to:
  /// **'Timed out reading the file'**
  String get mineruErrFileTimeout;

  /// No description provided for @mineruErrParseFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to parse the document'**
  String get mineruErrParseFailed;

  /// No description provided for @mineruErrConvertFailed.
  ///
  /// In en, this message translates to:
  /// **'File / format conversion failed'**
  String get mineruErrConvertFailed;

  /// No description provided for @mineruErrQuotaExhausted.
  ///
  /// In en, this message translates to:
  /// **'Daily parsing quota is used up. Try again tomorrow.'**
  String get mineruErrQuotaExhausted;

  /// No description provided for @mineruErrUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown error ({code})'**
  String mineruErrUnknown(String code);

  /// No description provided for @mineruErrTokenInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid API token (A0202)'**
  String get mineruErrTokenInvalid;

  /// No description provided for @mineruErrTokenExpired.
  ///
  /// In en, this message translates to:
  /// **'API token expired (A0211)'**
  String get mineruErrTokenExpired;

  /// No description provided for @mineruErrRequestRejected.
  ///
  /// In en, this message translates to:
  /// **'Request rejected ({code}): {msg}'**
  String mineruErrRequestRejected(String code, String msg);

  /// No description provided for @mineruErrRequestUploadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to request the upload URL: {detail}'**
  String mineruErrRequestUploadFailed(String detail);

  /// No description provided for @mineruErrMissingFileUrls.
  ///
  /// In en, this message translates to:
  /// **'Upload response is missing batch_id / file_urls'**
  String get mineruErrMissingFileUrls;

  /// No description provided for @mineruErrUploadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to upload {file}: {detail}'**
  String mineruErrUploadFailed(String file, String detail);

  /// No description provided for @mineruErrPollFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to query the result: {detail}'**
  String mineruErrPollFailed(String detail);

  /// No description provided for @mineruErrDownloadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to download the result: {detail}'**
  String mineruErrDownloadFailed(String detail);

  /// No description provided for @mineruErrMissingResultUrl.
  ///
  /// In en, this message translates to:
  /// **'The task finished but returned no result URL'**
  String get mineruErrMissingResultUrl;

  /// No description provided for @mineruErrTaskFailed.
  ///
  /// In en, this message translates to:
  /// **'Parsing failed'**
  String get mineruErrTaskFailed;

  /// No description provided for @mineruErrChunkFailed.
  ///
  /// In en, this message translates to:
  /// **'Pages {range} failed to parse: {message}'**
  String mineruErrChunkFailed(String range, String message);

  /// No description provided for @mineruErrSaveResultFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to save the result: {detail}'**
  String mineruErrSaveResultFailed(String detail);

  /// No description provided for @mineruErrResultPackageIncomplete.
  ///
  /// In en, this message translates to:
  /// **'The MinerU result package is missing full.md or structured results'**
  String get mineruErrResultPackageIncomplete;

  /// No description provided for @zoteroLocalTitle.
  ///
  /// In en, this message translates to:
  /// **'Local Zotero'**
  String get zoteroLocalTitle;

  /// No description provided for @zoteroLocalEntryHint.
  ///
  /// In en, this message translates to:
  /// **'Import metadata and PDFs from Zotero on this computer'**
  String get zoteroLocalEntryHint;

  /// No description provided for @zoteroLocalHint.
  ///
  /// In en, this message translates to:
  /// **'Open Zotero and allow other applications to communicate with it in Advanced settings.'**
  String get zoteroLocalHint;

  /// No description provided for @zoteroLocalPort.
  ///
  /// In en, this message translates to:
  /// **'Connection port'**
  String get zoteroLocalPort;

  /// No description provided for @zoteroLocalConnect.
  ///
  /// In en, this message translates to:
  /// **'Read library'**
  String get zoteroLocalConnect;

  /// No description provided for @zoteroLocalInvalidPort.
  ///
  /// In en, this message translates to:
  /// **'Enter a port between 1 and 65535.'**
  String get zoteroLocalInvalidPort;

  /// No description provided for @zoteroLocalDirectory.
  ///
  /// In en, this message translates to:
  /// **'Choose Zotero data folder'**
  String get zoteroLocalDirectory;

  /// No description provided for @zoteroLocalDirectorySelected.
  ///
  /// In en, this message translates to:
  /// **'Change Zotero data folder'**
  String get zoteroLocalDirectorySelected;

  /// No description provided for @zoteroLocalDirectoryHint.
  ///
  /// In en, this message translates to:
  /// **'This Zotero version needs a data folder to identify the library. Choose the folder containing zotero.sqlite; choose again if you switch libraries.'**
  String get zoteroLocalDirectoryHint;

  /// No description provided for @zoteroLocalLoading.
  ///
  /// In en, this message translates to:
  /// **'Reading {fetched} / {total} items'**
  String zoteroLocalLoading(int fetched, int total);

  /// No description provided for @zoteroLocalSelection.
  ///
  /// In en, this message translates to:
  /// **'Selected {selected} of {total} documents'**
  String zoteroLocalSelection(int selected, int total);

  /// No description provided for @zoteroLocalEmpty.
  ///
  /// In en, this message translates to:
  /// **'No importable documents in the personal library.'**
  String get zoteroLocalEmpty;

  /// No description provided for @zoteroLocalMetadataOnly.
  ///
  /// In en, this message translates to:
  /// **'Metadata only'**
  String get zoteroLocalMetadataOnly;

  /// No description provided for @zoteroLocalChoosePdf.
  ///
  /// In en, this message translates to:
  /// **'Choose PDF'**
  String get zoteroLocalChoosePdf;

  /// No description provided for @zoteroLocalNoPdf.
  ///
  /// In en, this message translates to:
  /// **'No PDF attachment; metadata will still be imported.'**
  String get zoteroLocalNoPdf;

  /// No description provided for @zoteroLocalImport.
  ///
  /// In en, this message translates to:
  /// **'Import selected'**
  String get zoteroLocalImport;

  /// No description provided for @zoteroLocalUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Cannot connect to Zotero. Open Zotero and check the port.'**
  String get zoteroLocalUnavailable;

  /// No description provided for @zoteroLocalDisabled.
  ///
  /// In en, this message translates to:
  /// **'In Zotero Advanced settings, allow other applications on this computer to communicate with Zotero.'**
  String get zoteroLocalDisabled;

  /// No description provided for @zoteroLocalIncompatible.
  ///
  /// In en, this message translates to:
  /// **'This Zotero client does not support the required local interface. Update Zotero and try again.'**
  String get zoteroLocalIncompatible;

  /// No description provided for @zoteroLocalChanged.
  ///
  /// In en, this message translates to:
  /// **'The Zotero library changed while reading. Read the library again before importing.'**
  String get zoteroLocalChanged;

  /// No description provided for @zoteroLocalInvalidResponse.
  ///
  /// In en, this message translates to:
  /// **'Zotero returned an incomplete or unrecognized response. Read the library again.'**
  String get zoteroLocalInvalidResponse;

  /// No description provided for @zoteroLocalInvalidFile.
  ///
  /// In en, this message translates to:
  /// **'The attachment is not a local PDF file.'**
  String get zoteroLocalInvalidFile;

  /// No description provided for @zoteroLocalFailed.
  ///
  /// In en, this message translates to:
  /// **'Local Zotero import failed. Check the connection and folder access, then try again.'**
  String get zoteroLocalFailed;

  /// No description provided for @zoteroLocalStopped.
  ///
  /// In en, this message translates to:
  /// **'Import did not finish. Completed documents are kept; you can retry.'**
  String get zoteroLocalStopped;

  /// No description provided for @zoteroLocalResult.
  ///
  /// In en, this message translates to:
  /// **'Documents: {added} added, {updated} updated. PDFs: {copied} copied, {missing} unavailable locally, {kept} kept. {failed} documents failed.'**
  String zoteroLocalResult(
    int added,
    int updated,
    int copied,
    int missing,
    int kept,
    int failed,
  );

  /// No description provided for @readerFontSerif.
  ///
  /// In en, this message translates to:
  /// **'Serif'**
  String get readerFontSerif;

  /// No description provided for @readerFontSans.
  ///
  /// In en, this message translates to:
  /// **'Sans serif'**
  String get readerFontSans;

  /// No description provided for @readerWidthFluid.
  ///
  /// In en, this message translates to:
  /// **'Fit window'**
  String get readerWidthFluid;

  /// No description provided for @readerHorizontalMargin.
  ///
  /// In en, this message translates to:
  /// **'Horizontal margin'**
  String get readerHorizontalMargin;

  /// No description provided for @readerVerticalMargin.
  ///
  /// In en, this message translates to:
  /// **'Vertical margin'**
  String get readerVerticalMargin;

  /// No description provided for @readerReadingProgress.
  ///
  /// In en, this message translates to:
  /// **'Reading progress'**
  String get readerReadingProgress;

  /// No description provided for @readerTextAppearance.
  ///
  /// In en, this message translates to:
  /// **'Text & background'**
  String get readerTextAppearance;

  /// No description provided for @readerPageLayout.
  ///
  /// In en, this message translates to:
  /// **'Page layout'**
  String get readerPageLayout;

  /// No description provided for @readerReadingOptions.
  ///
  /// In en, this message translates to:
  /// **'Reading options'**
  String get readerReadingOptions;

  /// No description provided for @readerFontSizeHint.
  ///
  /// In en, this message translates to:
  /// **'Adjust the text size in the flowing reader.'**
  String get readerFontSizeHint;

  /// No description provided for @readerMarginHint.
  ///
  /// In en, this message translates to:
  /// **'Adjust the reading area margins. Shared between PDF and flowing views.'**
  String get readerMarginHint;

  /// No description provided for @readerAutoLayoutHint.
  ///
  /// In en, this message translates to:
  /// **'Read with continuous scrolling. On wide screens, bilingual text pairs paragraphs side by side; bilingual PDFs pair the same page. Layout adapts in narrow windows.'**
  String get readerAutoLayoutHint;

  /// No description provided for @restoreModeOverwrite.
  ///
  /// In en, this message translates to:
  /// **'Overwrite'**
  String get restoreModeOverwrite;

  /// No description provided for @restoreModeOverwriteDescription.
  ///
  /// In en, this message translates to:
  /// **'Replace local data with the backup'**
  String get restoreModeOverwriteDescription;

  /// No description provided for @restoreModeMerge.
  ///
  /// In en, this message translates to:
  /// **'Merge'**
  String get restoreModeMerge;

  /// No description provided for @restoreModeMergeDescription.
  ///
  /// In en, this message translates to:
  /// **'Keep local data and add missing content from the backup'**
  String get restoreModeMergeDescription;

  /// No description provided for @restoreScopeFull.
  ///
  /// In en, this message translates to:
  /// **'Full restore'**
  String get restoreScopeFull;

  /// No description provided for @restoreScopeFullDescription.
  ///
  /// In en, this message translates to:
  /// **'Restore the library and settings'**
  String get restoreScopeFullDescription;

  /// No description provided for @restoreScopeLibrary.
  ///
  /// In en, this message translates to:
  /// **'Library only'**
  String get restoreScopeLibrary;

  /// No description provided for @restoreScopeLibraryDescription.
  ///
  /// In en, this message translates to:
  /// **'Restore documents, collections, annotations and document files'**
  String get restoreScopeLibraryDescription;

  /// No description provided for @restoreScopeSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings only'**
  String get restoreScopeSettings;

  /// No description provided for @restoreScopeSettingsDescription.
  ///
  /// In en, this message translates to:
  /// **'Restore application settings'**
  String get restoreScopeSettingsDescription;

  /// No description provided for @historyToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get historyToday;

  /// No description provided for @historyYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get historyYesterday;

  /// No description provided for @historyThisWeek.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get historyThisWeek;

  /// No description provided for @historyThisMonth.
  ///
  /// In en, this message translates to:
  /// **'This month'**
  String get historyThisMonth;

  /// No description provided for @historyMonth.
  ///
  /// In en, this message translates to:
  /// **'{month}'**
  String historyMonth(DateTime month);

  /// No description provided for @libraryName.
  ///
  /// In en, this message translates to:
  /// **'OtterPad library'**
  String get libraryName;

  /// No description provided for @rebuildScanningFiles.
  ///
  /// In en, this message translates to:
  /// **'Scanning PDF files'**
  String get rebuildScanningFiles;

  /// No description provided for @rebuildCheckingFiles.
  ///
  /// In en, this message translates to:
  /// **'Checking file integrity'**
  String get rebuildCheckingFiles;

  /// No description provided for @rebuildExtractingMetadata.
  ///
  /// In en, this message translates to:
  /// **'Extracting PDF metadata'**
  String get rebuildExtractingMetadata;

  /// No description provided for @zoteroLocalConnection.
  ///
  /// In en, this message translates to:
  /// **'Connect to your local library'**
  String get zoteroLocalConnection;

  /// No description provided for @zoteroLocalDocuments.
  ///
  /// In en, this message translates to:
  /// **'Choose documents and PDFs'**
  String get zoteroLocalDocuments;

  /// No description provided for @zoteroLocalSelectionHint.
  ///
  /// In en, this message translates to:
  /// **'Fill in missing PDFs while keeping existing PDFs and manually edited metadata. Choose a PDF when an item has multiple attachments.'**
  String get zoteroLocalSelectionHint;

  /// No description provided for @webSearchSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Web search service'**
  String get webSearchSettingsTitle;

  /// No description provided for @webSearchSettingsDesc.
  ///
  /// In en, this message translates to:
  /// **'Native model search takes priority. When unavailable, use the selected service. API keys are saved separately and retained when switching.'**
  String get webSearchSettingsDesc;

  /// No description provided for @webSearchNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'Configure an API key for the selected web search service in AI settings'**
  String get webSearchNotConfigured;

  /// No description provided for @aiRequestRefused.
  ///
  /// In en, this message translates to:
  /// **'The model declined this request under its safety policy. Try rephrasing or switching to another model.'**
  String get aiRequestRefused;

  /// No description provided for @chatToggleKeyVisibility.
  ///
  /// In en, this message translates to:
  /// **'Show or hide API key'**
  String get chatToggleKeyVisibility;

  /// No description provided for @chatSelectModel.
  ///
  /// In en, this message translates to:
  /// **'Select model'**
  String get chatSelectModel;

  /// No description provided for @chatNoModels.
  ///
  /// In en, this message translates to:
  /// **'Add a chat model in AI settings first'**
  String get chatNoModels;

  /// No description provided for @chatFastTextOnly.
  ///
  /// In en, this message translates to:
  /// **'Fast models receive text only. Figures are omitted; document text and captions are kept'**
  String get chatFastTextOnly;

  /// No description provided for @chatModelTextOnly.
  ///
  /// In en, this message translates to:
  /// **'This model does not support images. Only document text and captions are sent'**
  String get chatModelTextOnly;

  /// No description provided for @chatProcess.
  ///
  /// In en, this message translates to:
  /// **'ReAct chain'**
  String get chatProcess;

  /// No description provided for @chatProcessRunning.
  ///
  /// In en, this message translates to:
  /// **'ReAct chain running'**
  String get chatProcessRunning;

  /// No description provided for @chatReasoning.
  ///
  /// In en, this message translates to:
  /// **'Thinking'**
  String get chatReasoning;

  /// No description provided for @chatStepRunning.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get chatStepRunning;

  /// No description provided for @chatStepCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get chatStepCompleted;

  /// No description provided for @chatStepFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get chatStepFailed;

  /// No description provided for @chatStepCancelled.
  ///
  /// In en, this message translates to:
  /// **'Stopped'**
  String get chatStepCancelled;

  /// No description provided for @chatStepDuration.
  ///
  /// In en, this message translates to:
  /// **'{seconds}s'**
  String chatStepDuration(int seconds);

  /// No description provided for @chatImageUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Image unavailable'**
  String get chatImageUnavailable;

  /// No description provided for @chatPreviewFigure.
  ///
  /// In en, this message translates to:
  /// **'View image and caption'**
  String get chatPreviewFigure;

  /// No description provided for @chatReadLink.
  ///
  /// In en, this message translates to:
  /// **'Read link'**
  String get chatReadLink;

  /// No description provided for @chatExpandQuote.
  ///
  /// In en, this message translates to:
  /// **'Expand quote'**
  String get chatExpandQuote;

  /// No description provided for @chatCollapseQuote.
  ///
  /// In en, this message translates to:
  /// **'Collapse quote'**
  String get chatCollapseQuote;

  /// No description provided for @chatSourceNotFound.
  ///
  /// In en, this message translates to:
  /// **'The quoted source could not be found. The document may have changed'**
  String get chatSourceNotFound;

  /// No description provided for @metadataCertificateFailed.
  ///
  /// In en, this message translates to:
  /// **'Cannot verify the metadata service TLS certificate. Check system trust and proxy settings'**
  String get metadataCertificateFailed;

  /// No description provided for @metadataProxyFailed.
  ///
  /// In en, this message translates to:
  /// **'Proxy connection or authentication failed. Check proxy and network settings'**
  String get metadataProxyFailed;

  /// No description provided for @metadataRequestTimedOut.
  ///
  /// In en, this message translates to:
  /// **'Metadata request timed out. Please try again later'**
  String get metadataRequestTimedOut;

  /// No description provided for @metadataNotFound.
  ///
  /// In en, this message translates to:
  /// **'No matching document metadata found'**
  String get metadataNotFound;

  /// No description provided for @metadataConnectionFailed.
  ///
  /// In en, this message translates to:
  /// **'Cannot connect to the metadata service. Check your network'**
  String get metadataConnectionFailed;

  /// No description provided for @tableCopyTsv.
  ///
  /// In en, this message translates to:
  /// **'Copy for spreadsheet (TSV)'**
  String get tableCopyTsv;

  /// No description provided for @tableCopyMarkdown.
  ///
  /// In en, this message translates to:
  /// **'Copy Markdown'**
  String get tableCopyMarkdown;

  /// No description provided for @tableFlattenNote.
  ///
  /// In en, this message translates to:
  /// **'TSV and Markdown flatten merged cells; text appears only in the first cell.'**
  String get tableFlattenNote;

  /// No description provided for @tableSourcePages.
  ///
  /// In en, this message translates to:
  /// **'Source pages: {pages}'**
  String tableSourcePages(String pages);

  /// No description provided for @figureFallback.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, table{Table} chart{Chart} other{Figure}} · Page {page}'**
  String figureFallback(String kind, int page);

  /// No description provided for @figureDataLayer.
  ///
  /// In en, this message translates to:
  /// **'Parsed overlay'**
  String get figureDataLayer;

  /// No description provided for @figureDataSource.
  ///
  /// In en, this message translates to:
  /// **'From the document’s extraction JSON · No AI request'**
  String get figureDataSource;

  /// No description provided for @figureDataUnavailable.
  ///
  /// In en, this message translates to:
  /// **'No parsed table or chart content is available for this image. The original remains available.'**
  String get figureDataUnavailable;

  /// No description provided for @figureDataLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not read the extraction JSON. You can still view and export the original.'**
  String get figureDataLoadFailed;

  /// No description provided for @figureDataStale.
  ///
  /// In en, this message translates to:
  /// **'The extraction JSON no longer matches this image’s source version. Re-extract the figures before viewing parsed data.'**
  String get figureDataStale;

  /// No description provided for @figureDataIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Some source blocks have no usable data. This overlay and its exports contain only the available parts.'**
  String get figureDataIncomplete;

  /// No description provided for @figureFitImage.
  ///
  /// In en, this message translates to:
  /// **'Fit image'**
  String get figureFitImage;

  /// No description provided for @figureOverlayOpacity.
  ///
  /// In en, this message translates to:
  /// **'Overlay opacity'**
  String get figureOverlayOpacity;

  /// No description provided for @figureCopyCaption.
  ///
  /// In en, this message translates to:
  /// **'Copy caption'**
  String get figureCopyCaption;

  /// No description provided for @figureExport.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get figureExport;

  /// No description provided for @figureExportHtml.
  ///
  /// In en, this message translates to:
  /// **'Table data (.html)'**
  String get figureExportHtml;

  /// No description provided for @figureExportTsv.
  ///
  /// In en, this message translates to:
  /// **'Spreadsheet data (.tsv)'**
  String get figureExportTsv;

  /// No description provided for @figureExportMarkdown.
  ///
  /// In en, this message translates to:
  /// **'Table data (.md)'**
  String get figureExportMarkdown;

  /// No description provided for @figurePrevious.
  ///
  /// In en, this message translates to:
  /// **'Previous figure'**
  String get figurePrevious;

  /// No description provided for @figureNext.
  ///
  /// In en, this message translates to:
  /// **'Next figure'**
  String get figureNext;

  /// No description provided for @figureCaption.
  ///
  /// In en, this message translates to:
  /// **'Caption'**
  String get figureCaption;

  /// No description provided for @figureHideCaption.
  ///
  /// In en, this message translates to:
  /// **'Collapse caption'**
  String get figureHideCaption;

  /// No description provided for @figureShowCaption.
  ///
  /// In en, this message translates to:
  /// **'Expand caption'**
  String get figureShowCaption;

  /// No description provided for @websiteTitle.
  ///
  /// In en, this message translates to:
  /// **'OtterPad · A little closer to the paper'**
  String get websiteTitle;

  /// No description provided for @websiteDocsTitle.
  ///
  /// In en, this message translates to:
  /// **'Getting started · OtterPad guide'**
  String get websiteDocsTitle;

  /// No description provided for @websiteDescription.
  ///
  /// In en, this message translates to:
  /// **'Read and manage academic papers on mobile and desktop. PDF reflow, bilingual reading, figure extraction, and full-text AI chat.'**
  String get websiteDescription;

  /// No description provided for @websiteSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip to content'**
  String get websiteSkip;

  /// No description provided for @websiteNavigation.
  ///
  /// In en, this message translates to:
  /// **'Main navigation'**
  String get websiteNavigation;

  /// No description provided for @websiteFeatures.
  ///
  /// In en, this message translates to:
  /// **'Features'**
  String get websiteFeatures;

  /// No description provided for @websiteGuide.
  ///
  /// In en, this message translates to:
  /// **'Docs'**
  String get websiteGuide;

  /// No description provided for @websiteDownload.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get websiteDownload;

  /// No description provided for @websiteDownloadApp.
  ///
  /// In en, this message translates to:
  /// **'Download OtterPad'**
  String get websiteDownloadApp;

  /// No description provided for @websiteGetStarted.
  ///
  /// In en, this message translates to:
  /// **'Getting started'**
  String get websiteGetStarted;

  /// No description provided for @websiteResources.
  ///
  /// In en, this message translates to:
  /// **'Resources'**
  String get websiteResources;

  /// No description provided for @websiteFooterDescription.
  ///
  /// In en, this message translates to:
  /// **'Made for reading papers, on your phone and at your desk.'**
  String get websiteFooterDescription;

  /// No description provided for @websiteReleases.
  ///
  /// In en, this message translates to:
  /// **'Releases'**
  String get websiteReleases;

  /// No description provided for @websiteFeedback.
  ///
  /// In en, this message translates to:
  /// **'Report an issue'**
  String get websiteFeedback;

  /// No description provided for @websiteOpenSource.
  ///
  /// In en, this message translates to:
  /// **'Open source'**
  String get websiteOpenSource;

  /// No description provided for @websiteEyebrow.
  ///
  /// In en, this message translates to:
  /// **'A home for your academic reading'**
  String get websiteEyebrow;

  /// No description provided for @websiteHeroFirst.
  ///
  /// In en, this message translates to:
  /// **'A little closer'**
  String get websiteHeroFirst;

  /// No description provided for @websiteHeroSecond.
  ///
  /// In en, this message translates to:
  /// **'to the paper.'**
  String get websiteHeroSecond;

  /// No description provided for @websiteHeroDescription.
  ///
  /// In en, this message translates to:
  /// **'Turn a dense PDF into a paper you can settle into. Reflow, translation, figures, and answers, together in one reading space.'**
  String get websiteHeroDescription;

  /// No description provided for @websitePreview.
  ///
  /// In en, this message translates to:
  /// **'Reading interface preview'**
  String get websitePreview;

  /// No description provided for @websiteBilingual.
  ///
  /// In en, this message translates to:
  /// **'Bilingual reflow'**
  String get websiteBilingual;

  /// No description provided for @websitePdf.
  ///
  /// In en, this message translates to:
  /// **'Side-by-side PDF'**
  String get websitePdf;

  /// No description provided for @websiteLibrary.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get websiteLibrary;

  /// No description provided for @websiteDesktopPreview.
  ///
  /// In en, this message translates to:
  /// **'Desktop · Theme preview'**
  String get websiteDesktopPreview;

  /// No description provided for @websiteReadingAlt.
  ///
  /// In en, this message translates to:
  /// **'OtterPad desktop reader with the original text, Chinese translation, and a figure in context'**
  String get websiteReadingAlt;

  /// No description provided for @websitePdfAlt.
  ///
  /// In en, this message translates to:
  /// **'Original and translated PDF pages side by side in OtterPad'**
  String get websitePdfAlt;

  /// No description provided for @websiteLibraryAlt.
  ///
  /// In en, this message translates to:
  /// **'Paper covers, journal information, and reading progress in the OtterPad library'**
  String get websiteLibraryAlt;

  /// No description provided for @websiteReadingCaption.
  ///
  /// In en, this message translates to:
  /// **'Original and translation side by side. Figures stay in context.'**
  String get websiteReadingCaption;

  /// No description provided for @websitePdfCaption.
  ///
  /// In en, this message translates to:
  /// **'Keep the original PDF layout while reading its translation.'**
  String get websitePdfCaption;

  /// No description provided for @websiteLibraryCaption.
  ///
  /// In en, this message translates to:
  /// **'Covers, journals, and reading progress help you find your next paper.'**
  String get websiteLibraryCaption;

  /// No description provided for @websiteReadingGuide.
  ///
  /// In en, this message translates to:
  /// **'Reading guide'**
  String get websiteReadingGuide;

  /// No description provided for @websiteLibraryGuide.
  ///
  /// In en, this message translates to:
  /// **'Explore the library'**
  String get websiteLibraryGuide;

  /// No description provided for @websiteSummaryRead.
  ///
  /// In en, this message translates to:
  /// **'Read comfortably'**
  String get websiteSummaryRead;

  /// No description provided for @websiteSummaryReadBody.
  ///
  /// In en, this message translates to:
  /// **'Reflow complex layouts, compare translations, and set the type and theme to suit you.'**
  String get websiteSummaryReadBody;

  /// No description provided for @websiteSummaryUnderstand.
  ///
  /// In en, this message translates to:
  /// **'Stay with the paper'**
  String get websiteSummaryUnderstand;

  /// No description provided for @websiteSummaryUnderstandBody.
  ///
  /// In en, this message translates to:
  /// **'Open a figure and ask questions with the full text in context. Return to the source to check.'**
  String get websiteSummaryUnderstandBody;

  /// No description provided for @websiteSummaryOrganize.
  ///
  /// In en, this message translates to:
  /// **'Keep things together'**
  String get websiteSummaryOrganize;

  /// No description provided for @websiteSummaryOrganizeBody.
  ///
  /// In en, this message translates to:
  /// **'Search, organize, sync with Zotero, and back up the papers you want to keep.'**
  String get websiteSummaryOrganizeBody;

  /// No description provided for @websiteReadingLabel.
  ///
  /// In en, this message translates to:
  /// **'Reading & understanding'**
  String get websiteReadingLabel;

  /// No description provided for @websiteMobileTitle.
  ///
  /// In en, this message translates to:
  /// **'A whole paper. A smaller screen.'**
  String get websiteMobileTitle;

  /// No description provided for @websiteMobileBody.
  ///
  /// In en, this message translates to:
  /// **'From a two-column PDF to a continuous page. Keep the figures, translation, and questions close to what you are reading.'**
  String get websiteMobileBody;

  /// No description provided for @websiteMobileReadingAlt.
  ///
  /// In en, this message translates to:
  /// **'Bilingual reflow on mobile with original paragraphs and their translations'**
  String get websiteMobileReadingAlt;

  /// No description provided for @websiteMobileFiguresAlt.
  ///
  /// In en, this message translates to:
  /// **'Extracted paper figures available to open individually on mobile'**
  String get websiteMobileFiguresAlt;

  /// No description provided for @websiteReflow.
  ///
  /// In en, this message translates to:
  /// **'Reflow for smaller screens'**
  String get websiteReflow;

  /// No description provided for @websiteReflowBody.
  ///
  /// In en, this message translates to:
  /// **'Use PaddleOCR or MinerU to turn paragraphs, formulas, and figures into a continuous reading view.'**
  String get websiteReflowBody;

  /// No description provided for @websiteFigures.
  ///
  /// In en, this message translates to:
  /// **'Figures & tables'**
  String get websiteFigures;

  /// No description provided for @websiteFiguresBody.
  ///
  /// In en, this message translates to:
  /// **'Open, zoom, copy, and share extracted figures. See the details, then return to the text.'**
  String get websiteFiguresBody;

  /// No description provided for @websiteChat.
  ///
  /// In en, this message translates to:
  /// **'Full-text AI chat'**
  String get websiteChat;

  /// No description provided for @websiteScreenshotNote.
  ///
  /// In en, this message translates to:
  /// **'Based on actual app screenshots, with colors adapted to the website theme. The interface may vary by version.'**
  String get websiteScreenshotNote;

  /// No description provided for @websiteLibraryLabel.
  ///
  /// In en, this message translates to:
  /// **'Library & workflow'**
  String get websiteLibraryLabel;

  /// No description provided for @websiteWorkspaceTitle.
  ///
  /// In en, this message translates to:
  /// **'What you have read. What comes next.'**
  String get websiteWorkspaceTitle;

  /// No description provided for @websiteSearchTitle.
  ///
  /// In en, this message translates to:
  /// **'Find a paper. Keep it in order.'**
  String get websiteSearchTitle;

  /// No description provided for @websiteSearchBody.
  ///
  /// In en, this message translates to:
  /// **'Search across sources, resolve metadata, and organize your library with categories, tags, and AI file naming.'**
  String get websiteSearchBody;

  /// No description provided for @websiteZoteroTitle.
  ///
  /// In en, this message translates to:
  /// **'Connect your existing library'**
  String get websiteZoteroTitle;

  /// No description provided for @websiteZoteroBody.
  ///
  /// In en, this message translates to:
  /// **'Import a local Zotero library or use two-way sync to keep your existing workflow.'**
  String get websiteZoteroBody;

  /// No description provided for @websiteBackupTitle.
  ///
  /// In en, this message translates to:
  /// **'Back up to your own storage'**
  String get websiteBackupTitle;

  /// No description provided for @websiteBackupBody.
  ///
  /// In en, this message translates to:
  /// **'Connect S3 or WebDAV to back up and restore your data, with optional automatic backups.'**
  String get websiteBackupBody;

  /// No description provided for @websiteModelTitle.
  ///
  /// In en, this message translates to:
  /// **'Ask with the paper in context'**
  String get websiteModelTitle;

  /// No description provided for @websiteModelBody.
  ///
  /// In en, this message translates to:
  /// **'Ask about extracted text and figures, or translate a paragraph. Connect OpenAI, Anthropic, Google, or a compatible provider.'**
  String get websiteModelBody;

  /// No description provided for @websiteServiceNote.
  ///
  /// In en, this message translates to:
  /// **'Papers are stored locally. OCR, translation, and AI chat use your configured services. Sync and backups require separate setup.'**
  String get websiteServiceNote;

  /// No description provided for @websiteLearnMore.
  ///
  /// In en, this message translates to:
  /// **'Services & data'**
  String get websiteLearnMore;

  /// No description provided for @websiteDownloadTitle.
  ///
  /// In en, this message translates to:
  /// **'Start with your next paper.'**
  String get websiteDownloadTitle;

  /// No description provided for @websiteDownloadBody.
  ///
  /// In en, this message translates to:
  /// **'Choose the package for your device. Source code and release notes are available on GitHub.'**
  String get websiteDownloadBody;

  /// No description provided for @websiteViewDownloads.
  ///
  /// In en, this message translates to:
  /// **'View GitHub Releases'**
  String get websiteViewDownloads;

  /// No description provided for @websiteWindowsPackage.
  ///
  /// In en, this message translates to:
  /// **'x64 · Installer or portable ZIP'**
  String get websiteWindowsPackage;

  /// No description provided for @websiteMacNote.
  ///
  /// In en, this message translates to:
  /// **'The macOS build is for Apple silicon and is unsigned. Allow it in Privacy & Security on first launch. Linux is not supported yet.'**
  String get websiteMacNote;

  /// No description provided for @websiteInstallation.
  ///
  /// In en, this message translates to:
  /// **'Installation'**
  String get websiteInstallation;

  /// No description provided for @websiteOverview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get websiteOverview;

  /// No description provided for @websiteFirstPaper.
  ///
  /// In en, this message translates to:
  /// **'Your first paper'**
  String get websiteFirstPaper;

  /// No description provided for @websiteReadingAndTranslation.
  ///
  /// In en, this message translates to:
  /// **'Reading & translation'**
  String get websiteReadingAndTranslation;

  /// No description provided for @websiteSync.
  ///
  /// In en, this message translates to:
  /// **'Sync & backup'**
  String get websiteSync;

  /// No description provided for @websiteServices.
  ///
  /// In en, this message translates to:
  /// **'Services & data'**
  String get websiteServices;

  /// No description provided for @websiteViewSource.
  ///
  /// In en, this message translates to:
  /// **'View source'**
  String get websiteViewSource;

  /// No description provided for @websiteDocsIntro.
  ///
  /// In en, this message translates to:
  /// **'OtterPad is an open-source academic reader and library manager for Android, Windows, and macOS.'**
  String get websiteDocsIntro;

  /// No description provided for @websiteDocsIntroBody.
  ///
  /// In en, this message translates to:
  /// **'This guide starts with importing a PDF, then covers reflow, translation, figures, AI chat, and keeping your library in sync.'**
  String get websiteDocsIntroBody;

  /// No description provided for @websiteBeforeStart.
  ///
  /// In en, this message translates to:
  /// **'Before you begin'**
  String get websiteBeforeStart;

  /// No description provided for @websiteBeforeStartBody.
  ///
  /// In en, this message translates to:
  /// **'You can start by importing and reading a PDF. Reflow requires an OCR service; translation and chat require an AI provider and model. These are configured separately.'**
  String get websiteBeforeStartBody;

  /// No description provided for @websiteInstallBody.
  ///
  /// In en, this message translates to:
  /// **'Open GitHub Releases and choose the package for your device and architecture. You can back up your library in the app before upgrading.'**
  String get websiteInstallBody;

  /// No description provided for @websitePlatform.
  ///
  /// In en, this message translates to:
  /// **'Platform'**
  String get websitePlatform;

  /// No description provided for @websitePackage.
  ///
  /// In en, this message translates to:
  /// **'Package'**
  String get websitePackage;

  /// No description provided for @websiteAndroidInstall.
  ///
  /// In en, this message translates to:
  /// **'Choose arm64-v8a for modern devices, or armeabi-v7a for older 32-bit devices.'**
  String get websiteAndroidInstall;

  /// No description provided for @websiteStepImport.
  ///
  /// In en, this message translates to:
  /// **'Import a PDF'**
  String get websiteStepImport;

  /// No description provided for @websiteStepImportBody.
  ///
  /// In en, this message translates to:
  /// **'Use the import action in the library to select a local PDF, then open it. Start in PDF mode to read the original layout.'**
  String get websiteStepImportBody;

  /// No description provided for @websiteStepExtract.
  ///
  /// In en, this message translates to:
  /// **'Set up OCR and extract the content'**
  String get websiteStepExtract;

  /// No description provided for @websiteStepExtractBody.
  ///
  /// In en, this message translates to:
  /// **'In OCR settings, choose PaddleOCR or MinerU and enter the service token. Return to the paper and extract its content to use reflow and extracted figures.'**
  String get websiteStepExtractBody;

  /// No description provided for @websiteStepRead.
  ///
  /// In en, this message translates to:
  /// **'Choose how to read'**
  String get websiteStepRead;

  /// No description provided for @websiteStepReadBody.
  ///
  /// In en, this message translates to:
  /// **'Switch between the original PDF and reflow. To read a translation, add a provider and model in AI settings, then translate the paper and use bilingual view.'**
  String get websiteStepReadBody;

  /// No description provided for @websiteReadingDoc.
  ///
  /// In en, this message translates to:
  /// **'PDF mode preserves pages and layout. Reflow creates continuous paragraphs for smaller screens. On desktop, you can read the original and translation side by side.'**
  String get websiteReadingDoc;

  /// No description provided for @websiteTranslationTitle.
  ///
  /// In en, this message translates to:
  /// **'Paragraph translation & bilingual reading'**
  String get websiteTranslationTitle;

  /// No description provided for @websiteTranslationDoc.
  ///
  /// In en, this message translates to:
  /// **'Translation works paragraph by paragraph and protects formulas, code blocks, and citation markers. Completed translations are cached, and unfinished paragraphs can be retried.'**
  String get websiteTranslationDoc;

  /// No description provided for @websiteAppearanceDoc.
  ///
  /// In en, this message translates to:
  /// **'Adjust font size, typeface, and theme in reading appearance settings. Highlight text, add annotations, and navigate sections through the outline.'**
  String get websiteAppearanceDoc;

  /// No description provided for @websiteFiguresDoc.
  ///
  /// In en, this message translates to:
  /// **'After extraction, open images and tables from the figure list, zoom in, and use the available copy or share actions.'**
  String get websiteFiguresDoc;

  /// No description provided for @websiteFiguresDetail.
  ///
  /// In en, this message translates to:
  /// **'Extraction depends on the PDF and OCR service. Check the original page when verifying captions, values, or the relationship between a figure and its text.'**
  String get websiteFiguresDetail;

  /// No description provided for @websiteAiDoc.
  ///
  /// In en, this message translates to:
  /// **'Add OpenAI, Anthropic, Google, or a compatible provider in AI settings, configure the connection, and select a model. After extracting the paper, open chat in the reader to ask questions about it.'**
  String get websiteAiDoc;

  /// No description provided for @websiteAiTipTitle.
  ///
  /// In en, this message translates to:
  /// **'Start with a specific question'**
  String get websiteAiTipTitle;

  /// No description provided for @websiteAiTipBody.
  ///
  /// In en, this message translates to:
  /// **'Try “How did the authors set up the control group?” or “Which conclusion does Figure 2 support?” A specific question makes it easier to check the answer against the paper.'**
  String get websiteAiTipBody;

  /// No description provided for @websiteAiVerify.
  ///
  /// In en, this message translates to:
  /// **'Chat uses extracted text and figures as context, but model responses can still be wrong. Check the source before citing a conclusion.'**
  String get websiteAiVerify;

  /// No description provided for @websiteLibraryDoc.
  ///
  /// In en, this message translates to:
  /// **'Search and resolve metadata through DOI, PubMed, Crossref, Semantic Scholar, and other sources to fill in titles, authors, and journals.'**
  String get websiteLibraryDoc;

  /// No description provided for @websiteLibraryDetail.
  ///
  /// In en, this message translates to:
  /// **'Organize topics with categories and tags, and find papers by their covers and reading progress. With an AI provider configured, you can also use automatic file naming.'**
  String get websiteLibraryDetail;

  /// No description provided for @websiteZoteroDoc.
  ///
  /// In en, this message translates to:
  /// **'Configure a Zotero API key in data management to sync your library. You can also import from an existing local Zotero library.'**
  String get websiteZoteroDoc;

  /// No description provided for @websiteBackupDoc.
  ///
  /// In en, this message translates to:
  /// **'Choose S3 or WebDAV in data management, configure your storage, and run a backup or restore. Enable automatic backups if you want a regular schedule.'**
  String get websiteBackupDoc;

  /// No description provided for @websiteServicesIntro.
  ///
  /// In en, this message translates to:
  /// **'Different features use different data. External service calls depend on the features you use and the services you configure.'**
  String get websiteServicesIntro;

  /// No description provided for @websiteLocalFiles.
  ///
  /// In en, this message translates to:
  /// **'Local reading'**
  String get websiteLocalFiles;

  /// No description provided for @websiteLocalFilesBody.
  ///
  /// In en, this message translates to:
  /// **'Imported papers and generated reading content are stored on your device.'**
  String get websiteLocalFilesBody;

  /// No description provided for @websiteOcrService.
  ///
  /// In en, this message translates to:
  /// **'Document extraction sends the paper to your selected PaddleOCR or MinerU service.'**
  String get websiteOcrService;

  /// No description provided for @websiteAiServiceTitle.
  ///
  /// In en, this message translates to:
  /// **'Translation & chat'**
  String get websiteAiServiceTitle;

  /// No description provided for @websiteAiService.
  ///
  /// In en, this message translates to:
  /// **'Relevant text or figures are sent to your configured model provider. Availability, quotas, and costs depend on that provider.'**
  String get websiteAiService;

  /// No description provided for @websiteSyncService.
  ///
  /// In en, this message translates to:
  /// **'When enabled, data is transferred to your configured Zotero, S3, or WebDAV service.'**
  String get websiteSyncService;

  /// No description provided for @websiteNeedHelp.
  ///
  /// In en, this message translates to:
  /// **'Found an issue or something missing from this guide?'**
  String get websiteNeedHelp;

  /// No description provided for @websiteOnThisPage.
  ///
  /// In en, this message translates to:
  /// **'On this page'**
  String get websiteOnThisPage;

  /// No description provided for @websiteMobilePdfAlt.
  ///
  /// In en, this message translates to:
  /// **'Original PDF reading on mobile, preserving columns and figures'**
  String get websiteMobilePdfAlt;

  /// No description provided for @websiteOriginalPdf.
  ///
  /// In en, this message translates to:
  /// **'Return to the original'**
  String get websiteOriginalPdf;

  /// No description provided for @websiteOriginalPdfBody.
  ///
  /// In en, this message translates to:
  /// **'Keep the original pages and layout. Return to the PDF to check formulas, citations, or context.'**
  String get websiteOriginalPdfBody;

  /// No description provided for @taskFailed.
  ///
  /// In en, this message translates to:
  /// **'Task failed: {error}'**
  String taskFailed(String error);

  /// No description provided for @extractStageSubmitting.
  ///
  /// In en, this message translates to:
  /// **'Submitting task'**
  String get extractStageSubmitting;

  /// No description provided for @extractStageExtracting.
  ///
  /// In en, this message translates to:
  /// **'Extracting'**
  String get extractStageExtracting;

  /// No description provided for @translatingDocument.
  ///
  /// In en, this message translates to:
  /// **'Translating'**
  String get translatingDocument;

  /// No description provided for @autoBackupRunning.
  ///
  /// In en, this message translates to:
  /// **'Backing up automatically'**
  String get autoBackupRunning;

  /// No description provided for @autoBackupFailed.
  ///
  /// In en, this message translates to:
  /// **'Auto backup failed: {error}'**
  String autoBackupFailed(String error);

  /// No description provided for @migratingData.
  ///
  /// In en, this message translates to:
  /// **'Migrating data {done}/{total}'**
  String migratingData(int done, int total);

  /// No description provided for @dataStartFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to open app data ({code})'**
  String dataStartFailed(String code);

  /// No description provided for @otterErrorInvalidArgument.
  ///
  /// In en, this message translates to:
  /// **'The request is invalid. Check the input and try again.'**
  String get otterErrorInvalidArgument;

  /// No description provided for @otterErrorInvalidData.
  ///
  /// In en, this message translates to:
  /// **'The data is damaged or in an unsupported format.'**
  String get otterErrorInvalidData;

  /// No description provided for @otterErrorIo.
  ///
  /// In en, this message translates to:
  /// **'Could not read or write local files.'**
  String get otterErrorIo;

  /// No description provided for @otterErrorDatabase.
  ///
  /// In en, this message translates to:
  /// **'The library database could not be updated.'**
  String get otterErrorDatabase;

  /// No description provided for @otterErrorConflict.
  ///
  /// In en, this message translates to:
  /// **'The data changed meanwhile. Please try again.'**
  String get otterErrorConflict;

  /// No description provided for @otterErrorUnsupportedDatabase.
  ///
  /// In en, this message translates to:
  /// **'This library was created by a newer version of OtterPad.'**
  String get otterErrorUnsupportedDatabase;

  /// No description provided for @otterErrorCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get otterErrorCancelled;

  /// No description provided for @otterErrorNetwork.
  ///
  /// In en, this message translates to:
  /// **'Network request failed. Check the connection and try again.'**
  String get otterErrorNetwork;

  /// No description provided for @otterErrorAuthentication.
  ///
  /// In en, this message translates to:
  /// **'Authentication failed. Check the API key or account.'**
  String get otterErrorAuthentication;

  /// No description provided for @otterErrorRateLimited.
  ///
  /// In en, this message translates to:
  /// **'Too many requests. Please wait and try again.'**
  String get otterErrorRateLimited;

  /// No description provided for @otterErrorQuotaExceeded.
  ///
  /// In en, this message translates to:
  /// **'The service quota is used up.'**
  String get otterErrorQuotaExceeded;

  /// No description provided for @otterErrorRemote.
  ///
  /// In en, this message translates to:
  /// **'The service returned an error.'**
  String get otterErrorRemote;

  /// No description provided for @otterErrorNotFound.
  ///
  /// In en, this message translates to:
  /// **'Not found'**
  String get otterErrorNotFound;

  /// No description provided for @otterErrorUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This operation is not supported.'**
  String get otterErrorUnsupported;

  /// No description provided for @otterErrorPdf.
  ///
  /// In en, this message translates to:
  /// **'The PDF could not be opened.'**
  String get otterErrorPdf;

  /// No description provided for @otterErrorLayoutOverflow.
  ///
  /// In en, this message translates to:
  /// **'The text does not fit in the available space.'**
  String get otterErrorLayoutOverflow;

  /// No description provided for @otterErrorRefused.
  ///
  /// In en, this message translates to:
  /// **'The model refused the request.'**
  String get otterErrorRefused;

  /// No description provided for @otterErrorIncompleteResponse.
  ///
  /// In en, this message translates to:
  /// **'The response was cut off. Please try again.'**
  String get otterErrorIncompleteResponse;

  /// No description provided for @otterErrorToolLimit.
  ///
  /// In en, this message translates to:
  /// **'The tool call limit was reached.'**
  String get otterErrorToolLimit;

  /// No description provided for @outlineContents.
  ///
  /// In en, this message translates to:
  /// **'Contents'**
  String get outlineContents;

  /// No description provided for @outlineContentsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No section headings found'**
  String get outlineContentsEmpty;

  /// No description provided for @outlineFigures.
  ///
  /// In en, this message translates to:
  /// **'Figures'**
  String get outlineFigures;

  /// No description provided for @outlineReferences.
  ///
  /// In en, this message translates to:
  /// **'References'**
  String get outlineReferences;

  /// No description provided for @graphicalSummary.
  ///
  /// In en, this message translates to:
  /// **'Graphical Summary'**
  String get graphicalSummary;

  /// No description provided for @backupCredentials.
  ///
  /// In en, this message translates to:
  /// **'Back up credentials'**
  String get backupCredentials;

  /// No description provided for @backupCredentialsOn.
  ///
  /// In en, this message translates to:
  /// **'Included, encrypted with your password'**
  String get backupCredentialsOn;

  /// No description provided for @backupCredentialsOff.
  ///
  /// In en, this message translates to:
  /// **'API keys and passwords are not included'**
  String get backupCredentialsOff;

  /// No description provided for @backupCredentialsMessage.
  ///
  /// In en, this message translates to:
  /// **'Backups will include API keys and passwords, encrypted with this password. You need it to restore them, and it cannot be recovered if forgotten.'**
  String get backupCredentialsMessage;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get confirmPassword;

  /// No description provided for @passwordMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordMismatch;

  /// No description provided for @passwordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Use at least {count} characters'**
  String passwordTooShort(int count);

  /// No description provided for @turnOff.
  ///
  /// In en, this message translates to:
  /// **'Turn off'**
  String get turnOff;

  /// No description provided for @restoreCredentialsTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore credentials'**
  String get restoreCredentialsTitle;

  /// No description provided for @restoreCredentialsMessage.
  ///
  /// In en, this message translates to:
  /// **'This backup includes encrypted API keys and passwords. Enter the password set when backing up to restore them as well.'**
  String get restoreCredentialsMessage;

  /// No description provided for @wrongPassword.
  ///
  /// In en, this message translates to:
  /// **'Incorrect password'**
  String get wrongPassword;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @themeStyle.
  ///
  /// In en, this message translates to:
  /// **'Theme style'**
  String get themeStyle;

  /// No description provided for @themeStylePaper.
  ///
  /// In en, this message translates to:
  /// **'Paper'**
  String get themeStylePaper;

  /// No description provided for @themeStyleVivid.
  ///
  /// In en, this message translates to:
  /// **'Vivid'**
  String get themeStyleVivid;

  /// No description provided for @themeStyleMist.
  ///
  /// In en, this message translates to:
  /// **'Mist'**
  String get themeStyleMist;

  /// No description provided for @themeStyleMoss.
  ///
  /// In en, this message translates to:
  /// **'Moss'**
  String get themeStyleMoss;

  /// No description provided for @themeStyleDusk.
  ///
  /// In en, this message translates to:
  /// **'Dusk'**
  String get themeStyleDusk;

  /// No description provided for @themeStyleGraphite.
  ///
  /// In en, this message translates to:
  /// **'Graphite'**
  String get themeStyleGraphite;

  /// No description provided for @themeStyleHint.
  ///
  /// In en, this message translates to:
  /// **'Style sets the tone of pages and text; theme color sets the accent.'**
  String get themeStyleHint;

  /// No description provided for @ambientBackdrop.
  ///
  /// In en, this message translates to:
  /// **'Ambient glow'**
  String get ambientBackdrop;

  /// No description provided for @ambientBackdropDesc.
  ///
  /// In en, this message translates to:
  /// **'A soft wash of your theme color behind the main pages'**
  String get ambientBackdropDesc;

  /// No description provided for @generalInterface.
  ///
  /// In en, this message translates to:
  /// **'Interface'**
  String get generalInterface;

  /// No description provided for @floatingBars.
  ///
  /// In en, this message translates to:
  /// **'Floating glass bars'**
  String get floatingBars;

  /// No description provided for @floatingBarsDesc.
  ///
  /// In en, this message translates to:
  /// **'Bottom bars float above the content as frosted glass'**
  String get floatingBarsDesc;

  /// No description provided for @chatEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'What would you like to know about this paper?'**
  String get chatEmptyTitle;

  /// No description provided for @chatStarterSummary.
  ///
  /// In en, this message translates to:
  /// **'Summarize the key contributions'**
  String get chatStarterSummary;

  /// No description provided for @chatStarterMethod.
  ///
  /// In en, this message translates to:
  /// **'Walk me through the method and setup'**
  String get chatStarterMethod;

  /// No description provided for @chatStarterLimits.
  ///
  /// In en, this message translates to:
  /// **'What are the limitations?'**
  String get chatStarterLimits;

  /// No description provided for @chatStarterPlain.
  ///
  /// In en, this message translates to:
  /// **'Explain the abstract in plain language'**
  String get chatStarterPlain;

  /// No description provided for @chatThinking.
  ///
  /// In en, this message translates to:
  /// **'Thinking'**
  String get chatThinking;

  /// No description provided for @aiIntentExplain.
  ///
  /// In en, this message translates to:
  /// **'Explain'**
  String get aiIntentExplain;

  /// No description provided for @aiIntentSimplify.
  ///
  /// In en, this message translates to:
  /// **'Simplify'**
  String get aiIntentSimplify;

  /// No description provided for @aiIntentExample.
  ///
  /// In en, this message translates to:
  /// **'Example'**
  String get aiIntentExample;

  /// No description provided for @aiIntentChallenge.
  ///
  /// In en, this message translates to:
  /// **'Challenge'**
  String get aiIntentChallenge;

  /// No description provided for @aiIntentFree.
  ///
  /// In en, this message translates to:
  /// **'Ask anything'**
  String get aiIntentFree;

  /// No description provided for @aiPromptExplain.
  ///
  /// In en, this message translates to:
  /// **'Explain what this passage means in context.'**
  String get aiPromptExplain;

  /// No description provided for @aiPromptSimplify.
  ///
  /// In en, this message translates to:
  /// **'Say this again in plain language.'**
  String get aiPromptSimplify;

  /// No description provided for @aiPromptExample.
  ///
  /// In en, this message translates to:
  /// **'Give me a concrete example of this.'**
  String get aiPromptExample;

  /// No description provided for @aiPromptChallenge.
  ///
  /// In en, this message translates to:
  /// **'What could be questioned in this argument?'**
  String get aiPromptChallenge;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hant':
            return AppLocalizationsZhHant();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
