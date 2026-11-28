<div align="center">
  <img src="./image/line-neon.gif" width="100%" alt="neon divider" />
  <h1>
    <span style="color:#61AFEF">nvim</span>
    <span style="color:#C678DD">·</span>
    <span style="color:#98C379">键位</span>
  </h1>
  <p>
    <a href="LICENSE"><img src="https://img.shields.io/github/license/LulietLyan/nvim?style=for-the-badge" alt="License"></a>
    <a href="https://github.com/LulietLyan/nvim/stargazers"><img src="https://img.shields.io/github/stars/LulietLyan/nvim?style=for-the-badge" alt="GitHub stars"></a>
    <img src="https://img.shields.io/badge/Neovim-0.11%2B-57A143?style=for-the-badge&logo=neovim&logoColor=white" alt="Neovim 0.11+">
    <img src="https://img.shields.io/badge/clipboard-native%20%2B%20OSC52-61AFEF?style=for-the-badge" alt="native clipboard and OSC52">
    <img src="https://img.shields.io/badge/which--key-enabled-C678DD?style=for-the-badge" alt="which-key enabled">
  </p>
  <img src="./image/line-neon.gif" width="100%" alt="neon divider" />
</div>

## <span style="color:#61AFEF">使用方式</span>

- `<Space>` 为 `<leader>` 键
- 按下前缀后稍候，`which-key` 将显示后续可用按键；亦可按 `<Space>wk` 查看完整快捷键表
- 剪贴板使用 Vim 寄存器与终端自带的复制粘贴，不占用 Ctrl / Meta 组合键

## <span style="color:#C678DD">快捷键</span>

### <span style="color:#61AFEF">自定义 · 打开与文件</span>

<div align="center">

| 按键 | 模式 | 操作 |
| --- | --- | --- |
| `<Space>e` | Normal | 打开 / 关闭文件树 |
| `<Space>ot` | Normal / Terminal | 打开 / 关闭底部终端 |
| `<Space>os` | Normal | 保存当前文件 |
| `<Space>oq` | Normal | 关闭当前缓冲区 |
| `<Space>oQ` | Normal | 退出 Neovim |
| `<Space>on` | Normal | 新建空缓冲区 |
| `<Space>as` | Normal | 切换自动保存 |
| `<Space>wk` | Normal | 查看所有快捷键 |
| `<Space>wK` | Normal | 查看 `<leader>` 菜单 |

</div>

### <span style="color:#98C379">查找</span>

<div align="center">

| 按键 | 操作 |
| --- | --- |
| `<Space>ff` | 查找文件 |
| `<Space>fg` | 查找 git 跟踪的文件 |
| `<Space>fr` | 最近文件 |
| `<Space>fc` | 搜索并执行命令 |
| `<Space>fp` | 查找 Lazy 插件源码文件 |
| `<Space>fn` | 新建文件 |

</div>

### <span style="color:#E5C07B">搜索 · 环绕 · 注释</span>

<div align="center">

| 按键 | 模式 | 操作 |
| --- | --- | --- |
| `<Space>sg` | Normal | 全局搜索字符串 |
| `<Space>ss` | Normal | 搜索文档符号 |
| `<Space>sw` | Normal | 搜索光标下单词 |
| `<Space>sk` | Normal | 搜索快捷键 |
| `<Space>st` | Normal | 搜索 TODO |
| `<Space>sT` | Normal | 搜索 TODO / FIX / FIXME |
| `<Space>sa` | Normal / Visual | 添加环绕 |
| `<Space>sd` | Normal | 删除环绕 |
| `<Space>sc` | Normal | 更改环绕 |
| `<Space>/` | Normal / Visual | 切换行注释 |
| `<Space>?` | Normal / Visual | 切换块注释 |
| `gcc` / `gc` | Normal / Visual | Comment.nvim 默认注释 |

</div>

### <span style="color:#56B6C2">代码 · LSP · 格式化</span>

<div align="center">

| 按键 | 操作 |
| --- | --- |
| `gd` | 跳转到定义 |
| `gr` | 查看引用 |
| `gI` | 跳转到实现（启用 Codex 后将被占用，见下文） |
| `gR` | Trouble：LSP 引用 |
| `K` | 悬浮文档 |
| `<Space>ca` | 代码操作 |
| `<Space>cr` | 重命名符号 |
| `<Space>cf` | 格式化（conform） |
| `<Space>cl` | 手动运行 linter |
| `<Space>cd` | 当前行诊断 |
| `<Space>cs` | 大纲 Outline |
| `<Space>cp` | Markdown 预览 |

</div>

### <span style="color:#E06C75">诊断 · TODO</span>

<div align="center">

| 按键 | 操作 |
| --- | --- |
| `<Space>xx` | Trouble 开关 |
| `<Space>xw` | 工作区诊断 |
| `<Space>xd` | 当前文件诊断 |
| `<Space>xl` | 位置列表 |
| `<Space>xq` | Quickfix |
| `<Space>xt` | TODO（Trouble） |
| `<Space>xT` | TODO / FIX / FIXME（Trouble） |
| `]d` / `[d` | 下一个 / 上一个诊断 |
| `]e` / `[e` | 下一个 / 上一个 Error |
| `]t` / `[t` | 下一个 / 上一个 TODO |

</div>

### <span style="color:#C678DD">Git</span>

<div align="center">

| 按键 | 操作 |
| --- | --- |
| `<Space>gg` | Lazygit（需已安装） |
| `<Space>gG` | Lazygit（cwd） |
| `<Space>gb` | Git blame（当前行） |
| `<Space>gd` | Git diff（hunks） |
| `<Space>gD` | Git diff（相对 origin） |
| `<Space>gf` | 当前文件 Git 历史 |
| `<Space>gl` | Git log |
| `<Space>gB` | 浏览器打开当前文件 / 选区 |
| `<Space>gY` | 复制 Git browse URL |

</div>

### <span style="color:#61AFEF">Codex</span>

基于 `tarekasishm/codex.nvim`，依赖本机已安装的 `codex` CLI。

<div align="center">

| 按键 | 模式 | 操作 |
| --- | --- | --- |
| `gC` | Normal | 打开 Codex 终端 |
| `gX` | Visual | 将选区发送至 Codex |
| `gA` | Normal | 将当前文件加入上下文 |
| `gK` | Normal | Codex Chat |
| `gQ` | Normal | Codex Ask（在命令行输入提示） |
| `gI` | Normal | 中断当前 Codex 请求 |

</div>

### <span style="color:#98C379">PDF · 其他工具</span>

<div align="center">

| 按键 | 操作 |
| --- | --- |
| `gP` | 搜索并打开 PDF（pdfreader；SSH 环境下可回退至 pdftotext） |
| `<Space>ti` | 开关缩进线 |
| `<Space>tc` | 开关当前作用域高亮 |
| `<Space>l` | 打开 Lazy |
| `<Space>L` | LazyVim Changelog |

</div>

### <span style="color:#E5C07B">调试 DAP</span>

已启用 `dap.core` / `dap.nlua`。

<div align="center">

| 按键 | 操作 |
| --- | --- |
| `<Space>db` | 切换断点 |
| `<Space>dB` | 条件断点 |
| `<Space>dc` | 继续 / 启动 |
| `<Space>dC` | 运行到光标 |
| `<Space>di` | Step Into |
| `<Space>do` | Step Out |
| `<Space>dO` | Step Over |
| `<Space>dt` | 终止 |
| `<Space>dr` | REPL |
| `<Space>du` | DAP UI |
| `<Space>de` | Eval（Normal / Visual） |
| `<Space>dw` | Widgets |

</div>

### <span style="color:#56B6C2">测试 Neotest</span>

已启用 `test.core`。

<div align="center">

| 按键 | 操作 |
| --- | --- |
| `<Space>tt` | 运行当前文件测试 |
| `<Space>tT` | 运行全部测试 |
| `<Space>tr` | 运行最近一次测试 |
| `<Space>ts` | 测试摘要面板 |
| `<Space>to` | 显示输出 |
| `<Space>tS` | 停止 |
| `<Space>tw` | Watch |
| `<Space>td` | Debug 最近测试 |

</div>

### <span style="color:#E06C75">剪贴板 · Yanky</span>

<div align="center">

| 按键或动作 | 结果 |
| --- | --- |
| `y` / `yy` | 复制到默认寄存器（无系统 clipboard 时经 OSC 52 同步） |
| `"+y` / `"+yy` | 复制到系统剪贴板 |
| `"+p` / `"+P` | 从系统剪贴板粘贴 |
| `"*y` / `"*p` | X11 primary selection |
| `<Space>p` | Yank 历史 |
| `]y` / `[y` | 在 Yank 历史中前后切换 |
| 终端原生复制 / 粘贴 | 跨应用、远程与 iOS 场景均依赖终端原生操作 |

</div>

若本机存在 clipboard provider，则使用系统剪贴板；在 SSH 或无 provider 环境下，通过 OSC 52 将 yank 内容发送至终端（兼容 iTerm2、Kitty、WezTerm、Windows Terminal 及多数支持 OSC 52 的 iOS 终端）。从外部向 Neovim 粘贴时，请使用终端自身的粘贴功能。

### <span style="color:#C678DD">窗口 · 缓冲区 · 终端</span>

<div align="center">

| 按键 | 操作 |
| --- | --- |
| `<Ctrl-w>h/j/k/l` | 在窗口之间移动 |
| `<Ctrl-w>s` / `<Ctrl-w>v` | 水平 / 垂直分屏 |
| `<Ctrl-w>q` | 关闭当前窗口 |
| `]b` / `[b` | 下一个 / 上一个缓冲区 |
| `<Shift-h>` / `<Shift-l>` | 上一个 / 下一个缓冲区 |
| `<Space>ot` | 显示 / 隐藏内置底部终端 |
| `<Esc>`（终端模式） | 返回 Terminal-Normal 模式 |

</div>

### <span style="color:#61AFEF">Vim 原生（常用）</span>

<div align="center">

| 按键 | 操作 |
| --- | --- |
| `i` / `a` / `o` | 插入：光标处 / 后 / 下一行 |
| `v` / `V` / `<Ctrl-v>` | 字符 / 行 / 块选 |
| `d` / `dd` | 删除选区 / 当前行 |
| `p` / `P` | 粘贴到后 / 前 |
| `u` / `<Ctrl-r>` | 撤销 / 重做 |
| `.` | 重复上次修改 |
| `>` / `<` | 增减缩进（Visual 下保留选区） |
| `/` / `n` / `N` | 搜索、下一个、上一个 |
| `gg` / `G` | 文件头 / 尾 |
| `0` / `^` / `$` | 行首 / 首个非空 / 行尾 |
| `H` / `M` / `L` | 屏幕顶 / 中 / 底 |
| `zz` / `zt` / `zb` | 光标置中 / 顶 / 底 |

</div>

## <span style="color:#98C379">which-key 前缀</span>

常用分组：`<Space>f` 查找 · `<Space>s` 搜索与环绕 · `<Space>c` 代码 · `<Space>x` 诊断 · `<Space>o` 打开 · `<Space>g` Git · `<Space>d` 调试 · `<Space>t` 测试 / 缩进。

## <span style="color:#E5C07B">文件位置</span>

- `init.lua` — 入口
- `lua/config/options.lua` — 选项配置
- `lua/config/keymaps.lua` — 自定义快捷键（文件树、终端、保存等）
- `lua/plugins/` — 插件声明；Codex、PDF、Comment、Surround、Trouble 等快捷键主要定义于此
- `lazy-lock.json` — 插件版本锁定
