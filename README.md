# week7-page

第 7 周作业：用 React + Vite 做一个静态页面，构建并发布到 GitHub Pages。

- 本地开发：`npm run dev` → http://localhost:5173
- 构建产物：`npm run build` → `dist/`
- 线上地址：https://xlmachao.github.io/week7-page/

## 命令

| 命令 | 作用 |
| --- | --- |
| `npm run dev` | 起开发服务器，改代码自动热更新 |
| `npm run build` | 把 React 源码打包成可发布的静态文件到 dist/ |
| `npm run preview` | 用静态服务器跑 dist/，发布前验证产物 |
| `npx gh-pages -d dist` | 把构建产物推到 gh-pages 分支，GitHub Pages 从该分支发布 |

## 关键配置

`vite.config.js` 里设置了 `base: './'`。GitHub Pages 的项目页在 `/<仓库名>/` 子路径下，
资源必须用相对路径引用，否则线上会白屏 + 控制台 404。
