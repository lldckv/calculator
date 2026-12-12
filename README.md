# Мобильная разработка, Лаб1

## Простой калькулятор на iOS

## Структура

- **`CalculatorCore/`** — математика и логика ввода
  - `Math/` — `Tokenizer` (строка -> токены), `Evaluator` (разбор с приоритетами, скобками, унарным минусом и `%`), `Operator`, `CalculationError`, `NumberFormatting`;
  - `Engine/` — `CalculatorEngine` (нажатия → выражение, результат, история последних 10, память), `Key`, `InputToken`, `HistoryEntry`.
- **`Calculator/`** — приложение (только интерфейс):
  - `App/` — точка входа, `AppDelegate` для поворота;
  - `ViewModels/` — `CalculatorViewModel`, связывает движок и экран;
  - `Persistence/` — сохранение истории и памяти (UserDefaults);
  - `Orientation/` — кнопка поворота;
  - `Theme/` — палитра и полупрозрачный фон;
  - `Views/` — дисплей, клавиатура, история с кнопками памяти.
