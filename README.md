# NOËL · 星愿手势圣诞树

一个结合 **Three.js、WebGL、GLSL 粒子与 MediaPipe Hand Landmarker** 的单页 3D 交互作品。

圣诞树由实例化球体、礼盒方块、糖果棍、程序化照片云和 GPU 粒子共同组成。通过摄像头识别手势，可以在合拢、散开和照片放大三种状态之间切换。

## 功能

- 合拢态：装饰物与照片云收束为一棵圣诞树
- 散开态：所有元素漂浮在空间中
- 照片放大态：相机局部空间中的收藏级照片查看
- MediaPipe Hand Landmarker 手势识别
  - 张开五指：进入散开态
  - 握拳：回到合拢态
  - 张开手掌移动 / 旋转：环绕视角
  - 拇指与食指捏合：抓取并放大照片
- 照片上传与拖放替换
- 摄像头不可用时的鼠标 / 触摸降级操作
- 桌面端与移动端响应式布局

## 手势识别

页面优先从 `./vendor/mediapipe/` 加载 MediaPipe Tasks Vision。仓库里的正式部署由 GitHub Actions 在构建时自动下载并同域提供：

- `vision_bundle.js`
- `vision_wasm_internal.js`
- `vision_wasm_internal.wasm`
- `hand_landmarker.task`

本地开发时如果没有这些文件，会自动回退到官方 CDN。

## 本地运行

摄像头 API 需要安全上下文。请在项目根目录启动本地服务器，并通过 `localhost` 访问：

```bash
python -m http.server 8790 --bind 127.0.0.1
```

打开：

```text
http://127.0.0.1:8790/index.html
```

如需完全离线加载手势模型，可执行：

```bash
bash scripts/fetch-mediapipe.sh
```

脚本执行完成后会把 `vendor/mediapipe/manifest.json` 标记为可用。

## 操作

- `1`：合拢
- `2`：散开
- `R`：重置视角
- `U`：上传照片
- `Esc`：收起放大的照片
- 鼠标拖拽：旋转视角
- 滚轮：缩放
- 点击照片：放大

## 部署

项目通过 **GitHub Pages** 从 `main` 分支根目录发布：

```text
https://pythonkingryunosuke.github.io/noel-gesture-tree/
```

首页会自动检测 `vendor/mediapipe/manifest.json`：

- 标记为 `ready: true` 时，手势资源从站点同域加载。
- 未就绪时，自动回退到官方 CDN，因此页面仍然可用，但首次加载手势模型会稍慢。

如需完全同域加载手势资源，请在有 `workflow` 权限的 GitHub 账号下，将 `scripts/` 中的资源下载步骤接入 Actions，或在部署前执行 `scripts/fetch-mediapipe.sh`。

手机通过 GitHub Pages 的 HTTPS 地址访问即可调用摄像头。

## 技术栈

Three.js · WebGL · GLSL · InstancedMesh · EffectComposer / UnrealBloomPass · MediaPipe Tasks Vision

## 说明

所有圣诞树元素、照片占位艺术和辉光纹理均由代码在运行时生成。上传的图片只保存在当前浏览器页面内，不会发送到服务器。
