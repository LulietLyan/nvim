<div align="center">
  <img src="./image/line-neon.gif" width="100%" alt="neon divider" />
  <h1><span style="color:#61AFEF">▰ NeoVim</span> <span style="color:#C678DD">·</span> <span style="color:#98C379">键位手册</span></h1>
  <p>一套以原生 Vim 操作为核心、兼顾桌面与移动终端的 LazyVim 配置。</p>
  <p>
    <img src="https://img.shields.io/badge/Neovim-0.11%2B-57A143?style=flat-square&logo=neovim" alt="Neovim 0.11+" />
    <img src="https://img.shields.io/badge/clipboard-native%20%2B%20OSC52-61AFEF?style=flat-square" alt="native clipboard and OSC52" />
    <img src="https://img.shields.io/badge/which--key-enabled-C678DD?style=flat-square" alt="which-key enabled" />
  </p>
  <img src="./image/line-neon.gif" width="100%" alt="neon divider" />
</div>

## 使用方式

- `<Space>` 是 `<leader>`，所有自定义操作都从这个前缀开始。
- 配置保留 Vim 的 Normal、Insert、Visual、Command 和 Terminal 模式边界。
- 按下前缀后稍等片刻，`which-key.nvim` 会显示下一步可用命令。按 `<Space>wk` 可以随时查看完整菜单。
- 复制与粘贴使用 Vim 原生寄存器和终端自身的手势，避免编辑器抢占桌面、远程终端和 iOS 的组合键。

## 快捷键

### 自定义主菜单

| 按键 | 模式 | 操作 |
| --- | --- | --- |
| `<Space>e` | Normal | 打开或关闭文件树 |
| `<Space>ot` | Normal / Terminal | 打开或隐藏底部终端 |
| `<Space>os` | Normal | 保存当前文件 |
| `<Space>oq` | Normal | 关闭当前缓冲区 |
| `<Space>oQ` | Normal | 退出 Neovim |
| `<Space>on` | Normal | 新建空缓冲区 |
| `<Space>ff` | Normal | 查找文件 |
| `<Space>fg` | Normal | 全局搜索文本 |
| `<Space>fr` | Normal | 打开最近文件 |
| `<Space>fc` | Normal | 搜索并执行命令 |
| `<Space>wk` | Normal | 查看所有快捷键 |
| `<Space>wK` | Normal | 查看 `<leader>` 菜单 |

### Vim 原生编辑

| 按键 | 操作 |
| --- | --- |
| `i` / `a` / `o` | 在光标处、光标后、下一行进入插入模式 |
| `v` / `V` / `<Ctrl-v>` | 字符、行、块选择 |
| `y` / `yy` | 复制选择内容或当前行 |
| `d` / `dd` | 删除选择内容或当前行 |
| `p` / `P` | 在光标后或前粘贴 |
| `u` / `<Ctrl-r>` | 撤销 / 重做 |
| `.` | 重复上一次修改 |
| `gcc` / `gc` | 注释当前行或选中内容 |
| `>` / `<` | 增加或减少缩进，Visual 模式下保留选区 |
| `/` / `n` / `N` | 搜索、下一个、上一个匹配 |
| `gg` / `G` | 文件开头 / 文件结尾 |
| `0` / `^` / `$` | 行首、首个非空字符、行尾 |
| `H` / `M` / `L` | 屏幕顶部、中部、底部 |
| `zz` / `zt` / `zb` | 将光标置于屏幕中部、顶部、底部 |

### 系统剪贴板

| 按键或动作 | 结果 |
| --- | --- |
| `"+y` / `"+yy` | 复制选区或当前行到系统剪贴板 |
| `"+p` / `"+P` | 从系统剪贴板粘贴 |
| `"*y` / `"*p` | 使用 X11 primary selection |
| 终端原生复制 | 将 Neovim 内容带到其他应用 |
| 终端原生粘贴 | 将 Windows、macOS、iOS 或其他应用内容输入 Neovim |

本机存在系统 clipboard provider 时直接使用系统剪贴板。SSH 或无 provider 的终端会用 OSC 52 发送复制内容，支持 iTerm2、Kitty、WezTerm、Windows Terminal、iOS 终端等支持 OSC 52 的客户端。终端原生粘贴由客户端注入输入，适用于桌面、远程和移动终端。

### 窗口、缓冲区与终端

| 按键 | 操作 |
| --- | --- |
| `<Ctrl-w>h/j/k/l` | 在窗口之间移动 |
| `<Ctrl-w>s` / `<Ctrl-w>v` | 水平 / 垂直分割窗口 |
| `<Ctrl-w>q` | 关闭当前窗口 |
| `]b` / `[b` | 下一个 / 上一个缓冲区 |
| `<Space>ot` | 显示或隐藏内置终端 |
| `<Esc>`（终端模式） | 返回 Terminal 的 Normal 模式 |

### LSP 与诊断

| 按键 | 操作 |
| --- | --- |
| `gd` | 跳转到定义 |
| `gr` | 查看引用 |
| `gI` | 跳转到实现 |
| `K` | 查看悬浮文档 |
| `<Space>ca` | 代码操作 |
| `<Space>cr` | 重命名符号 |
| `<Space>cf` | 格式化当前文件 |
| `<Space>xx` | 打开或关闭诊断列表 |
| `<Space>xw` | 查看工作区诊断 |
| `<Space>xd` | 查看当前文件诊断 |
| `]d` / `[d` | 下一个 / 上一个诊断 |
| `]t` / `[t` | 下一个 / 上一个 TODO |

### 搜索、Git 与工具

| 按键 | 操作 |
| --- | --- |
| `<Space>sg` | 搜索当前项目字符串 |
| `<Space>ss` | 搜索文档符号 |
| `<Space>sw` | 搜索光标下单词 |
| `<Space>gb` | Git blame |
| `<Space>gd` | 查看 Git diff |
| `<Space>gf` | 查看当前文件 Git diff |
| `<Space>gg` | 打开 Lazygit（若已安装） |
| `<Space>mp` | Markdown 预览 |
| `gP` | 搜索并打开 PDF |
| `gC` | 打开 Codex 终端 |

## 提示窗口

`which-key.nvim` 会在 Normal、Visual、Operator-pending 和 Terminal 模式识别前缀。常用前缀包括 `<Space>f`（查找）、`<Space>s`（搜索与环绕）、`<Space>c`（代码）、`<Space>x`（诊断）和 `<Space>o`（打开与文件）。

## 文件位置

- `init.lua` 负责启动配置。
- `lua/config/options.lua` 保存编辑器选项。
- `lua/config/keymaps.lua` 保存少量自定义快捷键。
- `lua/plugins/` 保存插件声明与必要配置。
- `lazy-lock.json` 固定插件版本，联网后可由 lazy.nvim 安全检查更新。

<div align="center">
  <sub>Native Vim · Clear prompts · Portable clipboard</sub>
</div>
