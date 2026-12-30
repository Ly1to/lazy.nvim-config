# mini.surround 用法

用于给选中的文本 / 字段添加、删除、替换成对的包裹符（引号、括号、标签等）。

## 配置

插件声明位于 `lua/plugins/minisurround.lua`：

```lua
return {
  'nvim-mini/mini.surround',
  version = false,
  event = 'VeryLazy',
  opts = {
    mappings = {
      add = 'gsa',
      delete = 'gsd',
      replace = 'gsr',
      find = 'gsf',
      find_left = 'gsF',
      highlight = 'gsh',
    },
    respect_selection_type = true,
  },
}
```

### 为什么把默认的 `sa/sd/sr` 改成 `gs` 前缀

`flash.nvim` 在 normal/visual/operator 模式把 `s` 映射为 `flash.jump()`。如果沿用 mini.surround 默认的 `sa`、`sd`、`sr` 等以 `s` 开头的映射，Vim 在按下 `s` 时会等待 `timeoutlen`（默认 1 秒）判断是否还有后续按键，导致 flash 跳转有明显延迟。统一改成 `gs` 前缀后按 `s` 立即触发 flash，互不干扰。

### `respect_selection_type = true`

- linewise（`V`）选区添加包裹符时，包裹符会独占行（放在选中行的上下方）
- blockwise（`<C-v>`）选区添加时，会作用到选区每一行的首尾
- 关闭时则只在字符选区层面处理

## 映射与用法

| 操作 | 映射 | 示例 |
|---|---|---|
| 添加包裹 | `gsa` | 见下 |
| 删除包裹 | `gsd` | `gsd"` 删除最近的 `"`；`gsd(` 删除括号 |
| 替换包裹 | `gsr` | `gsr"'` 把 `"` 换成 `'`；`gsr({` 把 `()` 换成 `{}` |
| 向右查找包裹 | `gsf` | `gsf"` 跳到右侧 `"` 处 |
| 向左查找包裹 | `gsF` | `gsF"` 跳到左侧 `"` 处 |
| 高亮包裹 | `gsh` | `gsh"` 高亮当前 `"` 包裹 |

### 可视模式添加（先选中再按）

- `viw` 选中单词后：
  - `gsa"` → `"foo"`
  - `gsa'` → `'foo'`
  - `gsa(` → `( foo )`（带空格，见下方说明）
  - `gsa)` → `(foo)`（不带空格）
  - `gsa[` / `gsa]`、`gsa{` / `gsa}`、`gsa<` / `gsa>`
  - `gsat` → 添加标签（提示输入 tag 名）
  - `gsaf` → 包裹为函数调用（提示输入函数名）
  - `gsa?` → 交互式输入左右包裹符

### 普通模式添加（`gsa` + motion / textobject）

- `gsaiw"` → 给当前单词加引号
- `gsa$)` → 从光标到行尾包成 `(...)`
- 支持 `v:count` 前缀
- 添加/删除/替换后支持 `.` 重复（dot-repeat）

## 左括号与右括号的区别

mini.surround 内置规则中，`(`、`[`、`{`、`<` 作为**输出**时会带空格，而对应的右括号 `)`、`]`、`}`、`>` 不带空格：

- `gsa(` → `( foo )`
- `gsa)` → `(foo)`
- `gsd(` 可匹配带空格的括号（`( foo )`）
- `gsd)` 匹配紧贴内容的括号（`(foo)`）

如果希望左括号也不加空格，可在 `opts` 中添加 `custom_surroundings`：

```lua
custom_surroundings = {
  ['('] = { output = { left = '(', right = ')' } },
  ['['] = { output = { left = '[', right = ']' } },
  ['{'] = { output = { left = '{', right = '}' } },
  ['<'] = { output = { left = '<', right = '>' } },
},
```

## 相关设置

- `search_method`（默认 `cover`）：查找包裹符的策略，可选 `cover`、`cover_or_next`、`cover_or_prev`、`cover_or_nearest`、`next`、`prev`、`nearest`
- `n_lines`（默认 20）：在光标上下多少行范围内搜索包裹符
- `highlight_duration`（默认 500ms）：`gsh` 高亮持续时间
- 其他映射（如 `suffix_last`、`suffix_next`）可通过 `mappings` 自定义或设为空字符串禁用，完整说明见 `:h MiniSurround.config`
