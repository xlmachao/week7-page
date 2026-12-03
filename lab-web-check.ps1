<#
  lab-web-check.ps1 - 第 7 周自检（只读，不改任何文件）
  用法：powershell -ExecutionPolicy Bypass -File .\lab-web-check.ps1 -Check
  在项目根目录（有 package.json 的那一层）运行。
#>
[CmdletBinding()]
param(
  [switch]$Check,
  [string]$Path = "."
)

$ErrorActionPreference = "Continue"
$fail = 0
$todo = 0

function Line([string]$level, [string]$name, [string]$evidence) {
  Write-Host ("[{0}] {1} -> {2}" -f $level, $name, $evidence)
}

$root = (Resolve-Path -LiteralPath $Path).Path
Write-Host "== 第 7 周 自检（Web 静态页 + 部署） =="
Write-Host ("机器  : {0}" -f $env:COMPUTERNAME)
Write-Host ("时间  : {0}" -f (Get-Date -Format "yyyy-MM-dd HH:mm:ss"))
Write-Host ("目录  : {0}" -f $root)
Write-Host ""

# 1 Node
$nodeOk = $false
$nodeVer = "无"
if (Get-Command node -ErrorAction SilentlyContinue) {
  $nodeVer = (& node -v 2>$null)
  if ($nodeVer) { $nodeOk = $true }
}
if ($nodeOk) {
  Line "OK" "Node 已安装" $nodeVer
} else {
  $fail++
  Line "FAIL" "Node 未安装或不在 PATH" "装 Node LTS 后重开终端"
}

# 2 包管理器
$pkgName = "NONE"
if (Get-Command pnpm -ErrorAction SilentlyContinue) {
  $pv = (& pnpm -v 2>$null)
  $pkgName = "PNPM"
  Line "OK" "包管理器" ("pnpm " + $pv)
} elseif (Get-Command npm -ErrorAction SilentlyContinue) {
  $nv = (& npm -v 2>$null)
  $pkgName = "NPM"
  Line "OK" "包管理器" ("npm " + $nv)
} else {
  $fail++
  Line "FAIL" "包管理器" "pnpm 与 npm 都找不到"
}

# 3 项目与框架
$framework = "UNKNOWN"
$pkgPath = Join-Path $root "package.json"
if (Test-Path -LiteralPath $pkgPath) {
  Line "OK" "package.json" $pkgPath
  $raw = Get-Content -LiteralPath $pkgPath -Raw
  if ($raw -match '"react"') { $framework = "REACT" }
  elseif ($raw -match '"vue"') { $framework = "VUE" }
  if ($framework -ne "UNKNOWN") {
    Line "OK" "框架" $framework
  } else {
    $todo++
    Line "TODO" "框架" "package.json 里没找到 react 或 vue"
  }
} else {
  $fail++
  Line "FAIL" "package.json" "不在项目根目录，或还没 create-vite"
}

# 4 构建产物
$distOk = $false
$fileCount = 0
$dist = Join-Path $root "dist"
if (Test-Path -LiteralPath $dist) {
  $idx = Join-Path $dist "index.html"
  if (Test-Path -LiteralPath $idx) {
    $fileCount = (Get-ChildItem -LiteralPath $dist -Recurse -File | Measure-Object).Count
    $jsCount = (Get-ChildItem -LiteralPath $dist -Recurse -File -Filter *.js | Measure-Object).Count
    if ($fileCount -gt 0) {
      $distOk = $true
      Line "OK" "构建产物" ("dist 共 " + $fileCount + " 个文件，其中 js " + $jsCount + " 个")
    } else {
      $fail++
      Line "FAIL" "构建产物为空" "重新跑构建命令"
    }
  } else {
    $fail++
    Line "FAIL" "dist 里没有 index.html" "确认构建输出目录是 dist"
  }
} else {
  $todo++
  Line "TODO" "还没有 dist" "先跑构建（pnpm build / npm run build）"
}

# 5 GitHub Pages 的 base 提示（只提示，不计入失败）
$viteCfg = @()
$viteCfg += Get-ChildItem -LiteralPath $root -File -Filter "vite.config.*" -ErrorAction SilentlyContinue
if ($viteCfg.Count -gt 0) {
  $cfgRaw = Get-Content -LiteralPath $viteCfg[0].FullName -Raw
  if ($cfgRaw -match "base\s*:") {
    Line "OK" "vite base" "已设置"
  } else {
    Line "TODO" "vite base" "部署到 GitHub Pages 前要加 base: './'（Cloudflare 不需要）"
  }
} else {
  Line "TODO" "vite 配置文件" "没找到 vite.config.js/ts，若是别的脚手架可忽略"
}

$nodeField = "FAIL"
if ($nodeOk) { $nodeField = "OK" }
$distField = "TODO"
if ($distOk) { $distField = "OK" }

Write-Host ""
Write-Host "--- 交付前确认：上面不该有 [FAIL]；[TODO] 是还没做，不是做错 ---"
Write-Host ("RESULT: WEEK=7 MODE=CHECK OS=WINDOWS NODE={0} PKG={1} FRAMEWORK={2} DIST={3} FILES={4} FAIL={5}" -f $nodeField, $pkgName, $framework, $distField, $fileCount, $fail)
exit 0