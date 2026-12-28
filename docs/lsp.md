# LSP 与项目之间的细节

## C/C++

`clangd` 已启用 `--enable-config` 和 `--query-driver`，可以读取项目 `.clangd` 配置并获取系统编译器头文件路径。

### 路线一：使用 `compile_commands.json`（推荐）

适合 CMake、Meson、Makefile 等有真实构建系统的项目。

- **CMake**：

  ```bash
  cmake -S . -B build -DCMAKE_EXPORT_COMPILE_COMMANDS=ON
  ```

  然后在项目根目录创建 `.clangd`，指定构建数据库目录：

  ```yaml
  CompileFlags:
    CompilationDatabase: build
  ```

- **Makefile**（推荐使用 `bear`）：

  ```bash
  bear -- make
  ```

  如果 `bear` 不可用，也可以使用 `compiledb`：

  ```bash
  compiledb make
  ```

  生成后同样建议放到项目根目录，或通过 `.clangd` 的 `CompilationDatabase` 指定位置。

- **Meson / Ninja**：使用 Meson 配置 build 目录后通常会生成 `compile_commands.json`，再通过 `.clangd` 指定即可。

### 路线三：使用项目 `.clangd` 配置

如果项目没有编译数据库，或需要在编译数据库之外补充 include 路径和编译参数，可以在项目根目录放置 `.clangd`：

```yaml
CompileFlags:
  CompilationDatabase: build
  Add:
    - -I../include
    - -I../src
    - -std=c++20
    - -Wall

Index:
  Background: Build
```

说明：

- `CompilationDatabase`：指定 `compile_commands.json` 所在目录（如 `build`），项目根目录已有 `compile_commands.json` 时可省略
- `CompileFlags.Add`：补充项目头文件搜索路径和编译选项，例如 `-I../include`、`-I../src`
- 在没有 `compile_commands.json` 时，clangd 会以源文件所在目录作为工作目录执行 fallback 命令，因此 `-I` 相对路径是相对于源文件目录解析的；例如源文件在 `src/`、头文件在 `include/` 时应使用 `-I../include`，或改用路线一的编译数据库
- `Index.Background` 合法值为 `Build` 或 `Skip`；`Build` 表示在构建时于后台建立索引
- `.clangd` 属于项目级配置，可跟随项目提交
