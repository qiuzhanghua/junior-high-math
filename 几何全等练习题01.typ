// 几何全等练习题01：只含原题，每题独占一页，题下留横线作答
// 加新题：复制「第 1 题」整段，改题号/题面/图形，末尾用 #pagebreak() 分页。
// 页面、字体、公式编号都由 template.typ 提供，
// 文档内不要再写 #set text / #set page / #set math.equation。
#import "template.typ": *
#import "@preview/cetz:0.5.2"

#set document(title: [几何全等练习题01])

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
  = 几何全等练习题01

  #align(right)[
    #text(size: 0.75em)[
      姓名 #box(width: 5em, stroke: (bottom: .5pt)) #h(1.5em) 用时
      #box(width: 3em, stroke: (bottom: .5pt))
    ]
  ]
  #v(-0.2em)

  // ---- 第 1 题 ----
  == 一、等边三角形与旋转

  #problem-box[
    *1．* 如图，等边三角形 $A B C$ 的边 $B C$ 上有一点 $D$（$B D < D C$），
    将 $A D$ 绕点 $A$ 逆时针旋转 $60 degree$ 得到 $A E$。
    已知 $angle C A E = 25 degree$，求 $angle A D B$ 的度数。
  ]

  #align(center)[
    #cetz.canvas({
      import cetz.draw: *

      // 等边三角形边长 5（单位按 cm 理解）：A 在正上方、BC 为水平底边
      let side = 5
      let A = (side / 2, side * calc.sqrt(3) / 2)
      let B = (0, 0)
      let C = (side, 0)

      // ∠BAD = ∠CAE = 25°（同一旋转的「前后」锐角相等）。
      // △ABD 中 ∠ABD = 60°、∠BAD = 25° ⟹ ∠ADB = 95°，
      // 由正弦定理 AD = AB·sin60°/sin95° ≈ 4.347（BD ≈ 2.121 < DC ≈ 2.879，与题设相符）
      let ad = side * calc.sin(60deg) / calc.sin(95deg)
      // 自 A 看下去：AB 指向 240°，AD 再偏 25° 落到 265°，AE 由 AD 逆时针 60° 得 325°
      let ray(deg, r) = (A.at(0) + r * calc.cos(deg), A.at(1) + r * calc.sin(deg))
      let D = ray(265deg, ad)
      let E = ray(325deg, ad)

      // 三角形 ABC
      line(A, B, C, close: true, stroke: (paint: rgb("#1f4e79"), thickness: 1.1pt))
      // AD 与旋转所得的 AE，以及端点连线 DE（与第 2 题一致，DE 用实线）
      line(A, D, stroke: (paint: rgb("#1f4e79"), thickness: 1pt))
      line(A, E, stroke: (paint: rgb("#7f1d1d"), thickness: 1pt))
      line(D, E, stroke: (paint: rgb("#1f4e79"), thickness: 1pt))

      // ∠CAE 的角标：cetz 的 arc(pos, …) 里 pos 是弧的**起点**（不是圆心）——
      // 圆心由 pos 沿 start 角反推 radius 得到，所以这里传 AC 方向上的 r 处
      let r = 1.5
      arc(ray(300deg, r), start: 300deg, stop: 325deg, radius: r, stroke: .6pt)
      // 25° 只有窄窄一道缝：标签缩到 8pt 并沿角平分线（312.5°）放到 r=2.0，
      // 既紧贴弧、又离 AC / AE 各留 2mm 以上
      content(ray(312.5deg, 2.0), text(size: 8pt)[$25 degree$])

      // 标签一律放到三角形外侧，避免压住边线
      content((A.at(0), A.at(1) + 0.46), $A$)
      content((-0.3, -0.34), $B$)
      content((C.at(0) + 0.3, -0.34), $C$)
      content((D.at(0), -0.42), $D$)
      content((E.at(0) + 0.36, E.at(1) + 0.1), $E$)
    })
  ]

  #v(0.8em)
  #answer-lines(8)

  // ---- 第 2 题 ----
  #pagebreak()
  == 二、等腰直角三角形与旋转

  #problem-box[
    *2．* 如图，等腰直角三角形 $A B C$ 中，$angle A = 90 degree$，$A B = A C$。
    $D$ 是边 $B C$ 上一点（$B D < D C$），将 $A D$ 绕点 $A$ 逆时针旋转 $90 degree$ 得到 $A E$。
    过点 $D$ 作 $D G perp B C$ 交 $C A$ 的延长线于点 $G$。

    （1）求证：$B G = D E$。

    （2）若 $D E$ 的中点为 $F$，$B G$ 的中点为 $H$（仍用上图），
    求 $F H$ 与 $C F$ 的等式关系。
  ]

  #align(center)[
    #cetz.canvas({
      import cetz.draw: *

      // 等腰直角三角形：∠A = 90°，A 在正上方、BC 为水平底边（与第 1 题同一姿态）。
      // 取 BC = 6，则斜边上的高 h = 3，直角边 AB = AC = 3√2 ≈ 4.24
      let h = 3
      let A = (0, h)
      let B = (-h, 0)
      let C = (h, 0)

      // D 在 BC 上：BD = t = 2 < DC = 4
      let t = 2
      let D = (t - h, 0)

      // E：AD 绕 A 逆时针转 90°，向量 (x, y) → (-y, x)
      let E = (A.at(0) - (D.at(1) - A.at(1)), A.at(1) + (D.at(0) - A.at(0)))

      // G：DG ⊥ BC，而 ∠ACB = 45°，故 △DCG 是等腰直角三角形，DG = DC = 2h - t，
      // 于是 G 恰好落在 CA 的延长线上（A 之外），坐标为 (t - h, 2h - t)
      let G = (D.at(0), 2 * h - t)

      // 直角标记：以 origin 为顶点、沿两条单位方向 u、v 各取 d 作小正方形
      let right-angle(origin, u, v, d: 0.42) = {
        let p(a, b) = (origin.at(0) + d * (a * u.at(0) + b * v.at(0)),
                       origin.at(1) + d * (a * u.at(1) + b * v.at(1)))
        line(p(1, 0), p(1, 1), p(0, 1), stroke: .6pt)
      }

      let blue = rgb("#1f4e79")
      let red = rgb("#7f1d1d")

      // BG 与 DE：直线段，与其余题设线段同样用实线
      line(B, G, stroke: (paint: blue, thickness: 1pt))
      line(D, E, stroke: (paint: blue, thickness: 1pt))

      // 三角形 ABC、AD、CA 的延长线 AG、垂线 DG
      line(A, B, C, close: true, stroke: (paint: blue, thickness: 1.1pt))
      line(A, D, stroke: (paint: blue, thickness: 1pt))
      line(A, G, stroke: (paint: blue, thickness: 1pt))
      line(D, G, stroke: (paint: blue, thickness: 1pt))
      // AE 是 AD 旋转所得
      line(A, E, stroke: (paint: red, thickness: 1pt))

      // ∠GDB = 90°：标记放在 DB 一侧（AD 由 D 向右上方射出，那一侧留给它）
      right-angle(D, (-1, 0), (0, 1))

      // 顶点标签全部放到图形外侧
      content((0.55, 3.50), $A$)
      content((-3.38, -0.34), $B$)
      content((3.38, -0.34), $C$)
      content((-1.0, -0.48), $D$)
      content((3.40, 2.10), $E$)
      content((-1.48, 4.30), $G$)
    })
  ]

  #v(0.8em)
  #answer-lines(10)

  // ---- 第 3 题 ----
  #pagebreak()
  == 三、正方形与旋转

  #problem-box[
    *3．* 如图，正方形 $A B C D$ 中，$E$、$F$ 分别是 $C D$、$A D$ 上的点，
    连接 $B E$、$B F$ 与 $E F$，且 $angle E B F = 45 degree$。
    将 $triangle B C E$ 绕点 $B$ 逆时针旋转 $90 degree$ 得到 $triangle B A M$，
    则点 $M$ 在 $D A$ 的延长线上。

    （1）证明 $triangle B F M tilde.equiv triangle B F E$，且 $A F + C E = E F$。

    （2）若 $D F = 5$，$D E = 12$，求正方形的周长。
  ]

  #align(center)[
    #cetz.canvas({
      import cetz.draw: *

      // 先在"题面单位"里取点，再统一乘 k 缩到图纸上（k 只影响大小，不影响任何角度）。
      // 摆法按你的要求：A 左上、B 左下、C 右下、D 右上。
      // 取边长 s = 15，与第（2）问的 DF = 5、DE = 12 相合：此时
      // tan∠ABF = AF/AB = 10/15 = 2/3，tan∠CBE = CE/BC = 3/15 = 1/5，
      // 而 tan(∠ABF + ∠CBE) = (2/3 + 1/5)/(1 - 2/3 · 1/5) = 1，故 ∠EBF = 45° 精确成立。
      let k = 0.5
      let s = 15
      let p = 5 // DF
      let q = 12 // DE
      let P(x, y) = (k * x, k * y)

      let B = P(0, 0)
      let A = P(0, s)
      let C = P(s, 0)
      let D = P(s, s)
      let F = P(s - p, s) // F 在 AD 上
      let E = P(s, s - q) // E 在 CD 上
      // M：E 绕 B 逆时针旋转 90°，(x, y) → (-y, x)，落在 DA 的延长线上（A 之外），AM = CE
      let M = P(q - s, s)

      let blue = rgb("#1f4e79")
      let red = rgb("#7f1d1d")

      // 正方形 ABCD
      line(A, B, C, D, close: true, stroke: (paint: blue, thickness: 1.1pt))
      // 题设线段 BE、BF、EF
      line(B, E, stroke: (paint: blue, thickness: 1pt))
      line(B, F, stroke: (paint: blue, thickness: 1pt))
      line(E, F, stroke: (paint: blue, thickness: 1pt))
      // 旋转所得：BM，以及 DA 向 A 之外的延长线 AM
      line(B, M, stroke: (paint: red, thickness: 1pt))
      line(A, M, stroke: (paint: red, thickness: 1pt))

      // ∠EBF = 45° 的角标。cetz 的 arc(pos, …) 里 pos 是弧的起点而非圆心，
      // 故传"沿 BE 方向走 r"的点，圆心才是 B。
      // 注意 Typst 的 calc.atan2(x, y) 算的是 atan(y/x)（第一参数是 x），
      // 所以求向量方向要写成 atan2(dx, dy)。
      let dir(from, to) = calc.atan2(to.at(0) - from.at(0), to.at(1) - from.at(1))
      let a1 = dir(B, E)
      let a2 = dir(B, F)
      let r = 1.5
      arc((r * calc.cos(a1), r * calc.sin(a1)), start: a1, stop: a2, radius: r, stroke: .6pt)
      let am = (a1 + a2) / 2
      content((1.62 * r * calc.cos(am), 1.62 * r * calc.sin(am)), text(size: 8pt)[$45 degree$])

      // 顶点标签一律放到图形外侧（A、M 上方紧贴 DA 延长线，需留足行距）
      content((-0.30, A.at(1) + 0.44), $A$)
      content((-0.34, -0.26), $B$)
      content((C.at(0) + 0.38, -0.26), $C$)
      content((D.at(0) + 0.38, D.at(1) + 0.24), $D$)
      content((E.at(0) + 0.38, E.at(1)), $E$)
      content((F.at(0), F.at(1) + 0.46), $F$)
      content((M.at(0) + 0.02, M.at(1) + 0.46), $M$)
    })
  ]

  #v(0.8em)
  #answer-lines(10)
]
