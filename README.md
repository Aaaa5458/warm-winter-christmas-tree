# 星河圣诞树 · 暖冬节复刻增强版

本仓库是对 [Feng-PH/warm-winter-christmas-tree](https://github.com/Feng-PH/warm-winter-christmas-tree) 的 1:1 复刻增强版。

- 在线体验（GitHub Pages）：https://aaaa5458.github.io/warm-winter-christmas-tree/
- 原项目：https://github.com/Feng-PH/warm-winter-christmas-tree

## 新增功能（纯前端，全部代码实时绘制/合成，无外部素材，无任何 AI 水印）

**第三轮迭代**

1. **💥 破屏开场**：一打开页面，祝福语从屏幕正中心由远及近、由小到大撞出，放大回弹 + 闪光 + 冲击波环 + 金色粒子，定格散开后一起淡出，再进入 14.2 秒星河创生开场；手机竖屏自动居中竖排大字。
2. **✦ 许愿星升级**：最多 12 条、默认 8 条；牌面字号按字数自适应放大（最长句自动缩小折行），内外双环绕树分层呼吸浮现，窄屏自动缩放不裁切。
3. **✍ 写祝福 / 编辑祝福**：左下角显眼的「✍ 写祝福」按钮（快捷键 `W`）或控制面板入口打开编辑弹窗，可逐条修改（≤24 字）、新增、删除、恢复默认、复制全部；即时生效并存入 `localStorage`（刷新仍在），旧版 3 条默认祝福自动升级为新版 8 条（不覆盖自定义）。
4. **🔋 省电模式**：控制面板「省电模式」按钮或 URL `?lite=1`，跳过泛光/暗角后期、流畅档粒子 + dpr=1。

**第二轮功能**

5. **♪ 音乐盒**：WebAudio 实时合成《Jingle Bells》八音盒铃音循环（快捷键 `M`）。
6. **📮 圣诞贺卡导出**：抓取当前 WebGL 画面合成 1080 宽 PNG 贺卡（金色标题 + 最新祝福语 + 日期 + 金线边框，快捷键 `S`）。
7. **离线单文件构建**：`STANDALONE_EMBED=1 npm run build:standalone` 将 9 图 / 6 视频 / 6 WebP 封面内嵌为单文件 HTML（原版单文件无素材）。

## 本仓库结构

GitHub 上仅保存部署所需的轻量文件：

- `enhance/bundle.part{0..6}.txt`：增强补丁的 xz+base64 分片（含 `src/App.tsx`、`src/components/WishStars.tsx`、`src/components/BlessingBurst.tsx`、`src/components/WishEditor.tsx`、`src/utils/musicBox.ts`、`src/utils/poster.ts`、`vite.config.ts` 等改动）
- `.github/workflows/deploy.yml`：拉取上游源码 → 拼合校验并 `git apply` 补丁 → `npm ci && npm run build` → 把构建产物推送到 `gh-pages` 分支（仓库 Pages 的 Source 为 `gh-pages` 分支，推送后自动发布）

## 本地开发

```bash
bash enhance/apply.sh   # 克隆上游、应用补丁、npm ci 并启动 dev
```

快捷键：`Space` 散开/聚合 · `R` 重播开场 · `H` 隐藏全部 UI · `Esc` 缩回挂卡 · `W` 写祝福 · `M` 音乐盒 · `S` 保存圣诞贺卡。

URL 参数：`?skipIntro=1` · `?clean=1` · `?t=8.0&freeze=1` · `?lite=1`。

## 原项目许可

MIT License（见上游仓库）。
