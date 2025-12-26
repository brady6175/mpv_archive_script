## 📄 **脚本功能总结**

### **脚本名称：** `archive-title.lua`

### **核心功能：**
自动检测并显示压缩包（ZIP/RAR等）文件的容器名称，当在 mpv 中浏览压缩包内的图片/视频时，只会在**首次进入**该压缩包时显示一次容器名。

### **解决的问题：**
当使用 mpv 播放压缩包内的媒体文件（如 `archive://path/to/images.zip|/image1.jpg`）时：
- 默认显示的是内部文件路径（如`image2.jpg`）
- 用户更关心的是**哪个压缩包**正在被浏览
- 避免重复显示（浏览压缩包内多个文件时不重复弹出）

有什么用？就是方便我观看自己编写的 [brady6175/copy_douyin_url_download](https://github.com/brady6175/copy_douyin_url_download) 项目下载的图片归档 / 视频合集。


### 安装方法
1. 将 `archive-title.lua` 复制到 mpv 的脚本目录：
   - **Windows**: `%APPDATA%\mpv.net\scripts\`
   - **Linux/macOS**: `~/.config/mpv/scripts/`

2. 打开 `archive-title依赖.mpv.conf` 的内容，将其粘贴到你的 `mpv.conf` 文件中。

3. 重启 mpv 播放器
