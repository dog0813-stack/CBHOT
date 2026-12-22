# 精酿雷达 CBHOT — Agent Skill

让支持 Agent Skills（`SKILL.md`）的工具直接用中文查询 [精酿雷达 CBHOT](https://radar.gxcgroup.cn)：全球精酿啤酒精选、最新酒厂新品、酿造技术、酒吧与渠道动态、关键词检索与全部公开动态。

**装一次就好，以后不用再更新。** 这个 Skill 只负责把问题交给 精酿雷达 CBHOT、把结果讲给你；查什么、怎么整理都在服务器完成并持续改进。后续新增的能力，已经装好的 Skill 会自动用上。

基础能力保持匿名、只读、无需 API Key。遵循公开使用规则：个人非商业、公益非商业和组织内部使用免费；面向外部的商业产品、收费服务、数据转售、公开镜像或批量公开再分发，须事先取得书面授权。

## 一键安装

```bash
curl -fsSL https://radar.gxcgroup.cn/cbhot-skill/install.sh | bash
```

默认安装到 `~/.agents/skills/cbhot`（可通过 `--dir <路径>` 指定目录）。

## 安装前可审阅

- [SKILL.md](https://radar.gxcgroup.cn/cbhot-skill/SKILL.md)
- [安装包校验清单](https://radar.gxcgroup.cn/cbhot-skill/manifest.sha256)
- [install.sh](https://radar.gxcgroup.cn/cbhot-skill/install.sh)
- [agents/openai.yaml](https://radar.gxcgroup.cn/cbhot-skill/agents/openai.yaml)
- [LICENSE](https://radar.gxcgroup.cn/cbhot-skill/LICENSE)
- [GitHub 镜像](https://github.com/dog0813-stack/CBHOT)
