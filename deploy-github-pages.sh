#!/usr/bin/env sh

# 发生错误时终止
set -e

# 构建项目
npm run build

# 进入构建文件夹
cd dist

# 初始化 git 仓库并提交
git init
git add -A
git commit -m 'deploy'

# 推送到 GitHub Pages
# 替换下面的 <USERNAME> 和 <REPO> 为你的 GitHub 用户名和仓库名
git push -f git@github.com:<USERNAME>/<REPO>.git main:gh-pages

cd -
