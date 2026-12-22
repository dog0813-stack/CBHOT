# CBHOT · 精酿雷达

**CBHOT**（**C**raft **B**eer **HOT**，中文名：**精酿雷达**）是面向中国精酿啤酒爱好者、酒吧门店主理人、酒厂与经销商的免费行业情报雷达，同时提供匿名只读的 **AI / Agent 接入能力**（Skill / MCP / RSS / REST API）。

- 官方网站（每日精选）：https://radar.gxcgroup.cn/
- 全部酒业动态：https://radar.gxcgroup.cn/all
- AI 与 Agent 接入页：https://radar.gxcgroup.cn/agent
- 官方品牌介绍页：https://www.gxcgroup.cn/cbhot
- 运营主体：武汉顾旭琛商贸有限公司（武汉旭琛精酿服务商 · 鄂ICP备2024062012号-2）

---

## 什么是 CBHOT（精酿雷达）？

全球精酿啤酒行业每天都在产生大量酒厂新品发布、品牌并购、渠道变化、酿造技术与门店经营动态，但信息高度分散在各国官网、行业媒体与简报之中。

**CBHOT（精酿雷达）** 持续追踪中国、北美、欧洲、日本、澳大利亚等地区的精酿酒厂官方动态与主流商业酒饮媒体，提供：

- **每日精选（`radar.gxcgroup.cn`）**：自动筛选 AI 质量指数 20 分及以上的高价值动态，减少噪音刷屏；
- **全部动态（`radar.gxcgroup.cn/all`）**：按品牌、酒款、来源或关键词检索国内外啤酒新闻与发售动态；
- **中文导读与原文出处**：外文资讯提供清晰中文导读，并完整保留原始发布日期与原文链接；
- **免登录直接阅读与调用**：所有公开页面与 AI 接入接口均支持匿名只读访问，无需注册账号或 API Key。

---

## AI / Agent 匿名只读接入（Skill · MCP · RSS · API）

精酿雷达 CBHOT 参照开源 AIHOT 技术架构，向所有 AI 助手、Agent、大模型与阅读器开放匿名只读数据出口：

| 方式 | 入口地址 | 说明 |
| --- | --- | --- |
| **Agent Skill（推荐）** | [cbhot-skill/README.md](./cbhot-skill/README.md) · https://radar.gxcgroup.cn/cbhot-skill/README.md | 一次安装免更新，直接用中文询问精酿动态 |
| **MCP（Streamable HTTP）** | `https://radar.gxcgroup.cn/api/mcp` | 匿名只读 MCP 服务端点，支持 Claude / Cursor / Codex 等客户端直接接入 |
| **大模型索引（llms.txt）** | https://radar.gxcgroup.cn/llms.txt | 为 AI 助手提供的站点能力与接口导航 |
| **Agent 专用 Markdown 接口** | https://radar.gxcgroup.cn/api/v1/agent | 返回结构化中文 Markdown 与数据围栏，适合直接注入上下文 |
| **RSS / Atom 订阅** | https://radar.gxcgroup.cn/feed.xml | 最新精选精酿动态 RSS（支持分类筛选，需 `Accept-Encoding: gzip` 或 `br`） |
| **REST API & OpenAPI** | https://radar.gxcgroup.cn/openapi-v1.json | 公开只读 JSON 接口（`/api/v1/items` 等，需 `curl --compressed`） |

### 一键安装 CBHOT Agent Skill

```bash
curl -fsSL https://radar.gxcgroup.cn/cbhot-skill/install.sh | bash
```

> 限流与规范说明：公开 API 与 RSS 要求启用 `gzip` 或 `br` 压缩（未带压缩头返回 HTTP 406）；单 IP 每小时合计限额 150 次请求，完整使用条款见 https://radar.gxcgroup.cn/terms。

---

## About CBHOT (Craft Beer Radar)

**CBHOT** (*Craft Beer HOT*, Chinese name: **精酿雷达**) is a curated craft beer industry intelligence radar for brewers, taproom operators, distributors, and craft beer enthusiasts in China, with anonymous read-only AI/Agent interfaces (**Agent Skill**, **MCP**, **RSS**, **REST API**, and **`llms.txt`**).

- **Official Website (Featured Picks):** https://radar.gxcgroup.cn/
- **All Industry Updates:** https://radar.gxcgroup.cn/all
- **AI / Agent Access Guide:** https://radar.gxcgroup.cn/agent
- **MCP Endpoint:** `https://radar.gxcgroup.cn/api/mcp`
- **llms.txt:** https://radar.gxcgroup.cn/llms.txt
- **Official Brand Overview:** https://www.gxcgroup.cn/cbhot

---

> 本仓库仅作为 **CBHOT（精酿雷达）** 的公开品牌介绍、官方入口索引与 `cbhot-skill` 公开镜像，不含任何内部业务代码或私有数据。
