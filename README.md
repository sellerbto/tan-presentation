# Тема 25. Кто такой автор научной статьи?

Групповая презентация на Typst с академической темой [Touying Metropolis](https://touying-typ.github.io/docs/themes/metropolis). В сборке закреплены Typst 0.14.2 и Touying 0.7.4. Шрифты Fira Sans с кириллицей и их лицензия хранятся в `presentation/fonts/`.

## Сборка

Запустите Docker с Compose. Из корня репозитория выполните команду:

```sh
docker compose run --rm typst
```

PDF с общим титулом, пятью слайдами индивидуальной части и источниками появится в `build/presentation.pdf`. Сборка загружает образ Typst и пакет Touying из официальных реестров.

Имена на титул можно передать через параметр Typst `--input participants=…`. Если параметр пуст, на титуле остаётся место для имён под подписью «Участники группы».

Для пересборки при сохранении исходников:

```sh
docker compose run --rm typst watch --ignore-system-fonts --font-path fonts main.typ /output/presentation.pdf
```

Остановка через Ctrl+C. Если просмотрщик не обновляет PDF автоматически, откройте его заново.

## Индивидуальная часть

Пять слайдов о научном вкладе и их источники находятся в `presentation/contribution.typ`. Общее оформление Touying, титул и слайды об авторстве находятся в `presentation/main.typ`. Слайды об авторстве включаются параметром `--input section=all`. [Текст выступления](presentation/speech.md), [заметки выступающего](presentation/speaker_notes.md) и [библиография](presentation/references.md) хранятся отдельно.

Следующая команда собирает пять содержательных слайдов и источники без титула в `build/contribution.pdf`.

```sh
docker compose run --rm typst compile --ignore-system-fonts --font-path fonts --input section=contribution main.typ /output/contribution.pdf
```

GitHub Actions собирает общий PDF при push и в pull request. Файл доступен в артефакте `presentation` соответствующего запуска.
