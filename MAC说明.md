# 魂天道场 Mac 版

基于 [iqichen/konten-dojo](https://github.com/iqichen/konten-dojo) v4.0.2（MIT，版权声明见 LICENSE），适用于 Apple 芯片的 Mac。

1. 双击 `启动魂天道场.command`。第一次运行或移动过文件夹后，会先自动安装（需要联网），也可以单独双击 `安装.command`。
2. 安装完成后，浏览器会打开 http://127.0.0.1:8765 。终端窗口要一直开着。
3. 要在雀魂网页里复盘：装好 Tampermonkey，启动道场后打开 http://127.0.0.1:8765/konten-dojo.user.js 安装脚本。

与原版的差别：
- `.bat` 换成两个 `.command` 脚本，Python 和依赖都装在本文件夹里。
- 默认用 Apple GPU 推理，不可用时退回 CPU；设 `MORTAL_DEVICE=cpu` 可强制用 CPU。
- 启动时不自动更新，以免原版更新覆盖 Mac 改动。
