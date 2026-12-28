# Neovim Config

个人 Neovim 配置，基于 lazy.nvim 管理插件，作为 dotfiles 的独立配置仓库维护。

## 结构

- `init.lua`：配置入口，负责 lazy.nvim 引导和插件加载
- `lua/configs/`：基础配置
  - `keymap.lua`：快捷键
  - `style.lua`：编辑器外观与行为选项
  - `autocommand.lua`：自动命令
- `lua/plugins/`：插件声明与配置
- `lazy-lock.json`：插件版本锁定文件（已纳入版本控制）

## 依赖

- Neovim >= 0.11（使用 `vim.lsp.config` / `vim.lsp.enable`）
- git（lazy.nvim 首次启动时自动克隆自身）
- 系统剪贴板工具（`clipboard = 'unnamedplus'`）
  - Wayland：`wl-clipboard`
  - X11：`xclip` 或 `xsel`

### 可选工具

用于 LSP 和格式化，可按需安装：

- `clangd`、`lua-language-server`、`basedpyright`、`ts_ls`、`jdtls`、`superhtml`
- `stylua`、`clang-format`

## 说明

- 首次启动会自动安装 lazy.nvim 及插件。
- 插件版本由 `lazy-lock.json` 锁定；需要更新插件时执行 `:Lazy update` 并提交 `lazy-lock.json` 的变化。
- LSP 服务器和格式化工具不通过本仓库自动安装；目前采用 Mason 与系统两种方式混合安装，部分由 Mason 手动安装，部分需提前在系统中准备好。
