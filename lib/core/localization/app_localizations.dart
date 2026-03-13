import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Advanced internationalization system
/// 
/// This provides comprehensive i18n support with:
/// - Multiple language support
/// - Dynamic language switching
/// - Pluralization support
/// - Context-aware translations
/// - RTL language support
/// - Fallback language support

/// Supported languages
enum AppLanguage {
  english('en', 'English', 'US'),
  spanish('es', 'Español', 'ES'),
  french('fr', 'Français', 'FR'),
  german('de', 'Deutsch', 'DE'),
  italian('it', 'Italiano', 'IT'),
  portuguese('pt', 'Português', 'BR'),
  chinese('zh', '中文', 'CN'),
  japanese('ja', '日本語', 'JP'),
  korean('ko', '한국어', 'KR'),
  arabic('ar', 'العربية', 'SA'),
  russian('ru', 'Русский', 'RU'),
  hindi('hi', 'हिन्दी', 'IN'),
  turkish('tr', 'Türkçe', 'TR'),
  dutch('nl', 'Nederlands', 'NL'),
  swedish('sv', 'Svenska', 'SE'),
  polish('pl', 'Polski', 'PL'),
  norwegian('no', 'Norsk', 'NO'),
  finnish('fi', 'Suomi', 'FI'),
  danish('da', 'Dansk', 'DK');

  const AppLanguage(this.code, this.name, this.countryCode);
  
  final String code;
  final String name;
  final String countryCode;

  /// Get localized language name
  String getLocalizedName(BuildContext context) {
    switch (this) {
      case AppLanguage.english:
        return 'English';
      case AppLanguage.spanish:
        return 'Español';
      case AppLanguage.french:
        return 'Français';
      case AppLanguage.german:
        return 'Deutsch';
      case AppLanguage.italian:
        return 'Italiano';
      case AppLanguage.portuguese:
        return 'Português';
      case AppLanguage.chinese:
        return '中文';
      case AppLanguage.japanese:
        return '日本語';
      case AppLanguage.korean:
        return '한국어';
      case AppLanguage.arabic:
        return 'العربية';
      case AppLanguage.russian:
        return 'Русский';
      case AppLanguage.hindi:
        return 'हिन्दी';
      case AppLanguage.turkish:
        return 'Türkçe';
      case AppLanguage.dutch:
        return 'Nederlands';
      case AppLanguage.swedish:
        return 'Svenska';
      case AppLanguage.polish:
        return 'Polski';
      case AppLanguage.norwegian:
        return 'Norsk';
      case AppLanguage.finnish:
        return 'Suomi';
      case AppLanguage.danish:
        return 'Dansk';
    }
  }

  /// Check if language is RTL
  bool get isRTL {
    const rtlLanguages = [
      AppLanguage.arabic,
      AppLanguage.hebrew,
    ];
    return rtlLanguages.contains(this);
  }

  /// Get text direction for this language
  TextDirection get textDirection => isRTL ? TextDirection.rtl : TextDirection.ltr;

  static AppLanguage fromCode(String code) {
    try {
      return AppLanguage.values.firstWhere((lang) => lang.code == code);
    } catch (e) {
      return AppLanguage.english; // Fallback to English
    }
  }
}

/// Extension for Hebrew language
extension AppLanguageExtension on AppLanguage {
  static const AppLanguage hebrew = AppLanguage('he', 'עברית', 'IL');
}

/// Localization service
class LocalizationService {
  static final LocalizationService _instance = LocalizationService._internal();
  
  factory LocalizationService() => _instance;
  
  LocalizationService._internal();

  AppLanguage _currentLanguage = AppLanguage.english;
  AppLanguage _fallbackLanguage = AppLanguage.english;
  final Map<String, Map<String, String>> _translations = {};
  final StreamController<AppLanguage> _languageController = StreamController.broadcast();
  SharedPreferences? _prefs;

  /// Initialize localization service
  Future<void> initialize() async {
    _prefs = await SharedPreferences.getInstance();
    await _loadSavedLanguage();
    await _loadTranslations();
  }

  /// Load saved language from preferences
  Future<void> _loadSavedLanguage() async {
    final savedLanguageCode = _prefs?.getString('app_language');
    if (savedLanguageCode != null) {
      _currentLanguage = AppLanguage.fromCode(savedLanguageCode!);
    }
  }

  /// Load translations for all supported languages
  Future<void> _loadTranslations() async {
    // In a real app, these would be loaded from JSON files or API
    _translations.addAll({
      'en': _getEnglishTranslations(),
      'es': _getSpanishTranslations(),
      'fr': _getFrenchTranslations(),
      'de': _getGermanTranslations(),
      'it': _getItalianTranslations(),
      'pt': _getPortugueseTranslations(),
      'zh': _getChineseTranslations(),
      'ja': _getJapaneseTranslations(),
      'ko': _getKoreanTranslations(),
      'ar': _getArabicTranslations(),
      'ru': _getRussianTranslations(),
      'hi': _getHindiTranslations(),
      'tr': _getTurkishTranslations(),
      'nl': _getDutchTranslations(),
      'sv': _getSwedishTranslations(),
      'pl': _getPolishTranslations(),
      'no': _getNorwegianTranslations(),
      'fi': _getFinnishTranslations(),
      'da': _getDanishTranslations(),
    });
  }

  /// Get current language
  AppLanguage get currentLanguage => _currentLanguage;

  /// Get fallback language
  AppLanguage get fallbackLanguage => _fallbackLanguage;

  /// Get stream of language changes
  Stream<AppLanguage> get languageStream => _languageController.stream;

  /// Change language
  Future<void> changeLanguage(AppLanguage language) async {
    if (_currentLanguage == language) return;

    _currentLanguage = language;
    await _prefs?.setString('app_language', language.code);
    _languageController.add(language);
  }

  /// Get translation for a key
  String translate(String key, {Map<String, String>? params}) {
    final translations = _translations[_currentLanguage.code] ?? {};
    String translation = translations[key] ?? _getFallbackTranslation(key);

    // Replace parameters in translation
    if (params != null) {
      for (final entry in params.entries) {
        translation = translation.replaceAll('{${entry.key}}', entry.value);
      }
    }

    return translation;
  }

  /// Get fallback translation
  String _getFallbackTranslation(String key) {
    final fallbackTranslations = _translations[_fallbackLanguage.code] ?? {};
    return fallbackTranslations[key] ?? key;
  }

  /// Get pluralized translation
  String pluralize(String key, int count, {Map<String, String>? params}) {
    final translations = _translations[_currentLanguage.code] ?? {};
    final pluralKey = _getPluralKey(key, count);
    
    String translation = translations[pluralKey] ?? _getFallbackTranslation(key);

    // Replace parameters in translation
    if (params != null) {
      for (final entry in params.entries) {
        translation = translation.replaceAll('{${entry.key}}', entry.value);
      }
    }

    return translation;
  }

  /// Get plural key based on count
  String _getPluralKey(String key, int count) {
    // Simplified pluralization logic
    if (count == 1) {
      return '${key}_one';
    } else {
      return '${key}_other';
    }
  }

  /// Check if current language is RTL
  bool get isRTL => _currentLanguage.isRTL;

  /// Get text direction for current language
  TextDirection get textDirection => _currentLanguage.textDirection;

  /// Get all supported languages
  List<AppLanguage> get supportedLanguages => AppLanguage.values;

  // Translation dictionaries
  Map<String, String> _getEnglishTranslations() {
    return {
      'app_name': 'ThyMovies',
      'welcome': 'Welcome',
      'hello': 'Hello',
      'goodbye': 'Goodbye',
      'login': 'Login',
      'logout': 'Logout',
      'signup': 'Sign Up',
      'profile': 'Profile',
      'settings': 'Settings',
      'home': 'Home',
      'search': 'Search',
      'books': 'Books',
      'favorites': 'Favorites',
      'recent': 'Recent',
      'popular': 'Popular',
      'categories': 'Categories',
      'authors': 'Authors',
      'rating': 'Rating',
      'likes': 'Likes',
      'comments': 'Comments',
      'share': 'Share',
      'download': 'Download',
      'upload': 'Upload',
      'delete': 'Delete',
      'edit': 'Edit',
      'save': 'Save',
      'cancel': 'Cancel',
      'confirm': 'Confirm',
      'yes': 'Yes',
      'no': 'No',
      'ok': 'OK',
      'error': 'Error',
      'success': 'Success',
      'warning': 'Warning',
      'info': 'Information',
      'loading': 'Loading...',
      'no_internet': 'No internet connection',
      'server_error': 'Server error',
      'try_again': 'Try Again',
      'retry': 'Retry',
      'refresh': 'Refresh',
      'pull_to_refresh': 'Pull to refresh',
      'no_data_found': 'No data found',
      'empty_list': 'List is empty',
      'items_count_one': '{count} item',
      'items_count_other': '{count} items',
      'book_count_one': '{count} book',
      'book_count_other': '{count} books',
      'page_title': 'Page {page}',
      'of_total': 'of {total}',
      'search_placeholder': 'Search for books...',
      'filter_results': 'Filter Results',
      'sort_by': 'Sort By',
      'sort_by_title': 'Title',
      'sort_by_author': 'Author',
      'sort_by_rating': 'Rating',
      'sort_by_date': 'Date',
      'sort_by_likes': 'Likes',
      'ascending': 'Ascending',
      'descending': 'Descending',
      'dark_mode': 'Dark Mode',
      'light_mode': 'Light Mode',
      'system_theme': 'System Theme',
      'language': 'Language',
      'notifications': 'Notifications',
      'privacy': 'Privacy',
      'terms': 'Terms of Service',
      'about': 'About',
      'version': 'Version',
      'feedback': 'Feedback',
      'help': 'Help',
      'contact_us': 'Contact Us',
      'rate_app': 'Rate App',
      'share_app': 'Share App',
    };
  }

  Map<String, String> _getSpanishTranslations() {
    return {
      'app_name': 'ThyMovies',
      'welcome': 'Bienvenido',
      'hello': 'Hola',
      'goodbye': 'Adiós',
      'login': 'Iniciar Sesión',
      'logout': 'Cerrar Sesión',
      'signup': 'Registrarse',
      'profile': 'Perfil',
      'settings': 'Configuración',
      'home': 'Inicio',
      'search': 'Buscar',
      'books': 'Libros',
      'favorites': 'Favoritos',
      'recent': 'Reciente',
      'popular': 'Popular',
      'categories': 'Categorías',
      'authors': 'Autores',
      'rating': 'Calificación',
      'likes': 'Me Gusta',
      'comments': 'Comentarios',
      'share': 'Compartir',
      'download': 'Descargar',
      'upload': 'Subir',
      'delete': 'Eliminar',
      'edit': 'Editar',
      'save': 'Guardar',
      'cancel': 'Cancelar',
      'confirm': 'Confirmar',
      'yes': 'Sí',
      'no': 'No',
      'ok': 'OK',
      'error': 'Error',
      'success': 'Éxito',
      'warning': 'Advertencia',
      'info': 'Información',
      'loading': 'Cargando...',
      'no_internet': 'Sin conexión a internet',
      'server_error': 'Error del servidor',
      'try_again': 'Intentar de Nuevo',
      'retry': 'Reintentar',
      'refresh': 'Actualizar',
      'pull_to_refresh': 'Tire para actualizar',
      'no_data_found': 'No se encontraron datos',
      'empty_list': 'La lista está vacía',
      'items_count_one': '{count} elemento',
      'items_count_other': '{count} elementos',
      'book_count_one': '{count} libro',
      'book_count_other': '{count} libros',
      'page_title': 'Página {page}',
      'of_total': 'de {total}',
      'search_placeholder': 'Buscar libros...',
      'filter_results': 'Filtrar Resultados',
      'sort_by': 'Ordenar Por',
      'sort_by_title': 'Título',
      'sort_by_author': 'Autor',
      'sort_by_rating': 'Calificación',
      'sort_by_date': 'Fecha',
      'sort_by_likes': 'Me Gusta',
      'ascending': 'Ascendente',
      'descending': 'Descendente',
      'dark_mode': 'Modo Oscuro',
      'light_mode': 'Modo Claro',
      'system_theme': 'Tema del Sistema',
      'language': 'Idioma',
      'notifications': 'Notificaciones',
      'privacy': 'Privacidad',
      'terms': 'Términos de Servicio',
      'about': 'Acerca de',
      'version': 'Versión',
      'feedback': 'Comentarios',
      'help': 'Ayuda',
      'contact_us': 'Contáctanos',
      'rate_app': 'Calificar App',
      'share_app': 'Compartir App',
    };
  }

  Map<String, String> _getFrenchTranslations() {
    return {
      'app_name': 'ThyMovies',
      'welcome': 'Bienvenue',
      'hello': 'Bonjour',
      'goodbye': 'Au revoir',
      'login': 'Connexion',
      'logout': 'Déconnexion',
      'signup': 'S\'inscrire',
      'profile': 'Profil',
      'settings': 'Paramètres',
      'home': 'Accueil',
      'search': 'Rechercher',
      'books': 'Livres',
      'favorites': 'Favoris',
      'recent': 'Récent',
      'popular': 'Populaire',
      'categories': 'Catégories',
      'authors': 'Auteurs',
      'rating': 'Note',
      'likes': 'J\'aime',
      'comments': 'Commentaires',
      'share': 'Partager',
      'download': 'Télécharger',
      'upload': 'Télécharger',
      'delete': 'Supprimer',
      'edit': 'Modifier',
      'save': 'Enregistrer',
      'cancel': 'Annuler',
      'confirm': 'Confirmer',
      'yes': 'Oui',
      'no': 'Non',
      'ok': 'OK',
      'error': 'Erreur',
      'success': 'Succès',
      'warning': 'Avertissement',
      'info': 'Information',
      'loading': 'Chargement...',
      'no_internet': 'Pas de connexion internet',
      'server_error': 'Erreur serveur',
      'try_again': 'Réessayer',
      'retry': 'Réessayer',
      'refresh': 'Actualiser',
      'pull_to_refresh': 'Tirez pour actualiser',
      'no_data_found': 'Aucune donnée trouvée',
      'empty_list': 'La liste est vide',
      'items_count_one': '{count} élément',
      'items_count_other': '{count} éléments',
      'book_count_one': '{count} livre',
      'book_count_other': '{count} livres',
      'page_title': 'Page {page}',
      'of_total': 'sur {total}',
      'search_placeholder': 'Rechercher des livres...',
      'filter_results': 'Filtrer les résultats',
      'sort_by': 'Trier par',
      'sort_by_title': 'Titre',
      'sort_by_author': 'Auteur',
      'sort_by_rating': 'Note',
      'sort_by_date': 'Date',
      'sort_by_likes': 'J\'aime',
      'ascending': 'Croissant',
      'descending': 'Décroissant',
      'dark_mode': 'Mode Sombre',
      'light_mode': 'Mode Clair',
      'system_theme': 'Thème du Système',
      'language': 'Langue',
      'notifications': 'Notifications',
      'privacy': 'Confidentialité',
      'terms': 'Conditions d\'Utilisation',
      'about': 'À propos',
      'version': 'Version',
      'feedback': 'Commentaires',
      'help': 'Aide',
      'contact_us': 'Nous Contacter',
      'rate_app': 'Noter l\'App',
      'share_app': 'Partager l\'App',
    };
  }

  Map<String, String> _getGermanTranslations() {
    return {
      'app_name': 'ThyMovies',
      'welcome': 'Willkommen',
      'hello': 'Hallo',
      'goodbye': 'Auf Wiedersehen',
      'login': 'Anmelden',
      'logout': 'Abmelden',
      'signup': 'Registrieren',
      'profile': 'Profil',
      'settings': 'Einstellungen',
      'home': 'Startseite',
      'search': 'Suchen',
      'books': 'Bücher',
      'favorites': 'Favoriten',
      'recent': 'Kürzlich',
      'popular': 'Beliebt',
      'categories': 'Kategorien',
      'authors': 'Autoren',
      'rating': 'Bewertung',
      'likes': 'Gefällt mir',
      'comments': 'Kommentare',
      'share': 'Teilen',
      'download': 'Herunterladen',
      'upload': 'Hochladen',
      'delete': 'Löschen',
      'edit': 'Bearbeiten',
      'save': 'Speichern',
      'cancel': 'Abbrechen',
      'confirm': 'Bestätigen',
      'yes': 'Ja',
      'no': 'Nein',
      'ok': 'OK',
      'error': 'Fehler',
      'success': 'Erfolg',
      'warning': 'Warnung',
      'info': 'Information',
      'loading': 'Laden...',
      'no_internet': 'Keine Internetverbindung',
      'server_error': 'Serverfehler',
      'try_again': 'Versuchen Sie es erneut',
      'retry': 'Wiederholen',
      'refresh': 'Aktualisieren',
      'pull_to_refresh': 'Zum Aktualisieren ziehen',
      'no_data_found': 'Keine Daten gefunden',
      'empty_list': 'Liste ist leer',
      'items_count_one': '{count} Element',
      'items_count_other': '{count} Elemente',
      'book_count_one': '{count} Buch',
      'book_count_other': '{count} Bücher',
      'page_title': 'Seite {page}',
      'of_total': 'von {total}',
      'search_placeholder': 'Bücher suchen...',
      'filter_results': 'Ergebnisse filtern',
      'sort_by': 'Sortieren nach',
      'sort_by_title': 'Titel',
      'sort_by_author': 'Autor',
      'sort_by_rating': 'Bewertung',
      'sort_by_date': 'Datum',
      'sort_by_likes': 'Gefällt mir',
      'ascending': 'Aufsteigend',
      'descending': 'Absteigend',
      'dark_mode': 'Dunkler Modus',
      'light_mode': 'Heller Modus',
      'system_theme': 'System-Theme',
      'language': 'Sprache',
      'notifications': 'Benachrichtigungen',
      'privacy': 'Datenschutz',
      'terms': 'Nutzungsbedingungen',
      'about': 'Über',
      'version': 'Version',
      'feedback': 'Feedback',
      'help': 'Hilfe',
      'contact_us': 'Kontakt',
      'rate_app': 'App bewerten',
      'share_app': 'App teilen',
    };
  }

  Map<String, String> _getItalianTranslations() {
    return {
      'app_name': 'ThyMovies',
      'welcome': 'Benvenuto',
      'hello': 'Ciao',
      'goodbye': 'Arrivederci',
      'login': 'Accedi',
      'logout': 'Esci',
      'signup': 'Registrati',
      'profile': 'Profilo',
      'settings': 'Impostazioni',
      'home': 'Home',
      'search': 'Cerca',
      'books': 'Libri',
      'favorites': 'Preferiti',
      'recent': 'Recente',
      'popular': 'Popolare',
      'categories': 'Categorie',
      'authors': 'Autori',
      'rating': 'Valutazione',
      'likes': 'Mi Piace',
      'comments': 'Commenti',
      'share': 'Condividi',
      'download': 'Scarica',
      'upload': 'Carica',
      'delete': 'Elimina',
      'edit': 'Modifica',
      'save': 'Salva',
      'cancel': 'Annulla',
      'confirm': 'Conferma',
      'yes': 'Sì',
      'no': 'No',
      'ok': 'OK',
      'error': 'Errore',
      'success': 'Successo',
      'warning': 'Avviso',
      'info': 'Informazioni',
      'loading': 'Caricamento...',
      'no_internet': 'Nessuna connessione internet',
      'server_error': 'Errore del server',
      'try_again': 'Riprova',
      'retry': 'Riprova',
      'refresh': 'Aggiorna',
      'pull_to_refresh': 'Tira per aggiornare',
      'no_data_found': 'Nessun dato trovato',
      'empty_list': 'La lista è vuota',
      'items_count_one': '{count} elemento',
      'items_count_other': '{count} elementi',
      'book_count_one': '{count} libro',
      'book_count_other': '{count} libri',
      'page_title': 'Pagina {page}',
      'of_total': 'di {total}',
      'search_placeholder': 'Cerca libri...',
      'filter_results': 'Filtra Risultati',
      'sort_by': 'Ordina per',
      'sort_by_title': 'Titolo',
      'sort_by_author': 'Autore',
      'sort_by_rating': 'Valutazione',
      'sort_by_date': 'Data',
      'sort_by_likes': 'Mi Piace',
      'ascending': 'Crescente',
      'descending': 'Decrescente',
      'dark_mode': 'Modalità Scura',
      'light_mode': 'Modalità Chiara',
      'system_theme': 'Tema di Sistema',
      'language': 'Lingua',
      'notifications': 'Notifiche',
      'privacy': 'Privacy',
      'terms': 'Termini di Servizio',
      'about': 'Informazioni',
      'version': 'Versione',
      'feedback': 'Feedback',
      'help': 'Aiuto',
      'contact_us': 'Contattaci',
      'rate_app': 'Valuta App',
      'share_app': 'Condividi App',
    };
  }

  Map<String, String> _getPortugueseTranslations() {
    return {
      'app_name': 'ThyMovies',
      'welcome': 'Bem-vindo',
      'hello': 'Olá',
      'goodbye': 'Tchau',
      'login': 'Entrar',
      'logout': 'Sair',
      'signup': 'Cadastrar',
      'profile': 'Perfil',
      'settings': 'Configurações',
      'home': 'Início',
      'search': 'Pesquisar',
      'books': 'Livros',
      'favorites': 'Favoritos',
      'recent': 'Recente',
      'popular': 'Popular',
      'categories': 'Categorias',
      'authors': 'Autores',
      'rating': 'Avaliação',
      'likes': 'Curtidas',
      'comments': 'Comentários',
      'share': 'Compartilhar',
      'download': 'Baixar',
      'upload': 'Enviar',
      'delete': 'Excluir',
      'edit': 'Editar',
      'save': 'Salvar',
      'cancel': 'Cancelar',
      'confirm': 'Confirmar',
      'yes': 'Sim',
      'no': 'Não',
      'ok': 'OK',
      'error': 'Erro',
      'success': 'Sucesso',
      'warning': 'Aviso',
      'info': 'Informação',
      'loading': 'Carregando...',
      'no_internet': 'Sem conexão com a internet',
      'server_error': 'Erro do servidor',
      'try_again': 'Tentar Novamente',
      'retry': 'Tentar Novamente',
      'refresh': 'Atualizar',
      'pull_to_refresh': 'Puxe para atualizar',
      'no_data_found': 'Nenhum dado encontrado',
      'empty_list': 'A lista está vazia',
      'items_count_one': '{count} item',
      'items_count_other': '{count} itens',
      'book_count_one': '{count} livro',
      'book_count_other': '{count} livros',
      'page_title': 'Página {page}',
      'of_total': 'de {total}',
      'search_placeholder': 'Pesquisar livros...',
      'filter_results': 'Filtrar Resultados',
      'sort_by': 'Ordenar por',
      'sort_by_title': 'Título',
      'sort_by_author': 'Autor',
      'sort_by_rating': 'Avaliação',
      'sort_by_date': 'Data',
      'sort_by_likes': 'Curtidas',
      'ascending': 'Crescente',
      'descending': 'Decrescente',
      'dark_mode': 'Modo Escuro',
      'light_mode': 'Modo Claro',
      'system_theme': 'Tema do Sistema',
      'language': 'Idioma',
      'notifications': 'Notificações',
      'privacy': 'Privacidade',
      'terms': 'Termos de Serviço',
      'about': 'Sobre',
      'version': 'Versão',
      'feedback': 'Feedback',
      'help': 'Ajuda',
      'contact_us': 'Fale Conosco',
      'rate_app': 'Avaliar App',
      'share_app': 'Compartilhar App',
    };
  }

  // Add more translation dictionaries as needed...
  Map<String, String> _getChineseTranslations() {
    return {
      'app_name': 'ThyMovies',
      'welcome': '欢迎',
      'hello': '你好',
      'goodbye': '再见',
      'login': '登录',
      'logout': '退出',
      'signup': '注册',
      'profile': '个人资料',
      'settings': '设置',
      'home': '首页',
      'search': '搜索',
      'books': '书籍',
      'favorites': '收藏',
      'recent': '最近',
      'popular': '热门',
      'categories': '分类',
      'authors': '作者',
      'rating': '评分',
      'likes': '喜欢',
      'comments': '评论',
      'share': '分享',
      'download': '下载',
      'upload': '上传',
      'delete': '删除',
      'edit': '编辑',
      'save': '保存',
      'cancel': '取消',
      'confirm': '确认',
      'yes': '是',
      'no': '否',
      'ok': '确定',
      'error': '错误',
      'success': '成功',
      'warning': '警告',
      'info': '信息',
      'loading': '加载中...',
      'no_internet': '没有网络连接',
      'server_error': '服务器错误',
      'try_again': '重试',
      'retry': '重试',
      'refresh': '刷新',
      'pull_to_refresh': '下拉刷新',
      'no_data_found': '未找到数据',
      'empty_list': '列表为空',
      'items_count_one': '{count} 项',
      'items_count_other': '{count} 项',
      'book_count_one': '{count} 本书',
      'book_count_other': '{count} 本书',
      'page_title': '第 {page} 页',
      'of_total': '共 {total}',
      'search_placeholder': '搜索书籍...',
      'filter_results': '筛选结果',
      'sort_by': '排序方式',
      'sort_by_title': '标题',
      'sort_by_author': '作者',
      'sort_by_rating': '评分',
      'sort_by_date': '日期',
      'sort_by_likes': '喜欢',
      'ascending': '升序',
      'descending': '降序',
      'dark_mode': '深色模式',
      'light_mode': '浅色模式',
      'system_theme': '系统主题',
      'language': '语言',
      'notifications': '通知',
      'privacy': '隐私',
      'terms': '服务条款',
      'about': '关于',
      'version': '版本',
      'feedback': '反馈',
      'help': '帮助',
      'contact_us': '联系我们',
      'rate_app': '评价应用',
      'share_app': '分享应用',
    };
  }

  Map<String, String> _getJapaneseTranslations() {
    return {
      'app_name': 'ThyMovies',
      'welcome': 'ようこそ',
      'hello': 'こんにちは',
      'goodbye': 'さようなら',
      'login': 'ログイン',
      'logout': 'ログアウト',
      'signup': 'サインアップ',
      'profile': 'プロフィール',
      'settings': '設定',
      'home': 'ホーム',
      'search': '検索',
      'books': '本',
      'favorites': 'お気に入り',
      'recent': '最近',
      'popular': '人気',
      'categories': 'カテゴリ',
      'authors': '著者',
      'rating': '評価',
      'likes': 'いいね',
      'comments': 'コメント',
      'share': '共有',
      'download': 'ダウンロード',
      'upload': 'アップロード',
      'delete': '削除',
      'edit': '編集',
      'save': '保存',
      'cancel': 'キャンセル',
      'confirm': '確認',
      'yes': 'はい',
      'no': 'いいえ',
      'ok': 'OK',
      'error': 'エラー',
      'success': '成功',
      'warning': '警告',
      'info': '情報',
      'loading': '読み込み中...',
      'no_internet': 'インターネット接続がありません',
      'server_error': 'サーバーエラー',
      'try_again': 'もう一度お試しください',
      'retry': '再試行',
      'refresh': '更新',
      'pull_to_refresh': '引っ張って更新',
      'no_data_found': 'データが見つかりません',
      'empty_list': 'リストが空です',
      'items_count_one': '{count} 項目',
      'items_count_other': '{count} 項目',
      'book_count_one': '{count} 冊',
      'book_count_other': '{count} 冊',
      'page_title': 'ページ {page}',
      'of_total': '全 {total}',
      'search_placeholder': '本を検索...',
      'filter_results': '結果をフィルター',
      'sort_by': '並び替え',
      'sort_by_title': 'タイトル',
      'sort_by_author': '著者',
      'sort_by_rating': '評価',
      'sort_by_date': '日付',
      'sort_by_likes': 'いいね',
      'ascending': '昇順',
      'descending': '降順',
      'dark_mode': 'ダークモード',
      'light_mode': 'ライトモード',
      'system_theme': 'システムテーマ',
      'language': '言語',
      'notifications': '通知',
      'privacy': 'プライバシー',
      'terms': '利用規約',
      'about': 'について',
      'version': 'バージョン',
      'feedback': 'フィードバック',
      'help': 'ヘルプ',
      'contact_us': 'お問い合わせ',
      'rate_app': 'アプリを評価',
      'share_app': 'アプリを共有',
    };
  }

  Map<String, String> _getKoreanTranslations() {
    return {
      'app_name': 'ThyMovies',
      'welcome': '환영합니다',
      'hello': '안녕하세요',
      'goodbye': '안녕히 가세요',
      'login': '로그인',
      'logout': '로그아웃',
      'signup': '가입',
      'profile': '프로필',
      'settings': '설정',
      'home': '홈',
      'search': '검색',
      'books': '책',
      'favorites': '즐겨찾기',
      'recent': '최근',
      'popular': '인기',
      'categories': '카테고리',
      'authors': '저자',
      'rating': '평점',
      'likes': '좋아요',
      'comments': '댓글',
      'share': '공유',
      'download': '다운로드',
      'upload': '업로드',
      'delete': '삭제',
      'edit': '편집',
      'save': '저장',
      'cancel': '취소',
      'confirm': '확인',
      'yes': '예',
      'no': '아니오',
      'ok': '확인',
      'error': '오류',
      'success': '성공',
      'warning': '경고',
      'info': '정보',
      'loading': '로딩 중...',
      'no_internet': '인터넷 연결 없음',
      'server_error': '서버 오류',
      'try_again': '다시 시도',
      'retry': '다시 시도',
      'refresh': '새로고침',
      'pull_to_refresh': '당겨서 새로고침',
      'no_data_found': '데이터를 찾을 수 없습니다',
      'empty_list': '목록이 비어있습니다',
      'items_count_one': '{count} 항목',
      'items_count_other': '{count} 항목',
      'book_count_one': '{count} 권',
      'book_count_other': '{count} 권',
      'page_title': '페이지 {page}',
      'of_total': '총 {total}',
      'search_placeholder': '책 검색...',
      'filter_results': '결과 필터링',
      'sort_by': '정렬',
      'sort_by_title': '제목',
      'sort_by_author': '저자',
      'sort_by_rating': '평점',
      'sort_by_date': '날짜',
      'sort_by_likes': '좋아요',
      'ascending': '오름차순',
      'descending': '내림차순',
      'dark_mode': '다크 모드',
      'light_mode': '라이트 모드',
      'system_theme': '시스템 테마',
      'language': '언어',
      'notifications': '알림',
      'privacy': '개인정보',
      'terms': '이용약관',
      'about': '정보',
      'version': '버전',
      'feedback': '피드백',
      'help': '도움말',
      'contact_us': '문의하기',
      'rate_app': '앱 평가',
      'share_app': '앱 공유',
    };
  }

  Map<String, String> _getArabicTranslations() {
    return {
      'app_name': 'ThyMovies',
      'welcome': 'أهلا بك',
      'hello': 'مرحبا',
      'goodbye': 'وداعا',
      'login': 'تسجيل الدخول',
      'logout': 'تسجيل الخروج',
      'signup': 'إنشاء حساب',
      'profile': 'الملف الشخصي',
      'settings': 'الإعدادات',
      'home': 'الرئيسية',
      'search': 'بحث',
      'books': 'الكتب',
      'favorites': 'المفضلة',
      'recent': 'الحديث',
      'popular': 'شائع',
      'categories': 'الفئات',
      'authors': 'المؤلفون',
      'rating': 'التقييم',
      'likes': 'الإعجابات',
      'comments': 'التعليقات',
      'share': 'مشاركة',
      'download': 'تحميل',
      'upload': 'رفع',
      'delete': 'حذف',
      'edit': 'تعديل',
      'save': 'حفظ',
      'cancel': 'إلغاء',
      'confirm': 'تأكيد',
      'yes': 'نعم',
      'no': 'لا',
      'ok': 'موافق',
      'error': 'خطأ',
      'success': 'نجح',
      'warning': 'تحذير',
      'info': 'معلومات',
      'loading': 'جاري التحميل...',
      'no_internet': 'لا يوجد اتصال بالإنترنت',
      'server_error': 'خطأ في الخادم',
      'try_again': 'حاول مرة أخرى',
      'retry': 'إعادة المحاولة',
      'refresh': 'تحديث',
      'pull_to_refresh': 'اسحب للتحديث',
      'no_data_found': 'لم يتم العثور على بيانات',
      'empty_list': 'القائمة فارغة',
      'items_count_one': '{count} عنصر',
      'items_count_other': '{count} عناصر',
      'book_count_one': '{count} كتاب',
      'book_count_other': '{count} كتب',
      'page_title': 'صفحة {page}',
      'of_total': 'من {total}',
      'search_placeholder': 'البحث عن الكتب...',
      'filter_results': 'تصفية النتائج',
      'sort_by': 'ترتيب حسب',
      'sort_by_title': 'العنوان',
      'sort_by_author': 'المؤلف',
      'sort_by_rating': 'التقييم',
      'sort_by_date': 'التاريخ',
      'sort_by_likes': 'الإعجابات',
      'ascending': 'تصاعدي',
      'descending': 'تنازلي',
      'dark_mode': 'الوضع الليلي',
      'light_mode': 'الوضع النهاري',
      'system_theme': 'سمة النظام',
      'language': 'اللغة',
      'notifications': 'الإشعارات',
      'privacy': 'الخصوصية',
      'terms': 'شروط الخدمة',
      'about': 'حول',
      'version': 'الإصدار',
      'feedback': 'ملاحظات',
      'help': 'مساعدة',
      'contact_us': 'اتصل بنا',
      'rate_app': 'تقييم التطبيق',
      'share_app': 'مشاركة التطبيق',
    };
  }

  Map<String, String> _getRussianTranslations() {
    return {
      'app_name': 'ThyMovies',
      'welcome': 'Добро пожаловать',
      'hello': 'Привет',
      'goodbye': 'До свидания',
      'login': 'Войти',
      'logout': 'Выйти',
      'signup': 'Регистрация',
      'profile': 'Профиль',
      'settings': 'Настройки',
      'home': 'Главная',
      'search': 'Поиск',
      'books': 'Книги',
      'favorites': 'Избранное',
      'recent': 'Недавние',
      'popular': 'Популярное',
      'categories': 'Категории',
      'authors': 'Авторы',
      'rating': 'Рейтинг',
      'likes': 'Нравится',
      'comments': 'Комментарии',
      'share': 'Поделиться',
      'download': 'Скачать',
      'upload': 'Загрузить',
      'delete': 'Удалить',
      'edit': 'Редактировать',
      'save': 'Сохранить',
      'cancel': 'Отмена',
      'confirm': 'Подтвердить',
      'yes': 'Да',
      'no': 'Нет',
      'ok': 'ОК',
      'error': 'Ошибка',
      'success': 'Успешно',
      'warning': 'Предупреждение',
      'info': 'Информация',
      'loading': 'Загрузка...',
      'no_internet': 'Нет подключения к интернету',
      'server_error': 'Ошибка сервера',
      'try_again': 'Попробовать снова',
      'retry': 'Повторить',
      'refresh': 'Обновить',
      'pull_to_refresh': 'Потяните для обновления',
      'no_data_found': 'Данные не найдены',
      'empty_list': 'Список пуст',
      'items_count_one': '{count} элемент',
      'items_count_other': '{count} элементов',
      'book_count_one': '{count} книга',
      'book_count_other': '{count} книг',
      'page_title': 'Страница {page}',
      'of_total': 'из {total}',
      'search_placeholder': 'Поиск книг...',
      'filter_results': 'Фильтровать результаты',
      'sort_by': 'Сортировать по',
      'sort_by_title': 'Названию',
      'sort_by_author': 'Автору',
      'sort_by_rating': 'Рейтингу',
      'sort_by_date': 'Дате',
      'sort_by_likes': 'Нравится',
      'ascending': 'По возрастанию',
      'descending': 'По убыванию',
      'dark_mode': 'Темный режим',
      'light_mode': 'Светлый режим',
      'system_theme': 'Системная тема',
      'language': 'Язык',
      'notifications': 'Уведомления',
      'privacy': 'Конфиденциальность',
      'terms': 'Условия использования',
      'about': 'О приложении',
      'version': 'Версия',
      'feedback': 'Обратная связь',
      'help': 'Помощь',
      'contact_us': 'Связаться с нами',
      'rate_app': 'Оценить приложение',
      'share_app': 'Поделиться приложением',
    };
  }

  Map<String, String> _getHindiTranslations() {
    return {
      'app_name': 'ThyMovies',
      'welcome': 'स्वागत है',
      'hello': 'नमस्ते',
      'goodbye': 'अलविदा',
      'login': 'लॉग इन',
      'logout': 'लॉग आउट',
      'signup': 'साइन अप',
      'profile': 'प्रोफ़ाइल',
      'settings': 'सेटिंग्स',
      'home': 'होम',
      'search': 'खोज',
      'books': 'किताबें',
      'favorites': 'पसंदीदा',
      'recent': 'हाल ही',
      'popular': 'लोकप्रिय',
      'categories': 'श्रेणियां',
      'authors': 'लेखक',
      'rating': 'रेटिंग',
      'likes': 'पसंद',
      'comments': 'टिप्पणियां',
      'share': 'साझा',
      'download': 'डाउनलोड',
      'upload': 'अपलोड',
      'delete': 'हटाएं',
      'edit': 'संपादित करें',
      'save': 'सेव करें',
      'cancel': 'रद्द करें',
      'confirm': 'पुष्टि करें',
      'yes': 'हाँ',
      'no': 'नहीं',
      'ok': 'ठीक है',
      'error': 'त्रुटि',
      'success': 'सफलता',
      'warning': 'चेतावनी',
      'info': 'जानकारी',
      'loading': 'लोड हो रहा है...',
      'no_internet': 'इंटरनेट कनेक्शन नहीं है',
      'server_error': 'सर्वर त्रुटि',
      'try_again': 'फिर से कोशिश करें',
      'retry': 'पुनः कोशिश करें',
      'refresh': 'रिफ्रेश',
      'pull_to_refresh': 'रिफ्रेश के लिए खींचें',
      'no_data_found': 'कोई डेटा नहीं मिला',
      'empty_list': 'सूची खाली है',
      'items_count_one': '{count} आइटम',
      'items_count_other': '{count} आइटम्स',
      'book_count_one': '{count} किताब',
      'book_count_other': '{count} किताबें',
      'page_title': 'पृष्ठ {page}',
      'of_total': 'कुल {total}',
      'search_placeholder': 'किताब खोजें...',
      'filter_results': 'परिणामित करें',
      'sort_by': 'इसके अनुसार क्रमबद्ध करें',
      'sort_by_title': 'शीर्षक',
      'sort_by_author': 'लेखक',
      'sort_by_rating': 'रेटिंग',
      'sort_by_date': 'तिथि',
      'sort_by_likes': 'पसंद',
      'ascending': 'आरोही',
      'descending': 'अवरोही',
      'dark_mode': 'डार्क मोड',
      'light_mode': 'लाइट मोड',
      'system_theme': 'सिस्टम थीम',
      'language': 'भाषा',
      'notifications': 'सूचनाएं',
      'privacy': 'गोपनीयता',
      'terms': 'सेवा की शर्तें',
      'about': 'के बारे में',
      'version': 'संस्करण',
      'feedback': 'प्रतिक्रिया',
      'help': 'मदद',
      'contact_us': 'संपर्क करें',
      'rate_app': 'ऐप को रेट करें',
      'share_app': 'ऐप साझा',
    };
  }

  Map<String, String> _getTurkishTranslations() {
    return {
      'app_name': 'ThyMovies',
      'welcome': 'Hoş Geldiniz',
      'hello': 'Merhaba',
      'goodbye': 'Hoşça Kalın',
      'login': 'Giriş Yap',
      'logout': 'Çıkış Yap',
      'signup': 'Kayıt Ol',
      'profile': 'Profil',
      'settings': 'Ayarlar',
      'home': 'Ana Sayfa',
      'search': 'Ara',
      'books': 'Kitaplar',
      'favorites': 'Favoriler',
      'recent': 'Son',
      'popular': 'Popüler',
      'categories': 'Kategoriler',
      'authors': 'Yazarlar',
      'rating': 'Değerlendirme',
      'likes': 'Beğeniler',
      'comments': 'Yorumlar',
      'share': 'Paylaş',
      'download': 'İndir',
      'upload': 'Yükle',
      'delete': 'Sil',
      'edit': 'Düzenle',
      'save': 'Kaydet',
      'cancel': 'İptal',
      'confirm': 'Onayla',
      'yes': 'Evet',
      'no': 'Hayır',
      'ok': 'Tamam',
      'error': 'Hata',
      'success': 'Başarılı',
      'warning': 'Uyarı',
      'info': 'Bilgi',
      'loading': 'Yükleniyor...',
      'no_internet': 'İnternet bağlantısı yok',
      'server_error': 'Sunucu hatası',
      'try_again': 'Tekrar Dene',
      'retry': 'Tekrar Dene',
      'refresh': 'Yenile',
      'pull_to_refresh': 'Yenilemek için çekin',
      'no_data_found': 'Veri bulunamadı',
      'empty_list': 'Liste boş',
      'items_count_one': '{count} öğe',
      'items_count_other': '{count} öğe',
      'book_count_one': '{count} kitap',
      'book_count_other': '{count} kitap',
      'page_title': 'Sayfa {page}',
      'of_total': 'toplam {total}',
      'search_placeholder': 'Kitap ara...',
      'filter_results': 'Sonuçları Filtrele',
      'sort_by': 'Sırala',
      'sort_by_title': 'Başlık',
      'sort_by_author': 'Yazar',
      'sort_by_rating': 'Değerlendirme',
      'sort_by_date': 'Tarih',
      'sort_by_likes': 'Beğeni',
      'ascending': 'Artan',
      'descending': 'Azalan',
      'dark_mode': 'Karanlık Mod',
      'light_mode': 'Açık Mod',
      'system_theme': 'Sistem Teması',
      'language': 'Dil',
      'notifications': 'Bildirimler',
      'privacy': 'Gizlilik',
      'terms': 'Kullanım Koşulları',
      'about': 'Hakkında',
      'version': 'Sürüm',
      'feedback': 'Geri Bildirim',
      'help': 'Yardım',
      'contact_us': 'İletişim',
      'rate_app': 'Uygulamayı Değerlendir',
      'share_app': 'Uygulamayı Paylaş',
    };
  }

  Map<String, String> _getDutchTranslations() {
    return {
      'app_name': 'ThyMovies',
      'welcome': 'Welkom',
      'hello': 'Hallo',
      'goodbye': 'Tot Ziens',
      'login': 'Inloggen',
      'logout': 'Uitloggen',
      'signup': 'Aanmelden',
      'profile': 'Profiel',
      'settings': 'Instellingen',
      'home': 'Home',
      'search': 'Zoeken',
      'books': 'Boeken',
      'favorites': 'Favorieten',
      'recent': 'Recent',
      'popular': 'Populair',
      'categories': 'Categorieën',
      'authors': 'Auteurs',
      'rating': 'Beoordeling',
      'likes': 'Vind ik leuk',
      'comments': 'Reacties',
      'share': 'Delen',
      'download': 'Downloaden',
      'upload': 'Uploaden',
      'delete': 'Verwijderen',
      'edit': 'Bewerken',
      'save': 'Opslaan',
      'cancel': 'Annuleren',
      'confirm': 'Bevestigen',
      'yes': 'Ja',
      'no': 'Nee',
      'ok': 'OK',
      'error': 'Fout',
      'success': 'Succes',
      'warning': 'Waarschuwing',
      'info': 'Informatie',
      'loading': 'Laden...',
      'no_internet': 'Geen internetverbinding',
      'server_error': 'Serverfout',
      'try_again': 'Probeer opnieuw',
      'retry': 'Opnieuw proberen',
      'refresh': 'Vernieuwen',
      'pull_to_refresh': 'Trek om te vernieuwen',
      'no_data_found': 'Geen gegevens gevonden',
      'empty_list': 'Lijst is leeg',
      'items_count_one': '{count} item',
      'items_count_other': '{count} items',
      'book_count_one': '{count} boek',
      'book_count_other': '{count} boeken',
      'page_title': 'Pagina {page}',
      'of_total': 'van {total}',
      'search_placeholder': 'Zoek boeken...',
      'filter_results': 'Filter Resultaten',
      'sort_by': 'Sorteer op',
      'sort_by_title': 'Titel',
      'sort_by_author': 'Auteur',
      'sort_by_rating': 'Beoordeling',
      'sort_by_date': 'Datum',
      'sort_by_likes': 'Vind ik leuk',
      'ascending': 'Oplopend',
      'descending': 'Aflopend',
      'dark_mode': 'Donkere Modus',
      'light_mode': 'Lichte Modus',
      'system_theme': 'Systeem Thema',
      'language': 'Taal',
      'notifications': 'Notificaties',
      'privacy': 'Privacy',
      'terms': 'Gebruiksvoorwaarden',
      'about': 'Over',
      'version': 'Versie',
      'feedback': 'Feedback',
      'help': 'Help',
      'contact_us': 'Neem contact op',
      'rate_app': 'App Beoordelen',
      'share_app': 'App Delen',
    };
  }

  Map<String, String> _getSwedishTranslations() {
    return {
      'app_name': 'ThyMovies',
      'welcome': 'Välkommen',
      'hello': 'Hej',
      'goodbye': 'Hej då',
      'login': 'Logga in',
      'logout': 'Logga ut',
      'signup': 'Registrera dig',
      'profile': 'Profil',
      'settings': 'Inställningar',
      'home': 'Hem',
      'search': 'Sök',
      'books': 'Böcker',
      'favorites': 'Favoriter',
      'recent': 'Senaste',
      'popular': 'Populärt',
      'categories': 'Kategorier',
      'authors': 'Författare',
      'rating': 'Betyg',
      'likes': 'Gillar',
      'comments': 'Kommentarer',
      'share': 'Dela',
      'download': 'Ladda ner',
      'upload': 'Ladda upp',
      'delete': 'Radera',
      'edit': 'Redigera',
      'save': 'Spara',
      'cancel': 'Avbryt',
      'confirm': 'Bekräfta',
      'yes': 'Ja',
      'no': 'Nej',
      'ok': 'OK',
      'error': 'Fel',
      'success': 'Lyckades',
      'warning': 'Varning',
      'info': 'Information',
      'loading': 'Laddar...',
      'no_internet': 'Ingen internetanslutning',
      'server_error': 'Serverfel',
      'try_again': 'Försök igen',
      'retry': 'Försök igen',
      'refresh': 'Uppdatera',
      'pull_to_refresh': 'Dra för att uppdatera',
      'no_data_found': 'Inga data hittades',
      'empty_list': 'Listan är tom',
      'items_count_one': '{count} objekt',
      'items_count_other': '{count} objekt',
      'book_count_one': '{count} bok',
      'book_count_other': '{count} böcker',
      'page_title': 'Sida {page}',
      'of_total': 'av {total}',
      'search_placeholder': 'Sök böcker...',
      'filter_results': 'Filtrera resultat',
      'sort_by': 'Sortera efter',
      'sort_by_title': 'Titel',
      'sort_by_author': 'Författare',
      'sort_by_rating': 'Betyg',
      'sort_by_date': 'Datum',
      'sort_by_likes': 'Gillar',
      'ascending': 'Stigande',
      'descending': 'Fallande',
      'dark_mode': 'Mörkt läge',
      'light_mode': 'Ljust läge',
      'system_theme': 'Systemtema',
      'language': 'Språk',
      'notifications': 'Notiser',
      'privacy': 'Sekretess',
      'terms': 'Användarvillkor',
      'about': 'Om',
      'version': 'Version',
      'feedback': 'Feedback',
      'help': 'Hjälp',
      'contact_us': 'Kontakta oss',
      'rate_app': 'Betygsätt app',
      'share_app': 'Dela app',
    };
  }

  Map<String, String> _getPolishTranslations() {
    return {
      'app_name': 'ThyMovies',
      'welcome': 'Witaj',
      'hello': 'Cześć',
      'goodbye': 'Do widzenia',
      'login': 'Zaloguj się',
      'logout': 'Wyloguj się',
      'signup': 'Zarejestruj się',
      'profile': 'Profil',
      'settings': 'Ustawienia',
      'home': 'Strona główna',
      'search': 'Szukaj',
      'books': 'Książki',
      'favorites': 'Ulubione',
      'recent': 'Ostatnie',
      'popular': 'Popularne',
      'categories': 'Kategorie',
      'authors': 'Autorzy',
      'rating': 'Ocena',
      'likes': 'Polubienia',
      'comments': 'Komentarze',
      'share': 'Udostępnij',
      'download': 'Pobierz',
      'upload': 'Prześlij',
      'delete': 'Usuń',
      'edit': 'Edytuj',
      'save': 'Zapisz',
      'cancel': 'Anuluj',
      'confirm': 'Potwierdź',
      'yes': 'Tak',
      'no': 'Nie',
      'ok': 'OK',
      'error': 'Błąd',
      'success': 'Sukces',
      'warning': 'Ostrzeżenie',
      'info': 'Informacje',
      'loading': 'Ładowanie...',
      'no_internet': 'Brak połączenia z internetem',
      'server_error': 'Błąd serwera',
      'try_again': 'Spróbuj ponownie',
      'retry': 'Ponów',
      'refresh': 'Odśwież',
      'pull_to_refresh': 'Przeciągnij, aby odświeżyć',
      'no_data_found': 'Nie znaleziono danych',
      'empty_list': 'Lista jest pusta',
      'items_count_one': '{count} element',
      'items_count_other': '{count} elementów',
      'book_count_one': '{count} książka',
      'book_count_other': '{count} książek',
      'page_title': 'Strona {page}',
      'of_total': 'z {total}',
      'search_placeholder': 'Szukaj książek...',
      'filter_results': 'Filtruj wyniki',
      'sort_by': 'Sortuj według',
      'sort_by_title': 'Tytuł',
      'sort_by_author': 'Autor',
      'sort_by_rating': 'Ocena',
      'sort_by_date': 'Data',
      'sort_by_likes': 'Polubienia',
      'ascending': 'Rosnąco',
      'descending': 'Malejąco',
      'dark_mode': 'Tryb ciemny',
      'light_mode': 'Tryb jasny',
      'system_theme': 'Motyw systemowy',
      'language': 'Język',
      'notifications': 'Powiadomienia',
      'privacy': 'Prywatność',
      'terms': 'Warunki użytkowania',
      'about': 'O aplikacji',
      'version': 'Wersja',
      'feedback': 'Opinie',
      'help': 'Pomoc',
      'contact_us': 'Skontaktuj się z nami',
      'rate_app': 'Oceń aplikację',
      'share_app': 'Udostępnij aplikację',
    };
  }

  Map<String, String> _getNorwegianTranslations() {
    return {
      'app_name': 'ThyMovies',
      'welcome': 'Velkommen',
      'hello': 'Hei',
      'goodbye': 'Farvel',
      'login': 'Logg inn',
      'logout': 'Logg ut',
      'signup': 'Registrer deg',
      'profile': 'Profil',
      'settings': 'Innstillinger',
      'home': 'Hjem',
      'search': 'Søk',
      'books': 'Bøker',
      'favorites': 'Favoritter',
      'recent': 'Nylig',
      'popular': 'Populært',
      'categories': 'Kategorier',
      'authors': 'Forfattere',
      'rating': 'Vurdering',
      'likes': 'Liker',
      'comments': 'Kommentarer',
      'share': 'Del',
      'download': 'Last ned',
      'upload': 'Last opp',
      'delete': 'Slett',
      'edit': 'Rediger',
      'save': 'Lagre',
      'cancel': 'Avbryt',
      'confirm': 'Bekreft',
      'yes': 'Ja',
      'no': 'Nei',
      'ok': 'OK',
      'error': 'Feil',
      'success': 'Vellykket',
      'warning': 'Advarsel',
      'info': 'Informasjon',
      'loading': 'Laster...',
      'no_internet': 'Ingen internettforbindelse',
      'server_error': 'Serverfeil',
      'try_again': 'Prøv igjen',
      'retry': 'Prøv igjen',
      'refresh': 'Oppdater',
      'pull_to_refresh': 'Dra for å oppdatere',
      'no_data_found': 'Ingen data funnet',
      'empty_list': 'Listen er tom',
      'items_count_one': '{count} element',
      'items_count_other': '{count} elementer',
      'book_count_one': '{count} bok',
      'book_count_other': '{count} bøker',
      'page_title': 'Side {page}',
      'of_total': 'av {total}',
      'search_placeholder': 'Søk etter bøker...',
      'filter_results': 'Filtrer resultater',
      'sort_by': 'Sorter etter',
      'sort_by_title': 'Tittel',
      'sort_by_author': 'Forfatter',
      'sort_by_rating': 'Vurdering',
      'sort_by_date': 'Dato',
      'sort_by_likes': 'Liker',
      'ascending': 'Stigende',
      'descending': 'Synkende',
      'dark_mode': 'Mørk modus',
      'light_mode': 'Lys modus',
      'system_theme': 'Systemtema',
      'language': 'Språk',
      'notifications': 'Varslinger',
      'privacy': 'Personvern',
      'terms': 'Bruksvilkår',
      'about': 'Om',
      'version': 'Versjon',
      'feedback': 'Tilbakemeldinger',
      'help': 'Hjelp',
      'contact_us': 'Kontakt oss',
      'rate_app': 'Vurder app',
      'share_app': 'Del app',
    };
  }

  Map<String, String> _getFinnishTranslations() {
    return {
      'app_name': 'ThyMovies',
      'welcome': 'Tervetuloa',
      'hello': 'Hei',
      'goodbye': 'Näkemiin',
      'login': 'Kirjaudu sisään',
      'logout': 'Kirjaudu ulos',
      'signup': 'Rekisteröidy',
      'profile': 'Profiili',
      'settings': 'Asetukset',
      'home': 'Koti',
      'search': 'Etsi',
      'books': 'Kirjat',
      'favorites': 'Suosikit',
      'recent': 'Viimeaiset',
      'popular': 'Suositut',
      'categories': 'Kategoriat',
      'authors': 'Tekijät',
      'rating': 'Arvostelu',
      'likes': 'Tykkäykset',
      'comments': 'Kommentit',
      'share': 'Jaa',
      'download': 'Lataa',
      'upload': 'Lataa ylös',
      'delete': 'Poista',
      'edit': 'Muokkaa',
      'save': 'Tallenna',
      'cancel': 'Peruuta',
      'confirm': 'Vahvista',
      'yes': 'Kyllä',
      'no': 'Ei',
      'ok': 'OK',
      'error': 'Virhe',
      'success': 'Onnistui',
      'warning': 'Varoitus',
      'info': 'Tiedot',
      'loading': 'Ladataan...',
      'no_internet': 'Ei internet-yhteyttä',
      'server_error': 'Palvelinvirhe',
      'try_again': 'Yritä uudelleen',
      'retry': 'Yritä uudelleen',
      'refresh': 'Päivitä',
      'pull_to_refresh': 'Vedä päivittääksesi',
      'no_data_found': 'Tietoja ei löytynyt',
      'empty_list': 'Lista on tyhjä',
      'items_count_one': '{count} kohde',
      'items_count_other': '{count} kohdetta',
      'book_count_one': '{count} kirja',
      'book_count_other': '{count} kirjaa',
      'page_title': 'Sivu {page}',
      'of_total': 'yhteensä {total}',
      'search_placeholder': 'Etsi kirjoja...',
      'filter_results': 'Suodata tulokset',
      'sort_by': 'Järjestä',
      'sort_by_title': 'Otsikko',
      'sort_by_author': 'Tekijä',
      'sort_by_rating': 'Arvostelu',
      'sort_by_date': 'Päiväys',
      'sort_by_likes': 'Tykkäykset',
      'ascending': 'Nouseva',
      'descending': 'Laskeva',
      'dark_mode': 'Tumma tila',
      'light_mode': 'Vaalea tila',
      'system_theme': 'Järjestelmän teema',
      'language': 'Kieli',
      'notifications': 'Ilmoitukset',
      'privacy': 'Yksityisyys',
      'terms': 'Käyttöehdot',
      'about': 'Tietoja',
      'version': 'Versio',
      'feedback': 'Palaute',
      'help': 'Ohje',
      'contact_us': 'Ota yhteyttä',
      'rate_app': 'Arvioi sovellus',
      'share_app': 'Jaa sovellus',
    };
  }

  Map<String, String> _getDanishTranslations() {
    return {
      'app_name': 'ThyMovies',
      'welcome': 'Velkommen',
      'hello': 'Hej',
      'goodbye': 'Farvel',
      'login': 'Log ind',
      'logout': 'Log ud',
      'signup': 'Opret konto',
      'profile': 'Profil',
      'settings': 'Indstillinger',
      'home': 'Hjem',
      'search': 'Søg',
      'books': 'Bøger',
      'favorites': 'Favoritter',
      'recent': 'Seneste',
      'popular': 'Populære',
      'categories': 'Kategorier',
      'authors': 'Forfattere',
      'rating': 'Bedømmelse',
      'likes': 'Synes godt om',
      'comments': 'Kommentarer',
      'share': 'Del',
      'download': 'Download',
      'upload': 'Upload',
      'delete': 'Slet',
      'edit': 'Rediger',
      'save': 'Gem',
      'cancel': 'Annuller',
      'confirm': 'Bekræft',
      'yes': 'Ja',
      'no': 'Nej',
      'ok': 'OK',
      'error': 'Fejl',
      'success': 'Succes',
      'warning': 'Advarsel',
      'info': 'Information',
      'loading': 'Indlæser...',
      'no_internet': 'Ingen internetforbindelse',
      'server_error': 'Serverfejl',
      'try_again': 'Prøv igen',
      'retry': 'Prøv igen',
      'refresh': 'Opdater',
      'pull_to_refresh': 'Træk for at opdatere',
      'no_data_found': 'Ingen data fundet',
      'empty_list': 'Listen er tom',
      'items_count_one': '{count} element',
      'items_count_other': '{count} elementer',
      'book_count_one': '{count} bog',
      'book_count_other': '{count} bøger',
      'page_title': 'Side {page}',
      'of_total': 'af {total}',
      'search_placeholder': 'Søg efter bøger...',
      'filter_results': 'Filtrer resultater',
      'sort_by': 'Sorter efter',
      'sort_by_title': 'Titel',
      'sort_by_author': 'Forfatter',
      'sort_by_rating': 'Bedømmelse',
      'sort_by_date': 'Dato',
      'sort_by_likes': 'Synes godt om',
      'ascending': 'Stigende',
      'descending': 'Faldende',
      'dark_mode': 'Mørk tilstand',
      'light_mode': 'Lys tilstand',
      'system_theme': 'Systemtema',
      'language': 'Sprog',
      'notifications': 'Notifikationer',
      'privacy': 'Privatliv',
      'terms': 'Servicevilkår',
      'about': 'Om',
      'version': 'Version',
      'feedback': 'Feedback',
      'help': 'Hjælp',
      'contact_us': 'Kontakt os',
      'rate_app': 'Bedøm app',
      'share_app': 'Del app',
    };
  }

  /// Dispose resources
  void dispose() {
    _languageController.close();
  }
}

/// App localizations class
class AppLocalizations {
  final LocalizationService _service;

  AppLocalizations(this._service);

  /// Get localized string
  String get(String key, {Map<String, String>? params}) {
    return _service.translate(key, params: params);
  }

  /// Get pluralized string
  String getPlural(String key, int count, {Map<String, String>? params}) {
    return _service.pluralize(key, count, params: params);
  }

  /// Get current language
  AppLanguage get currentLanguage => _service.currentLanguage;

  /// Check if current language is RTL
  bool get isRTL => _service.isRTL;

  /// Get text direction
  TextDirection get textDirection => _service.textDirection;

  /// Common getters
  String get appName => get('app_name');
  String get welcome => get('welcome');
  String get hello => get('hello');
  String get goodbye => get('goodbye');
  String get login => get('login');
  String get logout => get('logout');
  String get signup => get('signup');
  String get profile => get('profile');
  String get settings => get('settings');
  String get home => get('home');
  String get search => get('search');
  String get books => get('books');
  String get favorites => get('favorites');
  String get recent => get('recent');
  String get popular => get('popular');
  String get categories => get('categories');
  String get authors => get('authors');
  String get rating => get('rating');
  String get likes => get('likes');
  String get comments => get('comments');
  String get share => get('share');
  String get download => get('download');
  String get upload => get('upload');
  String get delete => get('delete');
  String get edit => get('edit');
  String get save => get('save');
  String get cancel => get('cancel');
  String get confirm => get('confirm');
  String get yes => get('yes');
  String get no => get('no');
  String get ok => get('ok');
  String get error => get('error');
  String get success => get('success');
  String get warning => get('warning');
  String get info => get('info');
  String get loading => get('loading');
  String get noInternet => get('no_internet');
  String get serverError => get('server_error');
  String get tryAgain => get('try_again');
  String get retry => get('retry');
  String get refresh => get('refresh');
  String get pullToRefresh => get('pull_to_refresh');
  String get noDataFound => get('no_data_found');
  String get emptyList => get('empty_list');

  /// Plural methods
  String itemsCount(int count) => getPlural('items_count', count, params: {'count': count.toString()});
  String bookCount(int count) => getPlural('book_count', count, params: {'count': count.toString()});
}

/// Localization provider for Riverpod
final localizationServiceProvider = Provider<LocalizationService>(
  (ref) {
    final service = LocalizationService();
    service.initialize();
    return service;
  },
);

/// App localizations provider
final appLocalizationsProvider = Provider<AppLocalizations>(
  (ref) => AppLocalizations(ref.read(localizationServiceProvider)),
);

/// Extension for easy localization access
extension BuildContextLocalization on BuildContext {
  AppLocalizations get l10n => read(appLocalizationsProvider);
}

/// Localization delegate for Flutter
class AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  final LocalizationService _service;

  const AppLocalizationsDelegate(this._service);

  @override
  bool isSupported(Locale locale) {
    try {
      AppLanguage.fromCode(locale.languageCode);
      return true;
    } catch (e) {
      return false;
    }
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    await _service.changeLanguage(AppLanguage.fromCode(locale.languageCode));
    return AppLocalizations(_service);
  }

  @override
  bool shouldReload(LocalizationsDelegate<AppLocalizations> old) {
    return true;
  }

  @override
  Locale get currentLocale {
    return Locale(_service.currentLanguage.code);
  }

  @override
  String get currentLanguageCode => _service.currentLanguage.code;

  @override
  String get currentLanguageName => _service.currentLanguage.name;
}
