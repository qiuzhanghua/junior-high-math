// 特殊角（平面几何）：30°、45°、60°、120°、135°、150° 的通用处理
// 页面、字体、公式编号都由 template.typ 提供，
// 文档内不要再写 #set text / #set page / #set math.equation。
// 段落约定：每个自然段写成一整行——源码里的换行会被 Typst 渲染成空格，
// 中文段落中途断行就会在 PDF 里多出空格。改动时请勿把一段拆成多行。
#import "template.typ": *
#import "@preview/cetz:0.5.2"

#set document(title: [特殊角（平面几何）])

#template(
  heading2-align: left,
  first-line-indent: 2em,
  page-footer: "第 1 页",
  equation-numbering: "(1)",
  reset-page: true,
)[
  = 特殊角（平面几何）

  特殊角之所以特殊，不是因为度数好记，而是因为*只要三角形里有一个特殊角，三边就有了固定比例*：$45 degree$ 的直角三角形三边比 $1 : 1 : sqrt(2)$，$30 degree$ 与 $60 degree$ 的直角三角形三边比 $1 : sqrt(3) : 2$。有了比例，一条边就能推出全部边，不必再去找相似三角形。所以几何题里一旦出现 $30 degree$、$45 degree$、$60 degree$、$120 degree$、$135 degree$、$150 degree$，通常只剩两件事要做：*把角放进直角三角形*（作高），或者*把角换成另一个特殊角*（取补角、旋转、补形）。下面四个模型就是这两件事的全部花样。

  == 一、特殊角的全部本钱

  #theorem[
    在直角三角形中：

    - 若一个锐角为 $45 degree$，则两条直角边相等，三边之比为 $1 : 1 : sqrt(2)$；
    - 若一个锐角为 $30 degree$（另一个自然是 $60 degree$），则 $30 degree$ 角所对的直角边等于斜边的一半，三边之比为 $1 : sqrt(3) : 2$。

    另外，$120 degree$、$135 degree$、$150 degree$ 的补角分别是 $60 degree$、$45 degree$、$30 degree$。
  ] <thm:ratio>

  这两条比例都能现场推出来，不必死背：$45 degree$ 的那条来自正方形的对角线——正方形被对角线分成两个全等的等腰直角三角形；$30 degree$ 的那条来自等边三角形的高——等边三角形被高分成两个全等的直角三角形，$60 degree$ 被平分成了两个 $30 degree$。所以*正方形、等腰直角三角形、等边三角形*这三样东西，就是特殊角的产地。

  推论：既然三边比固定，求边时可以直接"按比例设"，不必先设未知数再解方程；反之，看到比值 $1 : sqrt(3) : 2$ 或 $1 : 1 : sqrt(2)$ 与某个直角在一起，就该反应过来那里藏着一个 $30 degree$（或 $60 degree$、$45 degree$）。

  == 二、模型一：作高，把两个特殊角拆成两段

  一个三角形里同时出现两个锐角特殊角（例如 $45 degree$ 与 $30 degree$），作高是最省事的办法：高落在形内，把底边分成两段，两段各在一个直角三角形里，各用一条比例——于是*底边等于两段之和*，一条方程就解出高。

  #example[
    在 $triangle A B C$ 中，$angle B = 45 degree$，$angle C = 30 degree$，$B C = 3 + sqrt(3)$。求 $A B$、$A C$ 的长。

    #figure(
      cetz.canvas(length: 1.1cm, {
        import cetz.draw: *
        let h = calc.sqrt(3)
        let cx = 3 + h
        let B = (0, 0)
        let C = (cx, 0)
        let D = (h, 0)
        let A = (h, h)
        // 三角形
        line(A, B, C, close: true, stroke: (paint: rgb("#1f4e79"), thickness: 1pt))
        // 高 AD
        line(A, D, stroke: (paint: rgb("#b35c00"), thickness: .9pt, dash: "dashed"))
        // 直角标记
        line((h - .22, 0), (h - .22, .22), (h, .22), stroke: .5pt)
        circle(D, radius: .05, fill: black)
        content((-0.28, -0.34), $B$)
        content((cx + 0.22, -0.34), $C$)
        content((h - 0.24, h + 0.2), $A$)
        content((h + 0.1, -0.36), $D$)
        content((0.55, 0.26), text(size: .8em)[$45 degree$])
        content((cx - 0.78, 0.42), text(size: .8em)[$30 degree$])
        content((h - 0.62, 0.62), text(size: .8em)[$h$])
      }),
      placement: none,
      caption: [作高 $A D perp B C$，$B C$ 被分成 $B D$、$D C$ 两段],
    )
  ]

  #proof[
    *第一步：作高。* 过 $A$ 作 $A D perp B C$ 于 $D$。$angle B$ 与 $angle C$ 都是锐角，$D$ 落在边 $B C$ 内部，故 $B C = B D + D C$，而 $B D$、$D C$ 各在一个直角三角形里。

    *第二步：设高。* 设 $A D = h$。在 $triangle A B D$ 中 $angle B = 45 degree$，由 @thm:ratio 得 $B D = A D = h$；在 $triangle A C D$ 中 $angle C = 30 degree$，$A D$ 是 $30 degree$ 角的对边，由 $A D : D C = 1 : sqrt(3)$ 得 $D C = sqrt(3) h$。

    *第三步：用底边解出 $h$。* 两段之和等于 $B C$：

    $ h + sqrt(3) h = 3 + sqrt(3), quad "即" quad h (1 + sqrt(3)) = 3 + sqrt(3), $

    所以

    $ h = (3 + sqrt(3)) / (1 + sqrt(3)) = sqrt(3). $

    *第四步：读出两段，验算。* $B D = sqrt(3)$，$D C = sqrt(3) dot sqrt(3) = 3$，于是 $B D + D C = 3 + sqrt(3)$，与题设一致。

    *第五步：回到两条斜边。* 由 $A B : A D = sqrt(2) : 1$ 得 $A B = sqrt(2) h = sqrt(6)$；由 $A C = 2 A D$ 得 $A C = 2 sqrt(3)$。

    答：$A B = sqrt(6)$，$A C = 2 sqrt(3)$。
  ]

  #remark[
    为什么设高 $A D = h$，而不设某条边？因为高同时属于两个直角三角形，是两段之间*唯一的公共量*：设了它，$B D$、$D C$ 立刻都能写成 $h$ 的倍数，而 $B C$ 恰好就是这两段之和，一条方程就完了。若改设 $A B = x$，则 $B D = A D = x dot sqrt(2) / 2$、$D C = sqrt(3) dot x sqrt(2) / 2$，最后仍要用 $B C$ 去解 $x$，多绕一圈。

    另一个常见错法：把 $30 degree$ 的比例记反，写成 $A D : D C = sqrt(3) : 1$。核对的办法是"长边对大角"——$angle C = 30 degree$ 是锐角，$A D$ 是它的对边，应当*短*，所以 $D C = sqrt(3) A D$ 而不是反过来。
  ]

  == 三、模型二：钝角的特殊角，把高放到形外

  $120 degree$、$135 degree$、$150 degree$ 是"补角特殊"的角：它们本身进不了三角形内的直角三角形，但只要*延长一条边*，就能在形外造出一个 $60 degree$、$45 degree$、$30 degree$ 的角。代价只有一处：底边某一段变成两段之*和*而不是差，看清 $H$ 落在延长线上还是落在边内即可。

  #example[
    在 $triangle A B C$ 中，$angle B A C = 120 degree$，$A B = 4$，$A C = 2$。求 $B C$ 的长与 $triangle A B C$ 的面积。

    #figure(
      cetz.canvas(length: 1.1cm, {
        import cetz.draw: *
        let A = (0, 0)
        let B = (4, 0)
        let H = (-1, 0)
        let C = (-1, calc.sqrt(3))
        // 底边（含形外部分 HA）与三角形
        line(H, B, stroke: (paint: black, thickness: .7pt))
        line(A, B, stroke: (paint: rgb("#1f4e79"), thickness: 1pt))
        line(A, C, stroke: (paint: rgb("#1f4e79"), thickness: 1pt))
        line(B, C, stroke: (paint: rgb("#1f4e79"), thickness: 1pt))
        // 高 CH（在形外）
        line(C, H, stroke: (paint: rgb("#b35c00"), thickness: .9pt, dash: "dashed"))
        // 直角标记
        line((-1, .22), (-0.78, .22), (-0.78, 0), stroke: .5pt)
        circle(H, radius: .05, fill: black)
        content((-0.3, -0.36), $A$)
        content((4.22, -0.36), $B$)
        content((-1.42, 1.85), $C$)
        content((-1.32, -0.4), $H$)
        content((0.62, 0.3), text(size: .8em)[$120 degree$])
        content((-1.62, 0.5), text(size: .8em)[$60 degree$])
      }),
      placement: none,
      caption: [延长 $B A$ 到 $H$，则 $angle C A H = 60 degree$，$C H perp A B$ 的延长线],
    )
  ]

  #proof[
    *第一步：延长，把 $120 degree$ 换成 $60 degree$。* 延长 $B A$ 到 $H$，过 $C$ 作 $C H perp B H$ 于 $H$。因为 $angle B A C = 120 degree$，所以

    $ angle C A H = 180 degree - 120 degree = 60 degree. $

    $H$ 落在射线 $B A$ 的延长线上（在三角形外部），$triangle A C H$ 是含 $60 degree$ 的直角三角形。

    *第二步：读出形外的两条线段。* 在 $triangle A C H$ 中 $angle A C H = 30 degree$，$A C = 2$ 是斜边，故

    $ A H = 1, quad C H = sqrt(3). $

    *第三步：回到大直角三角形。* 因为 $H$、$A$、$B$ 依次共线，所以

    $ B H = A B + A H = 4 + 1 = 5. $

    在 $triangle B H C$ 中，

    $ B C^2 = B H^2 + C H^2 = 5^2 + (sqrt(3))^2 = 28, $

    故 $B C = 2 sqrt(7)$。

    *第四步：面积。* 以 $A B$ 为底，高就是形外的 $C H$（长度为正，公式照用）：

    $ S_(triangle A B C) = 1/2 dot A B dot C H = 1/2 dot 4 dot sqrt(3) = 2 sqrt(3). $

    答：$B C = 2 sqrt(7)$，$S_(triangle A B C) = 2 sqrt(3)$。
  ]

  #remark[
    三个容易出错的地方：(1) $H$ 在 $B A$ 的*延长线*上，所以 $B H = A B + A H$ 用加法；若 $angle B A C$ 改成 $60 degree$，$H$ 会落到边 $A B$ 内部，那里才用减法。(2) 面积以 $A B$ 作底时，高确实是形外的 $C H$——"形外"只影响作图，不影响长度。(3) 换成 $135 degree$ 时，$triangle A C H$ 变成等腰直角三角形，$A H = C H = A C dot sqrt(2) / 2$；换成 $150 degree$ 时，$angle C A H = 30 degree$，$A H = A C dot sqrt(3) / 2$、$C H = A C / 2$。其余步骤一字不改。

    顺带一提：$135 degree$ 与 $150 degree$ 的题往往同时给一个 $45 degree$ 或 $30 degree$，此时两边各作一次高，中间夹的矩形（或直角梯形）边长全是特殊角的比例，面积一拼就出来了。
  ]

  == 四、模型三：$45 degree$ 是 $90 degree$ 的一半

  正方形和等腰直角三角形里遍地是 $90 degree$。一旦题里出现"从直角顶点引出的 $45 degree$ 角"，它的意思很明确：*这个 $45 degree$ 把直角剩下的部分也切成能凑整的两块*。把其中一块绕直角顶点转 $90 degree$ 挪到另一块旁边，两块正好拼成一个整的 $45 degree$，于是拼出全等三角形，而"两段之和"就从旋转里长了出来。

  #example[
    正方形 $A B C D$ 的边长为 $1$，$E$ 在边 $B C$ 上，$F$ 在边 $C D$ 上，且 $angle E A F = 45 degree$。求证 $E F = B E + D F$，并求 $triangle C E F$ 的周长。

    #figure(
      cetz.canvas(length: 2.0cm, {
        import cetz.draw: *
        let A = (0, 1)
        let B = (0, 0)
        let C = (1, 0)
        let D = (1, 1)
        let E = (0.364, 0)
        let F = (1, 0.534)
        let G = (1, 1.364)
        // 正方形
        line(A, B, C, D, close: true, stroke: (paint: rgb("#1f4e79"), thickness: 1pt))
        // AE、AF、EF
        line(A, E, stroke: (paint: rgb("#1f4e79"), thickness: 1pt))
        line(A, F, stroke: (paint: rgb("#1f4e79"), thickness: 1pt))
        line(E, F, stroke: (paint: rgb("#1f4e79"), thickness: 1pt))
        // 旋转后的 AG、FG
        line(A, G, stroke: (paint: rgb("#b35c00"), thickness: .8pt, dash: "dashed"))
        line(F, G, stroke: (paint: rgb("#b35c00"), thickness: .8pt, dash: "dashed"))
        for p in (E, F, G) { circle(p, radius: .012, fill: black) }
        content((-0.09, 1.03), $A$)
        content((-0.09, -0.05), $B$)
        content((1.03, -0.05), $C$)
        content((1.03, 1.03), $D$)
        content((0.35, -0.07), $E$)
        content((1.04, 0.52), $F$)
        content((1.06, 1.42), $G$)
        content((0.3, 0.68), text(size: .75em)[$45 degree$])
      }),
      placement: none,
      caption: [把 $triangle A B E$ 绕 $A$ 旋转 $90 degree$ 得 $triangle A D G$，$D$、$C$、$G$ 共线],
    )
  ]

  #proof[
    *第一步：把 $triangle A B E$ 绕 $A$ 旋转 $90 degree$。* 正方形相邻两边 $A B = A D$ 且 $angle B A D = 90 degree$，所以绕 $A$ 旋转 $90 degree$ 恰好把 $B$ 送到 $D$。设 $E$ 落到 $G$。因为 $angle A D C = 90 degree$，$G$ 落在 $D C$ 的延长线上（$D$、$C$、$G$ 共线），并且

    $ A G = A E, quad D G = B E, quad angle D A G = angle B A E. $

    *第二步：$angle G A F = 45 degree$。* 由 $angle B A D = 90 degree$、$angle E A F = 45 degree$ 得

    $ angle B A E + angle D A F = 90 degree - 45 degree = 45 degree. $

    把 $angle B A E$ 换成第一步得到的 $angle D A G$，即

    $ angle G A F = angle D A G + angle D A F = 45 degree = angle E A F. $

    *第三步：全等。* 在 $triangle A E F$ 与 $triangle A G F$ 中：$A E = A G$，$angle E A F = angle G A F$，$A F$ 为公共边，由 SAS 得

    $ triangle A E F ≅ triangle A G F, $

    所以

    $ E F = G F = D G + D F = B E + D F. $

    *第四步：周长。* 因为 $E$ 在 $B C$ 上、$F$ 在 $C D$ 上，

    $ C E + C F + E F = C E + C F + B E + D F = (C E + B E) + (C F + D F) = B C + C D = 2. $

    答：$E F = B E + D F$；$triangle C E F$ 的周长为 $2$，等于正方形边长的 $2$ 倍。
  ]

  #remark[
    这个构图通常叫*半角模型*：$angle E A F$ 是直角 $angle B A D$ 的一半。它的力量全部来自两条——一是旋转后 $G$、$D$、$C$ 三点共线（由正方形保证），二是 $45 degree = 90 degree - 45 degree$（由"半角"保证）。所以把正方形换成等腰直角三角形，结论照样成立，只要旋转中心取那个直角顶点。

    反过来用：只要结论长成"一段等于另两段之和"（这里是 $E F = B E + D F$），就该想到把短的两段搬到一起——旋转，或者平移。平移的那一套见《平移构造（平面几何）》，把一条线段搬到另一条的端点上，效果完全一样。
  ]

  == 五、模型四：$15 degree$、$75 degree$ 用两个特殊角做差

  $15 degree$、$22.5 degree$、$75 degree$ 本身没有固定比例，但它们都是两个特殊角之差（$15 degree = 45 degree - 30 degree = 60 degree - 45 degree$，$22.5 degree = 45 degree / 2$，$75 degree = 45 degree + 30 degree$）。处理办法统一：*在图形里新造一个特殊角*，让"新角减原角"正好是另一个特殊角，靠三角形外角定理得到一个等腰三角形。

  #example[
    在 $triangle A B C$ 中，$angle C = 90 degree$，$angle A = 15 degree$，$B C = 1$。求 $A C$ 与 $A B$ 的长。

    #figure(
      cetz.canvas(length: 1.1cm, {
        import cetz.draw: *
        let s3 = calc.sqrt(3)
        let ax = 2 + s3
        let C = (0, 0)
        let B = (0, 1)
        let A = (ax, 0)
        let D = (s3, 0)
        // 三角形
        line(A, B, C, close: true, stroke: (paint: rgb("#1f4e79"), thickness: 1pt))
        // BD
        line(B, D, stroke: (paint: rgb("#1f4e79"), thickness: .9pt))
        // 直角标记
        line((.22, 0), (.22, .22), (0, .22), stroke: .5pt)
        circle(D, radius: .05, fill: black)
        content((ax + 0.2, -0.32), $A$)
        content((-0.24, 1.1), $B$)
        content((-0.28, -0.34), $C$)
        content((s3 - 0.1, -0.36), $D$)
        content((ax - 0.66, 0.14), text(size: .8em)[$15 degree$])
        content((1.05, 0.16), text(size: .8em)[$30 degree$])
        content((-0.24, 0.5), text(size: .8em)[$1$])
      }),
      placement: none,
      caption: [在 $A C$ 上取 $D$ 使 $C D = sqrt(3)$，于是 $angle B D C = 30 degree$，$triangle A B D$ 是等腰三角形],
    )
  ]

  #proof[
    *第一步：造一个 $30 degree$。* 在射线 $C A$ 上取点 $D$，使

    $ C D = sqrt(3) dot B C = sqrt(3). $

    在直角 $triangle B C D$ 中 $B C : C D = 1 : sqrt(3)$，$B C$ 是较短的直角边，由 @thm:ratio 得

    $ angle B D C = 30 degree, quad B D = 2 B C = 2. $

    *第二步：把 $15 degree$ 变成等腰的底角。* $angle B D C$ 是 $triangle A B D$ 的一个外角，故

    $ angle D B A = angle B D C - angle A = 30 degree - 15 degree = 15 degree. $

    *第三步：等腰。* 于是 $angle D B A = angle D A B = 15 degree$，等角对等边，

    $ D A = D B = 2. $

    这一步同时说明 $D$ 确实落在线段 $A C$ 上（而不是落在延长线上）：$D A = 2 > 0$，所以 $D$ 在射线 $C A$ 上、且与 $A$ 不重合，故 $D$ 在线段 $C A$ 内部。

    *第四步：读出 $A C$ 与 $A B$。* 因为 $D$ 在 $C$、$A$ 之间，

    $ A C = C D + D A = sqrt(3) + 2. $

    在直角 $triangle A B C$ 中用勾股定理：

    $ A B^2 = B C^2 + A C^2 = 1 + (2 + sqrt(3))^2 = 1 + 7 + 4 sqrt(3) = 8 + 4 sqrt(3). $

    而 $(sqrt(6) + sqrt(2))^2 = 6 + 2 + 2 sqrt(12) = 8 + 4 sqrt(3)$，故

    $ A B = sqrt(6) + sqrt(2). $

    答：$A C = 2 + sqrt(3)$，$A B = sqrt(6) + sqrt(2)$。
  ]

  #remark[
    把结论记成比例：$15 degree$ 角所对的直角边为 $1$ 时，另一直角边为 $2 + sqrt(3)$，斜边为 $sqrt(6) + sqrt(2)$，即约 $1 : 3.732 : 3.864$。$22.5 degree$ 同理（$45 degree$ 的一半，在 $45 degree$ 的直角三角形里造一个 $45 degree$ 外角），$75 degree$ 则可以先补成 $15 degree$ 再用这套比例。

    这类题的固定套路是"*先造角，再找等腰*"：造出的特殊角与原角之差（这里是 $angle D B A$）一定靠"三角形外角等于不相邻两内角之和"算出来，算出来恰好等于原角，等腰就到了。找不出这样的点时，说明该造的是 $45 degree$ 或 $60 degree$ 而不是 $30 degree$。
  ]

  == 六、一张对照表

  #block(width: 100%)[#table(
    columns: (auto, 1fr, 1fr),
    align: (center, left, left),
    stroke: 0.5pt + luma(180),
    inset: 6pt,
    [*题里出现的角*], [*出手方式*], [*立刻得到*],
    [$30 degree$、$60 degree$], [作高（或补出等边三角形）], [$1 : sqrt(3) : 2$，$30 degree$ 的对边是斜边一半],
    [$45 degree$], [作高（等腰直角三角形）], [$1 : 1 : sqrt(2)$，两直角边相等],
    [$120 degree$、$135 degree$、$150 degree$], [延长一条边，作高到形外；或直接取补角], [补角为 $60 degree$、$45 degree$、$30 degree$，回到前两行],
    [直角顶点引出的 $45 degree$], [绕直角顶点旋转 $90 degree$（半角模型）], [两段可相加：$E F = B E + D F$],
    [$15 degree$、$22.5 degree$、$75 degree$], [造一个更大的特殊角，用外角定理],[差角等于原角，得等腰三角形],
  )]

  表里每一行的"出手方式"其实是同一件事的两种说法：*让特殊角所在的直角三角形出现*（前三行），或者*让特殊角换成已知比例的角*（后两行）。第二、三行的区别只在高的落点——形内用加法拼底边，形外用减法或和的差别要看 $H$ 落在哪一侧。

  == 七、什么时候想到特殊角

  - 题面直接给了 $30 degree$、$45 degree$、$60 degree$、$120 degree$、$135 degree$、$150 degree$，而要求的是线段长、面积或比值。—— 第一步总是作高，先把这个角塞进直角三角形。
  - 出现 $sqrt(2)$、$sqrt(3)$、$2 + sqrt(3)$、$sqrt(6) + sqrt(2)$ 这类数。—— 它们都是特殊角的"指纹"，尤其 $sqrt(3)$ 与 $sqrt(2)$ 分别指向 $30 degree$ 与 $45 degree$。
  - 正方形、等腰直角三角形里从直角顶点引出 $45 degree$，或者结论是"一段等于另两段之和"。—— 半角模型，绕直角顶点转 $90 degree$。
  - 出现 $15 degree$、$75 degree$、$22.5 degree$。—— 造一个特殊角，用外角定理凑出等腰三角形。
  - 角很钝（$120 degree$ 以上）又要算面积或第三条边。—— 把高放到形外，注意底边那一段是加法还是减法。

  最后交代一句：这些办法本质上是高中的*余弦定理*（$a^2 = b^2 + c^2 - 2 b c cos A$）在初中的几何版——特殊角不过使 $cos A$ 取到 $1/2$、$sqrt(2)/2$、$sqrt(3)/2$ 这些干净的值，作高就是在三角形里把这条定理一步步写出来。所以只要作高作对了，答案必然和余弦定理算的一致，可以用它来验算。

  == 八、四道综合题

  === （一）两个特殊角互换位置

  #example[
    在 $triangle A B C$ 中，$angle B = 60 degree$，$angle C = 45 degree$，$B C = 1 + sqrt(3)$。求 $A B$、$A C$ 的长与 $triangle A B C$ 的面积。
  ]

  #proof[
    与模型一的区别只在两个角换了位置，作高与设高的办法完全一样。

    *第一步：作高。* 过 $A$ 作 $A D perp B C$ 于 $D$，设 $A D = h$。$angle B = 60 degree$ 给出 $B D : A D = 1 : sqrt(3)$，即 $B D = h / sqrt(3) = sqrt(3) h / 3$；$angle C = 45 degree$ 给出 $D C = A D = h$。

    *第二步：解出 $h$。* 由 $B D + D C = B C$ 得

    $ h / sqrt(3) + h = 1 + sqrt(3), quad "即" quad h (1 + sqrt(3)) / sqrt(3) = 1 + sqrt(3), $

    所以 $h = sqrt(3)$。

    *第三步：读出各边。* $B D = sqrt(3) / sqrt(3) = 1$，$D C = sqrt(3)$，于是 $B C = 1 + sqrt(3)$，与题设相合。在 $triangle A B D$ 中 $angle B = 60 degree$，$A D$ 为 $60 degree$ 角的对边：

    $ A B = (2 / sqrt(3)) dot A D = 2, $

    在 $triangle A C D$ 中 $A C = sqrt(2) dot A D = sqrt(6)$。

    *第四步：面积。*

    $ S_(triangle A B C) = 1/2 dot B C dot A D = 1/2 (1 + sqrt(3)) sqrt(3) = (3 + sqrt(3)) / 2. $

    答：$A B = 2$，$A C = sqrt(6)$，$S = (3 + sqrt(3)) / 2$。

    验算：$angle A = 180 degree - 60 degree - 45 degree = 75 degree$，用余弦定理反算 $B C$：

    $ B C^2 = 2^2 + (sqrt(6))^2 - 2 dot 2 dot sqrt(6) cos 75 degree = 10 - 4 sqrt(6) dot (sqrt(6) - sqrt(2)) / 4 = 4 + 2 sqrt(3), $

    而 $(1 + sqrt(3))^2 = 1 + 2 sqrt(3) + 3 = 4 + 2 sqrt(3)$，两条路一致。
  ]

  #remark[
    与模型一的示例对照着看：那道题是 $45 degree$ 与 $30 degree$，本题是 $60 degree$ 与 $45 degree$，流程一模一样，只是"哪一段等于 $h$"变了——$45 degree$ 那一段等于 $h$，$30 degree$ 或 $60 degree$ 那一段只能是 $h$ 的 $sqrt(3)$ 倍或其 $1 / sqrt(3)$。设高之后先问自己一句"$h$ 在哪个角对面"，就不会把 $B D$ 写成 $sqrt(3) h$。

    另外注意三次"验算"的口径：第三步核 $B D + D C = B C$，是三角形自身的账；末尾用余弦定理核，是另一条独立的路。两道都过，答案才算稳。
  ]

  === （二）半角模型的数值版

  #example[
    正方形 $A B C D$ 的边长为 $2$，$E$ 在边 $B C$ 上，$B E = 1$，$F$ 在边 $C D$ 上，且 $angle E A F = 45 degree$。求 $D F$、$E F$ 的长与 $triangle A E F$ 的面积。
  ]

  #proof[
    *第一步：套半角模型的结论。* 由模型三（第四节的示例）知

    $ E F = B E + D F. $

    *第二步：设未知数，用勾股定理。* 设 $D F = x$，则 $E F = 1 + x$。又

    $ C E = B C - B E = 1, quad C F = C D - D F = 2 - x, $

    在直角 $triangle C E F$ 中 $C E^2 + C F^2 = E F^2$，即

    $ 1 + (2 - x)^2 = (1 + x)^2. $

    展开得 $1 + 4 - 4 x + x^2 = 1 + 2 x + x^2$，故 $6 x = 4$，$x = 2/3$。

    *第三步：写出各段。* $D F = 2/3$，$E F = 1 + 2/3 = 5/3$。

    *第四步：面积。* 半角模型的证明里还有一条现成的结论：$triangle A E F ≅ triangle A G F$，而 $G$、$F$、$D$、$C$ 共线、$A D perp D C$，故 $A D$ 就是 $triangle A G F$ 中 $G F$ 边上的高：

    $ S_(triangle A E F) = S_(triangle A G F) = 1/2 dot G F dot A D = 1/2 dot 5/3 dot 2 = 5/3. $

    答：$D F = 2/3$，$E F = 5/3$，$S_(triangle A E F) = 5/3$。

    验算两条：$triangle C E F$ 的周长 $= 1 + (2 - 2/3) + 5/3 = 1 + 4/3 + 5/3 = 4$，正是正方形边长的 $2$ 倍；$S_(triangle A B E) = 1/2 dot 2 dot 1 = 1$，$S_(triangle A D F) = 1/2 dot 2 dot 2/3 = 2/3$，$S_(triangle C E F) = 1/2 dot 1 dot 4/3 = 2/3$，三者与 $S_(triangle A E F) = 5/3$ 相加正好等于正方形面积 $4$。
  ]

  #remark[
    第二道验算比第一道更有用：它把正方形拆成四块，四块面积相加必须等于 $4$。这类"面积账"对任何分割图形的题都管用，比再算一遍勾股更容易发现错误。

    数据换一下也一样：只要 $B E$ 与边长给出，就设 $D F = x$，用 $E F = B E + D F$ 与 $triangle C E F$ 的勾股定理解一次方程，答案必然唯一。
  ]

  === （三）$120 degree$ 与倍长中线

  #example[
    在 $triangle A B C$ 中，$angle B A C = 120 degree$，$A B = 6$，$A C = 10$。$(1)$ 求 $B C$；$(2)$ 求 $triangle A B C$ 的面积；$(3)$ 若 $D$ 是 $B C$ 的中点，求 $A D$ 的长。

    #figure(
      cetz.canvas(length: 0.56cm, {
        import cetz.draw: *
        let A = (0, 0)
        let B = (6, 0)
        let C = (-5, 5 * calc.sqrt(3))
        let D = (0.5, 2.5 * calc.sqrt(3))
        let E = (1, 5 * calc.sqrt(3))
        // 三角形
        line(A, B, C, close: true, stroke: (paint: rgb("#1f4e79"), thickness: 1pt))
        // 中线 AD 与倍长部分 DE
        line(A, D, stroke: (paint: rgb("#1f4e79"), thickness: .9pt))
        line(D, E, stroke: (paint: rgb("#b35c00"), thickness: .9pt, dash: "dashed"))
        // 平行四边形的第四条边 BE
        line(E, B, stroke: (paint: rgb("#b35c00"), thickness: .9pt, dash: "dashed"))
        circle(D, radius: .06, fill: black)
        content((-0.4, -0.5), $A$)
        content((6.2, -0.5), $B$)
        content((-5.7, 5 * calc.sqrt(3) + 0.4), $C$)
        content((0.15, 2.5 * calc.sqrt(3) - 0.55), $D$)
        content((1.3, 5 * calc.sqrt(3) + 0.3), $E$)
        content((1.1, 0.55), text(size: .8em)[$120 degree$])
      }),
      placement: none,
      caption: [把中线 $A D$ 倍长到 $E$：$A B E C$ 是平行四边形，$B E parallel A C$、$B E = 10$],
    )
  ]

  #proof[
    *(1) 作高到形外。* 延长 $B A$ 到 $H$，作 $C H perp B H$ 于 $H$。由 $angle B A C = 120 degree$ 得 $angle C A H = 60 degree$，于是 $triangle A C H$ 中 $angle A C H = 30 degree$，$A C = 10$，

    $ A H = 5, quad C H = 5 sqrt(3). $

    因为 $H$ 在 $B A$ 的延长线上，$B H = A B + A H = 6 + 5 = 11$，故

    $ B C^2 = B H^2 + C H^2 = 121 + 75 = 196, quad B C = 14. $

    *(2) 面积。*

    $ S_(triangle A B C) = 1/2 dot A B dot C H = 1/2 dot 6 dot 5 sqrt(3) = 15 sqrt(3). $

    *(3) 倍长中线，再造一个 $60 degree$。* 延长 $A D$ 到 $E$，使 $D E = A D$。四边形 $A B E C$ 的对角线 $B C$、$A E$ 互相平分（交于 $D$），所以它是平行四边形，故

    $ B E parallel A C, quad B E = A C = 10, quad A E = 2 A D. $

    由 $B E parallel A C$ 得 $angle A B E = 180 degree - angle B A C = 60 degree$。在 $triangle A B E$ 中作 $A F perp B E$ 于 $F$，$A B = 6$，$angle A B E = 60 degree$，故

    $ B F = 3, quad A F = 3 sqrt(3), $

    $ F E = B E - B F = 10 - 3 = 7, $

    $ A E^2 = A F^2 + F E^2 = 27 + 49 = 76, quad A E = 2 sqrt(19), $

    于是

    $ A D = 1/2 A E = sqrt(19). $

    答：$B C = 14$，$S_(triangle A B C) = 15 sqrt(3)$，$A D = sqrt(19)$。
  ]

  #remark[
    三道题串起来的正是本篇的四步棋：(1) 钝角作高到形外，把 $120 degree$ 换成 $60 degree$；(2) 面积照用形外的高；(3) 倍长中线把 $A C$ 搬到 $B E$，此时 $angle B A C$ 与 $angle A B E$ 互补，$120 degree$ 又变成 $60 degree$——*同一个特殊角被用了两次，一次在形外作高，一次在平行四边形里*。

    有了 (3) 的结论还可以反查：$A B = 6$、$A C = 10$、$B C = 14$，$6^2 + 10^2 = 136$ 与 $14^2 = 196$ 相差 $60 = 2 dot 6 dot 10 dot cos 60 degree$，差值正是那个 $120 degree$ 的余弦（$cos 120 degree = -1/2$）留下的痕迹。高中的余弦定理一步就能写出 $B C$，(3) 用中线的长度公式 $A D^2 = (A B^2 + A C^2) / 2 - B C^2 / 4 = 68 - 49 = 19$ 也是一步；但在初中，两次作高就是这两条公式的来源。
  ]

  === （四）只给角与倍数，求一个角

  #example[
    在 $triangle A B C$ 中，$angle A B C = 45 degree$，$D$ 是边 $B C$ 上一点，$D C = 2 D B$，$angle A D C = 60 degree$。求 $angle C$ 的度数。

    #figure(
      cetz.canvas(length: 1.15cm, {
        import cetz.draw: *
        // 取 DB = 1：B=(0,0)、D=(1,0)、C=(3,0)，A 在射线 BA（45°）与射线 DA（60°）上
        let B = (0, 0)
        let D = (1, 0)
        let C = (3, 0)
        let hh = (3 + calc.sqrt(3)) / 2
        let A = (hh, hh)
        // E：C 到直线 AD 的垂足（= 在 AD 上使 DE = DB 的那个点）
        let E = (1.5, calc.sqrt(3) / 2)
        // 三角形、AD
        line(B, C, stroke: (paint: rgb("#1f4e79"), thickness: 1pt))
        line(A, B, stroke: (paint: rgb("#1f4e79"), thickness: 1pt))
        line(A, C, stroke: (paint: rgb("#1f4e79"), thickness: 1pt))
        line(A, D, stroke: (paint: rgb("#1f4e79"), thickness: .9pt))
        // 辅助线 CE（虚线，垂线）与 BE（实线）
        line(E, C, stroke: (paint: rgb("#b35c00"), thickness: .8pt, dash: "dashed"))
        line(B, E, stroke: (paint: rgb("#b35c00"), thickness: .9pt))
        // E 处的直角标记
        line((1.58, 1.005), (1.719, 0.925), (1.639, 0.786), stroke: .5pt)
        // B 处 45° 与 D 处 60° 的角弧
        let angs = range(0, 46).filter(v => calc.rem(v, 3) == 0)
        line(..angs.map(a => (0.5 * calc.cos(a * calc.pi / 180), 0.5 * calc.sin(a * calc.pi / 180))), stroke: .5pt)
        line(..angs.map(a => (1 + 0.45 * calc.cos(a * calc.pi / 180), 0.45 * calc.sin(a * calc.pi / 180))), stroke: .5pt)
        circle(E, radius: .06, fill: black)
        content((-0.3, -0.34), $B$)
        content((3.3, -0.34), $C$)
        content((0.92, -0.42), $D$)
        content((hh + 0.12, hh + 0.26), $A$)
        content((1.1, 1.05), $E$)
        content((0.44, 0.76), text(size: .8em)[$45 degree$])
        content((1.68, 0.36), text(size: .8em)[$60 degree$])
      }),
      placement: none,
      caption: [作 $C E perp A D$ 于 $E$，连接 $B E$；$D E = D B$，$triangle A E C$ 是等腰直角三角形],
    )
  ]

  #proof[
    *第一步：过 $C$ 作 $A D$ 的垂线，垂足叫 $E$。* 这一步是全题的枢纽：垂足 $E$ 同时给出"一个等腰"和"一个直角"。在直角 $triangle D E C$ 中，$E$ 在直线 $A D$ 上，故

    $ angle E D C = angle A D C = 60 degree, $

    于是

    $ D E = D C cos 60 degree = 1/2 D C. $

    把题设 $D C = 2 D B$ 代进来，恰好

    $ D E = D B, quad E C = D C sin 60 degree = sqrt(3) D B. $

    *第二步：$angle D E B = angle D B E = 30 degree$。* 因为 $B$、$D$、$C$ 共线且 $angle A D C = 60 degree$，

    $ angle B D E = 180 degree - 60 degree = 120 degree. $

    在 $triangle E D B$ 中 $D E = D B$，顶角 $angle B D E = 120 degree$，故两个底角各为

    $ angle D E B = angle D B E = (180 degree - 120 degree) / 2 = 30 degree, $

    这是"顶角 $120 degree$ 的等腰三角形"，底边是腰的 $sqrt(3)$ 倍：

    $ B E = sqrt(3) D B. $

    *第三步：$A E = B E$。* $angle B D E = 120 degree$ 是 $triangle A B D$ 中最大的角，$A D$ 是最长边，而 $D E = D B < A D$，故 $E$ 落在线段 $A D$ 内部。于是 $angle E A B = angle D A B$，且由 $angle A D B = 120 degree$、$angle A B D = 45 degree$ 得

    $ angle E A B = angle D A B = 180 degree - 120 degree - 45 degree = 15 degree. $

    又 $E$ 在线段 $A D$ 上，射线 $E A$ 与 $E D$ 方向相反，故

    $ angle A E B = 180 degree - angle D E B = 180 degree - 30 degree = 150 degree, $

    $ angle E B A = 180 degree - 150 degree - 15 degree = 15 degree = angle E A B, $

    等角对等边，

    $ A E = B E = sqrt(3) D B. $

    *第四步：$triangle E B C$ 的两个底角都是 $30 degree$。* 因为 $D$ 在 $B$、$C$ 之间，射线 $B D$ 就是射线 $B C$，故

    $ angle E B C = angle D B E = 30 degree. $

    而第一步已经算出 $E C = sqrt(3) D B = B E$，$triangle E B C$ 是等腰三角形，等边对等角，

    $ angle E C B = angle E B C = 30 degree. $

    （自检：$angle B E C = 180 degree - 30 degree - 30 degree = 120 degree$，而 $angle D E C = 90 degree$、$angle D E B = 30 degree$，$30 degree + 90 degree = 120 degree$，两处对得上。）

    *第五步：$triangle A E C$ 是等腰直角三角形。* 由作图 $C E perp A D$，而 $A$、$E$、$D$ 共线，故 $angle A E C = 90 degree$；由第三步与第一步

    $ A E = sqrt(3) D B = E C, $

    两条直角边相等，所以 $triangle A E C$ 是等腰直角三角形，

    $ angle A C E = 45 degree. $

    *第六步：合成。* 射线 $C E$ 落在 $angle A C B$ 内部（$E$ 在 $A$、$D$ 之间），于是

    $ angle C = angle A C E + angle E C B = 45 degree + 30 degree = 75 degree. $

    答：$angle C = 75 degree$。
  ]

  #remark[
    这道题的题面里*一个长度都没有*，只有 $D C = 2 D B$ 这个倍数，所以答案必然与 $D B$ 的具体大小无关——验算时尽可令 $D B = 1$：此时 $A D = 1 + sqrt(3)$、$D C = 2$、$B C = 3$，在 $triangle A D C$ 中用余弦定理得

    $ A C^2 = (1 + sqrt(3))^2 + 2^2 - (1 + sqrt(3)) dot 2 dot cos 60 degree = 6, quad A C = sqrt(6), $

    再在 $triangle A D C$ 中算 $angle C$：

    $ cos angle C = (A C^2 + D C^2 - A D^2) / (2 dot A C dot D C) = (6 - 2 sqrt(3)) / (4 sqrt(6)) = (sqrt(6) - sqrt(2)) / 4, $

    而 $cos 75 degree = (sqrt(6) - sqrt(2)) / 4$，故 $angle C = 75 degree$，与几何证明一致。

    答对之后还能看出更整齐的一条：此时 $angle D A C = 180 degree - 60 degree - 75 degree = 45 degree = angle A B C$，$angle A D C = 60 degree = angle B A C$，所以

    $ triangle A D C tilde.rev triangle B A C, $

    比值为 $sqrt(6) / 3$，由此 $A C^2 = D C dot B C = 2 dot 3 = 6$，与上面算出的 $A C = sqrt(6)$ 吻合。这条相似不是巧合：$D$ 是把 $B C$ 按 $1 : 2$ 分开的点，而 $A C$ 恰好是 $B C$ 与 $D C$ 的比例中项。
  ]

  #remark(title: "一箭三雕的辅助线，与两处易错")[
    全题只作了一条线 $C E perp A D$，垂足 $E$ 一个人干了三件事，缺一件都不成：

    - *把 $2$ 倍关系一次用完。* $angle E D C = 60 degree$ 让 $D E = 1/2 D C$，配合 $D C = 2 D B$ 直接得到 $D E = D B$——不用再单独"取一点使两段相等"，那个点就是垂足；
    - *顺手送来直角。* $angle A E C = 90 degree$ 是作图自带的，所以后面只要凑出 $A E = E C$，等腰直角三角形就成立；
    - *给出 $E C$ 的长度。* 同一个 $60 degree$ 的直角三角形里 $E C = sqrt(3) D B$，与第二步的 $B E = sqrt(3) D B$ 相同，于是 $triangle E B C$ 等腰、$angle E C B = 30 degree$ 全都有了着落。

    如果拿"在 $A D$ 上取一点使 $D E = D B$、再取 $D C$ 中点"的旧路线来做，那个点其实就是这条垂线的垂足（因为它同时满足 $D E = 1/2 D C = D B$），而"中线等于半边得直角"也无非是在补证 $angle D E C = 90 degree$——本来就是垂足的定义。*先问"哪里该出现直角"，再问"直角落在哪条边上"，比先猜等长点更省事。*

    两处容易写错的地方：一是 $120 degree$ 与 $30 degree$ 别放错位置——$angle B D E = 180 degree - 60 degree = 120 degree$ 是 $triangle E D B$ 的*顶角*，$30 degree$ 是它的两个*底角* $angle D E B$、$angle D B E$；写成"$angle B D E = 30 degree$"，后面 $angle A E B = 180 degree - 30 degree$ 那步就全塌了。二是 $E$ 必须在线段 $A D$ 内部，否则 $angle E A B$ 不等于 $angle D A B$、$angle A E C$ 也不是 $angle A D C$ 那样的直角——本题靠 $angle B D E = 120 degree$ 是 $triangle A B D$ 的最大角、$A D$ 是最长边来保证这一点（$D E = D B < A D$）。若把题设换成 $D C = D B$（$D$ 是中点），$D E = 1/2 D C$ 就与 $D B$ 不等，整条链子从第一步断掉。

    做法回顾：*垂足定三角* —— $D E = 1/2 D C = D B$（用掉倍数）→ 顶角 $120 degree$ 的等腰三角形给出 $angle D E B = 30 degree$ 与 $B E = sqrt(3) D B$ → 外角 $150 degree$ 配 $15 degree$ 得 $A E = B E$ → 同长的 $B E = E C$ 给出 $angle E C B = 30 degree$ → $A E = E C$ 加直角给出 $angle A E C = 45 degree$。最后 $45 degree + 30 degree = 75 degree$。这正是模型四"$15 degree$ 进、$45 degree$ 与 $30 degree$ 出"的样子，只是入口换成了作垂线，比先猜等长点更自然。
  ]
]
