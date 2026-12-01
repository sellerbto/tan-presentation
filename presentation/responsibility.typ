#import "@preview/touying:0.7.4": themes
#import themes.metropolis: slide
#import "contribution.typ": source-footer

#let icmje = "https://www.icmje.org/recommendations/browse/roles-and-responsibilities/defining-the-role-of-authors-and-contributors.html"
#let cope = "https://members.publicationethics.org/files/u7141/COPE2003pdfcomplete.pdf#page=38"
#let study329 = "https://doi.org/10.1080/08989620802194384"
#let arday = "https://www.mdpi.com/2076-0760/12/12/672"
#let label(body) = text(size: 24pt, weight: "medium", body)

#slide(title: [Почему авторство имеет последствия?], align: top,
  config: source-footer(link(icmje)[ICMJE · Why Authorship Matters]),
)[
  #v(23pt)
  #grid(columns: (1fr, 1fr), column-gutter: 42pt, align: top + left,
    [
      #label[Научное признание]
      #v(15pt)
      Публикация становится частью научной биографии человека.
      #v(14pt)
      По статьям судят о его опыте, квалификации и результатах.
    ],
    [
      #label[Обязательства]
      #v(15pt)
      Имя связывает человека с опубликованной работой.
      #v(14pt)
      Он принимает ответственность и участвует в разборе вопросов к исследованию.
    ],
  )
  #v(32pt)
  #text(size: 23pt, weight: "medium")[Критерии нужны, чтобы признание соответствовало вкладу и принятой ответственности.]
]

#slide(title: [Кому достаётся признание за работу?], align: top,
  config: source-footer[#link(study329)[McHenry, Jureidini (2008), с. 154–155] #h(1.5em) #link(arday)[Social Sciences · Correction, 2023]],
)[
  #v(18pt)
  #grid(columns: (1fr, 1fr), column-gutter: 38pt, align: top + left,
    [
      #label[Study 329 · 2001]
      #v(13pt)
      Салли Ладен подготовила первый черновик статьи.
      #v(13pt)
      В публикации с 22 авторами её участие обозначено как «редакторская помощь».
    ],
    [
      #label[Джейсон Ардей · 2018]
      #v(13pt)
      Не все заимствования из работы Memon и соавторов были обозначены.
      #v(13pt)
      В 2023 году добавлены пропущенные ссылки.
    ],
  )
  #v(24pt)
  #text(size: 23pt, weight: "medium")[Чужой результат может выглядеть своим: один получает незаслуженное признание, а вклад других остаётся незаметным.]
  #v(13pt)
  #text(size: 18pt)[Соавторство отражает участие в статье, ссылки — вклад предшественников.]
]

#slide(title: [Ответственность продолжается после публикации], align: top,
  config: source-footer(link(icmje)[ICMJE · Ответственность авторов после публикации]),
)[
  #v(20pt)
  #label[Читатель обнаружил ошибку в расчёте.]
  #v(25pt)
  #grid(columns: (216pt, 1fr), column-gutter: 24pt, row-gutter: 22pt, align: top + left,
    label[Объяснить], [Кто выполнял анализ и как был получен результат?],
    label[Проверить], [Какие данные и решения привели к ошибке?],
    label[Исправить], [Меняются ли выводы и что нужно сообщить журналу?],
  )
  #v(30pt)
  #text(size: 23pt, weight: "medium")[За публикацией должны стоять люди, готовые разобраться в работе и участвовать в исправлении.]
]

#slide(title: [Правила нужны до возникновения спора], align: top,
  config: source-footer[#link(cope)[COPE · How to handle authorship disputes] #h(1.3em) #link(icmje)[ICMJE · Обсуждение авторства]],
)[
  #v(20pt)
  #grid(columns: (233pt, 1fr), column-gutter: 24pt, row-gutter: 24pt, align: top + left,
    label[Обсудить заранее], [Какое участие и какие обязательства ожидаются от будущих авторов?],
    label[Сверять с работой], [Изменился вклад — нужно пересмотреть договорённость.],
    label[Обосновать решение], [Состав авторов объясняют выполненной работой и критериями журнала.],
  )
  #v(29pt)
  #text(size: 23pt, weight: "medium")[У участников появляются общие основания обсуждать и оспаривать состав авторов.]
]

#slide(title: [Что читатель может ожидать от списка авторов?], align: top,
  config: source-footer(link(icmje)[ICMJE · Признание вклада и ответственность за публикацию]),
)[
  #v(20pt)
  #grid(columns: (1fr, 1fr), column-gutter: 42pt, align: top + left,
    [
      #label[Основание для признания]
      #v(14pt)
      За каждым именем есть работа, соответствующая условиям авторства.
    ],
    [
      #label[Готовность отвечать]
      #v(14pt)
      Авторы согласились участвовать в разборе вопросов к опубликованному результату.
    ],
  )
  #v(29pt)
  #text(size: 23pt, weight: "medium")[Имя в статье должно показывать, за какую работу человек получает признание и какую ответственность принимает.]
  #v(20pt)
  #text(size: 20pt)[Корректное авторство не заменяет проверки данных, методов и выводов исследования.]
]
