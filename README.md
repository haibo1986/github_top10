# GitHub Top 10 - 2026-06

这个仓库用于记录和学习 GitHub 当月热门开源项目。

本次榜单生成时间：2026-06-27  
筛选口径：GitHub 公开仓库，创建时间 `2026-06-01..2026-06-27`，排除 fork 和 archived，按 stars 排序。

## Top 10

| Rank | Project | Stars | Forks | Language | License | Size |
| ---: | --- | ---: | ---: | --- | --- | ---: |
| 1 | [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail) | 60,270 | 3,077 | JavaScript | MIT | 1,984 KB |
| 2 | [XiaomiMiMo/MiMo-Code](https://github.com/XiaomiMiMo/MiMo-Code) | 10,873 | 1,039 | TypeScript | MIT | 52,011 KB |
| 3 | [baidu/Unlimited-OCR](https://github.com/baidu/Unlimited-OCR) | 10,442 | 797 | Python | MIT | 91,733 KB |
| 4 | [unicity-astrid/book](https://github.com/unicity-astrid/book) | 7,558 | 31 | Perl | Apache-2.0 | 245 KB |
| 5 | [unicity-astrid/handbook](https://github.com/unicity-astrid/handbook) | 7,506 | 42 | - | Apache-2.0 | 36 KB |
| 6 | [shadcn/improve](https://github.com/shadcn/improve) | 6,279 | 251 | - | MIT | 82 KB |
| 7 | [omnigent-ai/omnigent](https://github.com/omnigent-ai/omnigent) | 5,019 | 611 | Python | Apache-2.0 | 60,468 KB |
| 8 | [diffusionstudio/lottie](https://github.com/diffusionstudio/lottie) | 3,859 | 209 | TypeScript | MIT | 4,908 KB |
| 9 | [zhongerxin/Cowart](https://github.com/zhongerxin/Cowart) | 3,070 | 237 | JavaScript | - | 7,579 KB |
| 10 | [cpaczek/skylight](https://github.com/cpaczek/skylight) | 2,932 | 338 | TypeScript | MIT | 6,200 KB |

## 学习路径

1. 先读每个项目的 `README`、安装方式、核心示例。
2. 对照 `stars / forks / language / license` 判断项目热度、生态和可复用性。
3. 选 2 到 3 个项目深读源码，不要一开始就平均用力。
4. 在 `notes/` 里为每个项目记录：它解决什么问题、核心架构、值得学习的代码、可复现 demo。

## 下载源码到本地

源码会下载到 `repos/`，该目录已被 `.gitignore` 忽略，不会提交到你的仓库。

```powershell
.\scripts\clone-top10.ps1
```

## 更新榜单

```powershell
.\scripts\update-top10.ps1
```

如果换月份，传入日期范围：

```powershell
.\scripts\update-top10.ps1 -MonthStart "2026-07-01" -MonthEnd "2026-07-31"
```

完整数据见 [`data/top-repos-2026-06.json`](data/top-repos-2026-06.json)。

