# 🚀 蓝海跨境电商平台 - 部署指南

本文档提供三种主流的部署方案，推荐使用 **Vercel**（最简单、零配置）。

---

## 📋 部署前准备

### 1. 确保项目可以本地构建
```bash
# 安装依赖
npm install
# 或
pnpm install

# 构建项目
npm run build

# 构建成功后会在项目根目录生成 dist 文件夹
```

### 2. 将代码上传到 GitHub（所有方案都需要）

```bash
# 初始化 Git（如果还没有）
git init

# 添加所有文件
git add .

# 提交代码
git commit -m "Initial commit - 蓝海跨境电商平台"

# 在 GitHub.com 创建新仓库后，关联远程仓库
git remote add origin https://github.com/你的用户名/你的仓库名.git

# 推送代码
git push -u origin main
```

---

## 🎯 方法一：Vercel 部署（⭐ 强烈推荐）

### 优点
- ✅ 零配置，自动识别 Vite 项目
- ✅ 完全免费
- ✅ 自动 HTTPS
- ✅ 全球 CDN 加速
- ✅ 每次 Git 推送自动部署
- ✅ 提供免费域名
- ✅ 部署速度快（1-2分钟）

### 部署步骤

#### 1. 注册 Vercel
- 访问 [vercel.com](https://vercel.com)
- 点击 "Sign Up"
- 选择 "Continue with GitHub" 用 GitHub 账号登录

#### 2. 导入项目
- 登录后点击 "Add New..." → "Project"
- 点击 "Import Git Repository"
- 选择你刚上传的 GitHub 仓库
- 点击 "Import"

#### 3. 配置项目（通常自动识别，无需修改）
Vercel 会自动检测到以下配置：
- **Framework Preset**: Vite
- **Build Command**: `npm run build`
- **Output Directory**: `dist`
- **Install Command**: `npm install`

#### 4. 部署
- 点击 "Deploy" 按钮
- ⏱️ 等待 1-2 分钟
- 🎉 部署完成！

#### 5. 访问网站
部署完成后，Vercel 会分配一个免费域名：
```
https://你的项目名.vercel.app
```

#### 6. 自动部署
以后每次推送代码到 GitHub：
```bash
git add .
git commit -m "更新内容"
git push
```
Vercel 会自动检测并重新部署，无需任何操作！

#### 7. 绑定自定义域名（可选）
- 在 Vercel 项目设置中点击 "Domains"
- 添加你的域名（如：`www.lanhai.com`）
- 按照提示在域名提供商处添加 DNS 记录
- 等待 DNS 生效（通常几分钟到几小时）

---

## 🌐 方法二：Netlify 部署

### 优点
- ✅ 免费
- ✅ 简单易用
- ✅ 自动 HTTPS
- ✅ 全球 CDN
- ✅ 自动部署

### 部署步骤

#### 1. 注册 Netlify
- 访问 [netlify.com](https://netlify.com)
- 用 GitHub 账号登录

#### 2. 导入项目
- 点击 "Add new site" → "Import an existing project"
- 选择 "GitHub"
- 授权后选择你的仓库

#### 3. 配置构建设置
```
Build command: npm run build
Publish directory: dist
```

#### 4. 部署
- 点击 "Deploy site"
- ⏱️ 等待 2-3 分钟
- 🎉 部署完成！

#### 5. 访问网站
Netlify 会分配免费域名：
```
https://random-name-123456.netlify.app
```

可以在设置中修改为：
```
https://lanhai.netlify.app
```

---

## 📄 方法三：GitHub Pages 部署

### 优点
- ✅ 完全免费
- ✅ 稳定可靠
- ✅ 与 GitHub 深度集成

### 部署步骤

#### 1. 修改 vite.config.ts
取消注释 base 配置：
```typescript
export default defineConfig({
  base: '/你的仓库名/',  // 例如：'/lanhai-platform/'
  // ... 其他配置
})
```

#### 2. 启用 GitHub Pages
- 进入 GitHub 仓库
- 点击 "Settings" → "Pages"
- Source 选择 "GitHub Actions"

#### 3. 推送代码触发自动部署
项目已包含 `.github/workflows/deploy.yml` 配置文件，推送代码后会自动部署：
```bash
git add .
git commit -m "Enable GitHub Pages"
git push
```

#### 4. 访问网站
部署完成后（2-3分钟），访问：
```
https://你的用户名.github.io/你的仓库名/
```

---

## 🔧 常见问题

### 1. 视频播放问题
目前代码中的视频 URL 是示例链接，需要：
- 将视频上传到云存储（推荐：阿里云OSS、腾讯云COS、七牛云）
- 获取公开访问链接
- 替换 `TutorialPage.tsx` 中的视频 URL

### 2. 路由 404 问题
如果部署后刷新页面出现 404：

**Vercel**: 创建 `vercel.json` 文件：
```json
{
  "rewrites": [
    { "source": "/(.*)", "destination": "/index.html" }
  ]
}
```

**Netlify**: 创建 `public/_redirects` 文件：
```
/*    /index.html   200
```

**GitHub Pages**: 复制 `dist/index.html` 为 `dist/404.html`（构建脚本已处理）

### 3. 构建失败
检查以下几点：
- ✅ Node.js 版本 >= 18
- ✅ 依赖是否完整安装
- ✅ 本地能否成功执行 `npm run build`

### 4. 图片资源问题
如果使用了本地图片，确保：
- 图片放在 `public/` 文件夹中
- 或通过 import 方式引入

---

## 🎉 推荐方案总结

| 方案 | 难度 | 速度 | 功能 | 推荐度 |
|------|------|------|------|--------|
| **Vercel** | ⭐ 极简 | ⚡ 最快 | 🔥 最全 | ⭐⭐⭐⭐⭐ |
| **Netlify** | ⭐ 简单 | ⚡ 快 | 🔥 丰富 | ⭐⭐⭐⭐ |
| **GitHub Pages** | ⭐⭐ 中等 | ⚡ 中等 | ✅ 基础 | ⭐⭐⭐ |

**最终推荐：使用 Vercel**
- 新手友好，零配置
- 部署速度最快
- 功能最完善
- 完全免费

---

## 📞 技术支持

如有部署问题，可以：
1. 查看 Vercel/Netlify 的部署日志
2. 检查浏览器控制台错误信息
3. 确认本地构建是否成功

祝部署顺利！🚀
