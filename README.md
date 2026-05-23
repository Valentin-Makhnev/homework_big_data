
# Rosetta Code: Определение типа предложения

Решение на Scala для задачи Rosetta Code
[Определение типа предложения](https://rosettacode.org/wiki/Determine_sentence_type).

Программа сканирует текст слева направо и выводит коды типов предложений:

- `Q` для вопросительного знака (`?`)
- `E` для восклицательного знака (`!`)
- `S` для точки (`.`)
- `N` когда последнее предложение не имеет завершающей пунктуации

Ожидаемый вывод для входных данных из задания:

```text
Q|S|E|N
```

# Структура проекта
```text
src/main/scala/SentenceType.scala
src/test/scala/SentenceTypeSpec.scala
scripts/run-sentence-type.ps1
scripts/run-tests.ps1
build.sbt
```
# Запуск с помощью sbt

```powershell
sbt run
sbt test
```