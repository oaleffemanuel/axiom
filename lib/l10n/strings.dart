// Simple localization strings for Axiom.
// Organized as a map of keys per language.
// TODO: Migrate to Flutter's official intl/arb localization when the app scales.

enum AppLanguage {
  en('English', 'EN'),
  pt('Portugu\u00eas', 'PT'),
  es('Espa\u00f1ol', 'ES'),
  it('Italiano', 'IT');

  final String label;
  final String code;
  const AppLanguage(this.label, this.code);

  static AppLanguage fromCode(String code) {
    return AppLanguage.values.firstWhere(
      (l) => l.code == code,
      orElse: () => AppLanguage.en,
    );
  }
}

class S {
  final AppLanguage _lang;
  const S._(this._lang);

  factory S.of(AppLanguage lang) => S._(lang);

  AppLanguage get currentLanguage => _lang;

  String get(String key) {
    final langMap = _strings[_lang.code];
    return langMap?[key] ?? _strings['EN']?[key] ?? key;
  }

  // --- Convenience getters ---
  String get appName => get('appName');
  String get daysInConstruction => get('daysInConstruction');
  String get startDeepSession => get('startDeepSession');
  String get createProject => get('createProject');
  String get sessions => get('sessions');
  String get hours => get('hours');
  String get outputs => get('outputs');
  String get streak => get('streak');
  String get projectFocus => get('projectFocus');
  String get viewAll => get('viewAll');
  String get viewRecords => get('viewRecords');
  String get nextMilestone => get('nextMilestone');
  String get noProjectsYet => get('noProjectsYet');
  String get noProjectsDesc => get('noProjectsDesc');
  String get noSessionsYet => get('noSessionsYet');
  String get noSessionsDesc => get('noSessionsDesc');
  String get newProject => get('newProject');
  String get projectName => get('projectName');
  String get category => get('category');
  String get goalOutput => get('goalOutput');
  String get goalHint => get('goalHint');
  String get difficulty => get('difficulty');
  String get easy => get('easy');
  String get medium => get('medium');
  String get hard => get('hard');
  String get saveProject => get('saveProject');
  String get required_ => get('required');
  String get project => get('project');
  String get selectProject => get('selectProject');
  String get readyWhenYouAre => get('readyWhenYouAre');
  String get deepWorkInProgress => get('deepWorkInProgress');
  String get paused => get('paused');
  String get start => get('start');
  String get pause => get('pause');
  String get resume => get('resume');
  String get finish => get('finish');
  String get discardSession => get('discardSession');
  String get discard => get('discard');
  String get reflect => get('reflect');
  String get whatWorkedOn => get('whatWorkedOn');
  String get whatUnderstood => get('whatUnderstood');
  String get whatOutput => get('whatOutput');
  String get saveSession => get('saveSession');
  String get sessionSaved => get('sessionSaved');
  String get today => get('today');
  String get yesterday => get('yesterday');
  String get total => get('total');
  String get settings => get('settings');
  String get appearance => get('appearance');
  String get dark => get('dark');
  String get light => get('light');
  String get system => get('system');
  String get language => get('language');
  String get about => get('about');
  String get version => get('version');
  String get intellectualGrowthTracker => get('intellectualGrowthTracker');
  String get deleteProject => get('deleteProject');
  String get deleteProjectConfirm => get('deleteProjectConfirm');
  String get cancel => get('cancel');
  String get delete => get('delete');
  String get sessionHistory => get('sessionHistory');
  String get noSessionsForProject => get('noSessionsForProject');
  String get towardMilestone => get('towardMilestone');
  String get goal => get('goal');
  String get session => get('session');
  String get home => get('home');
  String get projects => get('projects');
  String get timeline => get('timeline');
  String get records => get('records');
  String get distractionGuard => get('distractionGuard');
  String get distractionGuardActive => get('distractionGuardActive');
  String get focusInterrupted => get('focusInterrupted');
  String get focusInterruptedDesc => get('focusInterruptedDesc');
  String get stayFocused => get('stayFocused');
  // (allowedApps removed — feature simplified)
  String get createProjectFirst => get('createProjectFirst');
  String get activeProject => get('activeProject');
  String get noReflection => get('noReflection');
  String get whatWasWorkedOn => get('whatWasWorkedOn');
  String get whatWasUnderstood => get('whatWasUnderstood');
  String get concreteOutput => get('concreteOutput');
  // Achievement categories
  String get catFocusTime => get('catFocusTime');
  String get catStreak => get('catStreak');
  String get catProject => get('catProject');
  String get catOutput => get('catOutput');
  String get catCategorySpecific => get('catCategorySpecific');
  String get allRecordsUnlocked => get('allRecordsUnlocked');
  // Identity phrases
  String get identityPhrase => get('identityPhrase');
  String get currentFocus => get('currentFocus');
  String get beginSession => get('beginSession');
  // Tutorial
  String get tutorialStep1Title => get('tutorialStep1Title');
  String get tutorialStep1Body => get('tutorialStep1Body');
  String get tutorialStep2Title => get('tutorialStep2Title');
  String get tutorialStep2Body => get('tutorialStep2Body');
  String get tutorialStep3Title => get('tutorialStep3Title');
  String get tutorialStep3Body => get('tutorialStep3Body');
  String get tutorialStep4Title => get('tutorialStep4Title');
  String get tutorialStep4Body => get('tutorialStep4Body');
  String get tutorialStep5Title => get('tutorialStep5Title');
  String get tutorialStep5Body => get('tutorialStep5Body');
  String get tutorialStep6Title => get('tutorialStep6Title');
  String get tutorialStep6Body => get('tutorialStep6Body');
  String get tutorialStep7Title => get('tutorialStep7Title');
  String get tutorialStep7Body => get('tutorialStep7Body');
  String get skip => get('skip');
  String get next => get('next');
  String get previous => get('previous');
  String get getStarted => get('getStarted');
  // Focus Guard & Settings
  String get focusGuardExplanation => get('focusGuardExplanation');
  String get focusSettings => get('focusSettings');
  String get focusExitAlert => get('focusExitAlert');
  String get focusExitAlertDesc => get('focusExitAlertDesc');
  String get inactivityAlert => get('inactivityAlert');
  String get inactivityAlertDesc => get('inactivityAlertDesc');
  // Data & Reset construction
  String get dataSettings => get('dataSettings');
  String get resetConstruction => get('resetConstruction');
  String get resetConstructionDesc => get('resetConstructionDesc');
  String get resetConstructionTitle => get('resetConstructionTitle');
  String get resetConstructionConfirm => get('resetConstructionConfirm');
  String get resetConstructionDone => get('resetConstructionDone');
  // Contact
  String get contactSection => get('contactSection');
  String get contactCreator => get('contactCreator');
  String get contactCreatorDesc => get('contactCreatorDesc');
  String get contactCreatorCopied => get('contactCreatorCopied');

  static const Map<String, Map<String, String>> _strings = {
    'EN': _en,
    'PT': _pt,
    'ES': _es,
    'IT': _it,
  };

  // =========================================================================
  // ENGLISH
  // =========================================================================
  static const _en = {
    // --- App ---
    'appName': 'AXIOM',
    'daysInConstruction': 'days in construction',
    'startDeepSession': 'Start Deep Session',
    'createProject': 'Create Project',
    'sessions': 'SESSIONS',
    'hours': 'HOURS',
    'outputs': 'OUTPUTS',
    'streak': 'STREAK',
    'projectFocus': 'PROJECT FOCUS',
    'viewAll': 'View all',
    'viewRecords': 'View records',
    'nextMilestone': 'NEXT MILESTONE',
    'noProjectsYet': 'No projects yet',
    'noProjectsDesc': 'Create your first intellectual project\nto start tracking your growth.',
    'noSessionsYet': 'No sessions yet',
    'noSessionsDesc': 'Complete a deep work session\nto see your evolution timeline.',
    'newProject': 'New Project',
    'projectName': 'Project name',
    'category': 'Category',
    'goalOutput': 'Goal / desired output',
    'goalHint': 'e.g. Finish Chapter 5 exercises',
    'difficulty': 'DIFFICULTY',
    'easy': 'Easy',
    'medium': 'Medium',
    'hard': 'Hard',
    'saveProject': 'Save Project',
    'required': 'Required',
    'project': 'PROJECT',
    'selectProject': 'Select project',
    'readyWhenYouAre': 'Ready when you are',
    'deepWorkInProgress': 'Deep work in progress',
    'paused': 'Paused',
    'start': 'Start',
    'pause': 'Pause',
    'resume': 'Resume',
    'finish': 'Finish',
    'discardSession': 'Discard session',
    'discard': 'Discard',
    'reflect': 'REFLECT',
    'whatWorkedOn': 'What did you work on?',
    'whatUnderstood': 'What did you understand?',
    'whatOutput': 'What concrete output did you produce?',
    'saveSession': 'Save Session',
    'sessionSaved': 'Session saved',
    'today': 'TODAY',
    'yesterday': 'YESTERDAY',
    'total': 'total',
    'settings': 'Settings',
    'appearance': 'APPEARANCE',
    'dark': 'Dark',
    'light': 'Light',
    'system': 'System',
    'language': 'LANGUAGE',
    'about': 'ABOUT',
    'version': 'Version',
    'intellectualGrowthTracker': 'Intellectual growth tracker',
    'deleteProject': 'Delete project?',
    'deleteProjectConfirm': 'This will permanently delete this project and all its sessions.',
    'cancel': 'Cancel',
    'delete': 'Delete',
    'sessionHistory': 'SESSION HISTORY',
    'noSessionsForProject': 'No sessions yet for this project.',
    'towardMilestone': 'toward milestone',
    'goal': 'GOAL',
    'session': 'Session',
    'home': 'Home',
    'projects': 'Projects',
    'timeline': 'Timeline',
    'records': 'Records',
    'distractionGuard': 'DISTRACTION GUARD',
    'distractionGuardActive': 'Distraction Guard active',
    'focusInterrupted': 'Focus interrupted',
    'focusInterruptedDesc': 'You left the app. Return to keep your session honest.',
    'stayFocused': 'Stay focused. Your time is being tracked.',
    'allowedApps': 'Allowed apps during session:',
    'allowedAppsDesc': 'Only count sessions where you stayed focused. Leaving the app will trigger a warning.',
    'createProjectFirst': 'Create a project first\nto start a session.',
    'activeProject': 'ACTIVE PROJECT',
    'noReflection': 'No reflection notes recorded.',
    'whatWasWorkedOn': 'WHAT WAS WORKED ON',
    'whatWasUnderstood': 'WHAT WAS UNDERSTOOD',
    'concreteOutput': 'CONCRETE OUTPUT',

    // --- Achievement categories ---
    'catFocusTime': 'FOCUS TIME',
    'catStreak': 'STREAKS',
    'catProject': 'PROJECTS',
    'catOutput': 'OUTPUTS',
    'catCategorySpecific': 'SPECIALIZATIONS',
    'allRecordsUnlocked': 'All records unlocked',

    // --- Focus Time achievements ---
    'ach_focus_1h': 'First Spark',
    'ach_focus_1h_desc': '1 hour of focused intellectual work',
    'ach_focus_10h': 'Apprentice of Focus',
    'ach_focus_10h_desc': '10 hours of deep, deliberate practice',
    'ach_focus_50h': "Scholar's Foundation",
    'ach_focus_50h_desc': '50 hours invested in intellectual growth',
    'ach_focus_100h': 'Deep Worker',
    'ach_focus_100h_desc': '100 hours of sustained concentration',
    'ach_focus_250h': 'Architect of Discipline',
    'ach_focus_250h_desc': '250 hours of methodical construction',
    'ach_focus_500h': 'Master of Method',
    'ach_focus_500h_desc': '500 hours of rigorous intellectual labor',
    'ach_focus_1000h': 'Euclidean Mind',
    'ach_focus_1000h_desc': '1000 hours \u2014 the geometry of persistence',
    'ach_focus_2500h': 'Archimedean Depth',
    'ach_focus_2500h_desc': '2500 hours \u2014 deep enough to move the earth',
    'ach_focus_5000h': 'Newtonian Force',
    'ach_focus_5000h_desc': '5000 hours \u2014 an immovable intellectual force',

    // --- Streak achievements ---
    'ach_streak_3': 'First Continuity',
    'ach_streak_3_desc': '3 consecutive days of construction',
    'ach_streak_7': 'Weekly Discipline',
    'ach_streak_7_desc': '7 consecutive days of intellectual work',
    'ach_streak_14': 'Fortnight of Order',
    'ach_streak_14_desc': '14 consecutive days of deliberate practice',
    'ach_streak_30': 'Month of Construction',
    'ach_streak_30_desc': '30 consecutive days \u2014 habit forged',
    'ach_streak_100': 'Century of Discipline',
    'ach_streak_100_desc': '100 consecutive days of focused building',
    'ach_streak_365': 'Year of Intellectual Ascendancy',
    'ach_streak_365_desc': '365 consecutive days \u2014 a full orbit of growth',

    // --- Project achievements ---
    'ach_proj_1': 'First Axiom',
    'ach_proj_1_desc': 'Created your first intellectual project',
    'ach_proj_3': 'Structured Mind',
    'ach_proj_3_desc': '3 active projects in construction',
    'ach_proj_complete_1': 'Finished Work',
    'ach_proj_complete_1_desc': 'Completed one full project milestone',
    'ach_proj_complete_5': 'Builder of Systems',
    'ach_proj_complete_5_desc': '5 projects brought to completion',
    'ach_proj_complete_10': 'Architect of Knowledge',
    'ach_proj_complete_10_desc': '10 completed projects \u2014 a body of work',

    // --- Output achievements ---
    'ach_output_1': 'First Concrete Output',
    'ach_output_1_desc': 'Produced your first tangible result',
    'ach_output_10': 'Evidence Builder',
    'ach_output_10_desc': '10 concrete outputs documented',
    'ach_output_50': 'Producer of Knowledge',
    'ach_output_50_desc': '50 outputs \u2014 a growing intellectual corpus',
    'ach_output_100': 'Corpus Builder',
    'ach_output_100_desc': '100 outputs \u2014 a substantial body of evidence',

    // --- Category-specific achievements ---
    'ach_cat_math_100': 'Geometer',
    'ach_cat_math_100_desc': '100 hours on the path of Mathematics',
    'ach_cat_math_500': 'On the Euclidean Path',
    'ach_cat_math_500_desc': '500 hours of mathematical construction',
    'ach_cat_math_1000': 'Euclid Tier',
    'ach_cat_math_1000_desc': '1000 hours \u2014 mastery through geometry',
    'ach_cat_prog_100': 'Builder',
    'ach_cat_prog_100_desc': '100 hours of deliberate Programming',
    'ach_cat_prog_500': 'Systems Craftsman',
    'ach_cat_prog_500_desc': '500 hours building systems with precision',
    'ach_cat_prog_1000': 'Architect Tier',
    'ach_cat_prog_1000_desc': '1000 hours \u2014 software as architecture',
    'ach_cat_write_100': 'Scribe',
    'ach_cat_write_100_desc': '100 hours devoted to the craft of Writing',
    'ach_cat_write_500': 'Essayist',
    'ach_cat_write_500_desc': '500 hours shaping thought into prose',
    'ach_cat_write_1000': 'Authorial Mind',
    'ach_cat_write_1000_desc': '1000 hours \u2014 a lifetime of written thought',
    'ach_cat_phil_100': 'Seeker',
    'ach_cat_phil_100_desc': '100 hours of philosophical inquiry',
    'ach_cat_phil_500': 'Dialectician',
    'ach_cat_phil_500_desc': '500 hours examining truth through reason',
    'ach_cat_phil_1000': 'Aristotelian Tier',
    'ach_cat_phil_1000_desc': '1000 hours \u2014 wisdom pursued systematically',
    'ach_cat_read_100': 'Reader',
    'ach_cat_read_100_desc': '100 hours absorbed in focused Reading',
    'ach_cat_read_500': 'Library Mind',
    'ach_cat_read_500_desc': '500 hours building an inner library',
    'ach_cat_read_1000': 'Humanist Tier',
    'ach_cat_read_1000_desc': '1000 hours \u2014 a humanist breadth of reading',

    // --- Quotes (48 total) ---
    // Aristotle
    'quote_0': 'We are what we repeatedly do. Excellence is not an act, but a habit.',
    'quote_1': 'The roots of education are bitter, but the fruit is sweet.',
    'quote_2': 'Knowing yourself is the beginning of all wisdom.',
    'quote_3': 'The more you know, the more you realize you do not know.',
    // Euclid
    'quote_4': 'There is no royal road to geometry.',
    // Seneca
    'quote_5': 'It is not that we have a short time to live, but that we waste much of it.',
    'quote_6': 'Luck is what happens when preparation meets opportunity.',
    'quote_7': 'Difficulties strengthen the mind, as labor does the body.',
    'quote_8': 'While we waste our time hesitating, life is running away.',
    'quote_9': 'It is not because things are difficult that we do not dare; it is because we do not dare that they are difficult.',
    // Plato
    'quote_10': 'The beginning is the most important part of the work.',
    'quote_11': 'An unexamined life is not worth living.',
    'quote_12': 'Ignorance is the root of all evil.',
    // Marcus Aurelius
    'quote_13': 'Waste no more time arguing about what a good man should be. Be one.',
    'quote_14': 'The impediment to action advances action. What stands in the way becomes the way.',
    'quote_15': 'You have power over your mind, not outside events. Realize this, and you will find strength.',
    'quote_16': 'Think of what you have rather than of what you lack.',
    // Pascal
    'quote_17': 'All of man\u2019s troubles come from his inability to sit quietly in a room.',
    'quote_18': 'The heart has its reasons which reason does not know.',
    // Newton
    'quote_19': 'If I have seen further, it is by standing on the shoulders of giants.',
    'quote_20': 'What we know is a drop; what we do not know is an ocean.',
    // Gauss
    'quote_21': 'It is not knowledge, but the act of learning that grants the greatest enjoyment.',
    'quote_22': 'Few, but ripe.',
    // Leonardo da Vinci
    'quote_23': 'Learning never exhausts the mind.',
    'quote_24': 'Simplicity is the ultimate sophistication.',
    'quote_25': 'Study without desire spoils the memory.',
    // Archimedes
    'quote_26': 'Give me a place to stand, and I shall move the earth.',
    // Fibonacci
    'quote_27': 'With numbers, one can demonstrate everything.',
    // St. Josemaria Escriva
    'quote_28': 'Great things are made of small things done with great love.',
    'quote_29': 'Don\u2019t let your life be sterile. Be useful. Blaze a trail.',
    'quote_30': 'Start and start again each day. Therein lies sanctity.',
    // Augustine
    'quote_31': 'The world is a book, and those who do not travel read only a page.',
    'quote_32': 'Patience is the companion of wisdom.',
    'quote_33': 'To fall in love with God is the greatest romance; to seek him the greatest adventure.',
    // Descartes
    'quote_34': 'I think, therefore I am.',
    // Epictetus
    'quote_35': 'No man is free who is not master of himself.',
    'quote_36': 'First say to yourself what you would be; and then do what you have to do.',
    // Thomas Aquinas
    'quote_37': 'To one who has faith, no explanation is necessary. To one without faith, no explanation is possible.',
    'quote_38': 'There is nothing on this earth more to be prized than true friendship.',
    // Pythagoras
    'quote_39': 'Be silent, or say something better than silence.',
    'quote_40': 'No one is free who has not obtained the empire of himself.',
    // Leibniz
    'quote_41': 'Nothing is more important than to see the sources of invention, which are more interesting than the inventions themselves.',
    // Euler
    'quote_42': 'Mathematicians have tried in vain to discover some order in the sequence of prime numbers. We have reason to believe that it is a mystery.',
    // Heraclitus
    'quote_43': 'The only constant in life is change.',
    'quote_44': 'Much learning does not teach understanding.',
    // Boethius
    'quote_45': 'In other living creatures, ignorance of self is nature; in man it is vice.',
    // Cicero
    'quote_46': 'A room without books is like a body without a soul.',
    'quote_47': 'The authority of those who teach is often an obstacle to those who want to learn.',

    // --- Identity phrases ---
    'identityPhrase': 'Your mind is under construction.',
    'currentFocus': 'CURRENT FOCUS',
    'beginSession': 'Begin Session',

    // --- Tutorial ---
    'tutorialStep1Title': 'Welcome to Axiom',
    'tutorialStep1Body': 'This is a quiet place for building your mind. No noise, no distractions \u2014 just your work and your growth.',
    'tutorialStep2Title': 'Start with a Project',
    'tutorialStep2Body': 'A book you\u2019re studying. A skill you\u2019re building. Give it a name, and Axiom will help you track every hour you invest.',
    'tutorialStep3Title': 'Focus Sessions',
    'tutorialStep3Body': 'Start a timer, do the work, stay present. Axiom counts your time honestly \u2014 no shortcuts.',
    'tutorialStep4Title': 'Reflect After Each Session',
    'tutorialStep4Body': 'What did you work on? What did you understand? What did you produce? Three questions that turn effort into knowledge.',
    'tutorialStep5Title': 'Your Focus Guard',
    'tutorialStep5Body': 'Leave the app during a session and Axiom will notice. It\u2019s not punishment \u2014 it\u2019s honesty.',
    'tutorialStep6Title': 'Milestones That Matter',
    'tutorialStep6Body': 'Hours accumulate. Streaks grow. From your first spark to the depth of mastery \u2014 every step is recorded.',
    'tutorialStep7Title': 'Your Construction Begins Now',
    'tutorialStep7Body': 'Create your first project. Start your first session. The rest is patience, discipline, and time.',
    'skip': 'Skip',
    'next': 'Next',
    'previous': 'Back',
    'getStarted': 'Get Started',

    // --- Focus Guard & Settings ---
    'focusGuardExplanation': 'During a session, Axiom detects if you leave the app and shows a warning. Keep your sessions honest.',
    'focusSettings': 'FOCUS',
    'focusExitAlert': 'Focus exit alert',
    'focusExitAlertDesc': 'Show warning when you leave the app during a session',
    'inactivityAlert': 'Return reminder',
    'inactivityAlertDesc': 'Remind you to come back after 24 hours of inactivity',

    // --- Reset construction ---
    'dataSettings': 'DATA',
    'resetConstruction': 'Reset construction',
    'resetConstructionDesc': 'Restart your construction day count and streaks',
    'resetConstructionTitle': 'Reset construction?',
    'resetConstructionConfirm': 'This will restart your construction days and reset all streaks to zero. Your projects and session history will be preserved.\n\nThis action cannot be undone.',
    'resetConstructionDone': 'Construction reset. Day one begins now.',

    // --- Contact ---
    'contactSection': 'CONTACT',
    'contactCreator': 'Contact the creator',
    'contactCreatorDesc': 'Suggestions, partnerships, improvements, or feedback',
    'contactCreatorCopied': 'Email copied',

    // --- Inactivity messages ---
    'inactivity_0': 'Did you abandon the person you wanted to become?',
    'inactivity_1': 'Your construction is waiting for you.',
    'inactivity_2': 'Axiom noticed your silence today.',
    'inactivity_3': 'Discipline is built when motivation disappears.',
    'inactivity_4': 'One day away becomes a habit faster than you think.',
    'inactivity_5': 'The mind you\u2019re building doesn\u2019t build itself.',
    'inactivity_6': 'Silence is rest. Absence is something else.',
    'inactivity_7': 'A single session today changes the trajectory of the week.',
  };

  // =========================================================================
  // PORTUGUESE
  // =========================================================================
  static const _pt = {
    // --- App ---
    'appName': 'AXIOM',
    'daysInConstruction': 'dias em constru\u00e7\u00e3o',
    'startDeepSession': 'Iniciar Sess\u00e3o Profunda',
    'createProject': 'Criar Projeto',
    'sessions': 'SESS\u00d5ES',
    'hours': 'HORAS',
    'outputs': 'ENTREGAS',
    'streak': 'SEQU\u00caNCIA',
    'projectFocus': 'FOCO DO PROJETO',
    'viewAll': 'Ver todos',
    'viewRecords': 'Ver registros',
    'nextMilestone': 'PR\u00d3XIMO MARCO',
    'noProjectsYet': 'Nenhum projeto ainda',
    'noProjectsDesc': 'Crie seu primeiro projeto intelectual\npara come\u00e7ar a acompanhar seu crescimento.',
    'noSessionsYet': 'Nenhuma sess\u00e3o ainda',
    'noSessionsDesc': 'Complete uma sess\u00e3o de trabalho profundo\npara ver sua linha do tempo.',
    'newProject': 'Novo Projeto',
    'projectName': 'Nome do projeto',
    'category': 'Categoria',
    'goalOutput': 'Meta / resultado desejado',
    'goalHint': 'ex. Terminar exerc\u00edcios do Cap\u00edtulo 5',
    'difficulty': 'DIFICULDADE',
    'easy': 'F\u00e1cil',
    'medium': 'M\u00e9dio',
    'hard': 'Dif\u00edcil',
    'saveProject': 'Salvar Projeto',
    'required': 'Obrigat\u00f3rio',
    'project': 'PROJETO',
    'selectProject': 'Selecionar projeto',
    'readyWhenYouAre': 'Pronto quando voc\u00ea estiver',
    'deepWorkInProgress': 'Trabalho profundo em andamento',
    'paused': 'Pausado',
    'start': 'Iniciar',
    'pause': 'Pausar',
    'resume': 'Retomar',
    'finish': 'Finalizar',
    'discardSession': 'Descartar sess\u00e3o',
    'discard': 'Descartar',
    'reflect': 'REFLETIR',
    'whatWorkedOn': 'No que voc\u00ea trabalhou?',
    'whatUnderstood': 'O que voc\u00ea entendeu?',
    'whatOutput': 'Qual resultado concreto voc\u00ea produziu?',
    'saveSession': 'Salvar Sess\u00e3o',
    'sessionSaved': 'Sess\u00e3o salva',
    'today': 'HOJE',
    'yesterday': 'ONTEM',
    'total': 'total',
    'settings': 'Configura\u00e7\u00f5es',
    'appearance': 'APAR\u00caNCIA',
    'dark': 'Escuro',
    'light': 'Claro',
    'system': 'Sistema',
    'language': 'IDIOMA',
    'about': 'SOBRE',
    'version': 'Vers\u00e3o',
    'intellectualGrowthTracker': 'Rastreador de crescimento intelectual',
    'deleteProject': 'Excluir projeto?',
    'deleteProjectConfirm': 'Isso excluir\u00e1 permanentemente este projeto e todas as suas sess\u00f5es.',
    'cancel': 'Cancelar',
    'delete': 'Excluir',
    'sessionHistory': 'HIST\u00d3RICO DE SESS\u00d5ES',
    'noSessionsForProject': 'Nenhuma sess\u00e3o ainda para este projeto.',
    'towardMilestone': 'rumo ao marco',
    'goal': 'META',
    'session': 'Sess\u00e3o',
    'home': 'In\u00edcio',
    'projects': 'Projetos',
    'timeline': 'Linha do Tempo',
    'records': 'Registros',
    'distractionGuard': 'GUARDI\u00c3O DE FOCO',
    'distractionGuardActive': 'Guardi\u00e3o de Foco ativo',
    'focusInterrupted': 'Foco interrompido',
    'focusInterruptedDesc': 'Voc\u00ea saiu do app. Volte para manter sua sess\u00e3o honesta.',
    'stayFocused': 'Mantenha o foco. Seu tempo est\u00e1 sendo registrado.',
    'allowedApps': 'Apps permitidos durante a sess\u00e3o:',
    'allowedAppsDesc': 'S\u00f3 conte sess\u00f5es onde voc\u00ea manteve o foco. Sair do app acionar\u00e1 um aviso.',
    'createProjectFirst': 'Crie um projeto primeiro\npara iniciar uma sess\u00e3o.',
    'activeProject': 'PROJETO ATIVO',
    'noReflection': 'Nenhuma nota de reflex\u00e3o registrada.',
    'whatWasWorkedOn': 'NO QUE FOI TRABALHADO',
    'whatWasUnderstood': 'O QUE FOI COMPREENDIDO',
    'concreteOutput': 'RESULTADO CONCRETO',

    // --- Achievement categories ---
    'catFocusTime': 'TEMPO DE FOCO',
    'catStreak': 'SEQU\u00caNCIAS',
    'catProject': 'PROJETOS',
    'catOutput': 'ENTREGAS',
    'catCategorySpecific': 'ESPECIALIZA\u00c7\u00d5ES',
    'allRecordsUnlocked': 'Todos os registros desbloqueados',

    // --- Focus Time achievements ---
    'ach_focus_1h': 'Primeira Centelha',
    'ach_focus_1h_desc': '1 hora de trabalho intelectual focado',
    'ach_focus_10h': 'Aprendiz do Foco',
    'ach_focus_10h_desc': '10 horas de pr\u00e1tica deliberada e profunda',
    'ach_focus_50h': 'Funda\u00e7\u00e3o do Estudioso',
    'ach_focus_50h_desc': '50 horas investidas em crescimento intelectual',
    'ach_focus_100h': 'Trabalhador Profundo',
    'ach_focus_100h_desc': '100 horas de concentra\u00e7\u00e3o sustentada',
    'ach_focus_250h': 'Arquiteto da Disciplina',
    'ach_focus_250h_desc': '250 horas de constru\u00e7\u00e3o met\u00f3dica',
    'ach_focus_500h': 'Mestre do M\u00e9todo',
    'ach_focus_500h_desc': '500 horas de labor intelectual rigoroso',
    'ach_focus_1000h': 'Mente Euclidiana',
    'ach_focus_1000h_desc': '1000 horas \u2014 a geometria da persist\u00eancia',
    'ach_focus_2500h': 'Profundidade Arquimediana',
    'ach_focus_2500h_desc': '2500 horas \u2014 profundo o bastante para mover a terra',
    'ach_focus_5000h': 'For\u00e7a Newtoniana',
    'ach_focus_5000h_desc': '5000 horas \u2014 uma for\u00e7a intelectual imov\u00edvel',

    // --- Streak achievements ---
    'ach_streak_3': 'Primeira Continuidade',
    'ach_streak_3_desc': '3 dias consecutivos de constru\u00e7\u00e3o',
    'ach_streak_7': 'Disciplina Semanal',
    'ach_streak_7_desc': '7 dias consecutivos de trabalho intelectual',
    'ach_streak_14': 'Quinzena de Ordem',
    'ach_streak_14_desc': '14 dias consecutivos de pr\u00e1tica deliberada',
    'ach_streak_30': 'M\u00eas de Constru\u00e7\u00e3o',
    'ach_streak_30_desc': '30 dias consecutivos \u2014 h\u00e1bito forjado',
    'ach_streak_100': 'S\u00e9culo de Disciplina',
    'ach_streak_100_desc': '100 dias consecutivos de constru\u00e7\u00e3o focada',
    'ach_streak_365': 'Ano de Ascens\u00e3o Intelectual',
    'ach_streak_365_desc': '365 dias consecutivos \u2014 uma \u00f3rbita completa de crescimento',

    // --- Project achievements ---
    'ach_proj_1': 'Primeiro Axioma',
    'ach_proj_1_desc': 'Criou seu primeiro projeto intelectual',
    'ach_proj_3': 'Mente Estruturada',
    'ach_proj_3_desc': '3 projetos ativos em constru\u00e7\u00e3o',
    'ach_proj_complete_1': 'Obra Conclu\u00edda',
    'ach_proj_complete_1_desc': 'Completou um marco completo de projeto',
    'ach_proj_complete_5': 'Construtor de Sistemas',
    'ach_proj_complete_5_desc': '5 projetos levados \u00e0 conclus\u00e3o',
    'ach_proj_complete_10': 'Arquiteto do Conhecimento',
    'ach_proj_complete_10_desc': '10 projetos conclu\u00eddos \u2014 um corpo de obra',

    // --- Output achievements ---
    'ach_output_1': 'Primeira Entrega Concreta',
    'ach_output_1_desc': 'Produziu seu primeiro resultado tang\u00edvel',
    'ach_output_10': 'Construtor de Evid\u00eancias',
    'ach_output_10_desc': '10 entregas concretas documentadas',
    'ach_output_50': 'Produtor de Conhecimento',
    'ach_output_50_desc': '50 entregas \u2014 um corpus intelectual crescente',
    'ach_output_100': 'Construtor de Corpus',
    'ach_output_100_desc': '100 entregas \u2014 um corpo substancial de evid\u00eancias',

    // --- Category-specific achievements ---
    'ach_cat_math_100': 'Ge\u00f3metra',
    'ach_cat_math_100_desc': '100 horas no caminho da Matem\u00e1tica',
    'ach_cat_math_500': 'No Caminho Euclidiano',
    'ach_cat_math_500_desc': '500 horas de constru\u00e7\u00e3o matem\u00e1tica',
    'ach_cat_math_1000': 'N\u00edvel Euclides',
    'ach_cat_math_1000_desc': '1000 horas \u2014 maestria pela geometria',
    'ach_cat_prog_100': 'Construtor',
    'ach_cat_prog_100_desc': '100 horas de Programa\u00e7\u00e3o deliberada',
    'ach_cat_prog_500': 'Artes\u00e3o de Sistemas',
    'ach_cat_prog_500_desc': '500 horas construindo sistemas com precis\u00e3o',
    'ach_cat_prog_1000': 'N\u00edvel Arquiteto',
    'ach_cat_prog_1000_desc': '1000 horas \u2014 software como arquitetura',
    'ach_cat_write_100': 'Escriba',
    'ach_cat_write_100_desc': '100 horas dedicadas ao of\u00edcio da Escrita',
    'ach_cat_write_500': 'Ensa\u00edsta',
    'ach_cat_write_500_desc': '500 horas moldando pensamento em prosa',
    'ach_cat_write_1000': 'Mente Autoral',
    'ach_cat_write_1000_desc': '1000 horas \u2014 uma vida de pensamento escrito',
    'ach_cat_phil_100': 'Buscador',
    'ach_cat_phil_100_desc': '100 horas de investiga\u00e7\u00e3o filos\u00f3fica',
    'ach_cat_phil_500': 'Dialetician',
    'ach_cat_phil_500_desc': '500 horas examinando a verdade pela raz\u00e3o',
    'ach_cat_phil_1000': 'N\u00edvel Aristot\u00e9lico',
    'ach_cat_phil_1000_desc': '1000 horas \u2014 sabedoria perseguida sistematicamente',
    'ach_cat_read_100': 'Leitor',
    'ach_cat_read_100_desc': '100 horas absortas em Leitura focada',
    'ach_cat_read_500': 'Mente Biblioteca',
    'ach_cat_read_500_desc': '500 horas construindo uma biblioteca interior',
    'ach_cat_read_1000': 'N\u00edvel Humanista',
    'ach_cat_read_1000_desc': '1000 horas \u2014 amplitude humanista de leitura',

    // --- Quotes (48 total) ---
    'quote_0': 'N\u00f3s somos aquilo que fazemos repetidamente. A excel\u00eancia n\u00e3o \u00e9 um ato, mas um h\u00e1bito.',
    'quote_1': 'As ra\u00edzes da educa\u00e7\u00e3o s\u00e3o amargas, mas o fruto \u00e9 doce.',
    'quote_2': 'Conhecer a si mesmo \u00e9 o princ\u00edpio de toda sabedoria.',
    'quote_3': 'Quanto mais voc\u00ea sabe, mais percebe que n\u00e3o sabe.',
    'quote_4': 'N\u00e3o h\u00e1 caminho real para a geometria.',
    'quote_5': 'N\u00e3o \u00e9 que tenhamos pouco tempo de vida, mas que desperdi\u00e7amos muito dele.',
    'quote_6': 'A sorte \u00e9 o que acontece quando a prepara\u00e7\u00e3o encontra a oportunidade.',
    'quote_7': 'As dificuldades fortalecem a mente, assim como o trabalho fortalece o corpo.',
    'quote_8': 'Enquanto desperdi\u00e7amos tempo hesitando, a vida vai embora.',
    'quote_9': 'N\u00e3o \u00e9 porque as coisas s\u00e3o dif\u00edceis que n\u00e3o ousamos; \u00e9 porque n\u00e3o ousamos que elas s\u00e3o dif\u00edceis.',
    'quote_10': 'O come\u00e7o \u00e9 a parte mais importante da obra.',
    'quote_11': 'Uma vida n\u00e3o examinada n\u00e3o vale a pena ser vivida.',
    'quote_12': 'A ignor\u00e2ncia \u00e9 a raiz de todo mal.',
    'quote_13': 'N\u00e3o perca mais tempo discutindo o que um homem bom deveria ser. Seja um.',
    'quote_14': 'O obst\u00e1culo para a a\u00e7\u00e3o impulsiona a a\u00e7\u00e3o. O que est\u00e1 no caminho se torna o caminho.',
    'quote_15': 'Voc\u00ea tem poder sobre sua mente, n\u00e3o sobre os eventos externos. Perceba isso e encontrar\u00e1 for\u00e7a.',
    'quote_16': 'Pense no que voc\u00ea tem, n\u00e3o no que lhe falta.',
    'quote_17': 'Todos os problemas do homem v\u00eam de sua incapacidade de ficar quieto em um quarto.',
    'quote_18': 'O cora\u00e7\u00e3o tem raz\u00f5es que a pr\u00f3pria raz\u00e3o desconhece.',
    'quote_19': 'Se vi mais longe, foi por estar sobre os ombros de gigantes.',
    'quote_20': 'O que sabemos \u00e9 uma gota; o que n\u00e3o sabemos \u00e9 um oceano.',
    'quote_21': 'N\u00e3o \u00e9 o conhecimento, mas o ato de aprender que proporciona o maior prazer.',
    'quote_22': 'Poucos, mas maduros.',
    'quote_23': 'Aprender nunca cansa a mente.',
    'quote_24': 'A simplicidade \u00e9 a sofistica\u00e7\u00e3o suprema.',
    'quote_25': 'Estudar sem desejo estraga a mem\u00f3ria.',
    'quote_26': 'D\u00ea-me um ponto de apoio e moverei a terra.',
    'quote_27': 'Com n\u00fameros, pode-se demonstrar tudo.',
    'quote_28': 'Grandes coisas s\u00e3o feitas de pequenas coisas feitas com grande amor.',
    'quote_29': 'N\u00e3o deixes tua vida ser est\u00e9ril. S\u00ea \u00fatil. Abre caminho.',
    'quote_30': 'Come\u00e7a e recome\u00e7a cada dia. Nisso est\u00e1 a santidade.',
    'quote_31': 'O mundo \u00e9 um livro, e quem n\u00e3o viaja l\u00ea apenas uma p\u00e1gina.',
    'quote_32': 'A paci\u00eancia \u00e9 a companheira da sabedoria.',
    'quote_33': 'Apaixonar-se por Deus \u00e9 o maior romance; busc\u00e1-lo, a maior aventura.',
    'quote_34': 'Penso, logo existo.',
    'quote_35': 'Nenhum homem \u00e9 livre se n\u00e3o \u00e9 senhor de si mesmo.',
    'quote_36': 'Primeiro diga a si mesmo o que quer ser; depois fa\u00e7a o que precisa fazer.',
    'quote_37': 'Para quem tem f\u00e9, nenhuma explica\u00e7\u00e3o \u00e9 necess\u00e1ria. Para quem n\u00e3o tem, nenhuma \u00e9 poss\u00edvel.',
    'quote_38': 'N\u00e3o h\u00e1 nada nesta terra mais precioso do que a verdadeira amizade.',
    'quote_39': 'Cale-se, ou diga algo melhor que o sil\u00eancio.',
    'quote_40': 'Ningu\u00e9m \u00e9 livre se n\u00e3o conquistou o imp\u00e9rio de si mesmo.',
    'quote_41': 'Nada \u00e9 mais importante do que ver as fontes da inven\u00e7\u00e3o, que s\u00e3o mais interessantes que as pr\u00f3prias inven\u00e7\u00f5es.',
    'quote_42': 'Os matem\u00e1ticos tentaram em v\u00e3o descobrir alguma ordem na sequ\u00eancia dos n\u00fameros primos. Temos raz\u00f5es para acreditar que \u00e9 um mist\u00e9rio.',
    'quote_43': 'A \u00fanica constante na vida \u00e9 a mudan\u00e7a.',
    'quote_44': 'Muito aprendizado n\u00e3o ensina compreens\u00e3o.',
    'quote_45': 'Nos outros seres vivos, a ignor\u00e2ncia de si \u00e9 natureza; no homem, \u00e9 v\u00edcio.',
    'quote_46': 'Um quarto sem livros \u00e9 como um corpo sem alma.',
    'quote_47': 'A autoridade de quem ensina muitas vezes \u00e9 um obst\u00e1culo para quem quer aprender.',

    // --- Identity phrases ---
    'identityPhrase': 'Sua mente est\u00e1 em constru\u00e7\u00e3o.',
    'currentFocus': 'FOCO ATUAL',
    'beginSession': 'Iniciar Sess\u00e3o',

    // --- Tutorial ---
    'tutorialStep1Title': 'Bem-vindo ao Axiom',
    'tutorialStep1Body': 'Um lugar silencioso para construir sua mente. Sem ru\u00eddo, sem distra\u00e7\u00f5es \u2014 s\u00f3 o seu trabalho e o seu crescimento.',
    'tutorialStep2Title': 'Comece com um Projeto',
    'tutorialStep2Body': 'Um livro que voc\u00ea est\u00e1 estudando. Uma habilidade que est\u00e1 construindo. D\u00ea um nome, e o Axiom vai registrar cada hora investida.',
    'tutorialStep3Title': 'Sess\u00f5es de Foco',
    'tutorialStep3Body': 'Inicie o timer, fa\u00e7a o trabalho, esteja presente. O Axiom conta seu tempo com honestidade \u2014 sem atalhos.',
    'tutorialStep4Title': 'Reflita Depois de Cada Sess\u00e3o',
    'tutorialStep4Body': 'No que voc\u00ea trabalhou? O que compreendeu? O que produziu? Tr\u00eas perguntas que transformam esfor\u00e7o em conhecimento.',
    'tutorialStep5Title': 'Seu Guardi\u00e3o de Foco',
    'tutorialStep5Body': 'Se voc\u00ea sair do app durante uma sess\u00e3o, o Axiom vai perceber. N\u00e3o \u00e9 puni\u00e7\u00e3o \u2014 \u00e9 honestidade.',
    'tutorialStep6Title': 'Marcos que Importam',
    'tutorialStep6Body': 'As horas se acumulam. As sequ\u00eancias crescem. Da primeira centelha at\u00e9 a profundidade da maestria \u2014 cada passo \u00e9 registrado.',
    'tutorialStep7Title': 'Sua Constru\u00e7\u00e3o Come\u00e7a Agora',
    'tutorialStep7Body': 'Crie seu primeiro projeto. Inicie sua primeira sess\u00e3o. O resto \u00e9 paci\u00eancia, disciplina e tempo.',
    'skip': 'Pular',
    'next': 'Pr\u00f3ximo',
    'previous': 'Voltar',
    'getStarted': 'Come\u00e7ar',

    // --- Focus Guard & Settings ---
    'focusGuardExplanation': 'Durante uma sess\u00e3o, o Axiom percebe se voc\u00ea sai do app e mostra um aviso. Mantenha suas sess\u00f5es honestas.',
    'focusSettings': 'FOCO',
    'focusExitAlert': 'Alerta de sa\u00edda',
    'focusExitAlertDesc': 'Avisar quando voc\u00ea sair do app durante uma sess\u00e3o',
    'inactivityAlert': 'Lembrete de retorno',
    'inactivityAlertDesc': 'Lembrar de voltar ap\u00f3s 24 horas de inatividade',

    // --- Reset construction ---
    'dataSettings': 'DADOS',
    'resetConstruction': 'Reiniciar constru\u00e7\u00e3o',
    'resetConstructionDesc': 'Reiniciar contagem de dias e sequ\u00eancias',
    'resetConstructionTitle': 'Reiniciar constru\u00e7\u00e3o?',
    'resetConstructionConfirm': 'Isso vai zerar seus dias de constru\u00e7\u00e3o e todas as sequ\u00eancias. Seus projetos e hist\u00f3rico de sess\u00f5es ser\u00e3o mantidos.\n\nEssa a\u00e7\u00e3o n\u00e3o pode ser desfeita.',
    'resetConstructionDone': 'Constru\u00e7\u00e3o reiniciada. Dia um come\u00e7a agora.',

    // --- Contact ---
    'contactSection': 'CONTATO',
    'contactCreator': 'Falar com o criador',
    'contactCreatorDesc': 'Sugest\u00f5es, parcerias, melhorias ou feedback',
    'contactCreatorCopied': 'Email copiado',

    // --- Inactivity messages ---
    'inactivity_0': 'Voc\u00ea abandonou a pessoa que queria se tornar?',
    'inactivity_1': 'Sua constru\u00e7\u00e3o est\u00e1 esperando por voc\u00ea.',
    'inactivity_2': 'O Axiom sentiu seu sil\u00eancio hoje.',
    'inactivity_3': 'A disciplina se constr\u00f3i quando a motiva\u00e7\u00e3o desaparece.',
    'inactivity_4': 'Um dia longe se torna h\u00e1bito mais r\u00e1pido do que voc\u00ea imagina.',
    'inactivity_5': 'A mente que voc\u00ea est\u00e1 construindo n\u00e3o se constr\u00f3i sozinha.',
    'inactivity_6': 'Sil\u00eancio \u00e9 descanso. Aus\u00eancia \u00e9 outra coisa.',
    'inactivity_7': 'Uma \u00fanica sess\u00e3o hoje muda a trajet\u00f3ria da semana.',
  };

  // =========================================================================
  // SPANISH
  // =========================================================================
  static const _es = {
    // --- App ---
    'appName': 'AXIOM',
    'daysInConstruction': 'd\u00edas en construcci\u00f3n',
    'startDeepSession': 'Iniciar Sesi\u00f3n Profunda',
    'createProject': 'Crear Proyecto',
    'sessions': 'SESIONES',
    'hours': 'HORAS',
    'outputs': 'ENTREGAS',
    'streak': 'RACHA',
    'projectFocus': 'ENFOQUE DEL PROYECTO',
    'viewAll': 'Ver todos',
    'viewRecords': 'Ver registros',
    'nextMilestone': 'PR\u00d3XIMO HITO',
    'noProjectsYet': 'Ning\u00fan proyecto a\u00fan',
    'noProjectsDesc': 'Crea tu primer proyecto intelectual\npara empezar a seguir tu crecimiento.',
    'noSessionsYet': 'Ninguna sesi\u00f3n a\u00fan',
    'noSessionsDesc': 'Completa una sesi\u00f3n de trabajo profundo\npara ver tu l\u00ednea de tiempo.',
    'newProject': 'Nuevo Proyecto',
    'projectName': 'Nombre del proyecto',
    'category': 'Categor\u00eda',
    'goalOutput': 'Meta / resultado deseado',
    'goalHint': 'ej. Terminar ejercicios del Cap\u00edtulo 5',
    'difficulty': 'DIFICULTAD',
    'easy': 'F\u00e1cil',
    'medium': 'Medio',
    'hard': 'Dif\u00edcil',
    'saveProject': 'Guardar Proyecto',
    'required': 'Requerido',
    'project': 'PROYECTO',
    'selectProject': 'Seleccionar proyecto',
    'readyWhenYouAre': 'Listo cuando t\u00fa lo est\u00e9s',
    'deepWorkInProgress': 'Trabajo profundo en curso',
    'paused': 'Pausado',
    'start': 'Iniciar',
    'pause': 'Pausar',
    'resume': 'Reanudar',
    'finish': 'Finalizar',
    'discardSession': 'Descartar sesi\u00f3n',
    'discard': 'Descartar',
    'reflect': 'REFLEXIONAR',
    'whatWorkedOn': '\u00bfEn qu\u00e9 trabajaste?',
    'whatUnderstood': '\u00bfQu\u00e9 comprendiste?',
    'whatOutput': '\u00bfQu\u00e9 resultado concreto produjiste?',
    'saveSession': 'Guardar Sesi\u00f3n',
    'sessionSaved': 'Sesi\u00f3n guardada',
    'today': 'HOY',
    'yesterday': 'AYER',
    'total': 'total',
    'settings': 'Configuraci\u00f3n',
    'appearance': 'APARIENCIA',
    'dark': 'Oscuro',
    'light': 'Claro',
    'system': 'Sistema',
    'language': 'IDIOMA',
    'about': 'ACERCA DE',
    'version': 'Versi\u00f3n',
    'intellectualGrowthTracker': 'Rastreador de crecimiento intelectual',
    'deleteProject': '\u00bfEliminar proyecto?',
    'deleteProjectConfirm': 'Esto eliminar\u00e1 permanentemente este proyecto y todas sus sesiones.',
    'cancel': 'Cancelar',
    'delete': 'Eliminar',
    'sessionHistory': 'HISTORIAL DE SESIONES',
    'noSessionsForProject': 'Ninguna sesi\u00f3n a\u00fan para este proyecto.',
    'towardMilestone': 'hacia el hito',
    'goal': 'META',
    'session': 'Sesi\u00f3n',
    'home': 'Inicio',
    'projects': 'Proyectos',
    'timeline': 'Cronolog\u00eda',
    'records': 'Registros',
    'distractionGuard': 'GUARDIA DE ENFOQUE',
    'distractionGuardActive': 'Guardia de Enfoque activa',
    'focusInterrupted': 'Enfoque interrumpido',
    'focusInterruptedDesc': 'Saliste de la app. Vuelve para mantener tu sesi\u00f3n honesta.',
    'stayFocused': 'Mant\u00e9n el enfoque. Tu tiempo est\u00e1 siendo registrado.',
    'allowedApps': 'Apps permitidas durante la sesi\u00f3n:',
    'allowedAppsDesc': 'Solo cuenta sesiones donde mantuviste el enfoque. Salir de la app activar\u00e1 una advertencia.',
    'createProjectFirst': 'Crea un proyecto primero\npara iniciar una sesi\u00f3n.',
    'activeProject': 'PROYECTO ACTIVO',
    'noReflection': 'Sin notas de reflexi\u00f3n registradas.',
    'whatWasWorkedOn': 'EN QU\u00c9 SE TRABAJ\u00d3',
    'whatWasUnderstood': 'QU\u00c9 SE COMPRENDI\u00d3',
    'concreteOutput': 'RESULTADO CONCRETO',

    // --- Achievement categories ---
    'catFocusTime': 'TIEMPO DE ENFOQUE',
    'catStreak': 'RACHAS',
    'catProject': 'PROYECTOS',
    'catOutput': 'ENTREGAS',
    'catCategorySpecific': 'ESPECIALIZACIONES',
    'allRecordsUnlocked': 'Todos los registros desbloqueados',

    // --- Focus Time achievements ---
    'ach_focus_1h': 'Primera Chispa',
    'ach_focus_1h_desc': '1 hora de trabajo intelectual enfocado',
    'ach_focus_10h': 'Aprendiz del Enfoque',
    'ach_focus_10h_desc': '10 horas de pr\u00e1ctica profunda y deliberada',
    'ach_focus_50h': 'Fundamento del Erudito',
    'ach_focus_50h_desc': '50 horas invertidas en crecimiento intelectual',
    'ach_focus_100h': 'Trabajador Profundo',
    'ach_focus_100h_desc': '100 horas de concentraci\u00f3n sostenida',
    'ach_focus_250h': 'Arquitecto de la Disciplina',
    'ach_focus_250h_desc': '250 horas de construcci\u00f3n met\u00f3dica',
    'ach_focus_500h': 'Maestro del M\u00e9todo',
    'ach_focus_500h_desc': '500 horas de labor intelectual riguroso',
    'ach_focus_1000h': 'Mente Euclidiana',
    'ach_focus_1000h_desc': '1000 horas \u2014 la geometr\u00eda de la persistencia',
    'ach_focus_2500h': 'Profundidad Arquimediana',
    'ach_focus_2500h_desc': '2500 horas \u2014 profundo como para mover la tierra',
    'ach_focus_5000h': 'Fuerza Newtoniana',
    'ach_focus_5000h_desc': '5000 horas \u2014 una fuerza intelectual inamovible',

    // --- Streak achievements ---
    'ach_streak_3': 'Primera Continuidad',
    'ach_streak_3_desc': '3 d\u00edas consecutivos de construcci\u00f3n',
    'ach_streak_7': 'Disciplina Semanal',
    'ach_streak_7_desc': '7 d\u00edas consecutivos de trabajo intelectual',
    'ach_streak_14': 'Quincena de Orden',
    'ach_streak_14_desc': '14 d\u00edas consecutivos de pr\u00e1ctica deliberada',
    'ach_streak_30': 'Mes de Construcci\u00f3n',
    'ach_streak_30_desc': '30 d\u00edas consecutivos \u2014 h\u00e1bito forjado',
    'ach_streak_100': 'Siglo de Disciplina',
    'ach_streak_100_desc': '100 d\u00edas consecutivos de construcci\u00f3n enfocada',
    'ach_streak_365': 'A\u00f1o de Ascenso Intelectual',
    'ach_streak_365_desc': '365 d\u00edas consecutivos \u2014 una \u00f3rbita completa de crecimiento',

    // --- Project achievements ---
    'ach_proj_1': 'Primer Axioma',
    'ach_proj_1_desc': 'Creaste tu primer proyecto intelectual',
    'ach_proj_3': 'Mente Estructurada',
    'ach_proj_3_desc': '3 proyectos activos en construcci\u00f3n',
    'ach_proj_complete_1': 'Obra Terminada',
    'ach_proj_complete_1_desc': 'Completaste un hito completo de proyecto',
    'ach_proj_complete_5': 'Constructor de Sistemas',
    'ach_proj_complete_5_desc': '5 proyectos llevados a conclusi\u00f3n',
    'ach_proj_complete_10': 'Arquitecto del Conocimiento',
    'ach_proj_complete_10_desc': '10 proyectos completados \u2014 un cuerpo de obra',

    // --- Output achievements ---
    'ach_output_1': 'Primera Entrega Concreta',
    'ach_output_1_desc': 'Produjiste tu primer resultado tangible',
    'ach_output_10': 'Constructor de Evidencias',
    'ach_output_10_desc': '10 entregas concretas documentadas',
    'ach_output_50': 'Productor de Conocimiento',
    'ach_output_50_desc': '50 entregas \u2014 un corpus intelectual creciente',
    'ach_output_100': 'Constructor de Corpus',
    'ach_output_100_desc': '100 entregas \u2014 un cuerpo sustancial de evidencias',

    // --- Category-specific achievements ---
    'ach_cat_math_100': 'Ge\u00f3metra',
    'ach_cat_math_100_desc': '100 horas en el camino de las Matem\u00e1ticas',
    'ach_cat_math_500': 'En el Camino Euclidiano',
    'ach_cat_math_500_desc': '500 horas de construcci\u00f3n matem\u00e1tica',
    'ach_cat_math_1000': 'Nivel Euclides',
    'ach_cat_math_1000_desc': '1000 horas \u2014 maestr\u00eda por la geometr\u00eda',
    'ach_cat_prog_100': 'Constructor',
    'ach_cat_prog_100_desc': '100 horas de Programaci\u00f3n deliberada',
    'ach_cat_prog_500': 'Artesano de Sistemas',
    'ach_cat_prog_500_desc': '500 horas construyendo sistemas con precisi\u00f3n',
    'ach_cat_prog_1000': 'Nivel Arquitecto',
    'ach_cat_prog_1000_desc': '1000 horas \u2014 software como arquitectura',
    'ach_cat_write_100': 'Escriba',
    'ach_cat_write_100_desc': '100 horas dedicadas al oficio de la Escritura',
    'ach_cat_write_500': 'Ensayista',
    'ach_cat_write_500_desc': '500 horas moldeando pensamiento en prosa',
    'ach_cat_write_1000': 'Mente Autoral',
    'ach_cat_write_1000_desc': '1000 horas \u2014 una vida de pensamiento escrito',
    'ach_cat_phil_100': 'Buscador',
    'ach_cat_phil_100_desc': '100 horas de investigaci\u00f3n filos\u00f3fica',
    'ach_cat_phil_500': 'Dial\u00e9ctico',
    'ach_cat_phil_500_desc': '500 horas examinando la verdad por la raz\u00f3n',
    'ach_cat_phil_1000': 'Nivel Aristot\u00e9lico',
    'ach_cat_phil_1000_desc': '1000 horas \u2014 sabidur\u00eda perseguida sistem\u00e1ticamente',
    'ach_cat_read_100': 'Lector',
    'ach_cat_read_100_desc': '100 horas absortas en Lectura enfocada',
    'ach_cat_read_500': 'Mente Biblioteca',
    'ach_cat_read_500_desc': '500 horas construyendo una biblioteca interior',
    'ach_cat_read_1000': 'Nivel Humanista',
    'ach_cat_read_1000_desc': '1000 horas \u2014 amplitud humanista de lectura',

    // --- Quotes (48 total) ---
    'quote_0': 'Somos lo que hacemos repetidamente. La excelencia no es un acto, sino un h\u00e1bito.',
    'quote_1': 'Las ra\u00edces de la educaci\u00f3n son amargas, pero el fruto es dulce.',
    'quote_2': 'Conocerte a ti mismo es el principio de toda sabidur\u00eda.',
    'quote_3': 'Cuanto m\u00e1s sabes, m\u00e1s te das cuenta de que no sabes.',
    'quote_4': 'No hay camino real hacia la geometr\u00eda.',
    'quote_5': 'No es que tengamos poco tiempo de vida, sino que desperdiciamos mucho de \u00e9l.',
    'quote_6': 'La suerte es lo que sucede cuando la preparaci\u00f3n encuentra la oportunidad.',
    'quote_7': 'Las dificultades fortalecen la mente, como el trabajo fortalece el cuerpo.',
    'quote_8': 'Mientras perdemos el tiempo dudando, la vida se nos escapa.',
    'quote_9': 'No es porque las cosas sean dif\u00edciles que no nos atrevemos; es porque no nos atrevemos que son dif\u00edciles.',
    'quote_10': 'El comienzo es la parte m\u00e1s importante de la obra.',
    'quote_11': 'Una vida no examinada no merece ser vivida.',
    'quote_12': 'La ignorancia es la ra\u00edz de todo mal.',
    'quote_13': 'No pierdas m\u00e1s tiempo discutiendo lo que un hombre bueno deber\u00eda ser. S\u00e9 uno.',
    'quote_14': 'El obst\u00e1culo para la acci\u00f3n impulsa la acci\u00f3n. Lo que est\u00e1 en el camino se convierte en el camino.',
    'quote_15': 'Tienes poder sobre tu mente, no sobre los eventos externos. Compr\u00e9ndelo y encontrar\u00e1s fuerza.',
    'quote_16': 'Piensa en lo que tienes, no en lo que te falta.',
    'quote_17': 'Todos los problemas del hombre vienen de su incapacidad de sentarse quieto en una habitaci\u00f3n.',
    'quote_18': 'El coraz\u00f3n tiene razones que la raz\u00f3n no conoce.',
    'quote_19': 'Si he visto m\u00e1s lejos, es porque estoy sobre los hombros de gigantes.',
    'quote_20': 'Lo que sabemos es una gota; lo que no sabemos es un oc\u00e9ano.',
    'quote_21': 'No es el conocimiento, sino el acto de aprender el que otorga el mayor placer.',
    'quote_22': 'Pocos, pero maduros.',
    'quote_23': 'Aprender nunca cansa la mente.',
    'quote_24': 'La simplicidad es la m\u00e1xima sofisticaci\u00f3n.',
    'quote_25': 'Estudiar sin deseo estropea la memoria.',
    'quote_26': 'Dadme un punto de apoyo y mover\u00e9 la tierra.',
    'quote_27': 'Con n\u00fameros se puede demostrar todo.',
    'quote_28': 'Las grandes cosas est\u00e1n hechas de peque\u00f1as cosas hechas con gran amor.',
    'quote_29': 'No dejes que tu vida sea est\u00e9ril. S\u00e9 \u00fatil. Abre camino.',
    'quote_30': 'Empieza y vuelve a empezar cada d\u00eda. En eso est\u00e1 la santidad.',
    'quote_31': 'El mundo es un libro, y quienes no viajan leen solo una p\u00e1gina.',
    'quote_32': 'La paciencia es la compa\u00f1era de la sabidur\u00eda.',
    'quote_33': 'Enamorarse de Dios es el mayor romance; buscarlo, la mayor aventura.',
    'quote_34': 'Pienso, luego existo.',
    'quote_35': 'Ning\u00fan hombre es libre si no es due\u00f1o de s\u00ed mismo.',
    'quote_36': 'Primero dite a ti mismo lo que quieres ser; luego haz lo que tengas que hacer.',
    'quote_37': 'Para quien tiene fe, ninguna explicaci\u00f3n es necesaria. Para quien no la tiene, ninguna es posible.',
    'quote_38': 'No hay nada en esta tierra m\u00e1s valioso que la verdadera amistad.',
    'quote_39': 'Calla, o di algo mejor que el silencio.',
    'quote_40': 'Nadie es libre si no ha conquistado el imperio de s\u00ed mismo.',
    'quote_41': 'Nada es m\u00e1s importante que ver las fuentes de la invenci\u00f3n, que son m\u00e1s interesantes que las propias invenciones.',
    'quote_42': 'Los matem\u00e1ticos han intentado en vano descubrir alg\u00fan orden en la secuencia de los n\u00fameros primos. Tenemos razones para creer que es un misterio.',
    'quote_43': 'La \u00fanica constante en la vida es el cambio.',
    'quote_44': 'Mucho aprendizaje no ense\u00f1a comprensi\u00f3n.',
    'quote_45': 'En los dem\u00e1s seres vivos, la ignorancia de s\u00ed es naturaleza; en el hombre, es vicio.',
    'quote_46': 'Una habitaci\u00f3n sin libros es como un cuerpo sin alma.',
    'quote_47': 'La autoridad de quien ense\u00f1a es muchas veces un obst\u00e1culo para quien quiere aprender.',

    // --- Identity phrases ---
    'identityPhrase': 'Tu mente est\u00e1 en construcci\u00f3n.',
    'currentFocus': 'ENFOQUE ACTUAL',
    'beginSession': 'Iniciar Sesi\u00f3n',

    // --- Tutorial ---
    'tutorialStep1Title': 'Bienvenido a Axiom',
    'tutorialStep1Body': 'Un lugar silencioso para construir tu mente. Sin ruido, sin distracciones \u2014 solo tu trabajo y tu crecimiento.',
    'tutorialStep2Title': 'Empieza con un Proyecto',
    'tutorialStep2Body': 'Un libro que est\u00e1s estudiando. Una habilidad que est\u00e1s construyendo. Dale un nombre, y Axiom registrar\u00e1 cada hora invertida.',
    'tutorialStep3Title': 'Sesiones de Enfoque',
    'tutorialStep3Body': 'Inicia el temporizador, haz el trabajo, est\u00e9 presente. Axiom cuenta tu tiempo con honestidad \u2014 sin atajos.',
    'tutorialStep4Title': 'Reflexiona Despu\u00e9s de Cada Sesi\u00f3n',
    'tutorialStep4Body': '\u00bfEn qu\u00e9 trabajaste? \u00bfQu\u00e9 comprendiste? \u00bfQu\u00e9 produjiste? Tres preguntas que transforman esfuerzo en conocimiento.',
    'tutorialStep5Title': 'Tu Guardia de Enfoque',
    'tutorialStep5Body': 'Si sales de la app durante una sesi\u00f3n, Axiom lo notar\u00e1. No es castigo \u2014 es honestidad.',
    'tutorialStep6Title': 'Hitos que Importan',
    'tutorialStep6Body': 'Las horas se acumulan. Las rachas crecen. Desde la primera chispa hasta la profundidad de la maestr\u00eda \u2014 cada paso queda registrado.',
    'tutorialStep7Title': 'Tu Construcci\u00f3n Empieza Ahora',
    'tutorialStep7Body': 'Crea tu primer proyecto. Inicia tu primera sesi\u00f3n. Lo dem\u00e1s es paciencia, disciplina y tiempo.',
    'skip': 'Saltar',
    'next': 'Siguiente',
    'previous': 'Atr\u00e1s',
    'getStarted': 'Comenzar',

    // --- Focus Guard & Settings ---
    'focusGuardExplanation': 'Durante una sesi\u00f3n, Axiom nota si sales de la app y muestra un aviso. Mant\u00e9n tus sesiones honestas.',
    'focusSettings': 'ENFOQUE',
    'focusExitAlert': 'Alerta de salida',
    'focusExitAlertDesc': 'Avisar cuando sales de la app durante una sesi\u00f3n',
    'inactivityAlert': 'Recordatorio de regreso',
    'inactivityAlertDesc': 'Recordarte de volver tras 24 horas de inactividad',

    // --- Reset construction ---
    'dataSettings': 'DATOS',
    'resetConstruction': 'Reiniciar construcci\u00f3n',
    'resetConstructionDesc': 'Reiniciar conteo de d\u00edas y rachas',
    'resetConstructionTitle': '\u00bfReiniciar construcci\u00f3n?',
    'resetConstructionConfirm': 'Esto reiniciar\u00e1 tus d\u00edas de construcci\u00f3n y todas las rachas a cero. Tus proyectos e historial de sesiones se conservar\u00e1n.\n\nEsta acci\u00f3n no se puede deshacer.',
    'resetConstructionDone': 'Construcci\u00f3n reiniciada. El d\u00eda uno empieza ahora.',

    // --- Contact ---
    'contactSection': 'CONTACTO',
    'contactCreator': 'Contactar al creador',
    'contactCreatorDesc': 'Sugerencias, alianzas, mejoras o feedback',
    'contactCreatorCopied': 'Email copiado',

    // --- Inactivity messages ---
    'inactivity_0': '\u00bfAbandonaste a la persona que quer\u00edas ser?',
    'inactivity_1': 'Tu construcci\u00f3n te est\u00e1 esperando.',
    'inactivity_2': 'Axiom not\u00f3 tu silencio hoy.',
    'inactivity_3': 'La disciplina se construye cuando la motivaci\u00f3n desaparece.',
    'inactivity_4': 'Un d\u00eda lejos se convierte en h\u00e1bito m\u00e1s r\u00e1pido de lo que crees.',
    'inactivity_5': 'La mente que est\u00e1s construyendo no se construye sola.',
    'inactivity_6': 'Silencio es descanso. Ausencia es otra cosa.',
    'inactivity_7': 'Una sola sesi\u00f3n hoy cambia la trayectoria de la semana.',
  };

  // =========================================================================
  // ITALIAN
  // =========================================================================
  static const _it = {
    // --- App ---
    'appName': 'AXIOM',
    'daysInConstruction': 'giorni in costruzione',
    'startDeepSession': 'Inizia Sessione Profonda',
    'createProject': 'Crea Progetto',
    'sessions': 'SESSIONI',
    'hours': 'ORE',
    'outputs': 'RISULTATI',
    'streak': 'SERIE',
    'projectFocus': 'FOCUS DEL PROGETTO',
    'viewAll': 'Vedi tutti',
    'viewRecords': 'Vedi traguardi',
    'nextMilestone': 'PROSSIMO TRAGUARDO',
    'noProjectsYet': 'Nessun progetto ancora',
    'noProjectsDesc': 'Crea il tuo primo progetto intellettuale\nper iniziare a monitorare la tua crescita.',
    'noSessionsYet': 'Nessuna sessione ancora',
    'noSessionsDesc': 'Completa una sessione di lavoro profondo\nper vedere la tua cronologia.',
    'newProject': 'Nuovo Progetto',
    'projectName': 'Nome del progetto',
    'category': 'Categoria',
    'goalOutput': 'Obiettivo / risultato desiderato',
    'goalHint': 'es. Completare esercizi del Capitolo 5',
    'difficulty': 'DIFFICOLT\u00c0',
    'easy': 'Facile',
    'medium': 'Medio',
    'hard': 'Difficile',
    'saveProject': 'Salva Progetto',
    'required': 'Obbligatorio',
    'project': 'PROGETTO',
    'selectProject': 'Seleziona progetto',
    'readyWhenYouAre': 'Pronto quando vuoi',
    'deepWorkInProgress': 'Lavoro profondo in corso',
    'paused': 'In pausa',
    'start': 'Inizia',
    'pause': 'Pausa',
    'resume': 'Riprendi',
    'finish': 'Termina',
    'discardSession': 'Scarta sessione',
    'discard': 'Scarta',
    'reflect': 'RIFLETTI',
    'whatWorkedOn': 'Su cosa hai lavorato?',
    'whatUnderstood': 'Cosa hai capito?',
    'whatOutput': 'Quale risultato concreto hai prodotto?',
    'saveSession': 'Salva Sessione',
    'sessionSaved': 'Sessione salvata',
    'today': 'OGGI',
    'yesterday': 'IERI',
    'total': 'totale',
    'settings': 'Impostazioni',
    'appearance': 'ASPETTO',
    'dark': 'Scuro',
    'light': 'Chiaro',
    'system': 'Sistema',
    'language': 'LINGUA',
    'about': 'INFO',
    'version': 'Versione',
    'intellectualGrowthTracker': 'Tracker di crescita intellettuale',
    'deleteProject': 'Eliminare progetto?',
    'deleteProjectConfirm': 'Questo eliminer\u00e0 permanentemente il progetto e tutte le sue sessioni.',
    'cancel': 'Annulla',
    'delete': 'Elimina',
    'sessionHistory': 'STORICO SESSIONI',
    'noSessionsForProject': 'Nessuna sessione ancora per questo progetto.',
    'towardMilestone': 'verso il traguardo',
    'goal': 'OBIETTIVO',
    'session': 'Sessione',
    'home': 'Home',
    'projects': 'Progetti',
    'timeline': 'Cronologia',
    'records': 'Traguardi',
    'distractionGuard': 'GUARDIA DI FOCUS',
    'distractionGuardActive': 'Guardia di Focus attiva',
    'focusInterrupted': 'Focus interrotto',
    'focusInterruptedDesc': "Hai lasciato l'app. Torna per mantenere la sessione onesta.",
    'stayFocused': 'Resta concentrato. Il tuo tempo viene registrato.',
    'allowedApps': 'App consentite durante la sessione:',
    'allowedAppsDesc': "Conta solo le sessioni in cui sei rimasto concentrato. Uscire dall'app attiver\u00e0 un avviso.",
    'createProjectFirst': 'Crea prima un progetto\nper iniziare una sessione.',
    'activeProject': 'PROGETTO ATTIVO',
    'noReflection': 'Nessuna nota di riflessione registrata.',
    'whatWasWorkedOn': 'SU COSA SI \u00c8 LAVORATO',
    'whatWasUnderstood': 'COSA SI \u00c8 COMPRESO',
    'concreteOutput': 'RISULTATO CONCRETO',

    // --- Achievement categories ---
    'catFocusTime': 'TEMPO DI FOCUS',
    'catStreak': 'SERIE',
    'catProject': 'PROGETTI',
    'catOutput': 'RISULTATI',
    'catCategorySpecific': 'SPECIALIZZAZIONI',
    'allRecordsUnlocked': 'Tutti i traguardi sbloccati',

    // --- Focus Time achievements ---
    'ach_focus_1h': 'Prima Scintilla',
    'ach_focus_1h_desc': '1 ora di lavoro intellettuale concentrato',
    'ach_focus_10h': 'Apprendista del Focus',
    'ach_focus_10h_desc': '10 ore di pratica profonda e deliberata',
    'ach_focus_50h': 'Fondamento dello Studioso',
    'ach_focus_50h_desc': '50 ore investite nella crescita intellettuale',
    'ach_focus_100h': 'Lavoratore Profondo',
    'ach_focus_100h_desc': '100 ore di concentrazione sostenuta',
    'ach_focus_250h': 'Architetto della Disciplina',
    'ach_focus_250h_desc': '250 ore di costruzione metodica',
    'ach_focus_500h': 'Maestro del Metodo',
    'ach_focus_500h_desc': '500 ore di lavoro intellettuale rigoroso',
    'ach_focus_1000h': 'Mente Euclidea',
    'ach_focus_1000h_desc': '1000 ore \u2014 la geometria della persistenza',
    'ach_focus_2500h': 'Profondit\u00e0 Archimedea',
    'ach_focus_2500h_desc': '2500 ore \u2014 abbastanza profondo da muovere la terra',
    'ach_focus_5000h': 'Forza Newtoniana',
    'ach_focus_5000h_desc': '5000 ore \u2014 una forza intellettuale inamovibile',

    // --- Streak achievements ---
    'ach_streak_3': 'Prima Continuit\u00e0',
    'ach_streak_3_desc': '3 giorni consecutivi di costruzione',
    'ach_streak_7': 'Disciplina Settimanale',
    'ach_streak_7_desc': '7 giorni consecutivi di lavoro intellettuale',
    'ach_streak_14': 'Quindicina di Ordine',
    'ach_streak_14_desc': '14 giorni consecutivi di pratica deliberata',
    'ach_streak_30': 'Mese di Costruzione',
    'ach_streak_30_desc': '30 giorni consecutivi \u2014 abitudine forgiata',
    'ach_streak_100': 'Secolo di Disciplina',
    'ach_streak_100_desc': '100 giorni consecutivi di costruzione concentrata',
    'ach_streak_365': 'Anno di Ascesa Intellettuale',
    'ach_streak_365_desc': '365 giorni consecutivi \u2014 un\u2019orbita completa di crescita',

    // --- Project achievements ---
    'ach_proj_1': 'Primo Assioma',
    'ach_proj_1_desc': 'Hai creato il tuo primo progetto intellettuale',
    'ach_proj_3': 'Mente Strutturata',
    'ach_proj_3_desc': '3 progetti attivi in costruzione',
    'ach_proj_complete_1': 'Opera Compiuta',
    'ach_proj_complete_1_desc': 'Completato un traguardo completo di progetto',
    'ach_proj_complete_5': 'Costruttore di Sistemi',
    'ach_proj_complete_5_desc': '5 progetti portati a termine',
    'ach_proj_complete_10': 'Architetto della Conoscenza',
    'ach_proj_complete_10_desc': '10 progetti completati \u2014 un corpo di opera',

    // --- Output achievements ---
    'ach_output_1': 'Primo Risultato Concreto',
    'ach_output_1_desc': 'Hai prodotto il tuo primo risultato tangibile',
    'ach_output_10': 'Costruttore di Evidenze',
    'ach_output_10_desc': '10 risultati concreti documentati',
    'ach_output_50': 'Produttore di Conoscenza',
    'ach_output_50_desc': '50 risultati \u2014 un corpus intellettuale crescente',
    'ach_output_100': 'Costruttore di Corpus',
    'ach_output_100_desc': '100 risultati \u2014 un corpo sostanziale di evidenze',

    // --- Category-specific achievements ---
    'ach_cat_math_100': 'Geometra',
    'ach_cat_math_100_desc': '100 ore sul cammino della Matematica',
    'ach_cat_math_500': 'Sul Cammino Euclideo',
    'ach_cat_math_500_desc': '500 ore di costruzione matematica',
    'ach_cat_math_1000': 'Livello Euclide',
    'ach_cat_math_1000_desc': '1000 ore \u2014 maestria attraverso la geometria',
    'ach_cat_prog_100': 'Costruttore',
    'ach_cat_prog_100_desc': '100 ore di Programmazione deliberata',
    'ach_cat_prog_500': 'Artigiano di Sistemi',
    'ach_cat_prog_500_desc': '500 ore costruendo sistemi con precisione',
    'ach_cat_prog_1000': 'Livello Architetto',
    'ach_cat_prog_1000_desc': '1000 ore \u2014 software come architettura',
    'ach_cat_write_100': 'Scriba',
    'ach_cat_write_100_desc': "100 ore dedicate all'arte della Scrittura",
    'ach_cat_write_500': 'Saggista',
    'ach_cat_write_500_desc': '500 ore plasmando il pensiero in prosa',
    'ach_cat_write_1000': 'Mente Autoriale',
    'ach_cat_write_1000_desc': '1000 ore \u2014 una vita di pensiero scritto',
    'ach_cat_phil_100': 'Cercatore',
    'ach_cat_phil_100_desc': '100 ore di indagine filosofica',
    'ach_cat_phil_500': 'Dialettico',
    'ach_cat_phil_500_desc': '500 ore esaminando la verit\u00e0 attraverso la ragione',
    'ach_cat_phil_1000': 'Livello Aristotelico',
    'ach_cat_phil_1000_desc': '1000 ore \u2014 saggezza perseguita sistematicamente',
    'ach_cat_read_100': 'Lettore',
    'ach_cat_read_100_desc': '100 ore assorbite nella Lettura concentrata',
    'ach_cat_read_500': 'Mente Biblioteca',
    'ach_cat_read_500_desc': '500 ore costruendo una biblioteca interiore',
    'ach_cat_read_1000': 'Livello Umanista',
    'ach_cat_read_1000_desc': '1000 ore \u2014 ampiezza umanista di lettura',

    // --- Quotes (48 total) ---
    'quote_0': 'Siamo ci\u00f2 che facciamo ripetutamente. L\u2019eccellenza non \u00e8 un atto, ma un\u2019abitudine.',
    'quote_1': 'Le radici dell\u2019educazione sono amare, ma il frutto \u00e8 dolce.',
    'quote_2': 'Conoscere s\u00e9 stessi \u00e8 l\u2019inizio di ogni saggezza.',
    'quote_3': 'Pi\u00f9 sai, pi\u00f9 ti rendi conto di non sapere.',
    'quote_4': 'Non esiste una via regia per la geometria.',
    'quote_5': 'Non \u00e8 che abbiamo poco tempo di vita, ma ne sprechiamo molto.',
    'quote_6': 'La fortuna \u00e8 ci\u00f2 che accade quando la preparazione incontra l\u2019opportunit\u00e0.',
    'quote_7': 'Le difficolt\u00e0 rafforzano la mente, come il lavoro rafforza il corpo.',
    'quote_8': 'Mentre perdiamo tempo a esitare, la vita scorre via.',
    'quote_9': 'Non \u00e8 perch\u00e9 le cose sono difficili che non osiamo; \u00e8 perch\u00e9 non osiamo che sono difficili.',
    'quote_10': 'L\u2019inizio \u00e8 la parte pi\u00f9 importante dell\u2019opera.',
    'quote_11': 'Una vita non esaminata non vale la pena di essere vissuta.',
    'quote_12': 'L\u2019ignoranza \u00e8 la radice di ogni male.',
    'quote_13': 'Non perdere altro tempo a discutere su cosa un uomo buono dovrebbe essere. Sii uno.',
    'quote_14': 'L\u2019ostacolo all\u2019azione spinge l\u2019azione. Ci\u00f2 che \u00e8 sulla strada diventa la strada.',
    'quote_15': 'Hai potere sulla tua mente, non sugli eventi esterni. Comprendilo e troverai forza.',
    'quote_16': 'Pensa a ci\u00f2 che hai, non a ci\u00f2 che ti manca.',
    'quote_17': 'Tutti i problemi dell\u2019uomo derivano dalla sua incapacit\u00e0 di stare seduto in una stanza.',
    'quote_18': 'Il cuore ha le sue ragioni che la ragione non conosce.',
    'quote_19': 'Se ho visto pi\u00f9 lontano, \u00e8 perch\u00e9 stavo sulle spalle dei giganti.',
    'quote_20': 'Quello che sappiamo \u00e8 una goccia; quello che non sappiamo \u00e8 un oceano.',
    'quote_21': 'Non \u00e8 la conoscenza, ma l\u2019atto di apprendere che dona il pi\u00f9 grande piacere.',
    'quote_22': 'Pochi, ma maturi.',
    'quote_23': 'Imparare non stanca mai la mente.',
    'quote_24': 'La semplicit\u00e0 \u00e8 la massima sofisticazione.',
    'quote_25': 'Studiare senza desiderio rovina la memoria.',
    'quote_26': 'Datemi un punto d\u2019appoggio e muover\u00f2 la terra.',
    'quote_27': 'Con i numeri si pu\u00f2 dimostrare tutto.',
    'quote_28': 'Le grandi cose sono fatte di piccole cose fatte con grande amore.',
    'quote_29': 'Non lasciare che la tua vita sia sterile. Sii utile. Apri una strada.',
    'quote_30': 'Inizia e ricomincia ogni giorno. In questo sta la santit\u00e0.',
    'quote_31': 'Il mondo \u00e8 un libro, e chi non viaggia ne legge solo una pagina.',
    'quote_32': 'La pazienza \u00e8 la compagna della saggezza.',
    'quote_33': 'Innamorarsi di Dio \u00e8 il pi\u00f9 grande romanzo; cercarlo, la pi\u00f9 grande avventura.',
    'quote_34': 'Penso, dunque sono.',
    'quote_35': 'Nessun uomo \u00e8 libero se non \u00e8 padrone di s\u00e9 stesso.',
    'quote_36': 'Prima dici a te stesso cosa vuoi essere; poi fai ci\u00f2 che devi fare.',
    'quote_37': 'Per chi ha fede, nessuna spiegazione \u00e8 necessaria. Per chi non ce l\u2019ha, nessuna \u00e8 possibile.',
    'quote_38': 'Non c\u2019\u00e8 nulla su questa terra di pi\u00f9 prezioso della vera amicizia.',
    'quote_39': 'Taci, o di\u2019 qualcosa di meglio del silenzio.',
    'quote_40': 'Nessuno \u00e8 libero se non ha conquistato l\u2019impero di s\u00e9 stesso.',
    'quote_41': 'Nulla \u00e8 pi\u00f9 importante che vedere le fonti dell\u2019invenzione, che sono pi\u00f9 interessanti delle invenzioni stesse.',
    'quote_42': 'I matematici hanno tentato invano di scoprire un ordine nella sequenza dei numeri primi. Abbiamo motivo di credere che sia un mistero.',
    'quote_43': 'L\u2019unica costante nella vita \u00e8 il cambiamento.',
    'quote_44': 'Molto apprendimento non insegna la comprensione.',
    'quote_45': 'Nelle altre creature viventi, l\u2019ignoranza di s\u00e9 \u00e8 natura; nell\u2019uomo \u00e8 vizio.',
    'quote_46': 'Una stanza senza libri \u00e8 come un corpo senza anima.',
    'quote_47': 'L\u2019autorit\u00e0 di chi insegna \u00e8 spesso un ostacolo per chi vuole imparare.',

    // --- Identity phrases ---
    'identityPhrase': 'La tua mente \u00e8 in costruzione.',
    'currentFocus': 'FOCUS ATTUALE',
    'beginSession': 'Inizia Sessione',

    // --- Tutorial ---
    'tutorialStep1Title': 'Benvenuto in Axiom',
    'tutorialStep1Body': 'Un luogo silenzioso per costruire la tua mente. Nessun rumore, nessuna distrazione \u2014 solo il tuo lavoro e la tua crescita.',
    'tutorialStep2Title': 'Inizia con un Progetto',
    'tutorialStep2Body': 'Un libro che stai studiando. Una competenza che stai costruendo. Dagli un nome, e Axiom registrer\u00e0 ogni ora investita.',
    'tutorialStep3Title': 'Sessioni di Focus',
    'tutorialStep3Body': 'Avvia il timer, fai il lavoro, sii presente. Axiom conta il tuo tempo con onest\u00e0 \u2014 senza scorciatoie.',
    'tutorialStep4Title': 'Rifletti Dopo Ogni Sessione',
    'tutorialStep4Body': 'Su cosa hai lavorato? Cosa hai capito? Cosa hai prodotto? Tre domande che trasformano lo sforzo in conoscenza.',
    'tutorialStep5Title': 'La Tua Guardia di Focus',
    'tutorialStep5Body': 'Se esci dall\u2019app durante una sessione, Axiom se ne accorge. Non \u00e8 punizione \u2014 \u00e8 onest\u00e0.',
    'tutorialStep6Title': 'Traguardi che Contano',
    'tutorialStep6Body': 'Le ore si accumulano. Le serie crescono. Dalla prima scintilla alla profondit\u00e0 della maestria \u2014 ogni passo viene registrato.',
    'tutorialStep7Title': 'La Tua Costruzione Inizia Ora',
    'tutorialStep7Body': 'Crea il tuo primo progetto. Avvia la tua prima sessione. Il resto \u00e8 pazienza, disciplina e tempo.',
    'skip': 'Salta',
    'next': 'Avanti',
    'previous': 'Indietro',
    'getStarted': 'Iniziamo',

    // --- Focus Guard & Settings ---
    'focusGuardExplanation': 'Durante una sessione, Axiom nota se esci dall\u2019app e mostra un avviso. Mantieni le tue sessioni oneste.',
    'focusSettings': 'FOCUS',
    'focusExitAlert': 'Avviso di uscita',
    'focusExitAlertDesc': 'Avvisare quando esci dall\u2019app durante una sessione',
    'inactivityAlert': 'Promemoria di ritorno',
    'inactivityAlertDesc': 'Ricordarti di tornare dopo 24 ore di inattivit\u00e0',

    // --- Reset construction ---
    'dataSettings': 'DATI',
    'resetConstruction': 'Riavvia costruzione',
    'resetConstructionDesc': 'Riavvia il conteggio dei giorni e le serie',
    'resetConstructionTitle': 'Riavviare costruzione?',
    'resetConstructionConfirm': 'Questo riavvier\u00e0 i tuoi giorni di costruzione e azzerer\u00e0 tutte le serie. I tuoi progetti e lo storico delle sessioni verranno conservati.\n\nQuesta azione non pu\u00f2 essere annullata.',
    'resetConstructionDone': 'Costruzione riavviata. Il giorno uno inizia ora.',

    // --- Contact ---
    'contactSection': 'CONTATTO',
    'contactCreator': 'Contatta il creatore',
    'contactCreatorDesc': 'Suggerimenti, collaborazioni, miglioramenti o feedback',
    'contactCreatorCopied': 'Email copiata',

    // --- Inactivity messages ---
    'inactivity_0': 'Hai abbandonato la persona che volevi diventare?',
    'inactivity_1': 'La tua costruzione ti sta aspettando.',
    'inactivity_2': 'Axiom ha notato il tuo silenzio oggi.',
    'inactivity_3': 'La disciplina si costruisce quando la motivazione scompare.',
    'inactivity_4': 'Un giorno lontano diventa abitudine pi\u00f9 in fretta di quanto pensi.',
    'inactivity_5': 'La mente che stai costruendo non si costruisce da sola.',
    'inactivity_6': 'Il silenzio \u00e8 riposo. L\u2019assenza \u00e8 un\u2019altra cosa.',
    'inactivity_7': 'Una sola sessione oggi cambia la traiettoria della settimana.',
  };
}
