#let ink = rgb("#182b31")
#let accent = rgb("#21685e")

#let slide(title, body) = [
  #text(size: 30pt, weight: "bold", fill: ink, title)
  #v(5mm)
  #body
  #pagebreak()
]

#let point(label, body) = block(above: 4mm, below: 4mm)[
  #text(fill: accent, weight: "bold", label) #body
]
