# Merel 一致扭点界 · 已验收部件

本目录独立复现 44 项全维路线部件与 6 项原二维部件。覆盖几何点、乘法映射、扭点正合性、投影与格等步骤。[任务与证据](TASKS.md) · [源码版本](SOURCES.md) · [论文](../paper/)。

**全维主定理未完成。** 这套构建独立于根目录的条件装配，未将已证明的局部命题当作全部接口的实现。The 50 declarations are verified components. The general uniform bound remains open on the desk.

### 从干净检出复现 · Reproduce

安装 [elan](https://github.com/leanprover/elan) 和 Python 3.9+。以下命令从仓库外开始，已检出时可从对应目录的 `lean --version` 开始。

```sh
git clone https://github.com/OurGoldbachProofs/abelian-surface-uniform-torsion.git
cd abelian-surface-uniform-torsion/Verified
lean --version
lake exe cache get
lake build
python3 check.py
```

预期 Lean 4.36.0。沿用 [依赖锁](lake-manifest.json)，无需 `lake update`。缓存只用于 Mathlib 等依赖。Windows 可用 `python check.py`。内存紧张时先设置 `LEAN_NUM_THREADS=1`，失败后保留 `.lake` 重跑即可。

[check.py](check.py) 运行 `lake env lean Audit.lean`，逐一匹配 [Audit.lean](Audit.lean) 的 `#check` 与 `#print axioms`。成功时末行应为 `PASS: 50 declarations`。公理仅允许 `propext`、`Classical.choice`、`Quot.sound` 的子集。漏项、额外公理或 Lean 报错都会导致非零退出。请查看[本项目独立构建日志](https://github.com/OurGoldbachProofs/abelian-surface-uniform-torsion/actions/workflows/verified.yml)，以相应提交的运行结果为准。上游验收不等同于本次重新构建通过。

### 尚未验收 · 2026-12-14

- [L-erdos-merel-all-dimensions](https://www.goldbach.tech/problems/erdos/?lemma=L-erdos-merel-all-dimensions) 定理 6.6 · 全维 Merel 主结论。
- [L-erdos-merel-maximal-weil](https://www.goldbach.tech/problems/erdos/?lemma=L-erdos-merel-maximal-weil) 证明几何自同态秩等于 2g 的几何单簇满足引理 6.5 的显式有理挠点数上界。
- [L-erdos-merel-simple-annihilator](https://www.goldbach.tech/problems/erdos/?lemma=L-erdos-merel-simple-annihilator) 对正整数 g 与 d，存在正整数 N，使次数至多 d 的每个数域上每个 g 维几何单阿贝尔簇的全部有理扭点都被 N 消去。
- [L-erdos-merel-simple-stable-cyclic](https://www.goldbach.tech/problems/erdos/?lemma=L-erdos-merel-simple-stable-cyclic) 对几何自同态秩小于 2g 的几何单簇，证明所有伽罗瓦稳定循环子群的阶都整除同一正整数 M(g,d)。
- [L-erdos-merel-frobenius-degree](https://www.goldbach.tech/problems/erdos/?lemma=L-erdos-merel-frobenius-degree) Frobenius 次数多项式。
- [L-erdos-merel-rosati-annihilator](https://www.goldbach.tech/problems/erdos/?lemma=L-erdos-merel-rosati-annihilator) Rosati 零化多项式。
- [L-erdos-merel-weil-points](https://www.goldbach.tech/problems/erdos/?lemma=L-erdos-merel-weil-points) 有限域 Weil 点数界。
