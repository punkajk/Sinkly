import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static const List<Locale> supportedLocales = [
    Locale('en', 'US'),
    Locale('zh', 'CN'),
    Locale('zh', 'TW'),
    Locale('de', 'DE'),
    Locale('fr', 'FR'),
    Locale('th', 'TH'),
    Locale('vi', 'VN'),
  ];

  static final Map<String, Map<String, String>> _localizedValues = {
    'en': _enUS,
    'zh': _zhCN,
    'de': _deDE,
    'fr': _frFR,
    'th': _thTH,
    'vi': _viVN,
  };

  String _translate(String key) {
    final languageCode = locale.languageCode;
    return _localizedValues[languageCode]?[key] ?? _enUS[key] ?? key;
  }

  // App
  String get appName => _translate('app_name');

  // Common
  String get cancel => _translate('cancel');
  String get confirm => _translate('confirm');
  String get save => _translate('save');
  String get delete => _translate('delete');
  String get edit => _translate('edit');
  String get add => _translate('add');
  String get search => _translate('search');
  String get loading => _translate('loading');
  String get error => _translate('error');
  String get success => _translate('success');
  String get retry => _translate('retry');
  String get noData => _translate('no_data');
  String get copy => _translate('copy');
  String get share => _translate('share');
  String get copied => _translate('copied');

  // Auth
  String get login => _translate('login');
  String get logout => _translate('logout');
  String get token => _translate('token');
  String get tokenRequired => _translate('token_required');
  String get tokenInvalid => _translate('token_invalid');
  String get loginSuccess => _translate('login_success');
  String get loginFailed => _translate('login_failed');
  String get enterToken => _translate('enter_token');

  // Server
  String get servers => _translate('servers');
  String get addServer => _translate('add_server');
  String get editServer => _translate('edit_server');
  String get serverName => _translate('server_name');
  String get serverUrl => _translate('server_url');
  String get serverToken => _translate('server_token');
  String get connecting => _translate('connecting');
  String get connected => _translate('connected');
  String get disconnected => _translate('disconnected');
  String get connectionFailed => _translate('connection_failed');
  String get noServers => _translate('no_servers');
  String get switchServer => _translate('switch_server');
  String get deleteServer => _translate('delete_server');
  String get deleteServerConfirm => _translate('delete_server_confirm');

  // Links
  String get links => _translate('links');
  String get createLink => _translate('create_link');
  String get editLink => _translate('edit_link');
  String get deleteLink => _translate('delete_link');
  String get deleteLinkConfirm => _translate('delete_link_confirm');
  String get url => _translate('url');
  String get slug => _translate('slug');
  String get comment => _translate('comment');
  String get expiration => _translate('expiration');
  String get noLinks => _translate('no_links');
  String get linkCreated => _translate('link_created');
  String get linkUpdated => _translate('link_updated');
  String get linkDeleted => _translate('link_deleted');
  String get linkExists => _translate('link_exists');
  String get shortLink => _translate('short_link');
  String get qrCode => _translate('qr_code');
  String get generateSlug => _translate('generate_slug');
  String get advanced => _translate('advanced');
  String get title => _translate('title');
  String get description => _translate('description');
  String get image => _translate('image');
  String get timer => _translate('timer');
  String get nsfw => _translate('nsfw');

  // Analytics
  String get analytics => _translate('analytics');
  String get overview => _translate('overview');
  String get visits => _translate('visits');
  String get visitors => _translate('visitors');
  String get referrers => _translate('referrers');
  String get countries => _translate('countries');
  String get cities => _translate('cities');
  String get browsers => _translate('browsers');
  String get operatingSystems => _translate('operating_systems');
  String get devices => _translate('devices');
  String get dateRange => _translate('date_range');
  String get last24Hours => _translate('last_24_hours');
  String get last7Days => _translate('last_7_days');
  String get last30Days => _translate('last_30_days');
  String get custom => _translate('custom');

  // Realtime
  String get realtime => _translate('realtime');
  String get liveEvents => _translate('live_events');
  String get noEvents => _translate('no_events');

  // Settings
  String get settings => _translate('settings');
  String get theme => _translate('theme');
  String get themeLight => _translate('theme_light');
  String get themeDark => _translate('theme_dark');
  String get themeSystem => _translate('theme_system');
  String get language => _translate('language');
  String get clearCache => _translate('clear_cache');
  String get cacheCleared => _translate('cache_cleared');
  String get about => _translate('about');
  String get version => _translate('version');
  
  // Additional strings
  String get destinationUrl => _translate('destination_url');
  String get details => _translate('details');
  String get createdAt => _translate('created_at');
  String get updatedAt => _translate('updated_at');
  String get linkCopied => _translate('link_copied');
  String get confirmDeleteLink => _translate('confirm_delete_link');
  String get close => _translate('close');
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['en', 'zh', 'de', 'fr', 'th', 'vi'].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

// English (US) translations
const Map<String, String> _enUS = {
  'app_name': 'Sink',
  'cancel': 'Cancel',
  'confirm': 'Confirm',
  'save': 'Save',
  'delete': 'Delete',
  'edit': 'Edit',
  'add': 'Add',
  'search': 'Search',
  'loading': 'Loading...',
  'error': 'Error',
  'success': 'Success',
  'retry': 'Retry',
  'no_data': 'No data',
  'copy': 'Copy',
  'share': 'Share',
  'copied': 'Copied to clipboard',
  'login': 'Login',
  'logout': 'Logout',
  'token': 'Token',
  'token_required': 'Token is required',
  'token_invalid': 'Invalid token',
  'login_success': 'Login successful',
  'login_failed': 'Login failed',
  'enter_token': 'Enter your token',
  'servers': 'Servers',
  'add_server': 'Add Server',
  'edit_server': 'Edit Server',
  'server_name': 'Server Name',
  'server_url': 'Server URL',
  'server_token': 'Server Token',
  'connecting': 'Connecting...',
  'connected': 'Connected',
  'disconnected': 'Disconnected',
  'connection_failed': 'Connection failed',
  'no_servers': 'No servers configured',
  'switch_server': 'Switch Server',
  'delete_server': 'Delete Server',
  'delete_server_confirm': 'Are you sure you want to delete this server?',
  'links': 'Links',
  'create_link': 'Create Link',
  'edit_link': 'Edit Link',
  'delete_link': 'Delete Link',
  'delete_link_confirm': 'Are you sure you want to delete this link?',
  'url': 'URL',
  'slug': 'Slug',
  'comment': 'Comment',
  'expiration': 'Expiration',
  'no_links': 'No links yet',
  'link_created': 'Link created',
  'link_updated': 'Link updated',
  'link_deleted': 'Link deleted',
  'link_exists': 'Link already exists',
  'short_link': 'Short Link',
  'qr_code': 'QR Code',
  'generate_slug': 'Generate Slug',
  'advanced': 'Advanced',
  'title': 'Title',
  'description': 'Description',
  'image': 'Image',
  'timer': 'Timer',
  'nsfw': 'NSFW',
  'analytics': 'Analytics',
  'overview': 'Overview',
  'visits': 'Visits',
  'visitors': 'Visitors',
  'referrers': 'Referrers',
  'countries': 'Countries',
  'cities': 'Cities',
  'browsers': 'Browsers',
  'operating_systems': 'Operating Systems',
  'devices': 'Devices',
  'date_range': 'Date Range',
  'last_24_hours': 'Last 24 Hours',
  'last_7_days': 'Last 7 Days',
  'last_30_days': 'Last 30 Days',
  'custom': 'Custom',
  'realtime': 'Realtime',
  'live_events': 'Live Events',
  'no_events': 'No events yet',
  'settings': 'Settings',
  'theme': 'Theme',
  'theme_light': 'Light',
  'theme_dark': 'Dark',
  'theme_system': 'System',
  'language': 'Language',
  'clear_cache': 'Clear Cache',
  'cache_cleared': 'Cache cleared',
  'about': 'About',
  'version': 'Version',
  'destination_url': 'Destination URL',
  'details': 'Details',
  'created_at': 'Created',
  'updated_at': 'Updated',
  'link_copied': 'Link copied to clipboard',
  'confirm_delete_link': 'Are you sure you want to delete this link?',
  'close': 'Close',
};

// Simplified Chinese translations
const Map<String, String> _zhCN = {
  'app_name': 'Sink',
  'cancel': '取消',
  'confirm': '确认',
  'save': '保存',
  'delete': '删除',
  'edit': '编辑',
  'add': '添加',
  'search': '搜索',
  'loading': '加载中...',
  'error': '错误',
  'success': '成功',
  'retry': '重试',
  'no_data': '暂无数据',
  'copy': '复制',
  'share': '分享',
  'copied': '已复制到剪贴板',
  'login': '登录',
  'logout': '退出登录',
  'token': '令牌',
  'token_required': '请输入令牌',
  'token_invalid': '令牌无效',
  'login_success': '登录成功',
  'login_failed': '登录失败',
  'enter_token': '请输入您的令牌',
  'servers': '服务器',
  'add_server': '添加服务器',
  'edit_server': '编辑服务器',
  'server_name': '服务器名称',
  'server_url': '服务器地址',
  'server_token': '服务器令牌',
  'connecting': '连接中...',
  'connected': '已连接',
  'disconnected': '未连接',
  'connection_failed': '连接失败',
  'no_servers': '暂无服务器配置',
  'switch_server': '切换服务器',
  'delete_server': '删除服务器',
  'delete_server_confirm': '确定要删除此服务器吗？',
  'links': '链接',
  'create_link': '创建链接',
  'edit_link': '编辑链接',
  'delete_link': '删除链接',
  'delete_link_confirm': '确定要删除此链接吗？',
  'url': '网址',
  'slug': '短链',
  'comment': '备注',
  'expiration': '过期时间',
  'no_links': '暂无链接',
  'link_created': '链接已创建',
  'link_updated': '链接已更新',
  'link_deleted': '链接已删除',
  'link_exists': '链接已存在',
  'short_link': '短链接',
  'qr_code': '二维码',
  'generate_slug': '生成短链',
  'advanced': '高级选项',
  'title': '标题',
  'description': '描述',
  'image': '图片',
  'timer': '计时器',
  'nsfw': '敏感内容',
  'analytics': '分析',
  'overview': '概览',
  'visits': '访问量',
  'visitors': '访客数',
  'referrers': '来源',
  'countries': '国家',
  'cities': '城市',
  'browsers': '浏览器',
  'operating_systems': '操作系统',
  'devices': '设备',
  'date_range': '日期范围',
  'last_24_hours': '最近24小时',
  'last_7_days': '最近7天',
  'last_30_days': '最近30天',
  'custom': '自定义',
  'realtime': '实时',
  'live_events': '实时事件',
  'no_events': '暂无事件',
  'settings': '设置',
  'theme': '主题',
  'theme_light': '浅色',
  'theme_dark': '深色',
  'theme_system': '跟随系统',
  'language': '语言',
  'clear_cache': '清除缓存',
  'cache_cleared': '缓存已清除',
  'about': '关于',
  'version': '版本',
  'destination_url': '目标链接',
  'details': '详情',
  'created_at': '创建时间',
  'updated_at': '更新时间',
  'link_copied': '链接已复制',
  'confirm_delete_link': '确定要删除这个链接吗？',
  'close': '关闭',
};

// German translations
const Map<String, String> _deDE = {
  'app_name': 'Sink',
  'cancel': 'Abbrechen',
  'confirm': 'Bestätigen',
  'save': 'Speichern',
  'delete': 'Löschen',
  'edit': 'Bearbeiten',
  'add': 'Hinzufügen',
  'search': 'Suchen',
  'loading': 'Laden...',
  'error': 'Fehler',
  'success': 'Erfolg',
  'retry': 'Wiederholen',
  'no_data': 'Keine Daten',
  'copy': 'Kopieren',
  'share': 'Teilen',
  'copied': 'In Zwischenablage kopiert',
  'login': 'Anmelden',
  'logout': 'Abmelden',
  'token': 'Token',
  'token_required': 'Token erforderlich',
  'token_invalid': 'Ungültiger Token',
  'login_success': 'Anmeldung erfolgreich',
  'login_failed': 'Anmeldung fehlgeschlagen',
  'enter_token': 'Token eingeben',
  'servers': 'Server',
  'add_server': 'Server hinzufügen',
  'edit_server': 'Server bearbeiten',
  'server_name': 'Servername',
  'server_url': 'Server-URL',
  'server_token': 'Server-Token',
  'connecting': 'Verbinden...',
  'connected': 'Verbunden',
  'disconnected': 'Getrennt',
  'connection_failed': 'Verbindung fehlgeschlagen',
  'no_servers': 'Keine Server konfiguriert',
  'switch_server': 'Server wechseln',
  'delete_server': 'Server löschen',
  'delete_server_confirm': 'Möchten Sie diesen Server wirklich löschen?',
  'links': 'Links',
  'create_link': 'Link erstellen',
  'edit_link': 'Link bearbeiten',
  'delete_link': 'Link löschen',
  'delete_link_confirm': 'Möchten Sie diesen Link wirklich löschen?',
  'url': 'URL',
  'slug': 'Kurzlink',
  'comment': 'Kommentar',
  'expiration': 'Ablauf',
  'no_links': 'Keine Links',
  'link_created': 'Link erstellt',
  'link_updated': 'Link aktualisiert',
  'link_deleted': 'Link gelöscht',
  'link_exists': 'Link existiert bereits',
  'short_link': 'Kurzlink',
  'qr_code': 'QR-Code',
  'generate_slug': 'Slug generieren',
  'advanced': 'Erweitert',
  'title': 'Titel',
  'description': 'Beschreibung',
  'image': 'Bild',
  'timer': 'Timer',
  'nsfw': 'NSFW',
  'analytics': 'Analyse',
  'overview': 'Übersicht',
  'visits': 'Besuche',
  'visitors': 'Besucher',
  'referrers': 'Verweise',
  'countries': 'Länder',
  'cities': 'Städte',
  'browsers': 'Browser',
  'operating_systems': 'Betriebssysteme',
  'devices': 'Geräte',
  'date_range': 'Datumsbereich',
  'last_24_hours': 'Letzte 24 Stunden',
  'last_7_days': 'Letzte 7 Tage',
  'last_30_days': 'Letzte 30 Tage',
  'custom': 'Benutzerdefiniert',
  'realtime': 'Echtzeit',
  'live_events': 'Live-Events',
  'no_events': 'Keine Events',
  'settings': 'Einstellungen',
  'theme': 'Thema',
  'theme_light': 'Hell',
  'theme_dark': 'Dunkel',
  'theme_system': 'System',
  'language': 'Sprache',
  'clear_cache': 'Cache leeren',
  'cache_cleared': 'Cache geleert',
  'about': 'Über',
  'version': 'Version',
  'destination_url': 'Ziel-URL',
  'details': 'Details',
  'created_at': 'Erstellt',
  'updated_at': 'Aktualisiert',
  'link_copied': 'Link kopiert',
  'confirm_delete_link': 'Möchten Sie diesen Link wirklich löschen?',
  'close': 'Schließen',
};

// French translations
const Map<String, String> _frFR = {
  'app_name': 'Sink',
  'cancel': 'Annuler',
  'confirm': 'Confirmer',
  'save': 'Enregistrer',
  'delete': 'Supprimer',
  'edit': 'Modifier',
  'add': 'Ajouter',
  'search': 'Rechercher',
  'loading': 'Chargement...',
  'error': 'Erreur',
  'success': 'Succès',
  'retry': 'Réessayer',
  'no_data': 'Aucune donnée',
  'copy': 'Copier',
  'share': 'Partager',
  'copied': 'Copié dans le presse-papier',
  'login': 'Connexion',
  'logout': 'Déconnexion',
  'token': 'Jeton',
  'token_required': 'Jeton requis',
  'token_invalid': 'Jeton invalide',
  'login_success': 'Connexion réussie',
  'login_failed': 'Échec de connexion',
  'enter_token': 'Entrez votre jeton',
  'servers': 'Serveurs',
  'add_server': 'Ajouter un serveur',
  'edit_server': 'Modifier le serveur',
  'server_name': 'Nom du serveur',
  'server_url': 'URL du serveur',
  'server_token': 'Jeton du serveur',
  'connecting': 'Connexion...',
  'connected': 'Connecté',
  'disconnected': 'Déconnecté',
  'connection_failed': 'Échec de connexion',
  'no_servers': 'Aucun serveur configuré',
  'switch_server': 'Changer de serveur',
  'delete_server': 'Supprimer le serveur',
  'delete_server_confirm': 'Voulez-vous vraiment supprimer ce serveur?',
  'links': 'Liens',
  'create_link': 'Créer un lien',
  'edit_link': 'Modifier le lien',
  'delete_link': 'Supprimer le lien',
  'delete_link_confirm': 'Voulez-vous vraiment supprimer ce lien?',
  'url': 'URL',
  'slug': 'Slug',
  'comment': 'Commentaire',
  'expiration': 'Expiration',
  'no_links': 'Aucun lien',
  'link_created': 'Lien créé',
  'link_updated': 'Lien mis à jour',
  'link_deleted': 'Lien supprimé',
  'link_exists': 'Le lien existe déjà',
  'short_link': 'Lien court',
  'qr_code': 'Code QR',
  'generate_slug': 'Générer un slug',
  'advanced': 'Avancé',
  'title': 'Titre',
  'description': 'Description',
  'image': 'Image',
  'timer': 'Minuteur',
  'nsfw': 'NSFW',
  'analytics': 'Analytique',
  'overview': 'Aperçu',
  'visits': 'Visites',
  'visitors': 'Visiteurs',
  'referrers': 'Référents',
  'countries': 'Pays',
  'cities': 'Villes',
  'browsers': 'Navigateurs',
  'operating_systems': 'Systèmes d\'exploitation',
  'devices': 'Appareils',
  'date_range': 'Période',
  'last_24_hours': 'Dernières 24 heures',
  'last_7_days': 'Derniers 7 jours',
  'last_30_days': 'Derniers 30 jours',
  'custom': 'Personnalisé',
  'realtime': 'Temps réel',
  'live_events': 'Événements en direct',
  'no_events': 'Aucun événement',
  'settings': 'Paramètres',
  'theme': 'Thème',
  'theme_light': 'Clair',
  'theme_dark': 'Sombre',
  'theme_system': 'Système',
  'language': 'Langue',
  'clear_cache': 'Vider le cache',
  'cache_cleared': 'Cache vidé',
  'about': 'À propos',
  'version': 'Version',
  'destination_url': 'URL de destination',
  'details': 'Détails',
  'created_at': 'Créé le',
  'updated_at': 'Mis à jour le',
  'link_copied': 'Lien copié',
  'confirm_delete_link': 'Voulez-vous vraiment supprimer ce lien ?',
  'close': 'Fermer',
};

// Thai translations
const Map<String, String> _thTH = {
  'app_name': 'Sink',
  'cancel': 'ยกเลิก',
  'confirm': 'ยืนยัน',
  'save': 'บันทึก',
  'delete': 'ลบ',
  'edit': 'แก้ไข',
  'add': 'เพิ่ม',
  'search': 'ค้นหา',
  'loading': 'กำลังโหลด...',
  'error': 'ข้อผิดพลาด',
  'success': 'สำเร็จ',
  'retry': 'ลองใหม่',
  'no_data': 'ไม่มีข้อมูล',
  'copy': 'คัดลอก',
  'share': 'แชร์',
  'copied': 'คัดลอกแล้ว',
  'login': 'เข้าสู่ระบบ',
  'logout': 'ออกจากระบบ',
  'token': 'โทเค็น',
  'token_required': 'กรุณากรอกโทเค็น',
  'token_invalid': 'โทเค็นไม่ถูกต้อง',
  'login_success': 'เข้าสู่ระบบสำเร็จ',
  'login_failed': 'เข้าสู่ระบบล้มเหลว',
  'enter_token': 'กรอกโทเค็นของคุณ',
  'servers': 'เซิร์ฟเวอร์',
  'add_server': 'เพิ่มเซิร์ฟเวอร์',
  'edit_server': 'แก้ไขเซิร์ฟเวอร์',
  'server_name': 'ชื่อเซิร์ฟเวอร์',
  'server_url': 'URL เซิร์ฟเวอร์',
  'server_token': 'โทเค็นเซิร์ฟเวอร์',
  'connecting': 'กำลังเชื่อมต่อ...',
  'connected': 'เชื่อมต่อแล้ว',
  'disconnected': 'ยกเลิกการเชื่อมต่อ',
  'connection_failed': 'การเชื่อมต่อล้มเหลว',
  'no_servers': 'ไม่มีเซิร์ฟเวอร์',
  'switch_server': 'สลับเซิร์ฟเวอร์',
  'delete_server': 'ลบเซิร์ฟเวอร์',
  'delete_server_confirm': 'คุณแน่ใจหรือว่าต้องการลบเซิร์ฟเวอร์นี้?',
  'links': 'ลิงก์',
  'create_link': 'สร้างลิงก์',
  'edit_link': 'แก้ไขลิงก์',
  'delete_link': 'ลบลิงก์',
  'delete_link_confirm': 'คุณแน่ใจหรือว่าต้องการลบลิงก์นี้?',
  'url': 'URL',
  'slug': 'Slug',
  'comment': 'หมายเหตุ',
  'expiration': 'วันหมดอายุ',
  'no_links': 'ไม่มีลิงก์',
  'link_created': 'สร้างลิงก์แล้ว',
  'link_updated': 'อัปเดตลิงก์แล้ว',
  'link_deleted': 'ลบลิงก์แล้ว',
  'link_exists': 'ลิงก์มีอยู่แล้ว',
  'short_link': 'ลิงก์สั้น',
  'qr_code': 'QR Code',
  'generate_slug': 'สร้าง Slug',
  'advanced': 'ขั้นสูง',
  'title': 'ชื่อ',
  'description': 'คำอธิบาย',
  'image': 'รูปภาพ',
  'timer': 'ตัวจับเวลา',
  'nsfw': 'NSFW',
  'analytics': 'การวิเคราะห์',
  'overview': 'ภาพรวม',
  'visits': 'การเข้าชม',
  'visitors': 'ผู้เยี่ยมชม',
  'referrers': 'แหล่งอ้างอิง',
  'countries': 'ประเทศ',
  'cities': 'เมือง',
  'browsers': 'เบราว์เซอร์',
  'operating_systems': 'ระบบปฏิบัติการ',
  'devices': 'อุปกรณ์',
  'date_range': 'ช่วงวันที่',
  'last_24_hours': '24 ชั่วโมงล่าสุด',
  'last_7_days': '7 วันล่าสุด',
  'last_30_days': '30 วันล่าสุด',
  'custom': 'กำหนดเอง',
  'realtime': 'เรียลไทม์',
  'live_events': 'เหตุการณ์สด',
  'no_events': 'ไม่มีเหตุการณ์',
  'settings': 'การตั้งค่า',
  'theme': 'ธีม',
  'theme_light': 'สว่าง',
  'theme_dark': 'มืด',
  'theme_system': 'ระบบ',
  'language': 'ภาษา',
  'clear_cache': 'ล้างแคช',
  'cache_cleared': 'ล้างแคชแล้ว',
  'about': 'เกี่ยวกับ',
  'version': 'เวอร์ชัน',
  'destination_url': 'URL ปลายทาง',
  'details': 'รายละเอียด',
  'created_at': 'สร้างเมื่อ',
  'updated_at': 'อัปเดตเมื่อ',
  'link_copied': 'คัดลอกลิงก์แล้ว',
  'confirm_delete_link': 'คุณแน่ใจหรือไม่ว่าต้องการลบลิงก์นี้?',
  'close': 'ปิด',
};

// Vietnamese translations
const Map<String, String> _viVN = {
  'app_name': 'Sink',
  'cancel': 'Hủy',
  'confirm': 'Xác nhận',
  'save': 'Lưu',
  'delete': 'Xóa',
  'edit': 'Sửa',
  'add': 'Thêm',
  'search': 'Tìm kiếm',
  'loading': 'Đang tải...',
  'error': 'Lỗi',
  'success': 'Thành công',
  'retry': 'Thử lại',
  'no_data': 'Không có dữ liệu',
  'copy': 'Sao chép',
  'share': 'Chia sẻ',
  'copied': 'Đã sao chép',
  'login': 'Đăng nhập',
  'logout': 'Đăng xuất',
  'token': 'Token',
  'token_required': 'Vui lòng nhập token',
  'token_invalid': 'Token không hợp lệ',
  'login_success': 'Đăng nhập thành công',
  'login_failed': 'Đăng nhập thất bại',
  'enter_token': 'Nhập token của bạn',
  'servers': 'Máy chủ',
  'add_server': 'Thêm máy chủ',
  'edit_server': 'Sửa máy chủ',
  'server_name': 'Tên máy chủ',
  'server_url': 'URL máy chủ',
  'server_token': 'Token máy chủ',
  'connecting': 'Đang kết nối...',
  'connected': 'Đã kết nối',
  'disconnected': 'Ngắt kết nối',
  'connection_failed': 'Kết nối thất bại',
  'no_servers': 'Chưa có máy chủ',
  'switch_server': 'Đổi máy chủ',
  'delete_server': 'Xóa máy chủ',
  'delete_server_confirm': 'Bạn có chắc muốn xóa máy chủ này?',
  'links': 'Liên kết',
  'create_link': 'Tạo liên kết',
  'edit_link': 'Sửa liên kết',
  'delete_link': 'Xóa liên kết',
  'delete_link_confirm': 'Bạn có chắc muốn xóa liên kết này?',
  'url': 'URL',
  'slug': 'Slug',
  'comment': 'Ghi chú',
  'expiration': 'Hết hạn',
  'no_links': 'Chưa có liên kết',
  'link_created': 'Đã tạo liên kết',
  'link_updated': 'Đã cập nhật liên kết',
  'link_deleted': 'Đã xóa liên kết',
  'link_exists': 'Liên kết đã tồn tại',
  'short_link': 'Liên kết ngắn',
  'qr_code': 'Mã QR',
  'generate_slug': 'Tạo slug',
  'advanced': 'Nâng cao',
  'title': 'Tiêu đề',
  'description': 'Mô tả',
  'image': 'Hình ảnh',
  'timer': 'Hẹn giờ',
  'nsfw': 'NSFW',
  'analytics': 'Phân tích',
  'overview': 'Tổng quan',
  'visits': 'Lượt truy cập',
  'visitors': 'Khách truy cập',
  'referrers': 'Nguồn giới thiệu',
  'countries': 'Quốc gia',
  'cities': 'Thành phố',
  'browsers': 'Trình duyệt',
  'operating_systems': 'Hệ điều hành',
  'devices': 'Thiết bị',
  'date_range': 'Khoảng thời gian',
  'last_24_hours': '24 giờ qua',
  'last_7_days': '7 ngày qua',
  'last_30_days': '30 ngày qua',
  'custom': 'Tùy chỉnh',
  'realtime': 'Thời gian thực',
  'live_events': 'Sự kiện trực tiếp',
  'no_events': 'Chưa có sự kiện',
  'settings': 'Cài đặt',
  'theme': 'Giao diện',
  'theme_light': 'Sáng',
  'theme_dark': 'Tối',
  'theme_system': 'Hệ thống',
  'language': 'Ngôn ngữ',
  'clear_cache': 'Xóa bộ nhớ cache',
  'cache_cleared': 'Đã xóa cache',
  'about': 'Giới thiệu',
  'version': 'Phiên bản',
  'destination_url': 'URL đích',
  'details': 'Chi tiết',
  'created_at': 'Tạo lúc',
  'updated_at': 'Cập nhật lúc',
  'link_copied': 'Đã sao chép liên kết',
  'confirm_delete_link': 'Bạn có chắc muốn xóa liên kết này?',
  'close': 'Đóng',
};
