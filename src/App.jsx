import './App.css'

const steps = [
  {
    no: '01',
    title: '本地跑起来',
    cmd: 'npm run dev',
    text: 'Vite 起一个开发服务器，改一行代码，浏览器立刻热更新。地址是 localhost:5173。',
  },
  {
    no: '02',
    title: '构建静态产物',
    cmd: 'npm run build',
    text: 'React 源码被打包压缩成 index.html 和 assets/，产物不依赖 Node，扔到哪都能托管。',
  },
  {
    no: '03',
    title: '发布到公网',
    cmd: 'npx gh-pages -d dist',
    text: '把构建好的 dist/ 推到 gh-pages 分支，GitHub Pages 自动部署，几分钟后拿到一个 https 地址，手机流量也能打开。',
  },
]

function App() {
  return (
    <div className="page">
      <header className="topbar">
        <span className="brand">
          machao<span className="brand-dot">.</span>page
        </span>
        <span className="tag">WEEK 07 / 2026</span>
      </header>

      <main>
        <section className="hero">
          <div className="hero-copy">
            <p className="eyebrow">React 19 · Vite 8 · GitHub Pages</p>
            <h1>
              把页面写出来，
              <br />
              再把它<span className="grad">放到公网</span>上。
            </h1>
            <p className="lede">
              我是 machao，正在学前端。这个页面用 React 写成，构建成静态文件后发布在
              GitHub Pages 上。你现在看到的，就是 <code>dist/</code> 里的那份产物——
              和我在本地 localhost 上看到的完全一致。
            </p>
            <div className="actions">
              <a className="btn primary" href="https://github.com/xlmachao" target="_blank" rel="noreferrer">
                我的 GitHub
              </a>
              <a className="btn" href="#week">
                这周做了什么
              </a>
            </div>
            <dl className="meta">
              <div>
                <dt>LOCAL</dt>
                <dd>localhost:5173</dd>
              </div>
              <div>
                <dt>BUILD</dt>
                <dd>dist/</dd>
              </div>
              <div>
                <dt>LIVE</dt>
                <dd>xlmachao.github.io</dd>
              </div>
            </dl>
          </div>

          <div className="hero-art" aria-hidden="true">
            <div className="window">
              <div className="window-bar">
                <span className="dots"><i /><i /><i /></span>
                <span className="url">
                  <span className="lock">https</span>
                  xlmachao.github.io/week7-page
                </span>
              </div>
              <div className="window-body">
                <div className="mini-avatar">M</div>
                <p className="mini-kicker">HELLO, WORLD</p>
                <p className="mini-title">machao 的小站</p>
                <p className="mini-sub">React · Vite · 静态部署</p>
                <div className="mini-tags">
                  <span>localhost</span>
                  <span className="arrow">→</span>
                  <span>https</span>
                </div>
              </div>
            </div>
            <div className="glow" />
            <span className="float f1">JS</span>
            <span className="float f2">CSS</span>
            <span className="float f3">HTML</span>
          </div>
        </section>

        <section id="week" className="steps">
          <div className="section-head">
            <h2>从 localhost 到 https</h2>
            <p>三块内容，三件能看见结果的事。</p>
          </div>
          <div className="grid">
            {steps.map((s) => (
              <article className="card" key={s.no}>
                <span className="card-no">{s.no}</span>
                <h3>{s.title}</h3>
                <code>{s.cmd}</code>
                <p>{s.text}</p>
              </article>
            ))}
          </div>
        </section>
      </main>

      <footer>
        <span>2026 秋 · 第 7 周作业</span>
        <span>纯静态页面，没有后端 · 源码在 GitHub</span>
      </footer>
    </div>
  )
}

export default App
