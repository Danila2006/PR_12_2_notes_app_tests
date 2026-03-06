# Flutter Notes App

## Опис
Простий додаток для нотаток з можливістю створення, редагування та видалення нотаток.  
Реалізовано через **Provider** для state management.

- Створення нотатки
- Редагування нотатки
- Видалення нотатки
- Свайп для видалення
- Лічильник символів у полі Body
- Валідація полів (Title обов’язковий, Body мінімум 10 символів)

---

## Запуск додатку

```bash
flutter pub get
flutter run
```

## Запуск widget тестів
```bash
flutter test
```
**Перевіряє:**
-Наявність полів Title і Body
-Валідацію полів
-Кнопку Save (enabled/disabled)
-Лічильник символів
-NoteCard відображення

## Запуск integration тесту
```bash
flutter test integration_test
```
**Integration тест перевіряє:**
-Створення нотатки
-Редагування нотатки
-Видалення нотатки
-Перевірку empty state після видалення

## Покриття тестами
```bash
flutter test --coverage
```
-Створює папку coverage/ з файлом lcov.info для аналізу coverage