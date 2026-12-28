<div align="center">
  <img src="./image/line-neon.gif" width="100%" alt="">
  <h1>Neovim 配置</h1>
</div>

<a name="daily"></a>

## 常用操作

依次按 <kbd>Space</kbd> <kbd>f</kbd> <kbd>f</kbd> 查找项目文件。空格是 Leader 键。表中的 <kbd>Space ff</kbd> 表示同一串按键。独立的大写字母要按 Shift，例如 <kbd>gI</kbd>。尖括号内的修饰键显式写出，<kbd>&lt;C-S&gt;</kbd> 即 Ctrl+s，<kbd>&lt;S-Tab&gt;</kbd> 即 Shift+Tab。<kbd>&lt;C-…&gt;</kbd> 表示 Ctrl 组合键，<kbd>&lt;M-…&gt;</kbd> 和 <kbd>&lt;A-…&gt;</kbd> 表示 Alt，<kbd>&lt;CR&gt;</kbd> 表示回车。

**模式**　N 普通 · X 可视 · S 选择 · O 操作符等待 · I 插入 · C 命令行 · T 终端。项目根目录由 LazyVim 识别，当前工作目录可用 <code>:pwd</code> 查看。

| 按键 | 模式 | 操作 |
| --- | --- | --- |
| <kbd>&lt;C-S&gt;</kbd> | N / X / S / I | 保存当前文件 |
| <kbd>gd</kbd> | N | 跳到符号定义（LSP） |
| <kbd>K</kbd> | N | 显示悬浮文档（LSP） |
| <kbd>Space /</kbd> | N | 在项目中搜索文本 |
| <kbd>Space ?</kbd> | N | 查看当前缓冲区的局部键位 |
| <kbd>Space cf</kbd> | N / X | 格式化当前文件或选区 |
| <kbd>Space e</kbd> | N | 打开项目文件树 |
| <kbd>Space ft</kbd> | N | 在项目根目录打开终端 |
| <kbd>Space sk</kbd> | N | 检索键位 |
| <kbd>Space Space</kbd> | N | 查找项目文件 |
| <kbd>Space xx</kbd> | N | 查看工作区诊断 |

<table>
<tr><th>编辑与导航</th><th>开发工具</th><th>专用界面</th></tr>
<tr><td><a href="#windows">窗口与标签页</a><br><a href="#buffers">缓冲区与会话</a><br><a href="#edit">编辑与文本对象</a><br><a href="#native">Vim 常用操作</a></td>
<td><a href="#diag">诊断与 TODO</a><br><a href="#debug">调试</a> · <a href="#tests">测试</a><br><a href="#completion">补全与片段</a><br><a href="#ui">界面与消息</a></td>
<td><a href="#pick">选择器与文件树</a><br><a href="#panels">启动页与插件面板</a><br><a href="#langs">文件类型与 REPL</a><br><a href="#tools">Codex、PDF、EPUB 与命令</a></td></tr>
</table>

<a name="files"></a>

## 文件与项目

文件树中的新建、复制、重命名和删除见下方「选择器与文件树」。

| 按键 | 模式 | 操作 |
| --- | --- | --- |
| <kbd>Space E</kbd>、<kbd>Space fE</kbd> | N | 打开当前目录的文件树 |
| <kbd>Space e</kbd>、<kbd>Space fe</kbd> | N | 打开项目文件树 |
| <kbd>Space fB</kbd> | N | 列出全部缓冲区，含未列出的条目 |
| <kbd>Space fb</kbd> | N | 查找已列出的缓冲区 |
| <kbd>Space fc</kbd> | N | 查找 Neovim 配置文件 |
| <kbd>Space fF</kbd> | N | 查找当前目录中的文件 |
| <kbd>Space fg</kbd> | N | 查找 Git 文件 |
| <kbd>Space fp</kbd> | N | 选择项目 |
| <kbd>Space fR</kbd> | N | 选择当前目录下最近打开的文件 |
| <kbd>Space fr</kbd> | N | 选择最近打开的文件 |
| <kbd>Space Space</kbd>、<kbd>Space ff</kbd> | N | 查找项目文件 |

<a name="search"></a>

## 搜索、替换与帮助

搜索文件内容需要 ripgrep。按前缀后稍候，which-key 会列出可继续输入的按键。在 which-key 提示窗内，按 <kbd>Ctrl-d</kbd> 或 <kbd>Ctrl-u</kbd> 向下或向上翻页。

| 按键 | 模式 | 操作 |
| --- | --- | --- |
| <kbd>Space /</kbd>、<kbd>Space sg</kbd> | N | 在项目中搜索文本 |
| <kbd>Space :</kbd>、<kbd>Space sc</kbd> | N | 查找并重用命令历史 |
| <kbd>Space ?</kbd> | N | 显示当前缓冲区的局部键位 |
| <kbd>Space s"</kbd> | N | 查看寄存器内容 |
| <kbd>Space s/</kbd> | N | 搜索历史记录 |
| <kbd>Space sa</kbd> | N | 查看自动命令 |
| <kbd>Space sB</kbd> | N | 搜索已打开的缓冲区 |
| <kbd>Space sb</kbd> | N | 搜索当前缓冲区各行 |
| <kbd>Space sC</kbd> | N | 查找 Ex 命令 |
| <kbd>Space sG</kbd> | N | 在当前目录搜索文本 |
| <kbd>Space sH</kbd> | N | 查看高亮组 |
| <kbd>Space sh</kbd> | N | 搜索 Neovim 帮助 |
| <kbd>Space si</kbd> | N | 查找图标 |
| <kbd>Space sj</kbd> | N | 查看跳转记录 |
| <kbd>Space sk</kbd> | N | 检索当前键位映射 |
| <kbd>Space sl</kbd> | N | 打开当前窗口的位置列表 |
| <kbd>Space sm</kbd> | N | 查看标记位置 |
| <kbd>Space sM</kbd> | N | 查找系统手册 |
| <kbd>Space sp</kbd> | N | 查找插件配置定义 |
| <kbd>Space sq</kbd> | N | 打开 Quickfix 快速修复列表 |
| <kbd>Space sR</kbd> | N | 恢复上一次选择器 |
| <kbd>Space sr</kbd> | N / X | 打开跨文件搜索与替换 |
| <kbd>Space su</kbd> | N | 浏览撤销树 |
| <kbd>Space sW</kbd> | N / X | 在当前目录搜索选区或光标下的词 |
| <kbd>Space sw</kbd> | N / X | 在项目中搜索选区或光标下的词 |
| <kbd>Space sz</kbd> | N | 查找 Chezmoi 管理的文件 |

<a name="windows"></a>

## 窗口、标签页与终端

从内置终端回到普通模式可依次按 <kbd>Ctrl-&#92;</kbd> <kbd>Ctrl-n</kbd>。

| 按键 | 模式 | 操作 |
| --- | --- | --- |
| <kbd>&lt;C-/&gt;</kbd>、<kbd>&lt;C-_&gt;</kbd> | N / T | 在项目根目录打开或切换终端 |
| <kbd>&lt;C-Down&gt;</kbd> | N | 减少窗口高度 |
| <kbd>&lt;C-H&gt;</kbd> | N | 切换到左侧窗口 |
| <kbd>&lt;C-J&gt;</kbd> | N | 切换到下方窗口 |
| <kbd>&lt;C-K&gt;</kbd> | N | 切换到上方窗口 |
| <kbd>&lt;C-L&gt;</kbd> | N | 切换到右侧窗口 |
| <kbd>&lt;C-Left&gt;</kbd> | N | 减少窗口宽度 |
| <kbd>&lt;C-Right&gt;</kbd> | N | 增加窗口宽度 |
| <kbd>&lt;C-Up&gt;</kbd> | N | 增加窗口高度 |
| <kbd>&lt;C-W&gt; Space</kbd> | N | 进入连续窗口操作模式 |
| <kbd>Space -</kbd> | N | 向下分屏 |
| <kbd>Space &lt;Tab&gt;&lt;Tab&gt;</kbd> | N | 新建标签页 |
| <kbd>Space &lt;Tab&gt;[</kbd> | N | 上一个标签页 |
| <kbd>Space &lt;Tab&gt;]</kbd> | N | 下一个标签页 |
| <kbd>Space &lt;Tab&gt;d</kbd> | N | 关闭当前标签页 |
| <kbd>Space &lt;Tab&gt;f</kbd> | N | 第一个标签页 |
| <kbd>Space &lt;Tab&gt;l</kbd> | N | 最后一个标签页 |
| <kbd>Space &lt;Tab&gt;o</kbd> | N | 关闭其他标签页 |
| <kbd>Space ft</kbd> | N | 在项目根目录打开或切换终端 |
| <kbd>Space fT</kbd> | N | 在当前工作目录打开终端 |
| <kbd>Space uz</kbd> | N | 切换专注模式 |
| <kbd>Space uZ</kbd>、<kbd>Space wm</kbd> | N | 切换当前窗口最大化 |
| <kbd>Space wd</kbd> | N | 关闭当前窗口 |
| <kbd>Space &#124;</kbd> | N | 向右分屏 |

Snacks 终端内的局部键位如下。

| 按键 | 模式 | 操作 |
| --- | --- | --- |
| <kbd>Esc Esc</kbd> | T | 连按两次进入普通模式 |
| <kbd>Ctrl-h / Ctrl-j / Ctrl-k / Ctrl-l</kbd> | T | 从终端分屏切到左、下、上、右侧窗口。浮动终端把按键交给终端程序 |
| <kbd>q</kbd> | N | 隐藏终端窗口，再次打开可继续使用同一进程 |
| <kbd>gf</kbd> | N | 在编辑器中打开终端光标下的文件 |

<a name="buffers"></a>

## 缓冲区与会话

缓冲区对应打开的文件，一个标签页可以包含多个窗口。

| 按键 | 模式 | 操作 |
| --- | --- | --- |
| <kbd>[B</kbd> | N | 将缓冲区标签前移 |
| <kbd>]B</kbd> | N | 将缓冲区标签后移 |
| <kbd>H</kbd>、<kbd>[b</kbd> | N | 上一个缓冲区 |
| <kbd>L</kbd>、<kbd>]b</kbd> | N | 下一个缓冲区 |
| <kbd>Space ,</kbd> | N | 查找已列出的缓冲区 |
| <kbd>Space &#96;</kbd>、<kbd>Space bb</kbd> | N | 切换到上次使用的缓冲区 |
| <kbd>Space bD</kbd> | N | 关闭当前缓冲区及窗口 |
| <kbd>Space bd</kbd> | N | 关闭当前缓冲区 |
| <kbd>Space bi</kbd> | N | 关闭所有未在窗口显示的缓冲区 |
| <kbd>Space bj</kbd> | N | 按屏幕上的字母选择缓冲区 |
| <kbd>Space bl</kbd> | N | 关闭左侧缓冲区 |
| <kbd>Space bo</kbd> | N | 关闭其他缓冲区 |
| <kbd>Space bP</kbd> | N | 关闭未固定的缓冲区 |
| <kbd>Space bp</kbd> | N | 固定或取消固定缓冲区 |
| <kbd>Space br</kbd> | N | 关闭右侧缓冲区 |
| <kbd>Space fn</kbd> | N | 新建空白缓冲区 |
| <kbd>Space qd</kbd> | N | 停止保存当前会话 |
| <kbd>Space ql</kbd> | N | 恢复最近一次会话 |
| <kbd>Space qq</kbd> | N | 退出所有窗口 |
| <kbd>Space qS</kbd> | N | 选择已保存的会话 |
| <kbd>Space qs</kbd> | N | 恢复当前目录的会话 |

<a name="edit"></a>

## 编辑、跳转与文本对象

<kbd>ysiw"</kbd> 给当前单词加双引号。<kbd>ds"</kbd> 删除外层双引号。<kbd>daf</kbd> 删除一个函数，<kbd>vif</kbd> 选择函数内部。Tree-sitter 对象取决于当前语言的解析器。

| 按键 | 模式 | 操作 |
| --- | --- | --- |
| <kbd>,</kbd> | N / X / O | 反向重复字符查找 |
| <kbd>;</kbd> | N / X / O | 同向重复字符查找 |
| <kbd>&lt;</kbd> | X | 减少缩进并保留选区 |
| <kbd>&lt;C-A&gt;</kbd> | N / X / S | 增加数字或轮换到下一个枚举值 |
| <kbd>&lt;C-B&gt;</kbd> | N / S / I | 向后滚动 Noice 文档浮窗 |
| <kbd>&lt;C-F&gt;</kbd> | N / S / I | 向前滚动 Noice 文档浮窗 |
| <kbd>&lt;C-G&gt;S</kbd> | I | 在光标处插入分行的包围符 |
| <kbd>&lt;C-G&gt;s</kbd> | I | 在光标处插入包围符 |
| <kbd>&lt;C-S&gt;</kbd> | N / X / S / I | 保存当前文件 |
| <kbd>&lt;C-S&gt;</kbd> | C | 在命令行切换 Flash 搜索 |
| <kbd>&lt;C-Space&gt;</kbd> | N / X / O | 按语法节点逐步扩大选择 |
| <kbd>&lt;C-X&gt;</kbd> | N / X / S | 减少数字或轮换到上一个枚举值 |
| <kbd>&lt;Down&gt;</kbd>、<kbd>j</kbd> | N / X | 向下 |
| <kbd>&lt;Esc&gt;</kbd> | N / S / I | 退出并清除搜索高亮 |
| <kbd>&lt;M-j&gt;</kbd> | N / X / S / I | 下移当前行或选中行 |
| <kbd>&lt;M-k&gt;</kbd> | N / X / S / I | 上移当前行或选中行 |
| <kbd>&lt;M-n&gt;</kbd> | N | 跳到下一个引用 |
| <kbd>&lt;M-p&gt;</kbd> | N | 跳到上一个引用 |
| <kbd>&lt;P</kbd> | N | 向前粘贴并减少缩进 |
| <kbd>&lt;p</kbd> | N | 向后粘贴并减少缩进 |
| <kbd>&lt;S-CR&gt;</kbd> | C | 把当前命令的输出转到 Noice 浮窗 |
| <kbd>&lt;Up&gt;</kbd>、<kbd>k</kbd> | N / X | 向上 |
| <kbd>=P</kbd> | N | 向前粘贴并按缩进表达式排版 |
| <kbd>=p</kbd> | N | 向后粘贴并按缩进表达式排版 |
| <kbd>&gt;</kbd> | X | 增加缩进并保留选区 |
| <kbd>&gt;P</kbd> | N | 向前粘贴并增加缩进 |
| <kbd>&gt;p</kbd> | N | 向后粘贴并增加缩进 |
| <kbd>[ Space</kbd> | N | 在上方插入空行 |
| <kbd>[[</kbd> | N | 上一个引用 |
| <kbd>[A</kbd> | N / X / O | 上一个参数终点（Tree-sitter） |
| <kbd>[a</kbd> | N / X / O | 上一个参数起点（Tree-sitter） |
| <kbd>[C</kbd> | N / X / O | 上一个类终点（Tree-sitter） |
| <kbd>[c</kbd> | N / X / O | 上一个类起点（Tree-sitter） |
| <kbd>[F</kbd> | N / X / O | 上一个函数终点（Tree-sitter） |
| <kbd>[f</kbd> | N / X / O | 上一个函数起点（Tree-sitter） |
| <kbd>[i</kbd> | N / X / O | 跳到当前作用域顶部 |
| <kbd>[P</kbd>、<kbd>[p</kbd> | N | 在当前行之前按缩进粘贴 |
| <kbd>[y</kbd> | N | 向前轮换复制历史中的粘贴内容 |
| <kbd>] Space</kbd> | N | 在下方插入空行 |
| <kbd>]]</kbd> | N | 下一个引用 |
| <kbd>]A</kbd> | N / X / O | 下一个参数终点（Tree-sitter） |
| <kbd>]a</kbd> | N / X / O | 下一个参数起点（Tree-sitter） |
| <kbd>]C</kbd> | N / X / O | 下一个类终点（Tree-sitter） |
| <kbd>]c</kbd> | N / X / O | 下一个类起点（Tree-sitter） |
| <kbd>]F</kbd> | N / X / O | 下一个函数终点（Tree-sitter） |
| <kbd>]f</kbd> | N / X / O | 下一个函数起点（Tree-sitter） |
| <kbd>]i</kbd> | N / X / O | 跳到当前作用域底部 |
| <kbd>]P</kbd>、<kbd>]p</kbd> | N | 在当前行之后按缩进粘贴 |
| <kbd>]y</kbd> | N | 向后轮换复制历史中的粘贴内容 |
| <kbd>a</kbd> | X / O | 选择对象及边界 |
| <kbd>ai</kbd> | X / O | 选择整个缩进作用域，含边界 |
| <kbd>al</kbd> | X / O | 选择上一个对象及边界 |
| <kbd>an</kbd> | X / O | 选择下一个对象及边界 |
| <kbd>cS</kbd> | N | 更换包围符并另起行 |
| <kbd>cs</kbd> | N | 更换包围符，如 cs"' 将双引号改成单引号 |
| <kbd>ds</kbd> | N | 删除包围符，如 ds" 删除外层双引号 |
| <kbd>f{字符}</kbd> | N / X / O | 移到右侧指定字符 |
| <kbd>F{字符}</kbd> | N / X / O | 移到左侧指定字符 |
| <kbd>g&lt;C-A&gt;</kbd> | N / X | 增加数字或轮换到下一个枚举值 |
| <kbd>g&lt;C-X&gt;</kbd> | N / X | 减少数字或轮换到上一个枚举值 |
| <kbd>g[</kbd> | N / X / O | 跳到文本对象的左边界 |
| <kbd>g]</kbd> | N / X / O | 跳到文本对象的右边界 |
| <kbd>gc</kbd> | N / X | 注释或取消注释指定范围 |
| <kbd>gc</kbd> | O | 选择相邻注释块 |
| <kbd>gcc</kbd> | N | 注释或取消注释当前行 |
| <kbd>gcO</kbd> | N | 在上一行插入注释 |
| <kbd>gco</kbd> | N | 在下一行插入注释 |
| <kbd>gp</kbd> | N / X | 粘贴并将光标置于插入内容之后 |
| <kbd>gP</kbd> | N / X | 向前粘贴并将光标置于插入内容之后 |
| <kbd>gx</kbd> | N / X | 使用系统应用打开光标下的路径或链接 |
| <kbd>i</kbd> | X / O | 选择对象内部 |
| <kbd>ii</kbd> | X / O | 选择缩进作用域内部 |
| <kbd>il</kbd> | X / O | 选择上一个对象内部 |
| <kbd>in</kbd> | X / O | 选择下一个对象内部 |
| <kbd>N</kbd> | N / X / O | 跳到上方的搜索匹配 |
| <kbd>n</kbd> | N / X / O | 跳到下方的搜索匹配 |
| <kbd>P</kbd> | N / X | 在光标前粘贴 |
| <kbd>p</kbd> | N / X | 在光标后粘贴 |
| <kbd>R</kbd> | X / O | 用 Flash 跨语法节点搜索 |
| <kbd>r</kbd> | O | 将待执行的操作应用到 Flash 选中的远处位置 |
| <kbd>S</kbd> | N / X / O | 用 Flash 标签选取语法节点 |
| <kbd>s</kbd> | N / X / O | 输入字符后按标签跳转 |
| <kbd>t{字符}</kbd> | N / X / O | 移到右侧指定字符之前 |
| <kbd>T{字符}</kbd> | N / X / O | 移到左侧指定字符之后 |
| <kbd>y</kbd> | N / X | 复制指定范围或选区 |
| <kbd>yS</kbd> | N | 包围指定范围，分行放置包围符 |
| <kbd>ys</kbd> | N | 包围指定范围，如 ysiw" 给单词加双引号 |
| <kbd>ySS</kbd> | N | 包围整行，分行放置包围符 |
| <kbd>yss</kbd> | N | 包围整行 |

### 文本对象的组合

在可视或操作符等待模式中，先按 <kbd>i</kbd> 选内部，或按 <kbd>a</kbd> 连边界一起选，再输入对象。例如 <kbd>ci"</kbd> 修改引号里的文字，<kbd>daa</kbd> 删除一个参数。

| 对象键 | 范围 |
| --- | --- |
| <kbd>w / W</kbd> | 单词 / 以空白分隔的词 |
| <kbd>s / p</kbd> | 句子 / 段落 |
| <kbd>( / [ / { / &lt;</kbd> | 对应括号内的区域 |
| <kbd>" / ' / &#96;</kbd> | 对应引号内的区域 |
| <kbd>) / ] / } / &gt;</kbd> | 对应括号区域，内部对象保留紧贴括号的空白 |
| <kbd>b / q</kbd> | 最近的成对括号 / 最近的成对引号 |
| <kbd>Space / _</kbd> | 以空白 / 下划线为界的区域 |
| <kbd>?</kbd> | 提示输入左右分隔模式，自定义一个对象 |
| <kbd>a</kbd> | 参数 |
| <kbd>f / c / o</kbd> | 函数 / 类 / 代码块、条件或循环 |
| <kbd>t</kbd> | HTML 或 XML 标签 |
| <kbd>d / e</kbd> | 连续数字 / 驼峰或其他大小写分词片段 |
| <kbd>g</kbd> | 整个缓冲区 |
| <kbd>u / U</kbd> | 函数调用 / 函数调用，按不含点号的名称匹配 |

<a name="lsp"></a>

## 代码、格式化与 LSP

LSP 键在语言服务器连接并声明相应能力后生效。TypeScript 的 vtsls 会将 <kbd>gD</kbd> 用于跳到源码定义。Go 使用 PATH 中的 gopls，Lua、Python、C/C++、TypeScript 等由 Mason 安装语言服务器；<kbd>gd</kbd> 跳转到定义，<kbd>gI</kbd> 或 <kbd>gri</kbd> 跳转到实现。

| 按键 | 模式 | 操作 |
| --- | --- | --- |
| <kbd>&lt;a-n&gt;</kbd>、<kbd>]]</kbd> | N | 下一个引用 |
| <kbd>&lt;a-p&gt;</kbd>、<kbd>[[</kbd> | N | 上一个引用 |
| <kbd>&lt;c-k&gt;</kbd> | I | 显示函数签名 |
| <kbd>gai</kbd> | N | 查看谁调用了当前函数 |
| <kbd>gao</kbd> | N | 查看当前函数调用了谁 |
| <kbd>gd</kbd> | N | 跳到符号定义 |
| <kbd>gD</kbd> | N | 跳到声明 |
| <kbd>gD</kbd> | N | 跳到原始源码定义（vtsls） |
| <kbd>gI</kbd> | N | 跳到实现 |
| <kbd>gK</kbd> | N | 显示函数签名 |
| <kbd>gr</kbd> | N | 查找符号引用 |
| <kbd>gR</kbd> | N | 查找引用当前文件的位置（vtsls） |
| <kbd>gy</kbd> | N | 跳到类型定义 |
| <kbd>K</kbd> | N | 显示悬浮文档 |
| <kbd>Space ca</kbd> | N / X | 对光标或选区执行代码操作 |
| <kbd>Space cA</kbd> | N | 查看当前文件可用的源代码操作 |
| <kbd>Space cc</kbd> | N / X | 执行 CodeLens 操作 |
| <kbd>Space cC</kbd> | N | 刷新并显示 CodeLens |
| <kbd>Space cD</kbd> | N | 修复服务器可自动修复的问题（vtsls） |
| <kbd>Space cf</kbd> | N / X | 格式化当前文件或选区 |
| <kbd>Space cF</kbd> | N / X | 格式化当前文档中嵌入的语言片段 |
| <kbd>Space ch</kbd> | N | 切换 C/C++ 源文件和头文件（clangd） |
| <kbd>Space cl</kbd> | N | 查看连接到缓冲区的语言服务器 |
| <kbd>Space cm</kbd> | N | 管理语言服务器、格式化器和调试工具 |
| <kbd>Space cM</kbd> | N | 补全缺失的导入（vtsls） |
| <kbd>Space co</kbd> | N | 整理导入 |
| <kbd>Space cR</kbd> | N | 重命名文件并通知语言服务器 |
| <kbd>Space cr</kbd> | N | 预览并重命名符号 |
| <kbd>Space cS</kbd> | N | 在 Trouble 中查看 LSP 引用、定义等位置 |
| <kbd>Space cs</kbd> | N | 打开或关闭符号大纲 |
| <kbd>Space cV</kbd> | N | 选择工作区 TypeScript 版本（vtsls） |
| <kbd>Space ss</kbd> | N | 搜索当前文档符号 |
| <kbd>Space sS</kbd> | N | 搜索工作区符号 |

Neovim 还提供以下 LSP 键位，普通模式和可视模式见表。Markdown 缓冲区也可用 <kbd>gO</kbd> 查看标题大纲。

| 按键 | 模式 | 操作 |
| --- | --- | --- |
| <kbd>grn</kbd> | N | 重命名光标处的符号 |
| <kbd>gra</kbd> | N / X | 查看并执行代码操作 |
| <kbd>grr / gri / grt</kbd> | N | 查找符号引用 / 实现 / 类型定义 |
| <kbd>gO</kbd> | N | 列出当前文档的符号 |

<a name="git"></a>

## Git 与变更块

Lazygit 需要服务器上的 lazygit 命令，GitHub 议题和拉取请求使用已登录的 gh。

| 按键 | 模式 | 操作 |
| --- | --- | --- |
| <kbd>[h</kbd> | N | 上一个变更块 |
| <kbd>[H</kbd> | N | 第一个变更块 |
| <kbd>]h</kbd> | N | 下一个变更块 |
| <kbd>]H</kbd> | N | 最后一个变更块 |
| <kbd>ih</kbd> | X / O | 选取当前 Git 变更块 |
| <kbd>Space gB</kbd> | N / X | 在浏览器打开当前文件或选中行 |
| <kbd>Space gb</kbd> | N | 查看当前行最后一次修改 |
| <kbd>Space gD</kbd> | N | 查看相对远端 origin 的差异 |
| <kbd>Space gd</kbd> | N | 按变更块浏览差异 |
| <kbd>Space gf</kbd> | N | 查看当前文件的提交记录 |
| <kbd>Space gG</kbd> | N | 在当前工作目录打开 Lazygit |
| <kbd>Space gg</kbd> | N | 在项目根目录打开 Lazygit |
| <kbd>Space ghb</kbd> | N | 查看当前行完整 blame |
| <kbd>Space ghB</kbd> | N | 显示当前文件的 blame |
| <kbd>Space ghd</kbd> | N | 与索引比较 |
| <kbd>Space ghD</kbd> | N | 与上一个提交比较 |
| <kbd>Space ghp</kbd> | N | 行内预览变更块 |
| <kbd>Space ghr</kbd> | N / X | 还原变更块或选中行 |
| <kbd>Space ghR</kbd> | N | 还原当前缓冲区的未暂存改动 |
| <kbd>Space ghs</kbd> | N / X | 暂存或取消暂存变更块 |
| <kbd>Space ghS</kbd> | N | 暂存当前文件 |
| <kbd>Space ghu</kbd> | N | 撤销上次暂存的变更块 |
| <kbd>Space gI</kbd> | N | 查看全部 GitHub 议题 |
| <kbd>Space gi</kbd> | N | 查看未关闭的 GitHub 议题 |
| <kbd>Space gl</kbd> | N | 查看项目提交记录 |
| <kbd>Space gL</kbd> | N | 查看当前工作目录的提交记录 |
| <kbd>Space gP</kbd> | N | 查看全部 GitHub 拉取请求 |
| <kbd>Space gp</kbd> | N | 查看未关闭的 GitHub 拉取请求 |
| <kbd>Space gS</kbd> | N | 查看 Git 暂存栈（stash） |
| <kbd>Space gs</kbd> | N | 列出工作区变更 |
| <kbd>Space gY</kbd> | N / X | 复制当前文件或选中行的远端链接 |

<a name="diag"></a>

## 诊断、Trouble 与 TODO

<kbd>Space xx</kbd> 打开工作区诊断。<kbd>Space xX</kbd> 只看当前缓冲区。

| 按键 | 模式 | 操作 |
| --- | --- | --- |
| <kbd>&lt;C-W&gt;&lt;C-D&gt;</kbd>、<kbd>&lt;C-W&gt;d</kbd> | N | 显示光标处的诊断 |
| <kbd>[D</kbd> | N | 跳到文件中第一处诊断 |
| <kbd>[d</kbd> | N | 上一个诊断 |
| <kbd>[e</kbd> | N | 上一个错误 |
| <kbd>[q</kbd> | N | 上一个 Trouble 或 Quickfix 条目 |
| <kbd>[t</kbd> | N | 上一个 TODO 注释 |
| <kbd>[w</kbd> | N | 上一个警告 |
| <kbd>]D</kbd> | N | 跳到文件中最后一处诊断 |
| <kbd>]d</kbd> | N | 下一个诊断 |
| <kbd>]e</kbd> | N | 下一个错误 |
| <kbd>]q</kbd> | N | 下一个 Trouble 或 Quickfix 条目 |
| <kbd>]t</kbd> | N | 下一个 TODO 注释 |
| <kbd>]w</kbd> | N | 下一个警告 |
| <kbd>Space cd</kbd> | N | 查看当前行诊断详情 |
| <kbd>Space sD</kbd> | N | 搜索当前缓冲区诊断 |
| <kbd>Space sd</kbd> | N | 搜索工作区诊断 |
| <kbd>Space st</kbd> | N | 搜索 TODO 注释 |
| <kbd>Space sT</kbd> | N | 只搜索 TODO、FIX、FIXME |
| <kbd>Space xl</kbd> | N | 打开当前窗口的位置列表 |
| <kbd>Space xL</kbd> | N | 在 Trouble 中查看位置列表 |
| <kbd>Space xq</kbd> | N | 打开 Quickfix 快速修复列表 |
| <kbd>Space xQ</kbd> | N | 在 Trouble 中查看 Quickfix |
| <kbd>Space xt</kbd> | N | 在 Trouble 中列出 TODO 注释 |
| <kbd>Space xT</kbd> | N | 在 Trouble 中列出 TODO、FIX、FIXME |
| <kbd>Space xX</kbd> | N | 在 Trouble 中查看当前缓冲区诊断 |
| <kbd>Space xx</kbd> | N | 在 Trouble 中查看工作区诊断 |

<a name="debug"></a>

## 调试 · DAP

断点设在当前行。启动调试需要项目对应的调试适配器和启动配置。

| 按键 | 模式 | 操作 |
| --- | --- | --- |
| <kbd>Space da</kbd> | N | 输入参数后运行调试 |
| <kbd>Space db</kbd> | N | 设置或移除断点 |
| <kbd>Space dB</kbd> | N | 设置条件断点 |
| <kbd>Space dC</kbd> | N | 运行到光标所在行 |
| <kbd>Space dc</kbd> | N | 开始或继续调试 |
| <kbd>Space de</kbd> | N / X | 求值光标下的表达式或选区 |
| <kbd>Space dg</kbd> | N | 移动执行位置到选定行，跳过中间指令 |
| <kbd>Space di</kbd> | N | 单步进入函数 |
| <kbd>Space dj</kbd> | N | 下移调用栈帧 |
| <kbd>Space dk</kbd> | N | 上移调用栈帧 |
| <kbd>Space dl</kbd> | N | 重跑上次调试配置 |
| <kbd>Space dO</kbd> | N | 单步跨过函数 |
| <kbd>Space do</kbd> | N | 运行到当前函数返回 |
| <kbd>Space dP</kbd> | N | 暂停执行 |
| <kbd>Space dr</kbd> | N | 切换调试交互控制台 |
| <kbd>Space ds</kbd> | N | 查看或选择调试会话 |
| <kbd>Space dt</kbd> | N | 结束调试会话 |
| <kbd>Space du</kbd> | N | 切换调试面板 |
| <kbd>Space dw</kbd> | N | 查看当前调试作用域 |

<a name="tests"></a>

## 测试 · Neotest

运行测试需要对应语言的 Neotest 适配器。

| 按键 | 模式 | 操作 |
| --- | --- | --- |
| <kbd>Space ta</kbd> | N | 连接到正在运行的测试 |
| <kbd>Space td</kbd> | N | 调试光标附近的测试 |
| <kbd>Space tl</kbd> | N | 重跑上次测试 |
| <kbd>Space tO</kbd> | N | 切换测试输出面板 |
| <kbd>Space to</kbd> | N | 显示测试输出 |
| <kbd>Space tr</kbd> | N | 运行离光标最近的测试 |
| <kbd>Space tS</kbd> | N | 停止运行中的测试 |
| <kbd>Space ts</kbd> | N | 切换测试树 |
| <kbd>Space tT</kbd> | N | 运行项目中的测试文件 |
| <kbd>Space tt</kbd> | N | 运行当前文件的测试 |
| <kbd>Space tw</kbd> | N | 切换测试监视 |

<a name="ui"></a>

## 界面、消息与开关

界面开关以 <kbd>Space u</kbd> 为前缀。

| 按键 | 模式 | 操作 |
| --- | --- | --- |
| <kbd>Space .</kbd> | N | 打开或关闭临时缓冲区 |
| <kbd>Space dph</kbd> | N | 切换性能分析高亮 |
| <kbd>Space dpp</kbd> | N | 启动或停止性能分析 |
| <kbd>Space dps</kbd> | N | 打开性能分析临时缓冲区 |
| <kbd>Space K</kbd> | N | 用 keywordprg 查询光标下的词 |
| <kbd>Space L</kbd> | N | 查看 LazyVim 更新记录 |
| <kbd>Space l</kbd> | N | 打开插件管理器 |
| <kbd>Space n</kbd> | N | 查看通知历史 |
| <kbd>Space p</kbd> | N / X | 打开复制历史，选择条目粘贴 |
| <kbd>Space S</kbd> | N | 选择临时缓冲区 |
| <kbd>Space sna</kbd> | N | 查看全部 Noice 消息 |
| <kbd>Space snd</kbd> | N | 清除当前 Noice 通知 |
| <kbd>Space snh</kbd> | N | 打开 Noice 消息历史 |
| <kbd>Space snl</kbd> | N | 查看最后一条 Noice 消息 |
| <kbd>Space snt</kbd> | N | 用选择器检索 Noice 消息 |
| <kbd>Space ua</kbd> | N | 切换窗口和光标动画 |
| <kbd>Space uA</kbd> | N | 显示或隐藏顶部标签栏 |
| <kbd>Space ub</kbd> | N | 切换深色和浅色背景 |
| <kbd>Space uc</kbd> | N | 切换标记字符隐藏级别 |
| <kbd>Space uC</kbd> | N | 预览或切换配色 |
| <kbd>Space uD</kbd> | N | 切换非活动区域淡化 |
| <kbd>Space ud</kbd> | N | 切换诊断信息显示 |
| <kbd>Space uF</kbd> | N | 切换当前缓冲区的自动格式化 |
| <kbd>Space uf</kbd> | N | 切换全局自动格式化 |
| <kbd>Space uG</kbd> | N | 切换行号旁的 Git 变更标记 |
| <kbd>Space ug</kbd> | N | 切换缩进参考线 |
| <kbd>Space uh</kbd> | N | 切换 LSP 内联提示 |
| <kbd>Space uI</kbd> | N | 查看当前文件的语法树 |
| <kbd>Space ui</kbd> | N | 查看光标处的高亮组和语法信息 |
| <kbd>Space ul</kbd> | N | 切换行号 |
| <kbd>Space uL</kbd> | N | 切换相对行号 |
| <kbd>Space um</kbd> | N | 切换 Markdown 渲染 |
| <kbd>Space un</kbd> | N | 清除通知 |
| <kbd>Space up</kbd> | N | 切换自动括号配对 |
| <kbd>Space ur</kbd> | N | 重绘界面、清除搜索高亮并刷新差异 |
| <kbd>Space uS</kbd> | N | 切换平滑滚动 |
| <kbd>Space us</kbd> | N | 切换拼写检查 |
| <kbd>Space uT</kbd> | N | 切换 Tree-sitter 语法高亮 |
| <kbd>Space uw</kbd> | N | 切换长行折行显示 |
| <kbd>Space ux</kbd> | N | 切换同名引用高亮 |

<a name="completion"></a>

## 插入模式 · 补全与片段

本配置使用 nvim-cmp。候选菜单、文档浮窗和片段各自接管对应按键。没有可接受的建议或可跳转的片段时，<kbd>Tab</kbd> 仍可缩进。在活动片段内，选择模式的 <kbd>Tab</kbd> 跳到下一个占位符。

| 按键 | 模式 | 操作 |
| --- | --- | --- |
| <kbd>&lt;BS&gt;</kbd> | I | 在空括号对中删除配对字符 |
| <kbd>&lt;C-b&gt;</kbd> | I | 向上滚动补全文档 |
| <kbd>&lt;C-CR&gt;</kbd> | I | 取消补全并执行原回车行为 |
| <kbd>&lt;C-e&gt;</kbd> | I | 取消补全 |
| <kbd>&lt;C-f&gt;</kbd> | I | 向下滚动补全文档 |
| <kbd>&lt;C-n&gt;</kbd> | I | 选择并插入下一个候选 |
| <kbd>&lt;C-p&gt;</kbd> | I | 选择并插入上一个候选 |
| <kbd>&lt;C-Space&gt;</kbd> | I | 打开补全菜单 |
| <kbd>&lt;C-y&gt;</kbd>、<kbd>&lt;CR&gt;</kbd> | I | 确认候选，可自动选择首项 |
| <kbd>&lt;CR&gt;</kbd> | I | 在成对括号间换行，补全菜单打开时用于确认候选 |
| <kbd>&lt;Down&gt;</kbd> | I | 选择下一个候选 |
| <kbd>&lt;S-CR&gt;</kbd> | I | 以替换模式确认候选 |
| <kbd>&lt;S-Tab&gt;</kbd> | S / I | 返回上一个片段占位符 |
| <kbd>&lt;Tab&gt;</kbd> | I | 前进到下一个片段占位符，或接受可用 AI 建议 |
| <kbd>&lt;Up&gt;</kbd> | I | 选择上一个候选 |

mini.pairs 在插入模式和命令行模式中补齐括号和引号。输入 <kbd>(</kbd>、<kbd>[</kbd> 或 <kbd>{</kbd> 会插入对应的闭括号。闭括号已在光标右侧时，输入它即可越过。双引号、单引号与反引号使用同一按键完成配对或越过。

<a name="native"></a>

## Vim 常用操作

| 按键 | 模式 | 操作 |
| --- | --- | --- |
| <kbd>"*y / "*p</kbd> | N / X | 使用主选择寄存器复制或粘贴 |
| <kbd>"+y / "+p</kbd> | N / X | 使用系统剪贴板寄存器复制或粘贴 |
| <kbd>% / g%</kbd> | N / X / O | 向前或向后跳到配对标记 |
| <kbd>.</kbd> | N | 重复上次修改 |
| <kbd>/ / ?</kbd> | N | 向前或向后搜索 |
| <kbd>0 / ^ / $</kbd> | N / X / O | 行首、首个非空字符或行尾 |
| <kbd>&lt;C-o&gt; / &lt;C-i&gt;</kbd> | N | 沿跳转记录返回或前进 |
| <kbd>&lt;C-w&gt;h / j / k / l</kbd> | N | 按 Ctrl-w 后按 h、j、k、l，切换到左、下、上、右侧窗口 |
| <kbd>&lt;C-w&gt;s / &lt;C-w&gt;v / &lt;C-w&gt;q</kbd> | N | 水平分屏、垂直分屏或关闭窗口 |
| <kbd>d / dd</kbd> | N | 删除指定范围或当前行 |
| <kbd>M</kbd> | N | 光标移到屏幕中间一行。普通模式的 H 和 L 用于切换缓冲区 |
| <kbd>gg / G</kbd> | N / X / O | 文件首行或末行 |
| <kbd>i / a / o</kbd> | N | 在光标前、光标后或下一行开始插入 |
| <kbd>u / &lt;C-r&gt;</kbd> | N | 撤销或重做 |
| <kbd>v / V / &lt;C-v&gt;</kbd> | N | 字符、整行或矩形选择 |
| <kbd>w / b / e</kbd> | N / X / O | 下一词首、上一词首或当前词尾 |
| <kbd>yy</kbd> | N | 复制当前行 |
| <kbd>zz / zt / zb</kbd> | N | 把当前行移到屏幕中间、顶部或底部 |

可用 <code>:help index</code> 查询 Neovim 内置命令。通过 SSH 登录时，普通 yank 与 <kbd>"+y</kbd>、<kbd>"*y</kbd> 都会通过 OSC 52 同步到**本地登录终端所在机器**（Windows 或 macOS）的系统剪贴板，而不是远程服务器的剪贴板。Windows Terminal、iTerm2、WezTerm、Kitty 等终端支持 OSC 52；在服务器的 tmux 中使用时，需在 tmux 中启用 <code>set -g allow-passthrough on</code>。

<a name="pick"></a>

## 选择器与文件树

<p><a href="#snacks-input">Snacks 搜索框</a> · <a href="#snacks-tree">Snacks 文件树</a> · <a href="#telescope">Telescope</a></p>

打开文件树后按 <kbd>a</kbd> 新建、<kbd>r</kbd> 重命名、<kbd>d</kbd> 删除。搜索框使用插入模式，结果列表通常使用普通模式。

<a name="snacks-input"></a>

### Snacks 搜索框

| 按键 | 模式 | 操作 |
| --- | --- | --- |
| <kbd>/</kbd> | N | 切换输入框与结果列表的焦点 |
| <kbd>&lt;C-A&gt;</kbd> | N / I | 切换全部选择 |
| <kbd>&lt;C-B&gt;</kbd> | N / I | 向上滚动预览 |
| <kbd>&lt;C-C&gt;</kbd> | I | 关闭选择器 |
| <kbd>&lt;C-D&gt;</kbd> | N / I | 向下滚动列表 |
| <kbd>&lt;C-Down&gt;</kbd> | N / I | 下一条输入历史 |
| <kbd>&lt;C-F&gt;</kbd> | N / I | 向下滚动预览 |
| <kbd>&lt;C-G&gt;</kbd> | N / I | 切换实时搜索 |
| <kbd>&lt;C-J&gt;</kbd>、<kbd>&lt;C-N&gt;</kbd>、<kbd>&lt;Down&gt;</kbd> | N / I | 下一项 |
| <kbd>&lt;C-K&gt;</kbd>、<kbd>&lt;C-P&gt;</kbd>、<kbd>&lt;Up&gt;</kbd> | N / I | 上一项 |
| <kbd>&lt;C-Q&gt;</kbd> | N / I | 将结果送入 Quickfix |
| <kbd>&lt;C-R&gt;#</kbd> | I | 插入交替缓冲区文件名 |
| <kbd>&lt;C-R&gt;%</kbd> | I | 插入当前文件名 |
| <kbd>&lt;C-R&gt;&lt;C-A&gt;</kbd> | I | 插入光标下以空白分隔的词 |
| <kbd>&lt;C-R&gt;&lt;C-F&gt;</kbd> | I | 插入光标下的文件名 |
| <kbd>&lt;C-R&gt;&lt;C-L&gt;</kbd> | I | 插入当前行 |
| <kbd>&lt;C-R&gt;&lt;C-P&gt;</kbd> | I | 插入完整文件路径 |
| <kbd>&lt;C-R&gt;&lt;C-W&gt;</kbd> | I | 插入光标下的单词 |
| <kbd>&lt;C-S&gt;</kbd> | N / I | 在水平分屏打开 |
| <kbd>&lt;C-T&gt;</kbd> | N / I | 在新标签页打开 |
| <kbd>&lt;C-U&gt;</kbd> | N / I | 向上滚动列表 |
| <kbd>&lt;C-Up&gt;</kbd> | N / I | 上一条输入历史 |
| <kbd>&lt;C-V&gt;</kbd> | N / I | 在垂直分屏打开 |
| <kbd>&lt;C-W&gt;</kbd> | I | 删除输入框中前一个词 |
| <kbd>&lt;C-W&gt;H</kbd> | N | 将选择器布局移到左侧 |
| <kbd>&lt;C-W&gt;J</kbd> | N | 将选择器布局移到底部 |
| <kbd>&lt;C-W&gt;K</kbd> | N | 将选择器布局移到顶部 |
| <kbd>&lt;C-W&gt;L</kbd> | N | 将选择器布局移到右侧 |
| <kbd>&lt;CR&gt;</kbd> | N / I | 打开或确认选中项 |
| <kbd>&lt;Esc&gt;</kbd>、<kbd>q</kbd> | N | 关闭选择器 |
| <kbd>&lt;M-c&gt;</kbd> | N / I | 在项目根目录与当前目录之间切换 |
| <kbd>&lt;M-d&gt;</kbd> | N / I | 检查当前条目 |
| <kbd>&lt;M-f&gt;</kbd> | N / I | 切换跟随符号链接 |
| <kbd>&lt;M-h&gt;</kbd> | N / I | 显示或隐藏点文件 |
| <kbd>&lt;M-i&gt;</kbd> | N / I | 显示或隐藏被忽略的文件 |
| <kbd>&lt;M-m&gt;</kbd> | N / I | 切换窗口最大化 |
| <kbd>&lt;M-p&gt;</kbd> | N / I | 显示或隐藏预览 |
| <kbd>&lt;M-r&gt;</kbd> | N / I | 切换正则表达式 |
| <kbd>&lt;M-s&gt;</kbd> | N / I | 用 Flash 标签跳到结果 |
| <kbd>&lt;M-t&gt;</kbd> | N / I | 在 Trouble 中打开结果 |
| <kbd>&lt;M-w&gt;</kbd> | N / I | 切换到下一个选择器窗口 |
| <kbd>&lt;S-CR&gt;</kbd> | N / I | 选择目标窗口并跳转 |
| <kbd>&lt;S-Tab&gt;</kbd> | N / I | 切换选中状态并移到上一项 |
| <kbd>&lt;Tab&gt;</kbd> | N / I | 切换选中状态并移到下一项 |
| <kbd>?</kbd> | N | 查看输入框键位帮助 |
| <kbd>G</kbd> | N | 最后一项 |
| <kbd>gg</kbd> | N | 第一项 |
| <kbd>j</kbd> | N | 下一项 |
| <kbd>k</kbd> | N | 上一项 |
| <kbd>s</kbd> | N | 用 Flash 标签跳到结果 |

<a name="snacks-tree"></a>

### Snacks 文件树

| 按键 | 模式 | 操作 |
| --- | --- | --- |
| <kbd>.</kbd> | N | 聚焦当前目录 |
| <kbd>/</kbd> | N | 切换输入框与结果列表的焦点 |
| <kbd>&lt;2-LeftMouse&gt;</kbd>、<kbd>&lt;CR&gt;</kbd>、<kbd>l</kbd> | N | 打开或确认选中项 |
| <kbd>&lt;BS&gt;</kbd> | N | 打开父目录 |
| <kbd>&lt;C-A&gt;</kbd> | N | 切换全部选择 |
| <kbd>&lt;C-B&gt;</kbd> | N | 向上滚动预览 |
| <kbd>&lt;C-C&gt;</kbd> | N | 将当前标签页的工作目录切换到选中目录 |
| <kbd>&lt;C-D&gt;</kbd> | N | 向下滚动列表 |
| <kbd>&lt;C-F&gt;</kbd> | N | 向下滚动预览 |
| <kbd>&lt;C-G&gt;</kbd> | N | 显示当前条目的路径 |
| <kbd>&lt;C-J&gt;</kbd>、<kbd>&lt;C-N&gt;</kbd>、<kbd>&lt;Down&gt;</kbd>、<kbd>j</kbd> | N | 下一项 |
| <kbd>&lt;C-K&gt;</kbd>、<kbd>&lt;C-P&gt;</kbd>、<kbd>&lt;Up&gt;</kbd>、<kbd>k</kbd> | N | 上一项 |
| <kbd>&lt;C-Q&gt;</kbd> | N | 将结果送入 Quickfix |
| <kbd>&lt;C-S&gt;</kbd> | N | 在水平分屏打开 |
| <kbd>&lt;C-T&gt;</kbd> | N | 在所选目录打开终端 |
| <kbd>&lt;C-U&gt;</kbd> | N | 向上滚动列表 |
| <kbd>&lt;C-V&gt;</kbd> | N | 在垂直分屏打开 |
| <kbd>&lt;C-W&gt;H</kbd> | N | 将选择器布局移到左侧 |
| <kbd>&lt;C-W&gt;J</kbd> | N | 将选择器布局移到底部 |
| <kbd>&lt;C-W&gt;K</kbd> | N | 将选择器布局移到顶部 |
| <kbd>&lt;C-W&gt;L</kbd> | N | 将选择器布局移到右侧 |
| <kbd>&lt;Esc&gt;</kbd>、<kbd>q</kbd> | N | 关闭选择器 |
| <kbd>&lt;M-d&gt;</kbd> | N | 检查当前条目 |
| <kbd>&lt;M-f&gt;</kbd> | N | 切换跟随符号链接 |
| <kbd>&lt;M-h&gt;</kbd>、<kbd>H</kbd> | N | 显示或隐藏点文件 |
| <kbd>&lt;M-i&gt;</kbd>、<kbd>I</kbd> | N | 显示或隐藏被忽略的文件 |
| <kbd>&lt;M-m&gt;</kbd> | N | 切换窗口最大化 |
| <kbd>&lt;M-p&gt;</kbd>、<kbd>P</kbd> | N | 显示或隐藏预览 |
| <kbd>&lt;M-w&gt;</kbd> | N | 切换到下一个选择器窗口 |
| <kbd>&lt;S-CR&gt;</kbd> | N | 选择目标窗口并跳转 |
| <kbd>&lt;S-Tab&gt;</kbd> | N / X | 切换选中状态并移到上一项 |
| <kbd>&lt;Tab&gt;</kbd> | N / X | 切换选中状态并移到下一项 |
| <kbd>?</kbd> | N | 查看列表键位帮助 |
| <kbd>[d</kbd> | N | 上一个诊断 |
| <kbd>[e</kbd> | N | 上一个错误 |
| <kbd>[g</kbd> | N | 上一个Git 变更 |
| <kbd>[w</kbd> | N | 上一个警告 |
| <kbd>]d</kbd> | N | 下一个诊断 |
| <kbd>]e</kbd> | N | 下一个错误 |
| <kbd>]g</kbd> | N | 下一个Git 变更 |
| <kbd>]w</kbd> | N | 下一个警告 |
| <kbd>a</kbd> | N | 新建文件或目录 |
| <kbd>c</kbd> | N | 复制所选文件 |
| <kbd>d</kbd> | N | 删除所选文件或目录 |
| <kbd>G</kbd> | N | 最后一项 |
| <kbd>gg</kbd> | N | 第一项 |
| <kbd>h</kbd> | N | 折叠当前目录或跳到父目录 |
| <kbd>i</kbd> | N | 聚焦搜索框 |
| <kbd>m</kbd> | N | 移动所选文件 |
| <kbd>o</kbd> | N | 用系统应用打开文件 |
| <kbd>p</kbd> | N | 在当前位置粘贴文件 |
| <kbd>r</kbd> | N | 重命名文件或目录 |
| <kbd>Space /</kbd> | N | 在所选目录搜索内容 |
| <kbd>u</kbd> | N | 刷新文件树 |
| <kbd>y</kbd> | N / X | 复制路径或所选文件到文件树剪贴板 |
| <kbd>Z</kbd> | N | 折叠所有目录 |
| <kbd>zb</kbd> | N | 将当前项移到底部 |
| <kbd>zt</kbd> | N | 将当前项移到顶部 |
| <kbd>zz</kbd> | N | 将当前项移到中间 |

<a name="telescope"></a>

### Telescope

| 按键 | 模式 | 操作 |
| --- | --- | --- |
| <kbd>&lt;2-LeftMouse&gt;</kbd> | N / I | 打开双击的条目 |
| <kbd>&lt;C-/&gt;</kbd>、<kbd>&lt;C-_&gt;</kbd> | I | 显示当前选择器键位 |
| <kbd>&lt;C-C&gt;</kbd> | I | 关闭 |
| <kbd>&lt;C-D&gt;</kbd> | N / I | 向下滚动预览 |
| <kbd>&lt;C-F&gt;</kbd> | N / I | 向左滚动预览 |
| <kbd>&lt;C-K&gt;</kbd> | N / I | 向右滚动预览 |
| <kbd>&lt;C-L&gt;</kbd> | I | 补全标签 |
| <kbd>&lt;C-N&gt;</kbd> | I | 下一项 |
| <kbd>&lt;C-P&gt;</kbd> | I | 上一项 |
| <kbd>&lt;C-Q&gt;</kbd> | N / I | 将全部结果加入并打开 Quickfix |
| <kbd>&lt;C-R&gt;&lt;C-A&gt;</kbd> | I | 插入原窗口光标下以空白分隔的词 |
| <kbd>&lt;C-R&gt;&lt;C-F&gt;</kbd> | I | 插入原窗口光标下的文件名 |
| <kbd>&lt;C-R&gt;&lt;C-L&gt;</kbd> | I | 插入原窗口的当前行 |
| <kbd>&lt;C-R&gt;&lt;C-W&gt;</kbd> | I | 插入原窗口光标下的单词 |
| <kbd>&lt;C-T&gt;</kbd> | N / I | 在新标签页打开 |
| <kbd>&lt;C-U&gt;</kbd> | N / I | 向上滚动预览 |
| <kbd>&lt;C-V&gt;</kbd> | N / I | 在垂直分屏打开 |
| <kbd>&lt;C-W&gt;</kbd> | I | 删除输入框中的前一个词 |
| <kbd>&lt;C-X&gt;</kbd> | N / I | 在水平分屏打开 |
| <kbd>&lt;CR&gt;</kbd> | N / I | 打开当前项 |
| <kbd>&lt;Down&gt;</kbd> | N / I | 下一项 |
| <kbd>&lt;Esc&gt;</kbd> | N | 关闭 |
| <kbd>&lt;LeftMouse&gt;</kbd> | N / I | 选择点击的条目 |
| <kbd>&lt;M-f&gt;</kbd> | N / I | 向左滚动结果 |
| <kbd>&lt;M-k&gt;</kbd> | N / I | 向右滚动结果 |
| <kbd>&lt;M-q&gt;</kbd> | N / I | 将选中结果加入并打开 Quickfix |
| <kbd>&lt;PageDown&gt;</kbd> | N / I | 结果列表向下翻页 |
| <kbd>&lt;PageUp&gt;</kbd> | N / I | 结果列表向上翻页 |
| <kbd>&lt;S-Tab&gt;</kbd> | N / I | 切换选中状态并向前移动 |
| <kbd>&lt;Tab&gt;</kbd> | N / I | 切换选中状态并向后移动 |
| <kbd>&lt;Up&gt;</kbd> | N / I | 上一项 |
| <kbd>?</kbd> | N | 显示当前选择器键位 |
| <kbd>G</kbd>、<kbd>L</kbd> | N | 移到最后一项 |
| <kbd>H</kbd>、<kbd>gg</kbd> | N | 移到第一项 |
| <kbd>j</kbd> | N | 下一项 |
| <kbd>k</kbd> | N | 上一项 |
| <kbd>M</kbd> | N | 移到中间项 |

<a name="panels"></a>

## 启动页与插件面板

<p><a href="#dashboard">启动页</a> · <a href="#lazy">Lazy</a> · <a href="#mason">Mason</a> · <a href="#grug">跨文件替换</a> · <a href="#tool-panels">诊断、大纲、测试与调试面板</a> · <a href="#diffview">Diffview</a></p>

<a name="dashboard"></a>

### VSCODE 启动页

| 按键 | 模式 | 操作 |
| --- | --- | --- |
| <kbd>&lt;CR&gt;</kbd> | N | 执行当前菜单项 |
| <kbd>c</kbd> | N | 查找 Neovim 配置文件，与 <kbd>Space fc</kbd> 相同 |
| <kbd>f</kbd> | N | 查找项目文件 |
| <kbd>g</kbd> | N | 搜索项目文本 |
| <kbd>l</kbd> | N | 插件管理 |
| <kbd>n</kbd> | N | 新建文件 |
| <kbd>p</kbd> | N | 选择项目 |
| <kbd>q</kbd> | N | 退出 |
| <kbd>r</kbd> | N | 打开最近文件 |
| <kbd>s</kbd> | N | 恢复会话 |
| <kbd>x</kbd> | N | 管理可选扩展 |

<a name="lazy"></a>

### Lazy 与 LazyExtras

| 按键 | 模式 | 操作 |
| --- | --- | --- |
| <kbd>&lt;C-C&gt;</kbd> | N | 中止当前操作 |
| <kbd>&lt;C-F&gt;</kbd> | N | 筛选性能分析条目 |
| <kbd>&lt;C-S&gt;</kbd> | N | 调整性能分析排序 |
| <kbd>&lt;CR&gt;</kbd> | N | 展开插件详情 |
| <kbd>?</kbd> | N | 显示或隐藏帮助 |
| <kbd>[[</kbd> | N | 上一个插件 |
| <kbd>&#92;i</kbd> | N | 检查插件配置 |
| <kbd>&#92;l</kbd> | N | 查看插件的 Lazygit 日志 |
| <kbd>&#92;t</kbd> | N | 在插件目录打开终端 |
| <kbd>]]</kbd> | N | 下一个插件 |
| <kbd>C</kbd> | N | 检查更新并显示 Git 日志 |
| <kbd>c</kbd> | N / X | 检查更新并显示 Git 日志 |
| <kbd>D</kbd> | N | 查看调试信息 |
| <kbd>d</kbd> | N | 查看版本差异 |
| <kbd>gl</kbd> | N / X | 查看最近更新 |
| <kbd>gx</kbd> | N | 打开插件链接 |
| <kbd>H</kbd> | N | 返回插件列表 |
| <kbd>I</kbd> | N | 安装缺失的插件 |
| <kbd>i</kbd> | N / X | 安装当前插件 |
| <kbd>K</kbd> | N | 显示悬浮文档 |
| <kbd>L</kbd> | N | 查看最近更新 |
| <kbd>P</kbd> | N | 查看加载耗时 |
| <kbd>q</kbd> | N | 关闭窗口 |
| <kbd>R</kbd> | N | 恢复所有插件到锁文件版本 |
| <kbd>r</kbd> | N | 将当前插件恢复到锁定版本或选中的提交 |
| <kbd>S</kbd> | N | 安装、清理并更新插件 |
| <kbd>U</kbd> | N | 更新全部插件及锁文件 |
| <kbd>u</kbd> | N / X | 更新当前插件及锁文件 |
| <kbd>X</kbd> | N | 清理配置已移除的插件 |
| <kbd>x</kbd> | N / X | 删除当前插件 |

在 <code>:LazyExtras</code> 面板中，<kbd>x</kbd> 切换当前扩展，<kbd>q</kbd> 关闭。

<a name="mason"></a>

### Mason 工具管理

按 <kbd>Space cm</kbd> 或执行 <code>:Mason</code> 打开管理器。以下按键在 Mason 面板中使用。

| 按键 | 操作 |
| --- | --- |
| <kbd>Enter</kbd> | 展开或收起软件包信息，在安装任务上切换日志 |
| <kbd>i / u / X</kbd> | 安装 / 更新或重装 / 卸载光标下的软件包 |
| <kbd>c / C</kbd> | 检查当前软件包 / 全部已安装软件包的更新 |
| <kbd>U</kbd> | 更新全部已安装软件包 |
| <kbd>Ctrl-c / Ctrl-f</kbd> | 取消安装 / 按编程语言筛选 |
| <kbd>g?</kbd> | 显示或隐藏帮助 |

<a name="grug"></a>

### grug-far 跨文件替换

按 <kbd>Space sr</kbd> 打开替换面板。先填写搜索和替换内容，再检查结果。下表用于面板的普通模式，前缀 <kbd>&#92;</kbd> 是反斜杠。

| 按键 | 操作 |
| --- | --- |
| <kbd>Tab / Shift-Tab</kbd> | 下一个 / 上一个输入框 |
| <kbd>Enter</kbd> | 跳到选中的匹配位置，在历史窗口中采用选中的历史记录 |
| <kbd>&#92;o / &#92;i</kbd> | 保持焦点并打开匹配位置 / 预览匹配位置 |
| <kbd>↓ / ↑</kbd> | 打开下一条 / 上一条结果 |
| <kbd>&#92;r</kbd> | 执行替换，支持多行替换 |
| <kbd>&#92;s / &#92;l / &#92;v</kbd> | 将编辑后的结果写回全部匹配位置 / 当前行 / 当前文件 |
| <kbd>&#92;n / &#92;p</kbd> | 写回当前行，再移到下一个 / 上一个匹配 |
| <kbd>&#92;j / &#92;k</kbd> | 写回并从结果列表移除当前项，再移到下一项 / 上一项 |
| <kbd>&#92;q</kbd> | 将结果加入 Quickfix 列表 |
| <kbd>&#92;t / &#92;a</kbd> | 打开历史 / 把当前搜索与替换加入历史 |
| <kbd>&#92;f / &#92;b</kbd> | 刷新搜索 / 中止正在执行的操作 |
| <kbd>&#92;w / &#92;e / &#92;x</kbd> | 切换命令预览 / 搜索引擎 / 替换表达式解释器 |
| <kbd>g? / &#92;c</kbd> | 显示帮助 / 关闭面板 |

<a name="tool-panels"></a>

### Trouble、Outline、Neotest 与 DAP

| 面板 | 按键 | 操作 |
| --- | --- | --- |
| Trouble | <kbd>Enter / o</kbd> | 跳到条目 / 跳转后关闭 |
| Trouble | <kbd>Ctrl-s / Ctrl-v</kbd> | 在水平 / 垂直分屏跳转 |
| Trouble | <kbd>} 或 ]] / { 或 [[</kbd> | 下一项 / 上一项 |
| Trouble | <kbd>p / P</kbd> | 预览 / 切换自动预览 |
| Trouble | <kbd>r / R</kbd> | 刷新 / 切换自动刷新 |
| Trouble | <kbd>s / gb</kbd> | 轮换严重级别 / 限定当前缓冲区 |
| Trouble | <kbd>dd / 可视 d</kbd> | 移除当前项 / 选区内的条目 |
| Trouble | <kbd>i / ? / Esc / q</kbd> | 检查条目 / 帮助 / 取消 / 关闭 |
| Trouble | <kbd>zo / zc / za</kbd> | 展开 / 折叠 / 切换节点，大写 O、C、A 递归操作 |
| Trouble | <kbd>zm / zr / zM / zR</kbd> | 增加 / 减少折叠层级 / 全折叠 / 全展开 |
| Trouble | <kbd>zx / zX / zn / zN / zi</kbd> | 刷新节点 / 刷新全部 / 禁用 / 启用 / 切换折叠 |
| Outline | <kbd>Enter / Shift-Enter / o</kbd> | 跳到符号 / 跳转后关闭 / 预览位置 |
| Outline | <kbd>Ctrl-g / Ctrl-Space / K</kbd> | 返回原位置 / 查看符号文档 / 切换预览 |
| Outline | <kbd>r / a</kbd> | 重命名 / 代码操作 |
| Outline | <kbd>h / l / Tab / Shift-Tab</kbd> | 折叠 / 展开 / 切换节点 / 切换所有节点 |
| Outline | <kbd>W / E / R</kbd> | 全部折叠 / 全部展开 / 恢复折叠状态 |
| Outline | <kbd>Ctrl-j / Ctrl-k</kbd> | 向下 / 向上选择并跳转 |
| Outline | <kbd>? / Esc 或 q</kbd> | 帮助 / 关闭 |
| Neotest 测试树 | <kbd>Enter / e / P</kbd> | 展开当前节点 / 展开子树 / 移到父节点 |
| Neotest 测试树 | <kbd>&lt; / &gt;</kbd> | 上一个 / 下一个同级节点 |
| Neotest 测试树 | <kbd>r / d / u / a</kbd> | 运行 / 调试 / 停止 / 附加测试 |
| Neotest 测试树 | <kbd>o / O / i</kbd> | 打开输出 / 查看简短输出 / 跳到测试 |
| Neotest 测试树 | <kbd>m / R / D / M</kbd> | 标记测试 / 运行标记 / 调试标记 / 清除标记 |
| Neotest 测试树 | <kbd>t / T</kbd> | 设置 / 清除目标 |
| Neotest 测试树 | <kbd>J / K / w / ?</kbd> | 下一个失败 / 上一个失败 / 开关监视 / 帮助 |
| DAP 面板 | <kbd>Enter / 双击</kbd> | 展开条目 |
| DAP 面板 | <kbd>o / e / d</kbd> | 打开 / 编辑 / 移除条目 |
| DAP 面板 | <kbd>r / t / w</kbd> | 送入 REPL / 切换条目状态 / 添加监视表达式 |

<a name="diffview"></a>

### Diffview

用 <code>:DiffviewOpen</code> 查看工作区差异，<code>:DiffviewFileHistory %</code> 查看当前文件历史，<code>:DiffviewClose</code> 退出。在对应面板按 <kbd>g?</kbd> 查看帮助。

<details>
<summary>差异窗口与冲突处理</summary>

| 按键 | 模式 | 操作 |
| --- | --- | --- |
| <kbd>&lt;C-w&gt;&lt;C-f&gt;</kbd> | N | 在新分屏打开文件 |
| <kbd>&lt;C-w&gt;gf</kbd> | N | 在新标签页打开文件 |
| <kbd>&lt;s-tab&gt;</kbd> | N | 打开上一个文件的差异 |
| <kbd>&lt;tab&gt;</kbd> | N | 打开下一个文件的差异 |
| <kbd>[F</kbd> | N | 打开第一个文件的差异 |
| <kbd>[x</kbd> | N | 在合并工具中跳到上一个冲突 |
| <kbd>]F</kbd> | N | 打开最后一个文件的差异 |
| <kbd>]x</kbd> | N | 在合并工具中跳到下一个冲突 |
| <kbd>dx</kbd> | N | 删除当前冲突区内容 |
| <kbd>dX</kbd> | N | 删除整个文件中所有冲突区的内容 |
| <kbd>g&lt;C-x&gt;</kbd> | N | 循环切换布局 |
| <kbd>gf</kbd> | N | 在前一个标签页打开文件 |
| <kbd>Space b</kbd> | N | 打开或关闭文件面板 |
| <kbd>Space ca</kbd> | N | 在当前冲突处保留所有版本 |
| <kbd>Space cA</kbd> | N | 对整个文件的冲突保留所有版本 |
| <kbd>Space cb</kbd> | N | 当前冲突采用共同祖先版本 |
| <kbd>Space cB</kbd> | N | 整个文件的冲突采用共同祖先版本 |
| <kbd>Space co</kbd> | N | 当前冲突采用我方版本 |
| <kbd>Space cO</kbd> | N | 整个文件的冲突采用我方版本 |
| <kbd>Space ct</kbd> | N | 当前冲突采用对方版本 |
| <kbd>Space cT</kbd> | N | 整个文件的冲突采用对方版本 |
| <kbd>Space e</kbd> | N | 聚焦文件面板 |

</details>

<details>
<summary>单窗布局</summary>

| 按键 | 模式 | 操作 |
| --- | --- | --- |
| <kbd>g?</kbd> | N | 显示面板键位帮助 |

</details>

<details>
<summary>双窗布局</summary>

| 按键 | 模式 | 操作 |
| --- | --- | --- |
| <kbd>g?</kbd> | N | 显示面板键位帮助 |

</details>

<details>
<summary>三方合并</summary>

| 按键 | 模式 | 操作 |
| --- | --- | --- |
| <kbd>2do</kbd> | N / X | 从我方版本取回当前变更块 |
| <kbd>3do</kbd> | N / X | 从对方版本取回当前变更块 |
| <kbd>g?</kbd> | N | 显示面板键位帮助 |

</details>

<details>
<summary>四窗合并</summary>

| 按键 | 模式 | 操作 |
| --- | --- | --- |
| <kbd>1do</kbd> | N / X | 从共同祖先版本取回当前变更块 |
| <kbd>2do</kbd> | N / X | 从我方版本取回当前变更块 |
| <kbd>3do</kbd> | N / X | 从对方版本取回当前变更块 |
| <kbd>g?</kbd> | N | 显示面板键位帮助 |

</details>

<details>
<summary>文件面板</summary>

| 按键 | 模式 | 操作 |
| --- | --- | --- |
| <kbd>-</kbd>、<kbd>s</kbd> | N | 暂存或取消暂存所选条目 |
| <kbd>&lt;2-LeftMouse&gt;</kbd>、<kbd>&lt;cr&gt;</kbd>、<kbd>l</kbd>、<kbd>o</kbd> | N | 打开所选文件的差异 |
| <kbd>&lt;c-b&gt;</kbd> | N | 向上滚动差异窗口 |
| <kbd>&lt;c-f&gt;</kbd> | N | 向下滚动差异窗口 |
| <kbd>&lt;C-w&gt;&lt;C-f&gt;</kbd> | N | 在新分屏打开文件 |
| <kbd>&lt;C-w&gt;gf</kbd> | N | 在新标签页打开文件 |
| <kbd>&lt;down&gt;</kbd>、<kbd>j</kbd> | N | 将光标移到下一个文件条目 |
| <kbd>&lt;s-tab&gt;</kbd> | N | 打开上一个文件的差异 |
| <kbd>&lt;tab&gt;</kbd> | N | 打开下一个文件的差异 |
| <kbd>&lt;up&gt;</kbd>、<kbd>k</kbd> | N | 将光标移到上一个文件条目 |
| <kbd>[F</kbd> | N | 打开第一个文件的差异 |
| <kbd>[x</kbd> | N | 上一个合并冲突 |
| <kbd>]F</kbd> | N | 打开最后一个文件的差异 |
| <kbd>]x</kbd> | N | 下一个合并冲突 |
| <kbd>dX</kbd> | N | 删除整个文件中所有冲突区的内容 |
| <kbd>f</kbd> | N | 在树状列表中压缩空的中间目录 |
| <kbd>g&lt;C-x&gt;</kbd> | N | 循环切换布局 |
| <kbd>g?</kbd> | N | 显示面板键位帮助 |
| <kbd>gf</kbd> | N | 在前一个标签页打开文件 |
| <kbd>h</kbd>、<kbd>zc</kbd> | N | 折叠节点 |
| <kbd>i</kbd> | N | 切换列表视图与树状视图 |
| <kbd>L</kbd> | N | 打开提交日志面板 |
| <kbd>R</kbd> | N | 刷新文件列表与变更统计 |
| <kbd>S</kbd> | N | 暂存所有条目 |
| <kbd>Space b</kbd> | N | 打开或关闭文件面板 |
| <kbd>Space cA</kbd> | N | 对整个文件的冲突保留所有版本 |
| <kbd>Space cB</kbd> | N | 整个文件的冲突采用共同祖先版本 |
| <kbd>Space cO</kbd> | N | 整个文件的冲突采用我方版本 |
| <kbd>Space cT</kbd> | N | 整个文件的冲突采用对方版本 |
| <kbd>Space e</kbd> | N | 聚焦文件面板 |
| <kbd>U</kbd> | N | 取消暂存所有条目 |
| <kbd>X</kbd> | N | 把条目还原为差异左侧的状态 |
| <kbd>za</kbd> | N | 切换折叠 |
| <kbd>zM</kbd> | N | 折叠所有节点 |
| <kbd>zo</kbd> | N | 展开节点 |
| <kbd>zR</kbd> | N | 展开所有节点 |

</details>

<details>
<summary>文件历史</summary>

| 按键 | 模式 | 操作 |
| --- | --- | --- |
| <kbd>&lt;2-LeftMouse&gt;</kbd>、<kbd>&lt;cr&gt;</kbd>、<kbd>l</kbd>、<kbd>o</kbd> | N | 打开所选文件的差异 |
| <kbd>&lt;C-A-d&gt;</kbd> | N | 在 Diffview 中打开光标下的条目 |
| <kbd>&lt;c-b&gt;</kbd> | N | 向上滚动差异窗口 |
| <kbd>&lt;c-f&gt;</kbd> | N | 向下滚动差异窗口 |
| <kbd>&lt;C-w&gt;&lt;C-f&gt;</kbd> | N | 在新分屏打开文件 |
| <kbd>&lt;C-w&gt;gf</kbd> | N | 在新标签页打开文件 |
| <kbd>&lt;down&gt;</kbd>、<kbd>j</kbd> | N | 将光标移到下一个文件条目 |
| <kbd>&lt;s-tab&gt;</kbd> | N | 打开上一个文件的差异 |
| <kbd>&lt;tab&gt;</kbd> | N | 打开下一个文件的差异 |
| <kbd>&lt;up&gt;</kbd>、<kbd>k</kbd> | N | 将光标移到上一个文件条目 |
| <kbd>[F</kbd> | N | 打开第一个文件的差异 |
| <kbd>]F</kbd> | N | 打开最后一个文件的差异 |
| <kbd>g!</kbd> | N | 打开选项面板 |
| <kbd>g&lt;C-x&gt;</kbd> | N | 循环切换布局 |
| <kbd>g?</kbd> | N | 显示面板键位帮助 |
| <kbd>gf</kbd> | N | 在前一个标签页打开文件 |
| <kbd>h</kbd>、<kbd>zc</kbd> | N | 折叠节点 |
| <kbd>L</kbd> | N | 查看提交详情 |
| <kbd>Space b</kbd> | N | 打开或关闭文件面板 |
| <kbd>Space e</kbd> | N | 聚焦文件面板 |
| <kbd>X</kbd> | N | 从所选历史条目还原文件 |
| <kbd>y</kbd> | N | 复制所选条目的提交哈希 |
| <kbd>za</kbd> | N | 切换折叠 |
| <kbd>zM</kbd> | N | 折叠所有节点 |
| <kbd>zo</kbd> | N | 展开节点 |
| <kbd>zR</kbd> | N | 展开所有节点 |

</details>

<details>
<summary>选项面板</summary>

| 按键 | 模式 | 操作 |
| --- | --- | --- |
| <kbd>&lt;tab&gt;</kbd> | N | 更改当前选项 |
| <kbd>g?</kbd> | N | 显示面板键位帮助 |
| <kbd>q</kbd> | N | 关闭面板 |

</details>

<details>
<summary>帮助面板</summary>

| 按键 | 模式 | 操作 |
| --- | --- | --- |
| <kbd>&lt;esc&gt;</kbd>、<kbd>q</kbd> | N | 关闭帮助菜单 |

</details>

<a name="langs"></a>

## 文件类型、语法与交互求值

Markdown 用 <kbd>Space cp</kbd> 切换浏览器预览，用 <kbd>Space um</kbd> 切换编辑器内渲染。TeX 中输入 <kbd>$</kbd> 会补齐数学分隔符。clangd 的源文件与头文件切换、vtsls 的导入修复见「代码、格式化与 LSP」。Markdown 可视模式下用 <kbd>[[</kbd> 或 <kbd>]]</kbd> 将选区延伸到上一个或下一个标题。

### Conjure 与 Paredit

下表记录当前启用的 Clojure、Lua 和 Python 客户端。局部 Leader 为反斜杠 <kbd>&#92;</kbd>。例如在 Clojure 文件中，依次按 <kbd>&#92;</kbd> <kbd>e</kbd> <kbd>e</kbd> 求值光标下的表达式。

| 按键 | 模式 | 操作 |
| --- | --- | --- |
| <kbd>(</kbd> | N / X / S | 外层表达式的起点（Clojure） |
| <kbd>)</kbd> | N / X / S | 外层表达式的终点（Clojure） |
| <kbd>&lt;(</kbd> | N / X | 从左侧将相邻元素纳入当前列表（Clojure） |
| <kbd>&lt;)</kbd> | N / X | 从列表右侧移出一个元素（Clojure） |
| <kbd>&lt;e</kbd> | N / X | 向左移动元素（Clojure） |
| <kbd>&lt;f</kbd> | N / X | 向左移动表达式（Clojure） |
| <kbd>&lt;p</kbd> | N / X | 向左移动键值对（Clojure） |
| <kbd>&gt;(</kbd> | N / X | 从列表左侧移出一个元素（Clojure） |
| <kbd>&gt;)</kbd> | N / X | 从右侧将相邻元素纳入当前列表（Clojure） |
| <kbd>&gt;e</kbd> | N / X | 向右移动元素（Clojure） |
| <kbd>&gt;f</kbd> | N / X | 向右移动表达式（Clojure） |
| <kbd>&gt;p</kbd> | N / X | 向右移动键值对（Clojure） |
| <kbd>&#92;@</kbd> | N / X | 移除当前 S 表达式外层括号（Clojure） |
| <kbd>&#92;car</kbd> | N | 重启 Babashka 自动 REPL（Clojure） |
| <kbd>&#92;cd</kbd> | N | 断开当前 REPL 连接（Clojure） |
| <kbd>&#92;cf</kbd> | N | 读取 .nrepl-port 等文件中指定的端口并连接（Clojure） |
| <kbd>&#92;cS</kbd> | N | 停止 Python REPL（Python） |
| <kbd>&#92;cs</kbd> | N | 启动 Python REPL（Python） |
| <kbd>&#92;E</kbd> | N | 对动作指定的范围求值（Lua、Python、Clojure） |
| <kbd>&#92;E</kbd> | X / S | 对选区求值（Lua、Python、Clojure） |
| <kbd>&#92;e!</kbd> | N | 求值并用结果替换表达式（Lua、Python、Clojure） |
| <kbd>&#92;eb</kbd> | N | 对当前缓冲区求值（Lua、Python、Clojure） |
| <kbd>&#92;ece</kbd> | N | 求值当前表达式并将结果插入注释（Lua、Python、Clojure） |
| <kbd>&#92;ecr</kbd> | N | 求值顶层表达式并将结果插入注释（Lua、Python、Clojure） |
| <kbd>&#92;ecw</kbd> | N | 求值光标下的词并将结果插入注释（Lua、Python、Clojure） |
| <kbd>&#92;ee</kbd> | N | 对当前表达式求值（Lua、Python、Clojure） |
| <kbd>&#92;ef</kbd> | N | 对文件求值（Lua、Python、Clojure） |
| <kbd>&#92;ei</kbd> | N | 中断当前求值（Python、Clojure） |
| <kbd>&#92;em</kbd> | N | 对标记的表达式求值（Lua、Python、Clojure） |
| <kbd>&#92;ep</kbd> | N | 重复上一次求值（Lua、Python、Clojure） |
| <kbd>&#92;er</kbd> | N | 对顶层表达式求值（Lua、Python、Clojure） |
| <kbd>&#92;ew</kbd> | N | 对光标下的词求值（Lua、Python、Clojure） |
| <kbd>&#92;gd</kbd> | N | 查找光标处符号的定义（Lua、Python、Clojure） |
| <kbd>&#92;K</kbd> | N | 读取光标处符号的文档（Lua、Python、Clojure） |
| <kbd>&#92;le</kbd> | N | 在新缓冲区打开日志（Lua、Python、Clojure） |
| <kbd>&#92;lg</kbd> | N | 打开或关闭日志缓冲区（Lua、Python、Clojure） |
| <kbd>&#92;lh</kbd> | N | 在浮层中显示日志（Lua、Python、Clojure） |
| <kbd>&#92;ll</kbd> | N | 跳到日志末尾（Lua、Python、Clojure） |
| <kbd>&#92;lq</kbd> | N | 关闭所有可见日志窗口（Lua、Python、Clojure） |
| <kbd>&#92;lR</kbd> | N | 清空并重置日志（Lua、Python、Clojure） |
| <kbd>&#92;lr</kbd> | N | 软重置日志（Lua、Python、Clojure） |
| <kbd>&#92;ls</kbd> | N | 在新水平分屏打开日志（Lua、Python、Clojure） |
| <kbd>&#92;lt</kbd> | N | 在新标签页打开日志（Lua、Python、Clojure） |
| <kbd>&#92;lv</kbd> | N | 在新垂直分屏打开日志（Lua、Python、Clojure） |
| <kbd>&#92;o</kbd> | N / X | 提升当前表达式，替换其外层结构（Clojure） |
| <kbd>&#92;O</kbd> | N / X | 提升当前元素，替换其外层结构（Clojure） |
| <kbd>&#92;r</kbd> | N / X | 运行 Lua 代码（Lua） |
| <kbd>&#92;ra</kbd> | N | 重置所有 Lua REPL 环境（Lua） |
| <kbd>&#92;ra</kbd> | N | 刷新所有命名空间（Clojure） |
| <kbd>&#92;rc</kbd> | N | 清空命名空间刷新缓存（Clojure） |
| <kbd>&#92;rr</kbd> | N | 重置当前 Lua REPL 环境（Lua） |
| <kbd>&#92;rr</kbd> | N | 刷新发生变化的命名空间（Clojure） |
| <kbd>&#92;sc</kbd> | N | 复制当前 nREPL 会话（Clojure） |
| <kbd>&#92;sf</kbd> | N | 新建独立的 nREPL 会话（Clojure） |
| <kbd>&#92;sl</kbd> | N | 列出当前 nREPL 会话（Clojure） |
| <kbd>&#92;sn</kbd> | N | 激活下一个 nREPL 会话（Clojure） |
| <kbd>&#92;sp</kbd> | N | 激活上一个 nREPL 会话（Clojure） |
| <kbd>&#92;sQ</kbd> | N | 关闭所有 nREPL 会话（Clojure） |
| <kbd>&#92;sq</kbd> | N | 关闭当前 nREPL 会话（Clojure） |
| <kbd>&#92;ss</kbd> | N | 选择一个 nREPL 会话（Clojure） |
| <kbd>&#92;ta</kbd> | N | 运行所有已加载的测试（Clojure） |
| <kbd>&#92;tc</kbd> | N | 运行光标下的测试（Clojure） |
| <kbd>&#92;tN</kbd> | N | 运行当前命名空间对应的 *-test 测试（Clojure） |
| <kbd>&#92;tn</kbd> | N | 运行当前命名空间中已加载的测试（Clojure） |
| <kbd>&#92;v1</kbd> | N | 显示最近一次结果（Clojure） |
| <kbd>&#92;v2</kbd> | N | 显示倒数第二次结果（Clojure） |
| <kbd>&#92;v3</kbd> | N | 显示倒数第三次结果（Clojure） |
| <kbd>&#92;ve</kbd> | N | 在日志中显示最近一次异常（Clojure） |
| <kbd>&#92;vs</kbd> | N | 查看光标下函数的源代码（Clojure） |
| <kbd>&#92;vt</kbd> | N | 显示 tap 队列中的所有值并清空队列（Clojure） |
| <kbd>&#92;x1</kbd> | N | 展开一步宏（macroexpand-1）（Clojure） |
| <kbd>&#92;xa</kbd> | N | 递归展开所有宏（macroexpand-all）（Clojure） |
| <kbd>&#92;xr</kbd> | N | 展开最外层宏（macroexpand）（Clojure） |
| <kbd>ae</kbd> | X / S / O | 选择元素及其边界（Clojure） |
| <kbd>af</kbd> | X / S / O | 选择表达式及其边界（Clojure） |
| <kbd>aF</kbd> | X / S / O | 选择顶层表达式及其边界（Clojure） |
| <kbd>B</kbd> | N / X / S / O | 上一个元素的起点（Clojure） |
| <kbd>E</kbd> | N / X / S / O | 下一个元素的终点（Clojure） |
| <kbd>gE</kbd> | N / X / S / O | 上一个元素的终点（Clojure） |
| <kbd>ie</kbd> | X / S / O | 选择元素内部（Clojure） |
| <kbd>iF</kbd> | X / S / O | 选择顶层表达式内部（Clojure） |
| <kbd>if</kbd> | X / S / O | 选择表达式内部（Clojure） |
| <kbd>W</kbd> | N / X / S / O | 下一个元素的起点（Clojure） |

<a name="tools"></a>

## Codex、PDF、EPUB 与其他工具

Codex 使用 Ex 命令，保留 <kbd>gI</kbd> 跳实现和 <kbd>gK</kbd> 看签名。需要本机可执行的 codex CLI。

| 命令 | 操作 |
| --- | --- |
| `:Codex`、`:CodexOpen`、`:CodexClose`、`:CodexFocus` | 切换、打开、关闭或聚焦 Codex 终端 |
| `:CodexAdd`、`:'<,'>CodexSend` | 添加文件或发送选区 |
| `:CodexChat`、`:CodexAsk`、`:CodexChatSend` | 打开对话、提问或发送对话内容 |
| `:CodexInterrupt`、`:CodexStopServer`、`:CodexStatus` | 中断请求、停止服务或查看状态 |
| `:ASToggle` | 切换自动保存 |
| `:IBLEnable`、`:IBLToggle` | 启用或切换 indent-blankline 缩进线 |
| `:PDFReader showBookmarks`、`:PDFReader showToc` | 查看 PDF 书签或目录 |
| `:EpubOpen 文件.epub` | 打开 EPUB |
| `:Mason`、`:ConformInfo` | 查看外部工具或检查当前文件的格式化器 |

用 <code>:edit 文件.pdf</code> 打开 PDF。缓冲区内 <kbd>n</kbd> 下一页，<kbd>p</kbd> 上一页，<kbd>z</kbd> 放大，<kbd>q</kbd> 缩小，<kbd>e</kbd> 还原缩放。PDF 阅读依赖 ImageMagick 和 Poppler。

用 <code>:edit 文件.epub</code> 或 <code>:EpubOpen 文件.epub</code> 打开 EPUB。缓冲区内 <kbd>]c</kbd> 下一章，<kbd>[c</kbd> 上一章，<kbd>gt</kbd> 打开目录，光标在图片行时 <kbd>gi</kbd> 用系统程序打开图片。EPUB 阅读依赖 unzip。

<a name="install"></a>

## 服务器部署

Linux 服务器需要 Bash、flock、Neovim 0.11.3 或更高版本、Git、curl、C 编译器和 tree-sitter CLI 0.26.1 或更高版本。全文搜索使用 ripgrep，图标由本地终端的 Nerd Font 3 显示。需要代理时，在当前 shell 中启用服务器已有的代理设置。

首次安装插件需要访问 GitHub。Mason 管理语言工具，Tree-sitter 编译语法解析器。

首次部署时，将仓库克隆到用户目录并运行脚本。

```sh
git clone https://github.com/LulietLyan/nvim.git "$HOME/nvim"
cd "$HOME/nvim"
./apply.sh
nvim
```

后续更新，在仓库中执行以下命令。

```sh
git pull --ff-only && ./apply.sh
```

脚本按 <code>lazy-lock.json</code> 核对插件版本，将 <code>${XDG_CONFIG_HOME:-$HOME/.config}/nvim</code> 链接到当前仓库。首次替换已有配置时，原目录或链接保存在同级的 <code>nvim.backup.*/nvim</code>，脚本会打印具体路径。再次运行会复用现有链接。重新打开 Neovim 后加载新配置。

启用的 Extras 记录在 <code>lazyvim.json</code>。补全沿用 nvim-cmp，关闭该 Extra 后重启可切换到已锁定的 blink.cmp。C/C++ 优先读取项目的 clang-format 配置，缺省使用 <code>clang-format-allman.yaml</code>。

上游文档见[LazyVim 键位表](https://www.lazyvim.org/keymaps) · [可选扩展](https://www.lazyvim.org/extras)
