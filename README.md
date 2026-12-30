# Neovim Config

个人 Neovim 配置，基于 lazy.nvim 管理插件，作为 dotfiles 的独立配置仓库维护。

## 结构

- `init.lua`：配置入口，负责 lazy.nvim 引导和插件加载
- `lua/configs/`：基础配置
  - `keymap.lua`：快捷键
  - `style.lua`：编辑器外观与行为选项
  - `autocommand.lua`：自动命令
- `lua/plugins/`：插件声明与配置
- `lazy-lock.json`：版本锁定文件
- `docs/`：补充说明文档

## LSP 与项目之间的细节

- [C/C++ 项目配置](docs/lsp.md)：`compile_commands.json`、`.clangd` 与头文件定位说明

## 插件细节

- [mini.surround 用法](docs/minisurround.md)：为选区添加/删除/替换引号与括号

## 依赖

- Neovim >= 0.12（使用 `vim.lsp.config` / `vim.lsp.enable`，以及 blink.cmp 的版本要求）
- Rust 工具链（`rustc` / `cargo`，推荐通过 `rustup` 安装；用于构建 blink.cmp 的 Rust fuzzy matcher）
- 系统剪贴板工具

### 可选工具

用于 LSP 和格式化：

- `clangd`、`lua-language-server`、`basedpyright`、`ts_ls`、`jdtls`、`superhtml`
- `stylua`、`clang-format`
- `bear` 或 `compiledb`（为 Makefile 项目生成 `compile_commands.json`）

## 说明

- 首次启动会自动安装 lazy.nvim 及插件。
- 若 blink.cmp 构建失败（例如 Rust 工具链未就绪或构建中断），可手动重建：
  - 在 Neovim 中执行 `:Lazy build blink.cmp`，或在 `:Lazy` 界面中按 `gb`
  - 或执行 `:lua require('blink.cmp').build():pwait(60000)`
- 插件版本由 `lazy-lock.json` 锁定；需要更新插件时执行 `:Lazy update` 并提交 `lazy-lock.json` 。
- LSP 服务器和格式化工具不自动安装；采用 Mason 与系统两种方式自由组合。
