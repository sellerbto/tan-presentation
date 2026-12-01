#import "@preview/touying:0.7.4": config-colors, config-common, config-info, themes, utils
#import themes.metropolis: metropolis-theme, slide, title-slide
#import "contribution.typ": contribution-sources

#let section = sys.inputs.at("section", default: "presentation")
#let contribution-only = section == "contribution"
#let authorship-only = section == "authorship"
#let responsibility-only = section == "responsibility"
#let participants = sys.inputs.at("participants", default: "Батуев Никита;Мамаев Георгий;Козлов Михаил")
#let group-title = [Кто такой автор научной статьи?]
#let group-subtitle = [Научный вклад, граница авторства и ответственность.]

#set document(title: if contribution-only { [Что считается научным вкладом?] } else if authorship-only { [Где проходит граница авторства?] } else if responsibility-only { [Зачем нужны критерии авторства?] } else { group-title })
#set text(font: "Fira Sans", size: 21pt, lang: "ru")
#set par(leading: 0.45em)
#set list(spacing: 0.55em)
#set enum(spacing: 0.55em)

#show: metropolis-theme.with(
  aspect-ratio: "16-9",
  footer-progress: false,
  footer-right: context [
    #utils.slide-counter.get().first() / #utils.last-slide-counter.final().first()
  ],
  config-colors(primary: rgb("#23373b"), neutral-lightest: white),
  config-info(
    title: if authorship-only { [Где проходит граница авторства?] } else if responsibility-only { [Зачем нужны критерии авторства?] } else { group-title },
    subtitle: group-subtitle,
    institution: [Уральский федеральный университет],
  ),
)

#if not (contribution-only or authorship-only or responsibility-only) [
  #title-slide(
    config: utils.merge-dicts(config-colors(primary: white), config-common(freeze-slide-counter: false)),
    title: [
      #text(size: 0.65em, weight: "regular")[Тема 25]
      #v(0.35em)
      #text(size: 1.35em, group-title)
    ],
    author: if participants == "" [
      Участники группы
      #v(1.2em)
    ] else [
      #text(size: 0.85em)[#participants.split(";").map(name => name.trim()).join(linebreak())]
    ],
  )
]

#if not (authorship-only or responsibility-only) [
  #include "contribution.typ"
]

#if section == "all" or authorship-only [
  #include "authorship.typ"
]

#if section == "all" or responsibility-only [
  #include "responsibility.typ"
]

#if not (authorship-only or responsibility-only) [
  #contribution-sources
]
