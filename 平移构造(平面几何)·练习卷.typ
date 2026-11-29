// 平移构造（平面几何）·练习卷：只含三道综合题的题干与图形，不含解答，每题独占一页，题下留横线作答
// 题目与《平移构造（平面几何）》第四节逐字一致；图已去掉辅助线（正方形、等边三角形、平移所得的点都不画），
// 免得把解法画在题面上。解答见该文件。
// 页面、字体、公式编号都由 template.typ 提供，
// 文档内不要再写 #set text / #set page / #set math.equation。
#import "template.typ": *
#import "@preview/cetz:0.5.2"

#set document(title: [平移构造（平面几何）·练习卷])

// 作答区：浅灰横线，行间用 1fr 吸收本页剩余高度——
// 空间富余时线距自动拉开，空间不足时压到零，不会溢出到下一页
#let answer-lines(n) = {
  v(0.6em, weak: true)
  for _ in range(n) {
    line(length: 100%, stroke: .4pt + rgb("#c9c9c9"))
    v(1fr, weak: true)
  }
}

#template(
  heading2-align: left,
  first-line-indent: 2em,
  page-footer: "第 1 页",
  equation-numbering: "(1)",
  reset-page: true,
)[
  = 平移构造（平面几何）·练习卷

  #align(right)[
    #text(size: 0.75em)[
      姓名 #box(width: 5em, stroke: (bottom: .5pt)) #h(1.5em) 用时
      #box(width: 3em, stroke: (bottom: .5pt))
    ]
  ]
  #v(-0.2em)

  #text(size: 0.85em, fill: rgb("#555555"))[
    以下三题取自《平移构造（平面几何）》第四节，解答见该文件。三题的*第一步都是平移*——
    先想清楚"搬哪条线段、搬到哪个位置"，剩下的半程是角、全等或勾股。
  ]

  == 一、平移出一个等腰直角三角形（求角）

  #problem-box[
    *1．* 如图，在 $triangle A B C$ 中，$angle A C B = 90 degree$，$A C > B C$。点 $M$ 在 $B C$ 的延长线上，
    且 $B M = A C$；点 $N$ 在 $C A$ 的延长线上，且 $A N = C M$。连接 $B N$，交 $M A$ 的延长线于点 $P$。
    求 $angle B P M$ 的度数。
  ]

  #v(0.6em)
  #align(center)[
    #cetz.canvas(length: 0.85cm, {
      import cetz.draw: *
      let A = (0, 4)
      let B = (2, 0)
      let C = (0, 0)
      let M = (-2, 0)
      let N = (0, 6)
      let P = (0.4, 4.8)
      // 三角形与两条延长线
      line(A, B, C, close: true, stroke: (paint: rgb("#1f4e79"), thickness: 1.1pt))
      line(M, B, stroke: .8pt)
      line(C, N, stroke: .8pt)
      // BN 与 MA 的延长线交于 P
      line(B, N, stroke: (paint: rgb("#7f1d1d"), thickness: .9pt))
      line(M, P, stroke: (paint: rgb("#7f1d1d"), thickness: .9pt))
      // ∠ACB 的直角标记
      line((0.3, 0), (0.3, 0.3), (0, 0.3), stroke: .6pt)
      for p in (A, B, C, M, N, P) { circle(p, radius: .1, fill: black) }
      content((-0.34, 4.06), $A$, anchor: "east")
      content((2.12, -0.3), $B$, anchor: "north")
      content((-0.3, -0.34), $C$, anchor: "north")
      content((-2.24, -0.3), $M$, anchor: "north")
      content((0.24, 6.18), $N$, anchor: "south")
      content((0.42, 5.06), $P$, anchor: "south-west")
    })
  ]

  #answer-lines(9)

  #pagebreak()


  == 二、等边三角形配一次搬运（证平方和）

  #problem-box[
    *2．* 如图，在四边形 $A B C D$ 中，$A C = B D$，$A C$、$B D$ 相交于点 $E$，
    $angle B E C = 120 degree$，$angle B A D = 150 degree$。求证：$A B^2 + A D^2 = C D^2$。
  ]

  #v(0.6em)
  #align(center)[
    #cetz.canvas(length: 1.05cm, {
      import cetz.draw: *
      let A = (0, 0)
      let B = (3, 0)
      let C = (-1.5, -4.5981)
      let D = (-1.7321, -1)
      let E = (-0.2221, -0.6809)
      // 四边形与两条对角线
      line(A, B, C, D, close: true, stroke: (paint: rgb("#1f4e79"), thickness: 1.1pt))
      line(A, C, stroke: (paint: rgb("#7f1d1d"), thickness: .8pt))
      line(B, D, stroke: (paint: rgb("#7f1d1d"), thickness: .8pt))
      for p in (A, B, C, D, E) { circle(p, radius: .1, fill: black) }
      content((0.16, 0.22), $A$, anchor: "south-east")
      content((3.16, 0.06), $B$, anchor: "west")
      content((-1.68, -4.86), $C$, anchor: "north")
      content((-2.06, -0.92), $D$, anchor: "east")
      content((0.02, -0.95), $E$, anchor: "north")
    })
  ]

  #answer-lines(10)

  #pagebreak()


  == 三、平移借出一个 $150 degree$ 的角（求面积）

  #problem-box[
    *3．* 如图，在 $triangle A B C$ 中，点 $D$、$E$ 分别为 $A B$、$A C$ 边上一点，且 $B E = C D$，
    $B E perp C D$ 于点 $M$。若 $angle A = 30 degree$，$B D = 1$，$C E = 2 sqrt(3)$，
    求四边形 $C E D B$ 的面积。
  ]

  #v(0.6em)
  #align(center)[
    #cetz.canvas(length: 1.15cm, {
      import cetz.draw: *
      let A = (0, 0)
      let B = (4.8301, 0)
      let D = (3.8301, 0)
      let E = (1.9641, 1.1340)
      let C = (4.9641, 2.8660)
      let M = (3.9655, 0.3421)
      // 三角形与四边形 CEDB
      line(A, B, C, close: true, stroke: (paint: rgb("#1f4e79"), thickness: 1.1pt))
      line(B, E, stroke: (paint: rgb("#7f1d1d"), thickness: .9pt))
      line(C, D, stroke: (paint: rgb("#7f1d1d"), thickness: .9pt))
      // BE ⊥ CD 的直角标记：取 M→D 与 M→B 两个方向作小方块，落在下方的窄三角内，
      // 把 M 的标签留给左上方
      let d1 = (-0.365, -0.931)  // M 指向 D
      let d2 = (0.930, -0.368)   // M 指向 B（沿 BE）
      let mk = 0.24
      line(
        (M.at(0) + d1.at(0) * mk, M.at(1) + d1.at(1) * mk),
        (M.at(0) + (d1.at(0) + d2.at(0)) * mk, M.at(1) + (d1.at(1) + d2.at(1)) * mk),
        (M.at(0) + d2.at(0) * mk, M.at(1) + d2.at(1) * mk),
        stroke: .6pt,
      )
      for p in (A, B, D, E, C, M) { circle(p, radius: .09, fill: black) }
      content((-0.3, -0.36), $A$, anchor: "north-east")
      content((4.94, -0.46), $B$, anchor: "north")
      content((3.66, -0.46), $D$, anchor: "north")
      content((1.62, 1.46), $E$, anchor: "south-east")
      content((5.0, 3.14), $C$, anchor: "south")
      content((3.52, 1.02), $M$, anchor: "east")
    })
  ]

  #answer-lines(9)
]
