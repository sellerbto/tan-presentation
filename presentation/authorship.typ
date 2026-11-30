#import "@preview/touying:0.7.4": config-common, config-store, themes, utils
#import themes.metropolis: slide
#import "contribution.typ": source-footer

#let review = "https://doi.org/10.1136/medethics-2015-103171"
#let bmj-rules = "https://www.bmj.com/about-bmj/resources-authors/article-submission/authorship-contributorship"
#let bmj-submit = "https://www.bmj.com/about-bmj/resources-authors/article-submission"
#let nature-rules = "https://www.nature.com/nature/editorial-policies/authorship"
#let nature-submit = "https://www.nature.com/nature/for-authors/formatting-guide"
#let plos-rules = "https://journals.plos.org/plosone/s/authorship"
#let plos-submit = "https://journals.plos.org/plosone/s/submission-guidelines#loc-author-contributions"
#let credit-roles = "https://credit.niso.org/contributor-roles-defined/"
#let credit-guide = "https://credit.niso.org/implementing-credit/"
#let aps-rules = "https://journals.aps.org/authors/editorial-policies"
#let rsc-rules = "https://www.rsc.org/publishing/journals/processes-and-policies/author-responsibilities"
#let chemical-submit = "https://www.rsc.org/publishing/publish-with-us/publish-a-journal-article/chemical-science"
#let icmje = "https://www.icmje.org/recommendations/browse/roles-and-responsibilities/defining-the-role-of-authors-and-contributors.html"
#let funding = "https://www.icmje.org/recommendations/browse/manuscript-preparation/preparing-for-submission.html"

#let ink = rgb("#23373b")
#let teal = rgb("#08776e")
#let rule = rgb("#b9cbc8")
#let since(frame, start, body) = if frame >= start { body } else { hide(body) }
#let label(body) = text(size: 22pt, weight: "medium", body)
#let journals = ("The BMJ", "Nature", "PLOS One", "Physical Review Letters", "Chemical Science")
#let comparison(status-heading, detail-heading, statuses, details) = {
  let rows = ()
  for (journal, status, detail) in journals.zip(statuses, details) {
    rows.push(text(size: 18pt, weight: "medium", journal))
    rows.push(text(size: 18pt, fill: teal, status))
    rows.push(text(size: 18.5pt, detail))
  }
  table(
    columns: (223pt, 152pt, 1fr),
    rows: (37pt, 64pt, 64pt, 64pt, 64pt, 64pt),
    align: left + horizon, inset: (left: 0pt, right: 12pt, y: 1pt),
    stroke: (x, y) => (bottom: if y == 0 { 1pt + rule } else if y < 5 { 0.6pt + rule.lighten(30%) }),
    ..([Журнал], status-heading, detail-heading).map(x => text(size: 16pt, weight: "medium", x)),
    ..rows,
  )
}
#let divider = line(length: 100%, stroke: 0.8pt + rule)
#let stat-row(title, percentage, fill) = (
  text(size: 19pt, title),
  block(width: 131pt, height: 9pt, fill: rgb("#e9efee"), block(width: 131pt * percentage / 100, height: 9pt, fill: fill)),
  align(right, text(size: 23pt, weight: "medium", fill: ink, str(percentage).replace(".", ",") + "%")),
)

#slide(title: [Достаточно ли научного вклада для авторства?], repeat: 3, align: top,
  config: source-footer(link(review)[Resnik и соавт. · Journal of Medical Ethics, 2016 · Таблица 1]),
  self => [
    #let show-at = since.with(self.subslide)
    #v(8pt)
    #text(size: 22pt)[В 2016 году вышел обзор правил авторства. Исследователи отобрали *600 журналов* и нашли опубликованные правила у *375*.]
    #v(13pt)
    #label[Какие требования встретились в этих 375 журналах?]
    #v(7pt)
    #show-at(2)[#grid(columns: (1fr, auto, 83pt), column-gutter: 15pt, row-gutter: 8pt, align: left + horizon,
      ..stat-row([Внести существенный вклад в исследование], 94.7, teal),
      ..stat-row([Принять ответственность за исследование в целом], 84.8, teal),
      ..stat-row([Одобрить окончательную версию рукописи], 77.6, ink.lighten(38%)),
      ..stat-row([Написать или содержательно переработать текст], 71.7, ink.lighten(38%)),
    )]
    #v(9pt)
    #show-at(3)[#divider #v(4pt)
      #text(size: 21pt, weight: "medium")[Одного вклада обычно мало. Как минимум 298 из 375 журналов требовали ещё и ответственности за исследование.]
      #v(5pt)
      #text(size: 19pt)[Сравним *The BMJ, Nature, PLOS One, Physical Review Letters и Chemical Science*.]
    ]
  ],
)

#slide(title: [Обязательно ли автору работать над рукописью?], align: top,
  config: source-footer[#link(bmj-rules)[The BMJ] #h(1.2em) #link(nature-rules)[Nature] #h(1.2em) #link(plos-rules)[PLOS One] #h(1.2em) #link(aps-rules)[Physical Review Letters · APS] #h(1.2em) #link(rsc-rules)[Chemical Science · RSC]],
)[
  #v(5pt)
  #comparison([Ответ], [Что говорят правила],
    ([Да, для всех], [Один из вариантов], [Один из вариантов], [Один из вариантов], [Зависит от области]),
    (
      [Каждый пишет часть статьи или вносит содержательные правки.],
      [Подходит и существенный вклад в анализ данных.],
      [Подходит и создание новой программы, использованной в работе.],
      [Журнал также учитывает вклад в замысел или проведение исследования.],
      [RSC рекомендует нормы дисциплины, а при их отсутствии — ICMJE.],
    ),
  )
]

#slide(title: [Где проходит граница между авторством и благодарностью?], repeat: 2, align: top,
  config: source-footer[#link(icmje)[ICMJE · Критерии авторства] #h(1.2em) #link(nature-rules)[Nature] #h(1.2em) #link(plos-rules)[PLOS One] #h(1.2em) #link(funding)[ICMJE · Источники поддержки]],
  self => [
    #let show-at = since.with(self.subslide)
    #v(9pt)
    #grid(columns: (189pt, 1fr), column-gutter: 19pt, row-gutter: 19pt, align: left + top,
      label[Сбор данных],
      [В The BMJ участнику, который внёс существенный вклад в сбор данных, дают возможность поработать над статьёй и одобрить её.],
      label[Разработка ПО],
      [Nature и PLOS One учитывают создание новой программы, которую использовали в исследовании.],
    )
    #v(16pt)
    #label[А если помощь ограничилась оборудованием, грантом или общим руководством?]
    #v(9pt)
    #show-at(2)[По критериям ICMJE такой помощи самой по себе недостаточно для авторства. Участника можно поблагодарить, уточнив, что он сделал. Источник финансирования указывают отдельно.]
  ],
)

#slide(title: [Как журналы описывают вклад авторов?], align: top,
  config: source-footer[#link(bmj-submit)[The BMJ] #h(1.2em) #link(nature-submit)[Nature] #h(1.2em) #link(plos-submit)[PLOS One] #h(1.2em) #link(aps-rules)[Physical Review Letters · APS] #h(1.2em) #link(chemical-submit)[Chemical Science]],
)[
  #v(5pt)
  #comparison([Формат], [Что просят у авторов],
    ([Своими словами], [Своими словами], [CRediT обязателен], [CRediT рекомендуют], [CRediT обязателен]),
    (
      [Описать вклад и назвать гаранта. CRediT можно добавить по желанию.],
      [В нескольких фразах описать, что сделал каждый соавтор.],
      [При подаче указать хотя бы одну роль для каждого автора.],
      [Каждый соавтор должен уметь пояснить свой вклад.],
      [Включить в рукопись раздел с ролями участников.],
    ),
  )
]

#slide(title: [Как устроен CRediT?], align: top,
  config: source-footer[#link(credit-roles)[NISO · Все 14 ролей и их определения] #h(1.3em) #link(credit-guide)[Как использовать CRediT]],
)[
  #v(7pt)
  #text(size: 23pt)[*CRediT* (Contributor Roles Taxonomy) — это общий словарь из *14 ролей*. Вот как на его языке описывают вклад в статью.]
  #v(16pt)
  #grid(columns: (252pt, 1fr), column-gutter: 20pt, row-gutter: 15pt, align: left + horizon,
    label[Методология], [Разработали способ измерения.],
    label[Программирование], [Написали и протестировали код.],
    label[Формальный анализ], [Оценили статистическую погрешность.],
    label[Ресурсы], [Предоставили оборудование для измерений.],
  )
  #v(15pt)
  #divider
  #v(5pt)
  #text(size: 20pt)[У одного человека может быть несколько ролей. Одну роль могут разделить несколько человек. Основания для авторства задаёт журнал.]
]

#slide(title: [Где проходит граница авторства?], align: top,
  config: utils.merge-dicts(
    config-common(freeze-slide-counter: true),
    config-store(footer-right: []),
    source-footer[#link(review)[Обзор журналов, 2016] #h(1.2em) #link(bmj-rules)[The BMJ] #h(1.2em) #link(nature-rules)[Nature] #h(1.2em) #link(credit-guide)[CRediT]],
  ),
)[
  #v(8pt)
  #label[Для авторства важны вклад и ответственность.]
  #v(3pt)
  Большинство журналов с правилами авторства в обзоре требовали и существенного вклада, и готовности отвечать за работу в целом.

  #v(13pt)
  #label[Точные условия зависят от журнала.]
  #v(3pt)
  В The BMJ каждый соавтор должен написать часть статьи или содержательно её переработать. В Nature это один из вариантов вклада.

  #v(13pt)
  #label[За списком имён должна быть видна работа людей.]
  #v(3pt)
  Роли CRediT показывают, кто что сделал. Помощь, которой недостаточно для соавторства, можно отметить в благодарностях.
]
