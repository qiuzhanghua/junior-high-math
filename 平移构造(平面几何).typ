// 平移构造（平面几何）：把分散的线段、角用平移搬到一起
// 页面、字体、公式编号都由 template.typ 提供，
// 文档内不要再写 #set text / #set page / #set math.equation。
#import "template.typ": *
#import "@preview/cetz:0.5.2"

#set document(title: [平移构造（平面几何）])

#template(
  heading2-align: left,
  first-line-indent: 2em,
  page-footer: "第 1 页",
  equation-numbering: "(1)",
  reset-page: true,
)[
  = 平移构造（平面几何）

  图形里的条件常常是"散"的：两个相等的线段离得很远，两个该相加的角不在同一个三角形里。
  平移的作用就是*搬东西*——把一条线段或一个三角形整体搬到另一个位置，长度和方向都不变，
  于是本来凑不到一起的条件凑到了同一个三角形里。

  == 一、平移后能得到什么

  平移保持长度、保持方向，所以只要把*一条边*沿某个方向平移，就自动得到平行四边形：

  #theorem[
    若 $A A' parallel B B'$ 且 $A A' = B B'$，则四边形 $A B B' A'$ 是平行四边形，于是

    $ A B parallel A' B', quad A B = A' B'. $
  ] <thm:para>

  这就是平移的全部本钱：*搬走一条边，同时换来一条与它平行且相等的边*。
  下面两个模型是它在初中几何里最常见的两种用法。

  判定用的是"一组对边平行且相等"，所以作图时只要保证*两个端点沿同一个方向走同样的距离*，
  平行四边形就自动成立，不必再去证另一组对边。

  == 二、模型一：平移一条腰，把两个底角挤进同一个三角形

  梯形只有一组对边平行，两个底角 $angle B$、$angle C$ 分别落在两个不同的三角形里，
  彼此看不出关系。把腰 $A B$ 沿 $A D$ 的方向平移，使 $A$ 落到 $D$，$B$ 落到 $B C$ 上的 $E$，
  两条腰就进了同一个三角形。

  #example[
    梯形 $A B C D$ 中，$A D parallel B C$，$A B = 6$，$C D = 8$，$A D = 4$，$B C = 14$。
    求 $angle B + angle C$ 的度数。

    #figure(
      cetz.canvas(length: 0.5cm, {
        import cetz.draw: *
        let B = (0, 0)
        let C = (14, 0)
        let A = (3.6, 4.8)
        let D = (7.6, 4.8)
        let E = (4, 0)
        // 梯形
        line(A, B, C, D, close: true, stroke: (paint: rgb("#1f4e79"), thickness: 1pt))
        // 辅助线 DE
        line(D, E, stroke: (paint: rgb("#b35c00"), thickness: .9pt, dash: "dashed"))
        circle(E, radius: .1, fill: black)
        content((3.1, 5.35), $A$)
        content((-0.45, -0.55), $B$)
        content((14.15, -0.55), $C$)
        content((7.75, 5.35), $D$)
        content((3.85, -0.62), $E$)
      }),
      placement: none,
      caption: [把腰 $A B$ 平移成 $D E$，$A B E D$ 是平行四边形],
    )
  ]

  #proof[
    因为 $A D parallel B C$，在边 $B C$ 上取点 $E$ 使 $B E = A D = 4$（$B E < B C$，点 $E$ 确实落在边 $B C$ 上）。
    四边形 $A B E D$ 中，$A D parallel B E$ 且 $A D = B E$，一组对边平行且相等，所以 $A B E D$ 是平行四边形，故

    $ D E = A B = 6, quad D E parallel A B. $

    于是 $E C = B C - B E = 14 - 4 = 10$。在 $triangle D E C$ 中，

    $ D E = 6, quad D C = 8, quad E C = 10, $

    而 $6^2 + 8^2 = 36 + 64 = 100 = 10^2$，由勾股定理的逆定理，$triangle D E C$ 是直角三角形，

    $ angle E D C = 90 degree. $

    由 $D E parallel A B$、$B$、$E$、$C$ 在同一条直线上，$angle A B C$ 与 $angle D E C$ 是同位角，故
    $angle B = angle D E C$；$angle D C B$ 与 $angle D C E$ 是同一个角。所以

    $ angle B + angle C = angle D E C + angle D C E, $

    而 $angle D E C + angle D C E = 180 degree - angle E D C = 90 degree$，所以

    $ angle B + angle C = 90 degree. $

    答：$angle B + angle C = 90 degree$。
  ]

  #remark[
    把这道题的数换成字母，就得到一个可以直接用的结论：设 $A D = a$、$B C = b$（$b > a$），
    平移后 $triangle D E C$ 的三边是 $A B$、$C D$、$b - a$，所以

    $ angle B + angle C = 90 degree quad <==> quad A B^2 + C D^2 = (b - a)^2. $

    反过来说，题目给出"两腰与两底之差构成直角三角形三边"，就应立刻想到平移一条腰。
  ]

  == 三、模型二：平移对角线，把两条对角线放进同一个三角形

  对角线是梯形里"跨在两个底之间"的线段，两条对角线互相岔开，长度关系不好直接比。
  把其中一条对角线平移到另一条的端点，两条对角线就成了一个三角形的两条边。

  #example[
    梯形 $A B C D$ 中，$A D parallel B C$，对角线 $A C$、$B D$ 交于点 $O$。
    求证：$A C + B D > A D + B C$。

    #figure(
      cetz.canvas(length: 0.5cm, {
        import cetz.draw: *
        let B = (0, 0)
        let C = (10, 0)
        let A = (2, 4)
        let D = (5, 4)
        // E 在 BC 的延长线上，且 CE = AD = 3、DE = AC
        let E = (13, 0)
        // 梯形
        line(A, B, C, D, close: true, stroke: (paint: rgb("#1f4e79"), thickness: 1pt))
        // 两条对角线
        line(A, C, stroke: (paint: rgb("#7f1d1d"), thickness: .9pt))
        line(B, D, stroke: (paint: rgb("#7f1d1d"), thickness: .9pt))
        // 延长 BC 到 E，并作 DE ∥ AC
        line(C, E, stroke: (paint: rgb("#b35c00"), thickness: .9pt, dash: "dotted"))
        line(D, E, stroke: (paint: rgb("#b35c00"), thickness: .9pt, dash: "dashed"))
        circle(E, radius: .1, fill: black)
        content((1.5, 4.45), $A$)
        content((-0.45, -0.55), $B$)
        content((9.6, -0.68), $C$)
        content((5.1, 4.45), $D$)
        content((13.15, -0.62), $E$)
      }),
      placement: none,
      caption: [把对角线 $A C$ 平移到 $D E$，$A C E D$ 是平行四边形],
    )
  ]

  #proof[
    延长 $B C$ 到 $E$，使 $C E = A D$。因为 $A D parallel B C$，即 $A D parallel C E$，且 $A D = C E$，
    所以四边形 $A C E D$ 是平行四边形（@thm:para），故

    $ D E = A C. $

    在 $triangle B D E$ 中，两边之和大于第三边：

    $ B D + D E > B E. $

    而 $B$、$C$、$E$ 依次在一条直线上，

    $ B E = B C + C E = B C + A D. $

    代入 $D E = A C$ 即得

    $ B D + A C > A D + B C. $
  ]

  #remark[
    这里的"$>$"是严格的，因为点 $D$ 不在直线 $B E$ 上（梯形的高不为 $0$），
    $triangle B D E$ 不会退化成一条线段。

    这套平移还把两个底的和搬到了 $B E$ 上，所以同一个图形能同时处理很多东西：
    - 若 $A C perp B D$，则 $D E perp B D$，$angle B D E = 90 degree$，于是 $A C^2 + B D^2 = B E^2 = (A D + B C)^2$；
    - 若 $A C = B D$（等腰梯形），则 $D E = B D$，$triangle B D E$ 是等腰三角形，
      两个底角相等，由此可以反过来推出"等腰梯形同一底上的两个角相等"。
  ]

  == 四、三道综合题：平移只是第一步

  前面两个模型里，平移一个动作就把活干完了。真题往往不是这样：平移负责把线段搬到一起，
  剩下的半程要靠全等、等边三角形或等腰直角三角形收尾。下面三道题出自同一本《构造模型解题》
  （原书第 2、3、4 题，难度两星到三星），第一步都是平移，后面的路各不相同。
  其中第（二）题给了两种收尾方式：一次旋转，或者一次平移——两法殊途同归，可以对照着读。

  === （一）平移出一个等腰直角三角形

  #example[
    如图，在 $triangle A B C$ 中，$angle A C B = 90 degree$，$A C > B C$。点 $M$ 在 $B C$ 的延长线上，
    且 $B M = A C$；点 $N$ 在 $C A$ 的延长线上，且 $A N = C M$。连接 $B N$，交 $M A$ 的延长线于点 $P$。
    求 $angle B P M$ 的度数。

    #figure(
      cetz.canvas(length: 0.78cm, {
        import cetz.draw: *
        let A = (0, 4)
        let B = (2, 0)
        let C = (0, 0)
        let M = (-2, 0)
        let N = (0, 6)
        let P = (0.4, 4.8)
        let Q = (4, 4)
        let Qp = (4, 0)
        // 三角形与延长线
        line(A, B, C, close: true, stroke: (paint: rgb("#1f4e79"), thickness: 1pt))
        line(M, B, stroke: .7pt)
        line(A, N, stroke: .7pt)
        line(B, N, stroke: (paint: rgb("#1f4e79"), thickness: 1pt))
        line(M, P, stroke: (paint: rgb("#1f4e79"), thickness: 1pt))
        // 正方形 ACQ'Q 与辅助线
        line(A, Q, stroke: (paint: rgb("#b35c00"), thickness: .8pt, dash: "dashed"))
        line(Q, Qp, stroke: (paint: rgb("#b35c00"), thickness: .8pt, dash: "dashed"))
        line(Qp, B, stroke: (paint: rgb("#b35c00"), thickness: .8pt, dash: "dashed"))
        line(Q, N, stroke: (paint: rgb("#b35c00"), thickness: .8pt, dash: "dashed"))
        line(B, Q, stroke: (paint: rgb("#b35c00"), thickness: .8pt, dash: "dashed"))
        for p in (A, B, C, M, N, P, Q, Qp) { circle(p, radius: .1, fill: black) }
        content((-0.3, 4.05), $A$)
        content((1.95, -0.5), $B$)
        content((-0.28, -0.35), $C$)
        content((-2.3, -0.35), $M$)
        content((0.28, 6.1), $N$)
        content((-0.38, 4.72), $P$)
        content((4.05, 4.4), $Q$)
        content((4.0, -0.5), $Q'$)
      }),
      placement: none,
      caption: [$A C Q' Q$ 是正方形，$B Q parallel A M$ 且 $B Q = A M$，$triangle N Q B$ 是等腰直角三角形],
    )
  ]

  #proof[
    *第一步：把 $A M$ 平移到 $B Q$。* 作 $B Q parallel A M$ 且 $B Q = A M$（$Q$ 取在使 $A M B Q$ 不自交的那一侧），
    连结 $A Q$。由一组对边平行且相等，四边形 $A M B Q$ 是平行四边形（@thm:para），故

    $ A Q parallel M B, quad A Q = M B. $

    因为 $M$ 在直线 $B C$ 上，而 $A C perp B C$，所以 $M B perp A C$，于是 $A Q perp A C$；
    又 $M B = B M = A C$，故 $A Q = A C$。

    *第二步：把 $A Q$ 与 $A C$ 补成正方形。* 在射线 $C B$ 上取 $Q'$ 使 $C Q' = C A$。因为 $A C > B C$，
    所以 $Q'$ 落在点 $B$ 的外侧，并且

    $ Q' B = C Q' - C B = A C - B C = C M = A N. $

    由 $A Q perp A C$ 与 $C Q' perp A C$ 得 $A Q parallel C Q'$，又 $A Q = A C = C Q'$，
    故 $A C Q' Q$ 是一组对边平行且相等的四边形，且 $angle A C Q' = 90 degree$，
    所以它是正方形。于是

    $ Q Q' perp C Q', quad Q Q' = A C = A Q. $

    *第三步：两个直角三角形全等。* 在 $triangle A Q N$ 与 $triangle Q' Q B$ 中：

    - $A Q = Q Q'$；
    - $A N = Q' B$；
    - $angle Q A N = angle Q Q' B = 90 degree$（前者因 $A Q perp A C$、$N$ 在直线 $A C$ 上，后者因 $Q Q' perp C Q'$ 且 $B$ 在直线 $C Q'$ 上）。

    由 SAS 得

    $ triangle A Q N ≅ triangle Q' Q B, $

    所以

    $ Q N = Q B, quad angle A Q N = angle Q' Q B. $

    *第四步：$triangle N Q B$ 是等腰直角三角形。* 因为 $angle A Q Q' = 90 degree$，

    $ angle N Q Q' = angle N Q A + angle A Q Q' = angle A Q N + 90 degree, $

    而 $angle B Q Q' = angle Q' Q B = angle A Q N$，且 $Q B$ 落在 $angle N Q Q'$ 的内部，故

    $ angle N Q B = angle N Q Q' - angle B Q Q' = 90 degree. $

    结合 $Q N = Q B$，$triangle N Q B$ 是等腰直角三角形，所以

    $ angle Q B N = 45 degree. $

    *第五步：把角搬回 $P$。* 由 $A M parallel B Q$，且 $P$、$M$、$A$ 共线、$P$、$B$、$N$ 共线，得
    $angle B P M$ 与 $angle Q B N$ 的两边分别平行，故

    $ angle B P M = angle Q B N = 45 degree. $

    答：$angle B P M = 45 degree$。
  ]

  #remark[
    这道题的题设里 $A C > B C$ 不是装饰：它保证 $C M = A C - B C > 0$（否则 $M$ 会落在 $B C$ 上而不在延长线上），
    也保证 $Q'$ 落在 $B$ 的外侧使 $Q' B = C M$ 成立。画图时若把 $A C < B C$ 代进去，整个构图会散架。

    三个条件 $B M = A C$、$A N = C M$、$angle C = 90 degree$ 的分工也很清楚：
    前两个让平移后能凑出全等，直角让平移后立刻得到正方形。
  ]

  === （二）等边三角形配一次搬运：旋转或平移

  #example[
    如图，在四边形 $A B C D$ 中，$A C = B D$，$A C$、$B D$ 相交于点 $E$，$angle B E C = 120 degree$，
    $angle B A D = 150 degree$。求证：$A B^2 + A D^2 = C D^2$。

    #figure(
      cetz.canvas(length: 1.0cm, {
        import cetz.draw: *
        let A = (0, 0)
        let B = (3, 0)
        let C = (-1.5, -4.5981)
        let D = (-1.7321, -1)
        let E = (-0.2221, -0.6809)
        let F = (1.5, -2.5981)
        let D3 = (1.5, -4.5981)
        // 四边形与对角线
        line(A, B, C, D, close: true, stroke: (paint: rgb("#1f4e79"), thickness: 1pt))
        line(A, C, stroke: (paint: rgb("#1f4e79"), thickness: .7pt))
        line(B, D, stroke: (paint: rgb("#1f4e79"), thickness: .7pt))
        // 等边三角形 ABF 与旋转所得
        line(A, F, stroke: (paint: rgb("#b35c00"), thickness: .8pt))
        line(B, F, stroke: (paint: rgb("#b35c00"), thickness: .8pt))
        line(B, D3, stroke: (paint: rgb("#b35c00"), thickness: .8pt, dash: "dashed"))
        line(D, D3, stroke: (paint: rgb("#b35c00"), thickness: .8pt, dash: "dashed"))
        line(F, D3, stroke: (paint: rgb("#b35c00"), thickness: .8pt, dash: "dashed"))
        line(D, F, stroke: (paint: rgb("#7f1d1d"), thickness: .9pt))
        for p in (A, B, C, D, E, F, D3) { circle(p, radius: .09, fill: black) }
        content((0.14, 0.26), $A$)
        content((3.18, 0.1), $B$)
        content((-1.72, -4.82), $C$)
        content((-2.12, -0.98), $D$)
        content((0.06, -0.52), $E$)
        content((1.62, -2.42), $F$)
        content((1.32, -5.12), $D'$)
      }),
      placement: none,
      caption: [作等边 $triangle A B F$；把 $triangle A B D$ 绕 $B$ 旋转 $60 degree$ 得 $triangle F B D'$],
    )
  ]

  #proof[
    *解法一（作等边三角形，再绕 $B$ 旋转 $60 degree$）*

    *第一步：读出 $A$ 处的三个角。* 因为 $A$、$E$、$C$ 共线，$angle B E C = 120 degree$，故

    $ angle A E B = 180 degree - 120 degree = 60 degree. $

    在 $triangle A B E$ 中，

    $ angle B A C = angle B A E = 180 degree - 60 degree - angle A B E, $

    即 $angle B A C = 120 degree - angle A B E$。

    因为 $B$、$E$、$D$ 共线，$angle A B E = angle A B D$。记 $angle A B D = beta$，在 $triangle A B D$ 中
    $angle B A D = 150 degree$，故

    $ angle A D B = 180 degree - 150 degree - beta = 30 degree - beta. $

    于是

    $ angle B A C = 120 degree - beta, $

    $ angle D A C = 150 degree - angle B A C = 30 degree + beta, $

    再由 $30 degree - beta = angle A D B$ 得

    $ angle D A C = 60 degree - angle A D B. $

    最后一步是把 $beta$ 换成 $angle A D B$，用的正是上面得到的 $angle A D B = 30 degree - beta$。

    *第二步：作等边三角形。* 以 $A B$ 为边，在 $angle B A D$ 的内部作等边三角形 $A B F$。因为
    $angle B A D = 150 degree > 60 degree$，这样的 $F$ 一定落在 $angle B A D$ 内部，于是

    $ A F = A B, quad angle F A B = 60 degree, $

    $ angle F A D = 150 degree - 60 degree = 90 degree. $

    *第三步：把 $triangle A B D$ 绕 $B$ 旋转 $60 degree$。* 旋转角取 $angle A B F = 60 degree$，使 $A$ 落到 $F$，
    设 $D$ 落到 $D'$。旋转保持距离，也把三角形搬成全等三角形，所以

    $ B D' = B D = A C, quad F D' = A D, $

    $ angle B D' F = angle B D A, $

    并且 $B D = B D'$、$angle D B D' = 60 degree$，故 $triangle B D D'$ 是等边三角形，

    $ D D' = B D = A C. $

    *第四步：$angle F D' D = angle D A C$。* 由第三步，$angle B D' F = angle B D A$，而
    $angle B D' D = 60 degree$，$D' F$ 落在 $angle B D' D$ 的内部，所以

    $ angle F D' D = angle B D' D - angle B D' F = 60 degree - angle B D A. $

    而第一步已经算出 $angle D A C = 60 degree - angle A D B$，两者相等：

    $ angle F D' D = angle D A C. $

    *第五步：全等。* 在 $triangle F D' D$ 与 $triangle D A C$ 中：

    - $F D' = A D$；
    - $angle F D' D = angle D A C$；
    - $D' D = A C$。

    由 SAS 得

    $ triangle F D' D ≅ triangle D A C, $

    所以

    $ F D = D C. $

    *第六步：回到目标。* 由第二步 $angle F A D = 90 degree$，在直角三角形 $A F D$ 中用勾股定理：

    $ F D^2 = A F^2 + A D^2 = A B^2 + A D^2. $

    代入 $F D = D C$ 即得

    $ D C^2 = A B^2 + A D^2. $

    也就是 $A B^2 + A D^2 = C D^2$。

    #v(0.8em)
    *解法二（作等边三角形，其余全靠平移）*

    解法一里"搬"的动作做了两次：一次是作等边三角形，一次是把 $triangle A B D$ 绕 $B$ 旋转 $60 degree$。
    后一次其实可以不转——它只负责造出点 $D'$，使 $B D' = B D = A C$ 且 $angle D B D' = 60 degree$；
    而这两条用*平移*一样能得到，剩下的全是角的加减，一次旋转都不用。

    *第一步：角度准备。* 与解法一的第一步完全相同：记 $beta = angle A B D$，则

    $ angle A D B = 30 degree - beta, $
    $ angle B A C = 120 degree - beta, $
    $ angle D A C = 30 degree + beta. $

    *第二步：等边三角形照旧作。* 以 $A B$ 为边，在 $angle B A D$ 的内部作等边三角形 $A B F$，则

    $ A F = A B, quad angle F A B = 60 degree, $

    $ angle F A D = 150 degree - 60 degree = 90 degree. $

    *第三步：把 $A C$ 平移到 $B D_2$。* 作点 $D_2$，使 $B D_2 parallel A C$、$B D_2 = A C$ 且方向相同
    （就是把 $A C$ 沿 $A -> B$ 平移：$A$ 落到 $B$，$C$ 落到 $D_2$）。于是

    $ B D_2 = A C = B D. $

    又 $B A$ 与 $A B$ 方向相反、$B D_2$ 与 $A C$ 方向相同，故

    $ angle A B D_2 = 180 degree - angle B A C = 60 degree + beta, $

    而 $angle A B D = beta$，$B D$ 落在 $angle A B D_2$ 的内部，所以

    $ angle D B D_2 = angle A B D_2 - angle A B D = 60 degree. $

    同样地，$B F$ 也落在 $angle A B D_2$ 的内部（因为 $angle A B F = 60 degree$），故

    $ angle F B D_2 = angle A B D_2 - angle A B F = beta = angle A B D. $

    *第四步：一个大全等。* 在 $triangle A B D$ 与 $triangle F B D_2$ 中：

    - $A B = F B$（等边三角形）；
    - $angle A B D = angle F B D_2$（第三步）；
    - $B D = B D_2$（$A C = B D$ 与第三步）。

    由 SAS 得

    $ triangle A B D ≅ triangle F B D_2, $

    所以

    $ A D = F D_2, quad angle B D A = angle B D_2 F. $

    *第五步：$triangle B D D_2$ 是等边三角形。* 由 $B D = B D_2$ 与 $angle D B D_2 = 60 degree$ 得

    $ D D_2 = B D = A C, quad angle B D_2 D = 60 degree. $

    *第六步：$angle F D_2 D = angle D A C$。* 由第四步 $angle B D_2 F = angle B D A = 30 degree - beta$，
    且 $D_2 F$ 落在 $angle B D_2 D$ 的内部，故

    $ angle F D_2 D = 60 degree - (30 degree - beta) = 30 degree + beta = angle D A C. $

    *第七步：又一个全等。* 在 $triangle F D_2 D$ 与 $triangle D A C$ 中：

    - $F D_2 = A D$（第四步）；
    - $angle F D_2 D = angle D A C$（第六步）；
    - $D_2 D = A C$（第五步）。

    由 SAS 得

    $ triangle F D_2 D ≅ triangle D A C, $

    所以 $F D = D C$。

    *第八步：勾股定理收尾。* 由第二步 $angle F A D = 90 degree$，在直角三角形 $A F D$ 中

    $ F D^2 = A F^2 + A D^2 = A B^2 + A D^2, $

    代入 $F D = D C$ 即得 $A B^2 + A D^2 = C D^2$，证毕。
  ]

  #remark[
    三个条件各管一件事，缺一不可：

    - $angle B E C = 120 degree$ 换成 $angle A E B = 60 degree$，用来算出 $angle B A C = 120 degree - beta$，进而得到 $angle D A C = 60 degree - angle A D B$——这是第五步全等要用的那个角；
    - $angle B A D = 150 degree$ 决定了等边三角形的落点：$150 degree - 60 degree = 90 degree$，直角就是这么来的；
    - $A C = B D$ 让搬过去的 $B D'$（解法二里是 $B D_2$）与 $A C$ 对上，第五步才有 $D' D = A C$。

    顺带一提：解法二造出的 $D_2$ 与解法一的 $D'$ 恰好落在同一个点上——同一个位置，一法靠旋转到达，
    一法靠平移到达，所以两法可以共用图 4，对照着读能看清"转"和"搬"在这里是同一件事。

    想检验自己有没有真的读懂：把 $angle B A D$ 改成 $120 degree$，结论会变成什么？此时 $angle F A D = 60 degree$ 就不再是直角，
    勾股定理那一步要换成余弦定理，$A B^2 + A D^2 = C D^2$ 也就不成立了。
  ]

  === （三）平移借出一个 $150 degree$ 的角

  #example[
    如图，在 $triangle A B C$ 中，点 $D$、$E$ 分别为 $A B$、$A C$ 边上一点，且 $B E = C D$，$B E perp C D$ 于点 $M$。
    若 $angle A = 30 degree$，$B D = 1$，$C E = 2 sqrt(3)$，求四边形 $C E D B$ 的面积。

    #figure(
      cetz.canvas(length: 0.95cm, {
        import cetz.draw: *
        let A = (0, 0)
        let B = (4.8301, 0)
        let D = (3.8301, 0)
        let E = (1.9641, 1.1340)
        let C = (4.9641, 2.8660)
        let M = (3.9655, 0.3421)
        let Q = (7.8301, 1.7321)
        let H = (7.8301, 0)
        // 三角形与四边形
        line(A, B, C, close: true, stroke: (paint: rgb("#1f4e79"), thickness: 1pt))
        line(B, E, stroke: (paint: rgb("#7f1d1d"), thickness: .9pt))
        line(C, D, stroke: (paint: rgb("#7f1d1d"), thickness: .9pt))
        // 平移所得
        line(B, Q, stroke: (paint: rgb("#b35c00"), thickness: .8pt, dash: "dashed"))
        line(C, Q, stroke: (paint: rgb("#b35c00"), thickness: .8pt))
        line(Q, H, stroke: (paint: rgb("#b35c00"), thickness: .8pt, dash: "dashed"))
        line(D, H, stroke: (paint: rgb("#b35c00"), thickness: .8pt, dash: "dotted"))
        for p in (A, B, D, E, C, M, Q, H) { circle(p, radius: .08, fill: black) }
        content((-0.34, -0.34), $A$)
        content((4.98, -0.5), $B$)
        content((3.55, -0.5), $D$)
        content((1.66, 1.5), $E$)
        content((5.06, 3.1), $C$)
        content((3.72, 0.6), $M$)
        content((8.02, 2.05), $Q$)
        content((7.98, -0.44), $H$)
      }),
      placement: none,
      caption: [作平行四边形 $B E C Q$（$C E$ 平移到 $B Q$），则 $triangle D C Q$ 是等腰直角三角形],
    )
  ]

  #proof[
    *第一步：把面积记成 $B E$ 的表达式。* 四边形 $C E D B$ 的对角线 $C D$ 与 $B E$ 互相垂直，垂足为 $M$，
    所以把它沿 $B E$ 分成两个三角形：

    $ S_(C E D B) = S_(triangle B C E) + S_(triangle B D E) $

    两个三角形都以 $B E$ 为底，高分别是 $C M$ 与 $M D$，而 $C M + M D = C D$，所以

    $ S_(C E D B) = 1/2 B E dot (C M + M D) = 1/2 B E dot C D. $

    又 $B E = C D$，故 $S_(C E D B) = 1/2 B E^2$，求面积就变成求 $B E$。

    *第二步：把 $C E$ 平移到 $B Q$。* 作平行四边形 $B E C Q$，即把 $C E$ 平移，使 $E$ 落到 $B$、$C$ 落到 $Q$。则

    $ B Q parallel C E, quad B Q = C E = 2 sqrt(3), $

    $ C Q parallel B E, quad C Q = B E. $

    因为 $C$、$E$ 都在射线 $A C$ 上，$B Q parallel A C$；而 $D$ 在边 $A B$ 上，$B D$ 与 $B A$ 同向。故

    $ angle D B Q = angle B A C = 150 degree $

    *第三步：算出 $D Q$。* 过 $Q$ 作 $Q H perp$ 直线 $B D$ 于 $H$。因为 $angle D B Q = 150 degree$ 是钝角，
    $H$ 落在 $B D$ 的延长线上（点 $B$ 的另一侧），且

    $ angle Q B H = 180 degree - 150 degree = 30 degree. $

    在直角三角形 $Q H B$ 中，$angle Q B H = 30 degree$，故 $Q H = 1/2 B Q = sqrt(3)$，再由勾股定理

    $ B H = sqrt(B Q^2 - Q H^2) = sqrt(12 - 3) = 3. $

    于是 $D H = D B + B H = 1 + 3 = 4$，在直角三角形 $Q H D$ 中

    $ D Q^2 = D H^2 + Q H^2 = 16 + 3 = 19, quad D Q = sqrt(19). $

    *第四步：$triangle D C Q$ 是等腰直角三角形。* 由 $C Q parallel B E$ 与 $B E perp C D$ 得 $C Q perp C D$；
    又 $C Q = B E = C D$。所以 $triangle D C Q$ 是等腰直角三角形，

    $ D Q = sqrt(2) C Q = sqrt(2) B E. $

    *第五步：收尾。*

    $ B E^2 = 1/2 D Q^2 = 19/2, $

    代入第一步：

    $ S_(C E D B) = 1/2 B E^2 = 19/4. $

    答：四边形 $C E D B$ 的面积为 $19/4$。
  ]

  #remark[
    这道题的关键不在"算"，而在*选哪个三角形去用 $angle A = 30 degree$*。$angle A$ 在 $A$ 处，
    而 $B D$、$C E$ 分别躺在 $A B$、$A C$ 上，把这个角夹在中间——所以只要把 $C E$ 平移到 $B$，
    $B D$ 与 $B Q$ 的夹角立刻就是 $180 degree - angle A$，$30 degree$ 的直角三角形随之出现。

    数字上也值得看一眼：$B D = 1$、$B Q = C E = 2 sqrt(3)$ 夹 $150 degree$ 的角，
    平方和 $1 + 12 = 13$，而 $cos 150 degree = -sqrt(3)/2$ 使交叉项变成 $+ 2 dot 1 dot 2 sqrt(3) dot (sqrt(3)/2) = +6$，
    合起来正好是 $19$。也就是说 $B D$、$C E$ 与 $angle A$ 一旦给定，$B E$ 就被完全确定，
    四边形的大小没有别的可能。
  ]

  #block(breakable: false)[
  == 五、什么时候想到平移

  #idea-box[
    看到下面这些信号，就可以试着平移：

    - *两条相等的线段离得很远*（或两个相等的角分别在不同三角形里）——把它们搬到一起；
    - *梯形里出现两条腰、两条对角线、两底之和*——平移一条腰或一条对角线，把梯形问题变成三角形问题；
    - *题目给出"两段之和"或"两段之差"*——平移后往往变成一个三角形的第三边。

    平移和旋转、轴对称放在一起看更清楚：三者都保长、保角，区别只在*搬的时候有没有转*。
    平移不动方向，所以搬完立刻得到平行四边形；旋转会转一个角，所以搬完得到等腰三角形或等边三角形；
    轴对称翻了个面，所以搬完得到全等但方向相反的图形。
  ]
  ]
]
