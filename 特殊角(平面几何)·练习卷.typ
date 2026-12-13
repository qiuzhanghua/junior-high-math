// 特殊角（平面几何）·练习卷：取《特殊角（平面几何）》最后一道综合题（示例 8），
// 加两道同图变式，每题独占一页、题下留横线作答，末页给参考答案。
// 图形只画题目条件（三角形、AD、两个已知角），不画辅助线，免得把解法画在题面上；
// 完整证明见 特殊角(平面几何).typ 的示例 8 与注 8。
// 页面、字体由 template.typ 提供，
// 文档内不要再写 #set text / #set page / #set math.equation。
#import "template.typ": *
#import "@preview/cetz:0.5.2"

#set document(title: [特殊角（平面几何）·练习卷])

// 作答区：浅灰横线，行间用 1fr 吸收本页剩余高度——
// 空间富余时线距自动拉开，空间不足时压到零，不会溢出到下一页
#let answer-lines(n) = {
  v(0.6em, weak: true)
  for _ in range(n) {
    line(length: 100%, stroke: .4pt + rgb("#c9c9c9"))
    v(1fr, weak: true)
  }
}

// 三题同一张图：只画 ∠ABC = 45°、∠ADC = 60° 与 DB : DC = 1 : 2，不画任何辅助线
#let problem-figure(scale: 1.3) = align(center)[
  #cetz.canvas(length: scale * 1cm, {
    import cetz.draw: *
    let B = (0, 0)
    let D = (1, 0)
    let C = (3, 0)
    let hh = (3 + calc.sqrt(3)) / 2
    let A = (hh, hh)
    line(A, B, C, close: true, stroke: (paint: rgb("#1f4e79"), thickness: 1.1pt))
    line(A, D, stroke: .8pt)
    // B 处 45° 的角弧、D 处 60° 的角弧
    let a45 = range(0, 46).filter(v => calc.rem(v, 3) == 0)
    line(..a45.map(a => (0.55 * calc.cos(a * calc.pi / 180), 0.55 * calc.sin(a * calc.pi / 180))), stroke: .5pt)
    let a60 = range(0, 61).filter(v => calc.rem(v, 3) == 0)
    line(..a60.map(a => (1 + 0.5 * calc.cos(a * calc.pi / 180), 0.5 * calc.sin(a * calc.pi / 180))), stroke: .5pt)
    for p in (A, B, C, D) { circle(p, radius: .08, fill: black) }
    content((hh + 0.14, hh + 0.22), $A$)
    content((-0.3, -0.32), $B$, anchor: "north")
    content((3.26, -0.32), $C$, anchor: "north")
    content((0.94, -0.4), $D$, anchor: "north")
    content((0.92, 0.42), text(size: .8em)[$45 degree$])
    content((1.76, 0.4), text(size: .8em)[$60 degree$])
  })
]

#template(
  heading2-align: left,
  first-line-indent: 2em,
  page-footer: "第 1 页",
  equation-numbering: "(1)",
  reset-page: true,
)[
  = 特殊角（平面几何）·练习卷

  #align(right)[
    #text(size: 0.75em)[
      姓名 #box(width: 5em, stroke: (bottom: .5pt)) #h(1.5em) 用时
      #box(width: 3em, stroke: (bottom: .5pt))
    ]
  ]
  #v(-0.2em)

  #text(size: 0.85em, fill: rgb("#555555"))[
    三题同一张图，都取自《特殊角（平面几何）》示例 8：
    $angle A B C = 45 degree$、$angle A D C = 60 degree$、$D C = 2 D B$。
    第一题求角，第二题把同一张图上的角与相似一次问清，第三题反过来给长度。
    三题的入口都是同一条辅助线：*作高，把 $45 degree$ 与 $60 degree$ 请进直角三角形*。
    第三题要用第二题的结论，建议按顺序做。完整证明见该文件示例 8 与注 8。
  ]

  == 一、典型题：只给角与倍数，求一个角

  #problem-box[
    *1．* 如图，在 $triangle A B C$ 中，$angle A B C = 45 degree$，$D$ 是边 $B C$ 上一点，
    $D C = 2 D B$，$angle A D C = 60 degree$。求 $angle A C B$ 的度数。
  ]

  #v(0.4em)
  #problem-figure()
  #v(0.2em)

  #answer-lines(10)

  #pagebreak()


  == 二、变式一：把同一张图问到底

  #problem-box[
    *2．* 条件同第 1 题。求 $angle B A D$、$angle D A C$、$angle B A C$ 的度数，并证明
    $triangle A D C tilde.rev triangle B A C$，写出相似比 $D C : A C$ 与 $A C : B C$。
  ]

  #v(0.4em)
  #problem-figure()
  #v(0.2em)

  #answer-lines(10)

  #pagebreak()


  == 三、变式二：反过来给一条长度

  #problem-box[
    *3．* 条件同第 1 题（$angle A B C = 45 degree$，$D C = 2 D B$，$angle A D C = 60 degree$），
    且 $A C = 2 sqrt(6)$。求 $D B$、$B C$ 的长，并求点 $A$ 到 $B C$ 的距离与
    $triangle A B C$ 的面积。
  ]

  #v(0.4em)
  #problem-figure()
  #v(0.2em)

  #answer-lines(9)

  #pagebreak()


  = 参考答案与提示

  #text(size: 0.85em, fill: rgb("#555555"))[
    做完再看。第 1 题的完整证明见《特殊角（平面几何）》示例 8（作 $C E perp A D$ 于 $E$），
    第 2、3 题是它的延长线。
  ]

  == 一、$angle A C B = 75 degree$

  作 $C E perp A D$ 于 $E$，一条辅助线走完全程：

  + $angle E D C = 60 degree$，故 $D E = 1/2 D C = D B$，且 $E C = sqrt(3) D B$；
  + $angle B D E = 180 degree - 60 degree = 120 degree$，等腰 $triangle E D B$ 的底角
    $angle D E B = angle D B E = 30 degree$，底边 $B E = sqrt(3) D B$；
  + $angle A E B = 180 degree - 30 degree = 150 degree$，又 $angle E A B = angle D A B = 15 degree$，
    得 $angle E B A = 15 degree$，故 $A E = B E$；
  + $B E = E C$，故 $angle E C B = angle E B C = 30 degree$；
  + $A E = E C$ 且 $angle A E C = 90 degree$，故 $angle A C E = 45 degree$；
  + $angle A C B = 45 degree + 30 degree = 75 degree$。

  == 二、$15 degree$、$45 degree$、$60 degree$，两三角形相似

  $angle A D B = 120 degree$，在 $triangle A B D$ 中

  $ angle B A D = 180 degree - 120 degree - 45 degree = 15 degree, $

  再由 $angle A C B = 75 degree$ 得

  $ angle D A C = 180 degree - 60 degree - 75 degree = 45 degree, quad angle B A C = 180 degree - 45 degree - 75 degree = 60 degree. $

  于是 $triangle A D C$ 与 $triangle B A C$ 中
  $angle A D C = angle B A C = 60 degree$、$angle A C D = angle B C A = 75 degree$、
  $angle D A C = angle A B C = 45 degree$，两三角形相似：

  $ triangle A D C tilde.rev triangle B A C, quad D C : A C = A C : B C = sqrt(6) / 3, $

  即 $A C$ 是 $D C$ 与 $B C$ 的比例中项，$A C^2 = D C dot B C$。
  （$D B = 1$ 时 $A C = sqrt(6) approx 2.449$，与 $sqrt(2 dot 3)$ 吻合。）

  == 三、$D B = 2$、$B C = 6$，面积 $9 + 3 sqrt(3)$

  由第二题的 $A C^2 = D C dot B C$，把 $D C = 2 D B$、$B C = 3 D B$ 代进去：

  $ A C^2 = 2 D B dot 3 D B = 6 D B^2, quad D B = (A C) / sqrt(6) = (2 sqrt(6)) / sqrt(6) = 2, $

  故 $D C = 4$，$B C = 6$。

  点 $A$ 到 $B C$ 的距离就是 $triangle A D C$ 中 $D C$ 边上的高。由第 1 题第三步
  $A E = sqrt(3) D B$ 得 $A D = A E + E D = (sqrt(3) + 1) D B = 2 (1 + sqrt(3))$，而
  $angle A D C = 60 degree$，所以

  $ h = A D sin 60 degree = 2 (1 + sqrt(3)) dot sqrt(3) / 2 = 3 + sqrt(3), $

  $ S_(triangle A B C) = 1/2 dot B C dot h = 1/2 dot 6 dot (3 + sqrt(3)) = 9 + 3 sqrt(3) approx 14.20. $

  == 做完再看：这个模型长什么样

  题目里一旦出现*一个 $45$、$60$ 或 $30 degree$ 的角*配*一个倍数关系*（这里是 $D C = 2 D B$），
  先别猜等长点，先问"高落在哪条边上"。本题的高 $C E$ 一落，$60 degree$ 立刻把倍数折成
  $D E = 1/2 D C = D B$——那个"取一点使两段相等"的点，其实就是垂足；顺带白送一个直角
  $angle A E C = 90 degree$ 和一条长度 $E C = sqrt(3) D B$，后者与 $B E$ 相等又生出 $30 degree$。
  最后的 $75 degree$ 就是 $45 degree + 30 degree$：*$15 degree$ 进，$45 degree$ 与 $30 degree$ 出*。
]
