# 星河圣诞树 · 暖冬节复刻增强版

本仓库是对 [Feng-PH/warm-winter-christmas-tree](https://github.com/Feng-PH/warm-winter-christmas-tree) 的 1:1 复刻增强版。

- 在线体验（GitHub Pages）：https://aaa5458.github.io/warm-winter-christmas-tree/
- 原项目：https://github.com/Feng-PH/warm-winter-christmas-tree

## 新增功能（纯前端，无外部素材，无任何 AI 水印）

1. **✦ 许愿星**：输入祝福语（≤24 字）挂上圣诞树，CanvasTexture 绘制金边发光小牌绕树漂浮；成树后淡入，最多 6 颗，`localStorage` 持久化。
2. **♪ 音乐盒**：WebAudio 实时合成《Jingle Bells》八音盒铃音循环（快捷键 `M`）。
3. **📮 圣诞贺卡导出**：抓取当前 WebGL 画面合成 1080 宽 PNG 贺卡（金色标题 + 最新祝福语 + 日期 + 金线边框，快捷键 `S`）。
4. **离线单文件构建**：`STANDALONE_EMBED=1 npm run build:standalone` 将 9 图 / 6 视频 / 6 WebP 封面内嵌为单文件 HTML（原版单文件无素材）。

## 本仓库结构

GitHub 上仅保存部署所需的轻量文件：

- `enhance/bundle.part{0..3}.txt`：增强补丁的 xz+base64 分片（含 `src/App.tsx`、`src/components/WishStars.tsx`、`src/utils/musicBox.ts`、`src/utils/poster.ts`、`vite.config.ts` 等改动）
- `.github/workflows/deploy.yml`：拉取上游源码 → 拼合校验并 `git apply` 补丁 → `npm ci && npm run build` → 发布 GitHub Pages

## 本地开发

```bash
bash enhance/apply.sh   # 克隆上游、应用补丁、npm ci 并启动 dev
```

快捷键：`Space` 散开/聚合 · `R` 重播开场 · `H` 隐藏全部 UI · `Esc` 缩回挂卡 · `M` 音乐盒 · `S` 保存圣诞贺卡。

## 原项目许可

MIT License（见上游仓库）。
