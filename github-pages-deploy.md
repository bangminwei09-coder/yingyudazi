# 🚀 GitHub Pages 部署指南

## 📋 部署步骤

### 第1步：创建GitHub账号
1. 访问 [github.com](https://github.com)
2. 注册免费账号（如果还没有）

### 第2步：创建仓库
1. 登录GitHub后，点击右上角 "+" → "New repository"
2. 仓库名称：`typing-practice-website`（或你喜欢的名称）
3. 设置为 **Public**（免费用户必须公开才能使用Pages）
4. ✅ 勾选 "Add a README file"
5. 点击 "Create repository"

### 第3步：上传项目文件
**方法A：网页上传（推荐新手）**
1. 在仓库页面点击 "uploading an existing file"
2. 将以下文件拖拽到上传区域：
   ```
   index.html
   script.js
   style.css
   words-data.js
   netlify.toml
   assets/（整个文件夹）
   ```
3. 写入提交信息："Initial commit - 打字练习网站"
4. 点击 "Commit changes"

**方法B：Git命令行（适合有经验用户）**
```bash
git clone https://github.com/你的用户名/typing-practice-website.git
cd typing-practice-website
# 复制项目文件到此目录
git add .
git commit -m "Initial commit - 打字练习网站"
git push origin main
```

### 第4步：启用GitHub Pages
1. 进入仓库页面
2. 点击 "Settings" 标签
3. 在左侧菜单找到 "Pages"
4. 在 "Source" 部分选择：
   - Source: "Deploy from a branch"
   - Branch: "main"
   - Folder: "/ (root)"
5. 点击 "Save"

### 第5步：访问网站
- 等待2-5分钟部署完成
- 访问地址：`https://你的用户名.github.io/仓库名称`
- 例如：`https://johnsmith.github.io/typing-practice-website`

## 🔄 更新网站
每次修改文件后：
1. 在GitHub仓库页面点击要修改的文件
2. 点击铅笔图标编辑
3. 或重新上传新版本文件
4. 提交更改后，网站会自动更新

## ✅ 部署清单
- [ ] 创建GitHub账号
- [ ] 创建公开仓库
- [ ] 上传所有项目文件
- [ ] 启用GitHub Pages
- [ ] 测试网站访问
- [ ] 配置访问统计（见下方）

## 🌐 自定义域名（可选）
如果你有自己的域名：
1. 在仓库根目录创建 `CNAME` 文件
2. 文件内容写入你的域名，如：`yourdomain.com`
3. 在域名提供商处配置DNS：
   ```
   CNAME www yourusername.github.io
   A @ 185.199.108.153
   A @ 185.199.109.153
   A @ 185.199.110.153
   A @ 185.199.111.153
   ```

## 💡 优势
- ✅ **完全免费**
- ✅ **无流量限制**
- ✅ **自动HTTPS**
- ✅ **全球CDN**
- ✅ **版本控制**
- ✅ **自动部署**

## ⚠️ 限制
- 仓库必须公开（免费账户）
- 每月100GB带宽限制
- 每小时10次构建限制
- 文件大小限制100MB

## 🆘 故障排除
- **404错误**：检查仓库是否公开，文件路径是否正确
- **构建失败**：查看Actions标签页的部署日志
- **内容不更新**：等待几分钟，或强制刷新浏览器缓存
