import 'package:flutter/material.dart';

void main() {
  runApp(const TranslatorApp());
}

class TranslatorApp extends StatelessWidget {
  const TranslatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Переводчик',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.light,
        ),
        fontFamily: 'Roboto',
      ),
      home: const TranslatorScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class TranslatorScreen extends StatefulWidget {
  const TranslatorScreen({super.key});

  @override
  State<TranslatorScreen> createState() => _TranslatorScreenState();
}

class _TranslatorScreenState extends State<TranslatorScreen> {
  // Выбранные языки
  String sourceLanguage = 'Английский';
  String targetLanguage = 'Русский';
  
  // Текст для перевода
  final TextEditingController _sourceController = TextEditingController();
  String translatedText = 'Привет, мир';
  
  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Переводчик'),
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.person_outline),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Основная область перевода
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Панель выбора языков
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceContainerHighest.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Row(
                      children: [
                        // Язык оригинала
                        _LanguageChip(
                          label: sourceLanguage,
                          isSelected: true,
                          onTap: () => _showLanguagePicker(context, isSource: true),
                        ),
                        const SizedBox(width: 8),
                        // Кнопка смены языков
                        Container(
                          decoration: BoxDecoration(
                            color: colorScheme.surfaceContainerHighest,
                            shape: BoxShape.circle,
                          ),
                          child: IconButton(
                            icon: const Icon(Icons.swap_horiz, size: 20),
                            onPressed: _swapLanguages,
                            padding: const EdgeInsets.all(8),
                            constraints: const BoxConstraints(),
                          ),
                        ),
                        const SizedBox(width: 8),
                        // Язык перевода
                        _LanguageChip(
                          label: targetLanguage,
                          isSelected: false,
                          onTap: () => _showLanguagePicker(context, isSource: false),
                        ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Поле ввода текста
                  Container(
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceContainerHighest.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextField(
                          controller: _sourceController,
                          decoration: InputDecoration(
                            hintText: 'Введите текст',
                            border: InputBorder.none,
                            hintStyle: TextStyle(color: colorScheme.onSurfaceVariant),
                          ),
                          maxLines: 5,
                          minLines: 3,
                        ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '${_sourceController.text.length}/5000',
                              style: TextStyle(
                                color: colorScheme.onSurfaceVariant,
                                fontSize: 12,
                              ),
                            ),
                            Row(
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.mic_none),
                                  onPressed: () {},
                                  iconSize: 22,
                                ),
                                IconButton(
                                  icon: const Icon(Icons.camera_alt_outlined),
                                  onPressed: () {},
                                  iconSize: 22,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Результат перевода
                  Container(
                    decoration: BoxDecoration(
                      color: colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              targetLanguage,
                              style: TextStyle(
                                color: colorScheme.onPrimaryContainer,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Row(
                              children: [
                                IconButton(
                                  icon: Icon(
                                    isFavorite 
                                      ? Icons.star 
                                      : Icons.star_border,
                                    color: isFavorite 
                                      ? colorScheme.primary 
                                      : colorScheme.onPrimaryContainer,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      isFavorite = !isFavorite;
                                    });
                                  },
                                  iconSize: 22,
                                ),
                                IconButton(
                                  icon: const Icon(Icons.copy_outlined),
                                  onPressed: () {},
                                  iconSize: 22,
                                ),
                                IconButton(
                                  icon: const Icon(Icons.volume_up_outlined),
                                  onPressed: () {},
                                  iconSize: 22,
                                ),
                                IconButton(
                                  icon: const Icon(Icons.share_outlined),
                                  onPressed: () {},
                                  iconSize: 22,
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          translatedText,
                          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w400,
                            color: colorScheme.onPrimaryContainer,
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: 32),
                  
                  // История переводов
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Недавние переводы',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      TextButton(
                        onPressed: () {},
                        child: const Text('Все'),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Список недавних переводов
                  _RecentTranslationItem(
                    sourceText: 'How are you?',
                    sourceLang: 'Английский',
                    translatedText: 'Как дела?',
                    targetLang: 'Русский',
                  ),
                  const SizedBox(height: 12),
                  _RecentTranslationItem(
                    sourceText: 'Good morning',
                    sourceLang: 'Английский',
                    translatedText: 'Доброе утро',
                    targetLang: 'Русский',
                  ),
                  const SizedBox(height: 12),
                  _RecentTranslationItem(
                    sourceText: 'I love Flutter',
                    sourceLang: 'Английский',
                    translatedText: 'Я люблю Flutter',
                    targetLang: 'Русский',
                  ),
                ],
              ),
            ),
          ),
          
          // Нижняя панель навигации
          BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            selectedItemColor: colorScheme.primary,
            unselectedItemColor: colorScheme.onSurfaceVariant,
            showSelectedLabels: true,
            showUnselectedLabels: true,
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.translate),
                label: 'Перевод',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.history),
                label: 'История',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.star_border),
                label: 'Избранное',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.chat_bubble_outline),
                label: 'Разговорник',
              ),
            ],
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.translate_rounded),
      ),
    );
  }

  void _showLanguagePicker(BuildContext context, {required bool isSource}) {
    // Здесь будет открываться выбор языка
  }

  void _swapLanguages() {
    setState(() {
      final temp = sourceLanguage;
      sourceLanguage = targetLanguage;
      targetLanguage = temp;
      
      // Также меняем текст местами для демонстрации
      final tempText = _sourceController.text;
      _sourceController.text = translatedText;
      translatedText = tempText;
    });
  }
}

// Виджет выбора языка
class _LanguageChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _LanguageChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected 
              ? colorScheme.primaryContainer 
              : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: TextStyle(
                color: isSelected 
                    ? colorScheme.onPrimaryContainer 
                    : colorScheme.onSurface,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
            if (!isSelected) ...[
              const SizedBox(width: 4),
              Icon(
                Icons.arrow_drop_down,
                size: 18,
                color: colorScheme.onSurface,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// Виджет недавнего перевода
class _RecentTranslationItem extends StatelessWidget {
  final String sourceText;
  final String sourceLang;
  final String translatedText;
  final String targetLang;

  const _RecentTranslationItem({
    required this.sourceText,
    required this.sourceLang,
    required this.translatedText,
    required this.targetLang,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: colorScheme.outlineVariant,
          width: 0.5,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  sourceText,
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      sourceLang,
                      style: TextStyle(
                        fontSize: 12,
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Icon(
                      Icons.arrow_forward,
                      size: 12,
                      color: colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      translatedText,
                      style: TextStyle(
                        fontSize: 12,
                        color: colorScheme.primary,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '• $targetLang',
                      style: TextStyle(
                        fontSize: 12,
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          IconButton(
            icon: Icon(
              Icons.star_border,
              color: colorScheme.onSurfaceVariant,
            ),
            onPressed: () {},
            iconSize: 20,
          ),
        ],
      ),
    );
  }
}