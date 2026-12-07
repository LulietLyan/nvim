# Neovim 配置

基于 LazyVim 16，沿用默认主题 Tokyo Night 和上游键位。启动页使用 ANSI Shadow 字体显示 `VSCODE`。

## 安装

需要 Neovim 0.11.3 或更高版本、Git、curl、C 编译器和 tree-sitter CLI 0.26.1 或更高版本。全文搜索使用 ripgrep，图标使用 Nerd Font 3。首次启动时，lazy.nvim 下载插件，Mason 安装语言工具，Tree-sitter 编译解析器。

将仓库克隆到 Neovim 配置目录。已有配置时先备份该目录。

```sh
git clone https://github.com/LulietLyan/nvim.git "${XDG_CONFIG_HOME:-$HOME/.config}/nvim"
nvim
```

## 使用

| 按键 | 操作 |
| --- | --- |
| `Space e` | 打开项目文件树 |
| `Space Space` | 查找项目文件 |
| `Space /` | 搜索项目文本 |
| `Ctrl-s` | 保存文件 |
| `Space cf` | 格式化当前文件或选区 |
| `Space ft` | 打开项目终端 |
| `Space sk` | 查询键位 |

`Space` 是 Leader 键。按下前缀后，which-key 会显示当前可用的操作。[LazyVim 键位表](https://www.lazyvim.org/keymaps)

## 插件

`lazyvim.json` 记录启用的 Extras，`lua/plugins/` 保存本地插件配置，`lazy-lock.json` 固定插件版本。使用 `:Lazy` 查看安装状态，`:LazyExtras` 管理可选扩展，`:Mason` 查看外部工具。

- 补全沿用 nvim-cmp Extra。默认引擎 blink.cmp 也已纳入锁文件，关闭 nvim-cmp Extra 后重启即可切换。
- `:Codex` 打开本机 Codex CLI，`:DiffviewOpen` 查看 Git 差异，`:ASToggle` 切换自动保存。
- 用 `:edit 文件.pdf` 打开 PDF。PDF 阅读需要 ImageMagick 和 Poppler。SSH 终端支持 OSC 52 时，普通 `y` 操作会同步到本地剪贴板。
- C 和 C++ 优先使用项目的 clang-format 配置，缺省时读取仓库内的 `clang-format-allman.yaml`。
