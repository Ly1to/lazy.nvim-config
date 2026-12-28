# LSP 与项目之间的细节

## C/C++

`clangd` 已启用 `--enable-config` 和 `--query-driver`，可以读取项目 `.clangd` 配置并获取系统编译器头文件路径。项目内部头文件仍需要项目自己提供编译数据库或 `.clangd` 配置。

### 路线一：使用 `compile_commands.json`（推荐）

适合 CMake、Meson、Makefile 等有真实构建系统的项目。

- **CMake**：

  ```bash
  cmake -S . -B build -DCMAKE_EXPORT_COMPILE_COMMANDS=ON
  ```

  然后任选其一：

  1. 在项目根目录创建软链接：

     ```bash
     ln -s build/compile_commands.json compile_commands.json
     ```

  2. 或在项目根目录创建 `.clangd`，指定构建数据库目录：

     ```yaml
     CompileFlags:
       CompilationDatabase: build
     ```

- **Makefile**：

  ```bash
  bear -- make
  # 或
  compiledb make
  ```

  生成后同样建议放到项目根目录，或通过 `.clangd` 的 `CompilationDatabase` 指定位置。

- **Meson / Ninja**：使用 Meson 配置 build 目录后通常会生成 `compile_commands.json`，再通过软链接或 `.clangd` 指定即可。

### 路线三：使用项目 `.clangd` 配置

如果项目没有编译数据库，或需要在编译数据库之外补充 include 路径和编译参数，可以在项目根目录放置 `.clangd`：

```yaml
CompileFlags:
  CompilationDatabase: build
  Add:
    - -Iinclude
    - -Isrc
    - -std=c++20
    - -Wall

Index:
  Background: Always
```

说明：

- `CompilationDatabase`：指定 `compile_commands.json` 所在目录（如 `build`），项目根目录已有 `compile_commands.json` 时可省略
- `CompileFlags.Add`：补充项目头文件搜索路径和编译选项，例如 `-Iinclude`、`-Isrc`
- `.clangd` 属于项目级配置，建议跟随具体项目提交，不要把这些路径硬编码到 nvim 全局配置中
