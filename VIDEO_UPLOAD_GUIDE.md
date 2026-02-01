# 📹 视频上传使用指南

## 方法一：使用本地视频文件（推荐用于开发测试）

### 步骤：

1. **在项目根目录创建 public 文件夹结构**
   ```
   your-project/
   ├── public/
   │   └── videos/
   │       ├── tiktok-shop-intro.mp4
   │       ├── tiktok-shop-setup.mp4
   │       └── ... (其他视频文件)
   ├── src/
   └── package.json
   ```

2. **将您的 MP4 视频文件放入 `/public/videos/` 文件夹**

3. **在代码中引用视频**
   
   打开 `/src/app/components/TutorialPage.tsx` 文件，找到 `getTutorials` 函数，取消注释：
   
   ```typescript
   {
     id: '1',
     title: 'TikTok Shop 平台介绍与核心优势',
     // ... 其他属性
     videoUrl: '/videos/tiktok-shop-intro.mp4'  // ✅ 使用这个
   }
   ```

### 注意事项：
- ✅ 视频路径以 `/` 开头（相对于 public 文件夹）
- ✅ 推荐使用 MP4 格式（H.264 编码）
- ⚠️ 文件不要太大（建议 < 100MB），否则会影响加载速度
- ⚠️ public 文件夹中的文件会被直接打包，不要放敏感内容

---

## 方法二：使用云存储服务（推荐用于生产环境）

### 推荐的云存储平台：

#### 1️⃣ Cloudflare R2（推荐）
- 💰 免费额度：10GB 存储 + 每月10万次读取请求
- 🚀 无出站流量费用
- 🌍 全球 CDN 加速

**使用步骤：**
1. 注册 Cloudflare 账号
2. 创建 R2 存储桶
3. 上传视频文件
4. 获取公开 URL
5. 将 URL 填入代码：
   ```typescript
   videoUrl: 'https://pub-xxxxx.r2.dev/videos/tiktok-shop-intro.mp4'
   ```

#### 2️⃣ 阿里云 OSS
- 💰 按量计费
- 🌏 国内访问速度快
- 🔒 支持私密访问控制

**使用步骤：**
1. 开通阿里云 OSS 服务
2. 创建存储空间（Bucket）
3. 设置为公共读
4. 上传视频
5. 获取外网访问地址

#### 3️⃣ AWS S3
- 🌍 全球覆盖
- 🔧 功能强大
- 💰 按使用量计费

---

## 方法三：使用视频平台嵌入

### YouTube（免费）
需要修改代码支持 iframe 嵌入（目前暂不支持，如需要可以告诉我）

### Vimeo（专业版）
支持隐私设置和品牌定制

---

## 当前代码配置

现在代码中有 **3 种配置方式示例**：

```typescript
{
  id: '1',
  title: 'TikTok Shop 平台介绍与核心优势',
  // ...
  
  // 方法1：公共文件夹中的视频
  // videoUrl: '/videos/tiktok-shop-intro.mp4'
  
  // 方法2：云存储链接
  // videoUrl: 'https://your-storage.com/videos/tiktok-shop-intro.mp4'
  
  // 方法3：示例视频（当前使用）
  videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4'
}
```

### 使用步骤：
1. 取消注释您想用的方法
2. 注释掉其他方法
3. 保存文件即可

---

## 添加更多教程视频

在 `/src/app/components/TutorialPage.tsx` 的 `allTutorials` 数组中添加新对象：

```typescript
{
  id: '2',
  title: 'TikTok Shop 开店流程详解',
  description: '手把手教您如何注册并开通TikTok Shop店铺',
  category: 'tiktok-knowledge',  // 或 'tiktok-operation' 或 'video-account'
  level: 'beginner',              // 或 'intermediate' 或 'advanced'
  duration: '35分钟',
  views: '12.3k',
  type: 'video',
  thumbnail: '',
  isNew: true,                    // 是否显示 NEW 标签
  videoUrl: '/videos/tiktok-shop-setup.mp4'
}
```

---

## 视频格式建议

### 推荐编码设置：
- 📹 **格式**：MP4
- 🎬 **编码**：H.264 (x264)
- 🎵 **音频**：AAC
- 📐 **分辨率**：1920x1080 或 1280x720
- 📊 **码率**：2-5 Mbps
- 🎯 **帧率**：30fps

### 压缩工具推荐：
- **HandBrake**（免费开源）
- **FFmpeg**（命令行工具）
- **剪映专业版**

---

## 常见问题

**Q: 视频无法播放？**
- 检查视频格式是否为 MP4
- 检查路径是否正确
- 查看浏览器控制台是否有错误

**Q: 视频加载很慢？**
- 压缩视频文件大小
- 使用 CDN 加速
- 考虑使用视频流媒体服务

**Q: 需要支持 YouTube 嵌入吗？**
- 告诉我，我可以修改代码支持 iframe 嵌入

---

## 需要帮助？

如有任何问题，请随时告诉我！我可以帮您：
- ✅ 添加更多教程
- ✅ 修改视频播放器样式
- ✅ 支持其他视频格式
- ✅ 集成视频平台
