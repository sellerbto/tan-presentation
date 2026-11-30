#import "@preview/touying:0.7.4": config-colors, config-info, themes
#import themes.metropolis: metropolis-theme, slide, title-slide
#import "contribution.typ": contribution-sources

#let section = sys.inputs.at("section", default: "presentation")
#let contribution-only = section == "contribution"
#let participants = sys.inputs.at("participants", default: "")
#let group-title = [Кто такой автор научной статьи?]
#let group-subtitle = [Научный вклад, граница авторства и ответственность.]

#set document(title: if contribution-only { [Что считается научным вкладом?] } else { group-title })
#set text(font: "Fira Sans", size: 21pt, lang: "ru")
#set par(leading: 0.45em)
#set list(spacing: 0.55em)
#set enum(spacing: 0.55em)

#show: metropolis-theme.with(
  aspect-ratio: "16-9",
  footer-progress: false,
  footer-right: context [
    #here().page() / #query(<presentation-end>).last().location().page()
  ],
  config-colors(primary: rgb("#23373b"), neutral-lightest: white),
  config-info(
    title: group-title,
    subtitle: group-subtitle,
    institution: [Уральский федеральный университет],
  ),
)

#if not contribution-only [
  #title-slide(
    config: config-colors(primary: white),
    title: [
      #text(size: 0.65em, weight: "regular")[Тема 25]
      #v(0.35em)
      #text(size: 1.35em, group-title)
    ],
    author: if participants == "" [
      Участники группы
      #v(1.2em)
    ] else [
      #participants
    ],
  )
]

#include "contribution.typ"

#if section == "all" [
  #slide(title: [Четыре критерия ICMJE])[
    *Международный комитет редакторов медицинских журналов* \
    #text(size: 17pt)[International Committee of Medical Journal Editors]

    + Внести существенный вклад в замысел, дизайн или работу с данными.
    + Подготовить текст статьи или критически пересмотреть её содержание.
    + Одобрить версию для публикации.
    + Взять ответственность за точность и добросовестность работы.

    #v(0.5em)
    По ICMJE для биомедицинских журналов обязательны все четыре критерия.
  ]

  #slide(title: [Где проходит граница авторства?])[
    *Примеры по рекомендациям ICMJE*

    - *Получение гранта.* Его можно отметить в благодарностях.
    - *Сбор данных.* Участнику, внёсшему существенный вклад, предлагают поработать над статьёй.
    - *Анализ.* Для авторства также нужно участвовать в подготовке текста, одобрить его и взять ответственность.
  ]

  #slide(title: [Зачем нужны критерии авторства?])[
    - *Признание вклада.* Учитывать работу, которую легко упустить.
    - *Ответственность.* Понимать, кто отвечает за опубликованные выводы.
    - *Решения в команде.* Обсуждать спорные случаи по согласованным правилам.
  ]

  #slide(title: [Как описать вклад каждого?])[
    *CRediT (Contributor Role Taxonomy)* \
    Классификация 14 ролей участников исследования.

    #v(0.5em)
    - Анна разработала методику.
    - Борис проанализировал данные.
    - Вера подготовила черновик статьи.

    #v(0.5em)
    У одного человека может быть несколько ролей. \
    Авторство определяют по правилам журнала.
  ]

  #slide(title: [Источники к блоку об авторстве])[
    - #link("https://www.icmje.org/recommendations/browse/roles-and-responsibilities/defining-the-role-of-authors-and-contributors.html")[Рекомендации ICMJE об авторах и участниках]
    - #link("https://credit.niso.org/contributor-roles-defined/")[NISO (National Information Standards Organization). Роли в CRediT]
  ]
]

#contribution-sources
