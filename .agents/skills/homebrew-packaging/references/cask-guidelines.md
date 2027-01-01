# cask 编写准则

本文只规定 cask stanza 的结构与写法。版本、下载、证据等级、zap 决策和验证顺序以主流程 [`SKILL.md`](../SKILL.md) 为准，避免规则重复维护。

## 基础 stanza

- token 与文件名一致；无空格驼峰名按 Homebrew tokenization 转小写，如 `SpacePreview` → `spacepreview`。
- 必填 stanza：`version`、`sha256`、`url`（可插值）、`name`、`desc`、`homepage`。
- `desc` 以大写字母开头、不以 name 开头，用一句话说明功能；以本机 Homebrew 的 `Cask/Desc` cop 检查结果为准。`homepage` 带协议并以 `/` 结尾。
- 只有上游同一 release 明确提供双架构包时才使用双架构：`arch arm: "arm64", intel: "x64"`，对应两个 SHA-256，URL 使用 `#{arch}`。不可推测缺失架构的 URL 或摘要。
- 若同一 release 同时提供分别构建的 x64 与 arm64 包，默认只添加 arm64 包（`depends_on arch: :arm64`）；只有用户明确要求 Intel 支持时才加入 x64 分支。单个 universal 包按其真实架构支持处理，不视为两个独立包。

## 架构与系统要求

- macOS 专属应用必须声明 `depends_on :macos`。
- 单架构发行需明确声明架构依赖，例如 `depends_on arch: :arm64`。
- 最低 macOS 版本**只能**来自 `just inspect` 读到的制品 `LSMinimumSystemVersion`（取证顺序与例外见主流程 [`SKILL.md`](../SKILL.md) 第 3 步），并**写入配方**：制品给出 13.0 → `depends_on macos: :ventura`（对照 `MacOSVersion::RELEASES`：12 为 `:monterey`、14 为 `:sonoma`、15 为 `:sequoia`、26 为 `:tahoe`）。`brew audit --online` 的 `audit_min_os` 会读取制品 `LSMinimumSystemVersion`，若高于 `HOMEBREW_MACOS_OLDEST_ALLOWED`（当前 11）而配方未声明，CI 会报错并自动改写为对应符号；只写 `depends_on :macos`（等价最低 11）仅在制品本身要求 11 或更低时才正确。

## stanza 顺序

以本机 Homebrew 的 `STANZA_GROUPS` 为准：版本/下载信息 → `livecheck` → `auto_updates`、`conflicts_with`、`depends_on` → artifacts → `*_steps` → `uninstall` → `zap` → `caveats`。`caveats` 必须位于 `zap` 之后。

## livecheck

- 按上游真实 tag 和发布策略编写；声明本身的检查不等于联网执行。
- GitHub Releases 通常使用 `url :url` 与 `strategy :github_latest`；需要正则时写 `regex`，并确认带 `v` 的 tag 是否能正确转换为配方版本。

## 安装步骤与弃用 API

- 不使用已弃用的 `preflight` / `postflight`，改用 `preflight_steps` / `postflight_steps` / `uninstall_preflight_steps` / `uninstall_postflight_steps`。
- 步骤中写文件使用 `write_file`，不用 `File.write`；默认 `base: :staged_path`，内容中用 `{{appdir}}`，不要用 Ruby 插值 `#{appdir}`。
- Keep every `*_steps` block limited to Homebrew's allowed step DSL calls. `Cask/InstallSteps` can flag Ruby expressions inside a block, including interpolation such as `#{HOMEBREW_PREFIX}` in a shell heredoc.
- For shell passed to `run`, use a quoted heredoc delimiter such as `<<~'EOS'` when Ruby interpolation is not intended. Resolve paths only through variables or commands confirmed in the lifecycle environment; prefer a canonical step DSL call when available.
- 修改后根据校验报告重跑相关 cops，尤其是 `Cask/InstallSteps`；不要只依赖 `--fix`。

## uninstall、zap 与 caveats

- `uninstall` 必须覆盖真实安装动作；pkg 安装还应依据上游行为处理 `pkgutil` 等安装收尾信息，不能照搬 app 的卸载策略。
- `zap` 必须精确列出有证据的应用专属路径；证据标准、上游数据目录处理及运行验证流程见主流程第 3 步。不要批量套常见目录模板、用宽泛通配符，或把未经证实的 bundle-ID 候选写入配方。
- `zap trash` 只有一个路径时直接写字符串（如 `zap trash: "~/Library/…"`），不要写单元素数组。
- `caveats` 只写用户安装后需要知道且有证据的事项，包括签名/公证与 Gatekeeper、手动权限或系统设置交互。若 `zap` 会删本地数据，应说明删除范围；不要把未经确认的签名状态写成确定结论。

## 模板与排错

- 从 `references/cask-template.rb` 复制到仓库 `Casks/<token>.rb`，替换全部占位符并移除未用注释，再运行主流程第 5 步验证。
- 不盲信 `brew style --fix` 对描述文案的自动修改；校验报错按根因排查，一个 stanza 问题可能触发多条错误。
- 示例：`Casks/spacepreview.rb`（双架构）、`Casks/nomo.rb`（单架构）、`Casks/winc.rb`（单路径 zap）。
