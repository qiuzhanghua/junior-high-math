# 初中数学

for my son, I have created this repository to help him with his middle school mathematics studies. The repository contains various resources, exercises, and explanations to aid in understanding key mathematical concepts.

共 **41** 篇文档（不含模板 `template.typ`），共用根目录下的 `template.typ` 排版。
排版与 [high-school-math](https://github.com/qiuzhanghua/high-school-math) 等几仓完全一致：同一份
`typst-notes@v1.0.3` 模板，正文字号 12pt（`.template.conf` 未写 `TEXTSIZE`，用默认值）。

## 内容概览

| 类别 | 文件 | 说明 |
|---|---|---|
| 知识讲解 | `一元二次方程.typ`、`韦达定理.typ`、`平方根.typ`、`一次函数.typ`、`二次函数.typ`、`三角形全等.typ`、`旋转与中点.typ`、`平移构造(平面几何).typ`、`特殊角(平面几何).typ`、`人大附2026年八上期中数学精选.typ`、`初中数学公式.typ` | 求根公式/韦达定理/平方根/一次函数/二次函数/三角形全等讲解，一道等腰三角形旋转与中点题（旋转+中位线、倍长中线两法，带图），平移构造专题（两个模型——平移腰、平移对角线，各配例题与完整证明，另附三道真题综合应用：平移得等腰直角三角形、等边三角形配旋转证平方和、平移借 150° 角求四边形面积；证平方和那题给了旋转、平移两种收尾），特殊角专题（四个模型——作高拆角、钝角把高放到形外、45° 半角绕直角顶点转 90°、15°/75° 造特殊角凑等腰，各配例题与完整证明，另附一张“题里出现什么角就用什么招”的对照表与四道综合题：两个特殊角互换位置、半角模型数值版、120° 配倍长中线、只给角与倍数求角），三道八上期中综合题精解（角平分线多结论、四边形全等求线段、新定义“关联点”，均带图）+ 26 条公式速查卡（代数/几何/三角函数/统计） |
| 练习卷 | `平移构造(平面几何)·练习卷.typ`、`特殊角(平面几何)·练习卷.typ`、`逆等线(平移与旋转)·练习卷.typ`、`人大附2026年八上期中数学精选·练习卷.typ`、`几何全等练习题01.typ`、`一元二次方程1/2/3/4.typ`、`韦达定理1/2/3.typ`、`平方根1/2.typ`、`因式分解1/2/3/4.typ`、`一次函数1/2.typ`、`二次函数1/2.typ`、`三角形全等1.typ` | 共 23 份约 352 题；前五份分别是《平移构造》三道综合题、《特殊角》最后一道综合题（求角）加两道同图变式（问遍角与相似、反过来给长度）、逆等线三题（平移、绕定点旋转、加权逆等线各一）、期中精选三题与三道旋转类全等题的练习版（只印原题、每题独占一页、题下留横线作答，图形只画题目条件、不含辅助线，答案见对应讲解篇），数字 1/2 为换数换版，`3`/`4` 为提高篇 |
| 测试卷 | `整式乘法.typ`、`整式乘法2/3/4.typ`、`整式乘法随口背1.typ` | 北师大版七年级下册单元卷（C 卷带解析），外加 20 道整式乘法速练与公式对照表 |
| 杂项 | `learn.typ` | 学习笔记：韦达定理 + 例题（$x^77 + 10x - 5 = 0$ 各根 77 次方和），并演示 `@preview/diverential`、`@preview/physica` 两个数学包的效果 |
| 模板 | `template.typ` | 共享样式模板，自动生成，用法见文件头部注释 |

## 构建（.typ → PDF）

需要先安装 [Typst](https://typst.app/)（macOS：`brew install typst`；Linux：见 [releases](https://github.com/typst/typst/releases) 或系统包管理器），并确保 `typst` 在 PATH 中。

- **Windows（PowerShell）**：`./build.ps1`
- **Linux / macOS（bash）**：`./build`

两个脚本都会自动跳过共享模板 `template.typ`，并支持只编译单个文档：

- `./build 平方根`（或 `./build --only 平方根 --output dist`）
- `./build.ps1 -Only 平方根`

PDF 与源文件同目录（`.gitignore` 已忽略 `*.pdf`）。全量 41 篇实测共 162 页。

## 模板同步

`template.typ` 不是手写的：它由 [typst-notes](https://github.com/qiuzhanghua/typst-notes)
的 `lib.typ` 按本仓 `.template.conf` 生成，**请勿手工修改**。

```
.template.conf        TAG（源仓版本）、EQNUM（公式编号）；TEXTSIZE 未写，用默认 12pt
sync-template.sh      重新生成 / 校验（bash；Windows 用 sync-template.ps1）
.github/workflows/template.yml   CI：与源逐字节比对 + 本地兜底检查
```

```bash
./sync-template.sh          # 重新生成 template.typ（内容不变则不写盘）
./sync-template.sh --check  # 只校验，不一致退出码 1
```

文档内**不要**写 `#set text(font: ...)` / `#set page(...)` / `#set math.equation(...)`：
字体列表、页面、公式编号、正文字号都由模板统一提供，单字体覆盖会让中文失去 CJK 回退，
也会绕开 `TEXTSIZE` 的统一设定。确实需要局部缩小的（练习卷的姓名栏、灰色提示行），
用相对字号（`#text(size: 0.75em)`）而不是绝对 pt，这样改 `TEXTSIZE` 时会一起缩放。

## 依赖

- [Typst](https://typst.app/) 0.15.1 实测通过
- 思源宋体（Source Han Serif）：模板的中文字体，缺失时 Typst 会**静默回退**，版面会变样
- `learn.typ` 额外引用 `@preview/diverential:0.3.0` 与 `@preview/physica:0.9.8`
- `三角形全等.typ`、`三角形全等1.typ`、`旋转与中点.typ`、`平移构造(平面几何).typ`、`平移构造(平面几何)·练习卷.typ`、`逆等线(平移与旋转)·练习卷.typ`、`特殊角(平面几何).typ`、`特殊角(平面几何)·练习卷.typ`、`几何全等练习题01.typ`、`人大附2026年八上期中数学精选.typ`、`人大附2026年八上期中数学精选·练习卷.typ` 用 `@preview/cetz:0.5.2` 画图
  （以上 11 篇首次编译需联网下载，之后走本地缓存）；其余 30 篇无包依赖，离线可编译

## 许可

[MIT](LICENSE)
