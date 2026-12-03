import react from '@vitejs/plugin-react'
import { defineConfig } from 'vite'

// 项目页地址形如 https://<用户名>.github.io/<仓库名>/，
// 比根路径多一层，所以用相对路径引用资源。
// https://vite.dev/config/
export default defineConfig({
  base: './',
  plugins: [react()],
})
