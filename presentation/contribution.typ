#import "@preview/touying:0.7.4": config-store, themes
#import themes.metropolis: slide

#let ink = rgb("#23373b")
#let oecd-url = "https://doi.org/10.1787/9789264239012-en"
#let dora-url = "https://sfdora.org/read/"
#let ref-url = "https://2029.ref.ac.uk/panel-criteria-and-working-methods/annex-a-assessment-criteria-and-level-definitions/"
#let neurips-review-url = "https://neurips.cc/Conferences/2026/ReviewerGuidelines"
#let neurips-datasets-url = "https://neurips.cc/Conferences/2026/EvaluationsDatasetsReviewerGuidelines"
#let leviathan-url = "https://proceedings.mlr.press/v202/leviathan23a.html"

#let source-footer(body) = config-store(
  footer: pad(left: 1.5em, text(size: 13pt, fill: ink, body)),
)

#slide(
  title: [Что делает деятельность научной?],
  align: top,
  config: source-footer(link(oecd-url)[ОЭСР (Организация экономического сотрудничества и развития), Frascati Manual 2015, § 2.5–2.7]),
)[
  #v(0.95em)
  *Пять признаков исследований и экспериментальных разработок*

  #v(0.65em)
  #set list(spacing: 1em)
  - *Новизна.* Направленность на получение нового знания.
  - *Творческий характер.* Использование оригинальных идей и подходов.
  - *Неопределённость.* Результат заранее неизвестен.
  - *Систематичность.* Планирование и документирование исследования.
  - *Передаваемость и/или воспроизводимость.* Возможность передачи или воспроизведения результатов.

  #v(1em)
  Все пять критериев должны выполняться одновременно.
]

#slide(
  title: [Какие формы принимает научный вклад?],
  align: top,
  config: source-footer[
    #link(dora-url)[DORA, Сан-Францисская декларация об оценке исследований]
    #h(0.9em) #link(neurips-datasets-url)[NeurIPS 2026, Evaluations & Datasets]
  ],
)[
  #v(0.8em)
  #table(
    columns: (1fr, 2fr),
    inset: (x: 0.3em, y: 0.51em),
    stroke: none,
    table.header([*Форма вклада*], [*Пример*]),
    table.hline(stroke: 0.65pt + ink),
    [Теоретический], [Доказательство новой теоремы],
    [Методологический], [Новый способ измерения],
    [Эмпирический], [Выявление ранее неизвестной закономерности],
    [Алгоритмический], [Новый или улучшенный алгоритм],
    [Инструментальный], [Исследовательское программное обеспечение],
    [Информационный], [Новый научно значимый набор данных],
  )

  #v(0.55em)
  #text(size: 17pt)[Примеры возможных форм научного вклада. Категории могут пересекаться.]
]

#slide(
  title: [Как оценивается научный вклад?],
  config: source-footer[
    #link(ref-url)[REF 2029, Annex A]
    #h(0.9em) #link(neurips-review-url)[NeurIPS 2026 (Neural Information Processing Systems), Reviewer Guidelines]
  ],
)[
  *Research Excellence Framework (REF 2029)* \
  Британская система оценки исследований

  #v(1.4em)
  #grid(
    columns: (1fr, 1fr, 1fr),
    column-gutter: 1.25em,
    align: top + left,
    [#text(size: 26pt, weight: "medium")[Оригинальность]
      #v(0.45em)
      Что работа добавляет к существующему знанию?],
    [#text(size: 26pt, weight: "medium")[Значимость]
      #v(0.45em)
      Почему результат важен для науки или практики?],
    [#text(size: 26pt, weight: "medium")[Строгость]
      #v(0.45em)
      Насколько обоснован полученный результат?],
  )
]

#slide(
  title: [Пример научного вклада: ускорение языковых моделей],
  align: top,
  config: source-footer(link(leviathan-url)[Leviathan et al., ICML 2023 (Международная конференция по машинному обучению), аннотация и § 4.1]),
)[
  #v(0.9em)
  #grid(
    columns: (1.4fr, 1fr),
    column-gutter: 1.55em,
    align: top + left,
    [
      *Speculative decoding* \
      #text(size: 16pt)[Leviathan et al., ICML 2023]

      #text(size: 49pt, weight: "medium")[2–3×] \
      Ускорение генерации T5-XXL относительно стандартной реализации T5X

      #v(0.45em)
      - *Оригинальность.* Новый способ параллельной проверки токенов.
      - *Методологическая строгость.* Математическое обоснование и экспериментальная проверка.
      - *Значимость.* Ускорение с сохранением исходного вероятностного распределения.
    ],
    [
      #text(size: 19pt, weight: "bold")[Мой исследовательский вопрос]

      #v(0.8em)
      От чего зависит эффективность ускорения на длинных контекстах?

      #v(0.75em)
      Исследование свойств и ограничений существующих методов.
    ],
  )
]

// Each row spans one budget; 1fr divides that budget equally among its experiments.
#let experiment-row(count, highlight-last: false) = grid(
  columns: (1fr,) * count,
  ..range(count).map(i => rect(
    width: 100%,
    height: 30pt,
    fill: if highlight-last and i == count - 1 { ink } else { ink.lighten(82%) },
    stroke: 1pt + white,
  )),
)

#slide(
  title: [Научный вклад может менять условия проведения исследований],
  align: top,
  config: source-footer(link(dora-url)[DORA, рекомендации 3 и 5]),
)[
  #v(0.85em)
  *Условный пример при фиксированном вычислительном бюджете* \
  Бюджет 400 условных единиц

  #v(1.05em)
  #grid(
    columns: (4fr, 1fr),
    column-gutter: 1.2em,
    align: horizon + left,
    grid(
      columns: (203pt, 1fr),
      column-gutter: 0.6em,
      row-gutter: 0.85em,
      align: horizon + left,
      [*До оптимизации* \ 4 × 100 ед.],
      experiment-row(4),
      [*После оптимизации* \ 5 × 80 ед.],
      experiment-row(5, highlight-last: true),
    ),
    [
      #text(size: 37pt, weight: "medium")[+25%] \
      экспериментов
    ],
  )

  #v(0.75em)
  Стоимость эксперимента снизилась на 20%.

  #v(0.95em)
  #text(size: 18pt)[
    Экономическая полезность — лишь один из возможных видов \
    значимости научного результата.
  ]
]

#let contribution-sources = slide(title: [Источники], align: top)[
  #v(0.85em)
  #set text(size: 19pt)
  #set list(spacing: 0.78em)
  - OECD (2015). #link(oecd-url)[_Frascati Manual 2015: Guidelines for Collecting and Reporting Data on Research and Experimental Development._]
  - #link(dora-url)[_San Francisco Declaration on Research Assessment (DORA)._]
  - Research Excellence Framework 2029. #link(ref-url)[_Annex A: Assessment criteria and level definitions._]
  - NeurIPS 2026. #link(neurips-review-url)[_Reviewer Guidelines._]
  - NeurIPS 2026. #link(neurips-datasets-url)[_Evaluations and Datasets Reviewer Guidelines._]
  - Leviathan, Y., Kalman, M., & Matias, Y. (2023). #link(leviathan-url)[_Fast Inference from Transformers via Speculative Decoding._] Proceedings of the 40th International Conference on Machine Learning. PMLR 202, 19274–19286.
  #metadata(none) <presentation-end>
]
