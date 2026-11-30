# Тема 25. Кто такой автор научной статьи?

Презентация на Typst о научном вкладе, границе авторства и ответственности авторов.

## Сборка

Установите Docker с Compose и запустите Docker. Подойдут Docker Desktop на macOS и Windows или Docker Engine с плагином Compose на Linux. Из корня репозитория выполните:

```sh
docker compose run --rm typst
```

PDF появится в `build/presentation.pdf`. Первая сборка скачает образ Typst 0.14.2. В `compose.yaml` закреплён digest официального образа для x86-64 и ARM64. Сборка использует встроенный шрифт Libertinus Serif. Для исходников достаточно любого текстового редактора.

Чтобы пересобирать PDF при сохранении файлов, запустите:

```sh
docker compose run --rm typst watch --ignore-system-fonts main.typ /output/presentation.pdf
```

Остановка через Ctrl+C. Если просмотрщик не обновляет PDF автоматически, откройте его заново.

Слайды редактируются в `presentation/main.typ`, общее оформление — в `presentation/style.typ`.

GitHub Actions собирает PDF при push и в pull request той же командой. Готовый файл можно скачать из артефакта `presentation` в соответствующем запуске Actions.
