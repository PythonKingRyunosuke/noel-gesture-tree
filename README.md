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
  - 左手移动：旋转视角
  - 右手移动：移动光标和选取照片
  - 鼠标拖拽：旋转视角（备用操作）
  - 拇指与食指捏合：抓取并放大照片
  - 照片选取：手掌必须落在卡片范围内；被选中的卡片会出现金色高亮描边，此时捏合才会打开该卡片
- 照片上传与拖放替换
- 15 张内置中文祝福卡，初始即挂在照片云的位置上
  - 天天开心、步步安稳、心有晴空、自在无忧、好运绵绵
  - 笑口常开、暖意长存、前路坦荡、万事从容、日子明亮
  - 所愿皆安、轻松喜乐、岁岁安然、常有欢喜、岁岁清宁
- 摄像头不可用时的鼠标 / 触摸降级操作
- 桌面端、平板和手机使用同一套粒子数量、照片数量与渲染画质；仅 UI 布局按屏幕尺寸自适应
- 隐藏彩蛋：用食指在空中**分别、独立**书写两个数字 **7**，触发由金色粒子书写的「Merry Christmas QYL」光效字幕
  - 食指单独伸出，在空中书写；轨迹会以金色光线显示
  - 写完一个 7 后直接收手或换动作即可提交识别，不需要保持指向或刻意停顿
  - 如果保持指向停住，也会在约 0.5 秒后自动提交
  - 识别结果会填入顶部两个数字槽位；两个 7 是两次独立识别，不需要连笔
  - 第一个 7 识别后，识别状态会保留 5 秒；期间可以做其他手势或操作
  - 5 秒内写第二个 7 即可触发；超过 5 秒自动清空进度
  - 彩蛋关闭后可以重新书写两个独立 7，再次触发粒子字幕
  - 7 的写法：先写顶部横线，再向左下拉出斜线
  - 桌面端按 `Shift + E` 可预览彩蛋效果

## 手势资源加载

手势视觉需要约 22MB 运行时资源。页面会根据访问方式选择更快的来源：

- **本地 localhost**：直接从 `./vendor/mediapipe/` 加载，几乎秒开。
- **GitHub Pages 线上**：优先使用国内镜像
  - Tasks Vision JS / WASM：`registry.npmmirror.com`
  - 手部模型：`gcore.jsdelivr.net`
  - 模型与 WASM 并行下载
  - 国内镜像失败时回退到仓库内资源与官方 CDN
- 首次打开仍需下载约 22MB（通常约 20–40 秒）；资源带有长期浏览器缓存，后续打开会快很多。

资源文件：

- `vision_bundle.js`
- `vision_wasm_internal.js`
- `vision_wasm_internal.wasm`
- `hand_landmarker.task`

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

- 手部模型 `hand_landmarker.task` 跟随仓库同域加载，避免 Google 存储网络不稳定导致模型一直卡在加载中。
- Tasks Vision 1.5.0 的 JS 与 WASM 运行时从官方 CDN 加载；执行 `scripts/fetch-mediapipe.sh` 后也可以改为全部同域加载。
- 为避免部分浏览器中 MediaPipe 与 Three.js 的 WebGL 上下文冲突，页面会先初始化手势模型，再创建 3D 场景。

手机通过 GitHub Pages 的 HTTPS 地址访问即可调用摄像头。

## 技术栈

Three.js · WebGL · GLSL · InstancedMesh · EffectComposer / UnrealBloomPass · MediaPipe Tasks Vision

彩蛋字体使用 **Great Vibes** 与 **Allura**（SIL Open Font License），随项目本地加载。

## 说明

所有圣诞树元素、照片占位艺术和辉光纹理均由代码在运行时生成。上传的图片只保存在当前浏览器页面内，不会发送到服务器。
