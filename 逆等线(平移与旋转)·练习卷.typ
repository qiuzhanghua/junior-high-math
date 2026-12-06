// 逆等线（平移与旋转）·练习卷：两道逆等线题，各占一页
//
// 沿用的约定（与《平移构造（平面几何）·练习卷》一致）：
//   - 每题独占一页，顺序为：`== 一、小节名` → `#problem-box[*1．* 题干]`
//     → `#align(center)[#cetz.canvas(...)]` 画图 → `#answer-lines(n)` 留出作答区
//     → `#pagebreak()`（最后一题不要 pagebreak）
//   - 图里只画题目条件：不画辅助线，也不画平移／旋转过去得到的点，别把解法画在题面上
//   - 页面、字体、正文字号、公式编号都由 template.typ 提供，
//     文档内不要写 #set text / #set page / #set math.equation
//   - 需要局部缩小的地方用相对字号（如 #text(size: 0.75em)），不要写绝对 pt
//
// 逆等线的要点：两条相等却互不相连的线段（"反向的等长线"）分处图形两端。
// 入手点都是"把它们搬到一起"——平移使两线共端点（拼进同一个三角形），
// 或绕一个定点旋转（第 2 题：绕 C 转 60°，CD 落到 CE 上，AD 落到定点 A'），
// 剩下的半程是角、全等或勾股。
// 录入时每题都要保证题面里确实出现这样一对线段。
#import "template.typ": *

// 首次编译需联网下载，之后走本地缓存
#import "@preview/cetz:0.5.2"

#set document(title: [逆等线（平移与旋转）·练习卷])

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
  = 逆等线（平移与旋转）·练习卷

  #align(right)[
    #text(size: 0.75em)[
      姓名 #box(width: 5em, stroke: (bottom: .5pt)) #h(1.5em) 用时
      #box(width: 3em, stroke: (bottom: .5pt))
    ]
  ]
  #v(-0.2em)

  // 灰色提示行：交代题目来历、共同的入手点
  #text(size: 0.85em, fill: rgb("#555555"))[
    以下各题的题面上都藏着一对*相等却分处两端的线段*（逆等线）。入手点都是先把它们
    搬到一起：平移使两线共端点，或绕一个定点旋转；剩下的半程是角、全等或勾股。
  ]

  == 一、等边三角形中的逆等线（两小问）

  #problem-box[
    *1．* 如图，等边三角形 $A B C$ 的边长为 $6$，点 $M$、$N$ 分别在 $A B$ 和 $A C$ 上，
    且 $A M = C N$。

    #set enum(numbering: "(1)")
    + 求 $M N$ 的最小值；
    + 求 $B N + C M$ 的最小值。
  ]

  // 两小问共用同一图形，取 AM = CN = 2 作图；题目只要求存在这样的 M、N，
  // 图不必停在最小值那一瞬（x = 3 时 MN ∥ BC、BN ⊥ AC，答案就画在图上了）
  #v(0.6em)
  #align(center)[
    #cetz.canvas(length: 0.95cm, {
      import cetz.draw: *
      let A = (0, 5.1962)
      let B = (-3, 0)
      let C = (3, 0)
      let M = (-1, 3.4641)
      let N = (2, 1.7321)
      // 等边三角形
      line(A, B, C, close: true, stroke: (paint: rgb("#1f4e79"), thickness: 1.1pt))
      // 两小问所求的线段：MN（第 1 问）、BN 与 CM（第 2 问）
      line(M, N, stroke: (paint: rgb("#7f1d1d"), thickness: .9pt))
      line(B, N, stroke: (paint: rgb("#0f766e"), thickness: .9pt))
      line(C, M, stroke: (paint: rgb("#0f766e"), thickness: .9pt))
      // 等长标记 AM = CN
      line((-0.3874, 4.2651), (-0.6126, 4.3951))
      line((2.6126, 0.9310), (2.3874, 0.8010))
      for p in (A, B, C, M, N) { circle(p, radius: .09, fill: black) }
      content((0, 5.46), $A$, anchor: "south")
      content((-3.22, -0.26), $B$, anchor: "north")
      content((3.22, -0.26), $C$, anchor: "north")
      content((-1.22, 3.62), $M$, anchor: "south-east")
      content((2.28, 1.80), $N$, anchor: "west")
    })
  ]

  #answer-lines(12)

  #pagebreak()

  == 二、动点三角形中的逆等线（求最小值）

  #problem-box[
    *2．* 如图，在 $triangle A B C$ 中，$angle A B C = 60 degree$，$A B = 4$，$A C = 5$。
    点 $D$、$E$ 分别在 $B C$、$A C$ 边上运动（不与端点重合），且 $C D = A E$。
    求 $A D + B E$ 的最小值。
  ]

  // B 为原点、BC 沿 x 轴建系：A=(2, 2√3)，由 AC=5 得 BC=2+√13≈5.6056。
  // 作图取 AE=CD=2.5（约 BC 的一半），是最小值点 AE=CD≈2.357 之外的普通位置。
  #v(0.6em)
  #align(center)[
    #cetz.canvas(length: 0.95cm, {
      import cetz.draw: *
      let A = (2, 3.4641)
      let B = (0, 0)
      let C = (5.6056, 0)
      let D = (3.1056, 0)
      let E = (3.8028, 1.7321)
      // 三角形
      line(A, B, C, close: true, stroke: (paint: rgb("#1f4e79"), thickness: 1.1pt))
      // 所求的两条线段 AD、BE
      line(A, D, stroke: (paint: rgb("#7f1d1d"), thickness: .9pt))
      line(B, E, stroke: (paint: rgb("#0f766e"), thickness: .9pt))
      // ∠ABC = 60° 的角标（手画弧，避免 angle.angle 的顶点参数歧义）
      line(
        (0.95, 0), (0.9356, 0.1650), (0.8927, 0.3249), (0.8227, 0.4750),
        (0.7277, 0.6106), (0.6106, 0.7277), (0.4750, 0.8227),
        stroke: .6pt,
      )
      content((1.1085, 0.6400), $60 degree$)
      // 等长标记 CD = AE：垂直于线段的小刻度
      line((4.3556, -0.16), (4.3556, 0.16))
      line((2.7906, 2.4827), (3.0122, 2.7135))
      for p in (A, B, C, D, E) { circle(p, radius: .09, fill: black) }
      content((2.0, 3.72), $A$, anchor: "south")
      content((-0.30, -0.30), $B$, anchor: "north-east")
      content((5.88, -0.30), $C$, anchor: "north-west")
      content((3.1056, -0.30), $D$, anchor: "north")
      content((4.02, 1.90), $E$, anchor: "south-west")
    })
  ]

  #answer-lines(12)

  #pagebreak()

  == 三、加权逆等线（比值为 $sqrt(2)$）

  #problem-box[
    *3．* （2025 新疆中考改编）如图，在 $triangle A B C$ 中，$angle B A C = 90 degree$，
    $A B = A C = 2 sqrt(2)$，$D$ 为 $A B$ 的中点，点 $P$ 在 $B C$ 上，点 $Q$ 在 $A C$ 上，
    且 $A Q = sqrt(2) B P$。求 $D P + Q P$ 的最小值。
  ]

  // 建系：B=(0,0)、C=(4,0)、A=(2,2)（∠A=90°、AB=AC=2√2 ⇒ BC=4），D=(1,1)。
  // 设 BP=t，则 Q=(2+t, 2-t)：AQ=√2·t 且 Q 在 AC 上（t≤2 时落在段内）。
  // 作图取 t=1.5，避开最优位置 t=4/3，别把答案画在题面上。
  #v(0.6em)
  #align(center)[
    #cetz.canvas(length: 1.40cm, {
      import cetz.draw: *
      let A = (2, 2)
      let B = (0, 0)
      let C = (4, 0)
      let D = (1, 1)
      let P = (1.5, 0)
      let Q = (3.5, 0.5)
      // 直角三角形
      line(A, B, C, close: true, stroke: (paint: rgb("#1f4e79"), thickness: 1.1pt))
      // 所求的 DP + QP
      line(D, P, stroke: (paint: rgb("#7f1d1d"), thickness: .9pt))
      line(Q, P, stroke: (paint: rgb("#0f766e"), thickness: .9pt))
      // ∠BAC = 90° 的直角符号
      line((1.7879, 1.7879), (2.0000, 1.5757), (2.2121, 1.7879), stroke: .6pt)
      // D 为 AB 中点：AD、DB 上的等长刻度
      line((1.5849, 1.4151), (1.4151, 1.5849))
      line((0.5849, 0.4151), (0.4151, 0.5849))
      for p in (A, B, C, D, P, Q) { circle(p, radius: .08, fill: black) }
      content((2, 2.34), $A$, anchor: "south")
      content((-0.26, -0.26), $B$, anchor: "north-east")
      content((4.26, -0.26), $C$, anchor: "north-west")
      content((0.78, 1.30), $D$, anchor: "south-east")
      content((1.50, -0.26), $P$, anchor: "north")
      content((3.74, 0.70), $Q$, anchor: "south-west")
    })
  ]

  #answer-lines(12)
]
