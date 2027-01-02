---
name: homebrew-packaging
description: >
  在 Homebrew tap 中创建、新增或更新 cask/formula，根据软件名称、上游仓库、版本或发布下载链接
  生成配方，确认架构、系统要求、SHA-256、安装产物和 zap，并运行不依赖 tap 注册的离线审计。
  当用户要求添加 Homebrew 配方、编写 cask/formula 或更新软件版本时使用。
  优先离线验证，仅为补齐必要元数据或安装产物信息联网；遵守项目联网授权限制。
  不用于仅安装软件、brew 环境排障、纯命令解释或只审查现有改动。
compatibility: 校验需要本机已安装 Homebrew 及其 Ruby 审计和样式依赖；先复用 Homebrew gem 与缓存中的 Ruby 库，再询问是否安装真正缺失的依赖。选择题提问使用 AskUserQuestion 工具，不可用时退化为对话中的文本选项提问。
---

# Homebrew 配方创建与更新

## 目标与范围

创建最小、可维护、有证据支持的配方，优先复用项目验证工具，不为了单个新配方生成临时审计命令。
默认输出代码与验证结果，不执行安装、不自行提交。

本 skill 与脚本属于项目资源。文中单独出现的 `scripts/`、`tests/`、`references/` 短路径相对本 skill.md 所在目录；
第 3、5 步的完整命令示例为从 Git 仓库根运行的路径（本仓库即 `.agents/skills/homebrew-packaging/...`）。
两个基准不可混用，执行前按 skill 实际位置解析。

## 输入与触发

- 接受软件名、上游仓库 URL、指定版本、发布页或下载 URL；优先从已有配方和可信上游补齐缺项。
- token 按 Homebrew tokenization 判定（无空格驼峰名直接全小写，如 `SpacePreview` → `spacepreview`，同 `QuickRecorder` → `quickrecorder` 先例）；与用户写法不一致时在交付中说明。
- 用户指定版本时固定该版本，不因发现更新版本而擅自升级。
- 用户只给软件名且存在同名项目时，先确认上游；不要猜仓库或下载域名。
- 当主要任务为安装、系统排障、纯说明或代码审查时，不执行此创建流程。

## 硬边界

1. **先读项目 `AGENTS.md`、Git 状态和同类配方。** 项目规则比通用建议更具体；发生冲突时指出并请求用户选择。
2. 不修改已安装 tap 的副本，不为文件级校验创建、替换或软链 tap，不混入用户已有改动。
3. 不编造 SHA-256、Intel 下载 URL、bundle identifier、最低系统要求或清理路径。
4. 不通过 `sha256 :no_check`、占位摘要、弱化系统要求或跳过审计掩盖缺失信息。
5. 验证必须遵循第 5 步的依赖预检与网络授权边界；未确认完整依赖前不得运行 validator/style。
6. 完整安装包只能经 `scripts/inspect.rb` 下载到 Homebrew 缓存；不得用 `curl`/`wget` 下载完整制品到临时目录。元数据查询仍按联网授权规则执行。
7. 仅加载可信本地 Ruby 配方；内容加载不是安全沙箱。不静默执行下载包内程序、安装器或发布脚本；
   是否运行内部 app 做验证由用户决定，确认后按第 3 步流程执行并清理验证痕迹。
8. 不把离线审计通过说成真实安装、签名、公证或跨平台验证通过。
9. 只有用户当轮明确要求提交，才使用提交工具；用户告知上次已提交不构成本轮授权。

## 联网策略：必要信息可以查，验收默认离线

先判断缺少的信息是否影响配方正确性，再选择最小请求。联网前说明目的，不重复查询已确认的内容。
**本 skill 不授予绕过项目或工具权限的能力。** 若项目要求每次联网明确授权，查询 API、文档和下载都先取得授权。
用户要求“生成配方”或提供 URL，不自动等同于批准安装、重装或在线审计。

| 操作 | 使用条件 |
| --- | --- |
| 查询官方文档、发布 API、固定版本的源码配置 | 本地证据不足，且需要确认版本、摘要、架构、安装产物或数据目录；允许必要、定向查询 |
| 用 `scripts/inspect.rb` 下载安装包到 Homebrew 缓存（不安装） | 本地证据不足以确认 app 名称、bundle id、最低系统版本、架构或签名，或 zap 需要运行时取证时；用 questionnaire 明确询问是否授权下载并运行临时 app（ad-hoc/未公证时先说明风险）。**选择只下载只完成制品元数据核验，不完成 zap 取证；不得把仅下载作为 cask 的完整检查结果。** 用户已明确授权运行时核验时不重复提问 |
| 人工解包或只读查看安装包 | inspect.rb 支持 dmg/pkg/zip/tar.gz/.app；其他格式（如 7z、rar）人工解包后传解包目录或 `.app` 路径用 `--file` 复核，不启动软件 |
| 运行安装包内 app 获取真实 zap 路径（拷贝临时目录、清理痕迹，不安装） | 用户在选择题中选择“下载并运行验证”后，用 `--run --yes` 执行；脚本只删除本次运行新增的路径；运行未签名/未公证应用前说明风险；输出逐项报告产生与否 |
| `brew livecheck`、`brew audit --online`、`brew audit --new` | 不是默认验收；确需时取得当轮明确授权。`--new` 不能当离线严格检查使用 |
| `brew install`、`reinstall`、`upgrade`、实际 `test do` | 改变环境或执行软件；只有用户单独要求/授权才执行 |

优先官方 API 和源码，不用搜索摘要代替安装元数据。需搜索时用英文定向查询，读取找到的官方原文。
工具只能提供解释性摘要、访问失败或证据冲突时，先说明不确定性，不把推测填入配方。


## 标准流程

### 1. 勘察与分类

- 查看项目规则、工作树状态、`Casks/`、`Formula/`、README 和现有验证脚本；只读最相关的同类文件。
- 检查同名配方是否已存在或归档，确定是新增、更新还是恢复，避免重复创建。
- 桌面 app、DMG/app 安装分发一般使用 cask；源码构建和命令行工具一般使用 formula。
  按软件实际安装方式判断，不把用户口语中的“配方”机械解释为 `Formula`，也不只凭文件扩展名判断。
- 确认输出 token、文件名、用户指定版本及本次改动范围。

### 2. 获取摘要与发布信息

对于 GitHub Releases，优先查询用户指定的 tag：

```text
https://api.github.com/repos/<owner>/<repo>/releases/tags/<tag>
```

- 从 `assets` 中精确匹配目标文件的 `name` 和 `browser_download_url`，不要取源码归档或 `.sig` 的摘要。
- 检查 `digest` 是否为非空 `sha256:<64 位十六进制>`，可用时去掉 `sha256:` 前缀写入配方。
- 摘要来自 API 时记录这一来源；没有下载并自行计算就不要声称“已重新校验安装包”。
- `digest` 缺失、为空、格式不正确时，先找可信 SHA-256 清单或精确版本的本地缓存，再按联网策略下载目标包计算。
- MD5 清单、签名文件内容和 app 归档摘要不能代替对应 DMG 的 SHA-256。
- 用户选择下载核验后（选择题选项①/②），脚本会在本地实测下载文件的 SHA-256：与 API digest 一致即双重确认，不一致时立即停下核对（asset 可能被替换）。
- 只为需求所需的架构生成分支；只有 aarch64 安装包时不要推测存在 x64 包。

非 GitHub 上游按同一原则处理：用户指定版本、精确 artifact、可信摘要、最小下载。

### 3. 核对安装与卸载元数据

按证据强度判断：精确版本的制品检查（若用户选择运行验证则包含运行实况）优先；其次是固定 tag 的上游源码/打包配置与适用版本的上游 cask；最后才是本机安装痕迹。主分支资料只能补充，不可代替目标 tag 证据。

当本地证据不足且需检查制品时，先按联网策略说明目的并取得必要授权。使用 `scripts/inspect.rb`；完整下载落入 Homebrew 缓存，不安装。支持 dmg、pkg、zip、tar.gz/tgz 与已解包的 `.app`：

```sh
# 默认优先用仓库 Justfile 中的 recipe
just inspect winc arm64
just inspect winc x64

# 检查已有缓存文件（token 可选，用于配方版本比对）
just inspect-file ~/Library/Caches/Homebrew/downloads/<已缓存的安装包> [token]

# 仅在用户明确选择运行验证后执行；不安装应用
just inspect-run <已缓存的安装包> <token>
```


仅当 `just` 命令或仓库根目录 `Justfile` 不存在时，才使用底层等价命令：

```sh
HOMEBREW_NO_AUTO_UPDATE=1 brew ruby .agents/skills/homebrew-packaging/scripts/inspect.rb -- Casks/<token>.rb --arch arm64
HOMEBREW_NO_AUTO_UPDATE=1 brew ruby .agents/skills/homebrew-packaging/scripts/inspect.rb -- --file <path> [--cask Casks/<token>.rb]
HOMEBREW_NO_AUTO_UPDATE=1 brew ruby .agents/skills/homebrew-packaging/scripts/inspect.rb -- --file <path> --cask Casks/<token>.rb --run --yes
```

若 `just` 或 `Justfile` 缺失，才使用上列等价底层命令；若两者都存在但 recipe 缺失，报告配置阻塞。recipe 执行返回失败时按其实际报错排查，不以直接运行底层命令重试。

inspect 输出 app 名称、bundle ID、最低系统版本、架构、签名/公证状态、版本匹配和 zap 候选。名称以制品为准；签名证据用于决定是否写 Gatekeeper caveat。候选路径不是配方证据，不能仅凭 bundle ID 猜测清理项。

**最低系统版本取证顺序（硬约束）：** 只允许用 `just inspect <token> <arch>`（或 `just inspect-file` / `scripts/inspect.rb`）从制品 `Info.plist` 的 `LSMinimumSystemVersion` 取值，再按 [cask 编写准则](references/cask-guidelines.md) 的符号映射写入配方。不得用源码构建脚本、上游 plist、README 或发布说明作为最低版本依据。仅当 inspect 确实取不到（格式不支持、制品缺该键、下载失败等）时，才停下来用 questionnaire 询问用户是否允许改用源码/上游佐证，并在交付中标注该证据等级；未获允许前保持阻塞，不猜测补齐。

**下载决策：**上游 cask 已提供适用版本的可靠 zap 时直接复用，不必为此单独下载。否则需下载 DMG 才能补齐元数据或验证时，使用 questionnaire 单选（附文件大小和目的）：① 下载并运行验证（推荐）；② 仅下载核验；③ 跳过，改用固定版本源码/上游文档证据并披露限制。用户已明确要求核验时不重复提问。运行未签名/未公证应用前说明风险；`--run --yes` 只删除本次运行新增的痕迹。

**zap 决策：**新 cask 若下载 DMG，必须在获得用户明确运行授权后使用 `just inspect-run` 检查 app 启动期间及退出后新增的数据路径；脚本会运行临时副本、尝试关闭 app，并仅清理本次新建的路径。将有证据属于应用自身的数据路径纳入 zap；没有新增路径时不添加 zap。用户只授权下载而未授权运行，或运行未能完成时，必须将 zap 取证标为未完成并在交付说明，不得用 bundle-ID 候选冒充证据；可继续其他有证据部分，但不能称完整完成 zap 核验。共享数据、用户文档/笔记库或归属不清路径排除并说明原因。若无需下载 DMG，只能把固定版本上游文档/源码明确记载的应用专属路径作为替代证据，并按本流程先取得用户许可。具体 stanza 与数组格式遵循 [cask 编写准则](references/cask-guidelines.md)。

pkg/installer 的卸载必须依据上游安装行为确认，不能照搬 app 的卸载策略。inspect 支持 pkg；其他支持格式按上方清单，未支持格式（如 7z、rar）可人工解包后用 `--file` 复核，不得下载完整制品到临时目录。

### 4. 编写配方并更新 README

从 `references/cask-template.rb` 或 `references/formula-template.rb` 复制到 `Casks/<token>.rb` / `Formula/<token>.rb`，替换全部占位符并移除未用注释。按前面确认的版本、精确资产 URL 与摘要填充必需字段；只声明有证据的架构与 artifact，并按证据添加 livecheck、uninstall、zap、caveats 或 formula 的 install/test do。按项目约定只更新对应 README 条目，不混入无关改动。

cask stanza 顺序、弃用 API 和具体写法遵循 [cask 编写准则](references/cask-guidelines.md)；formula 遵循 [formula 编写准则](references/formula-guidelines.md)。网络失败或关键元数据缺失时保留阻塞状态，不以猜测补齐。排查校验失败按根因处理，不按报错条数推断缺陷数。

### 5. 离线验证

先确认 `command -v just` 成功且仓库根目录有 `Justfile`；满足时始终使用对应的 `just` recipe。若 recipe 缺失，报告配置阻塞；recipe 返回失败时按实际报错排查，不改走底层命令。只有 `just` 命令或仓库 `Justfile` 不存在时，才使用对应底层命令。

```sh
# 有 Justfile 时优先
just validate Casks/nomo.rb Formula/mole.rb
just validate-all
just validate-scripts
just style-scripts

# 仅 just 或 Justfile 不存在时使用以下等价命令
HOMEBREW_NO_AUTO_UPDATE=1 brew ruby .agents/skills/homebrew-packaging/scripts/validate.rb -- Casks/nomo.rb Formula/mole.rb
HOMEBREW_NO_AUTO_UPDATE=1 brew ruby .agents/skills/homebrew-packaging/scripts/validate.rb -- --all
HOMEBREW_NO_AUTO_UPDATE=1 brew ruby .agents/skills/homebrew-packaging/tests/validate_test.rb
HOMEBREW_NO_AUTO_UPDATE=1 brew ruby .agents/skills/homebrew-packaging/tests/inspect_test.rb
HOMEBREW_NO_AUTO_UPDATE=1 brew style .agents/skills/homebrew-packaging/scripts/validate.rb .agents/skills/homebrew-packaging/tests/validate_test.rb .agents/skills/homebrew-packaging/scripts/inspect.rb .agents/skills/homebrew-packaging/tests/inspect_test.rb
```

配方路径/目录校验、全量配方校验、脚本测试和脚本样式分别使用对应 recipe；不要用底层命令绕过现存 recipe。


- 默认必须指定文件/目录；`--all` 不能与路径混用，且锚定**脚本所在 Git 仓库**，不取调用目录。
- 使用其他项目的 skill 副本时，先确认脚本所属仓库；验证不同目标仓库时传明确文件/目录，不使用 `--all`。
- 退出码：`0` 全部通过，`1` 审计/样式失败，`2` 参数或环境错误。逐项修复并重跑相关文件。
- 脚本按内容加载 cask/formula，执行严格审计后批量检查样式；不注册 tap，也不自行安装依赖。发现缺库时按下述缓存优先流程处理，再重跑同一验证命令。
- 不重新生成审计命令，不复制出第二套验证实现。Homebrew 内部 API 变化时修复附带脚本并运行测试。
- **Ruby gem cache first:** use the exact Homebrew Ruby executable for every inspection and install. Determine its ABI with `brew ruby -e 'print RbConfig::CONFIG["ruby_version"]'`; inspect `Gem.path`, `$HOMEBREW_CACHE/vendor-bundle/ruby/<ruby_version>`, and `Gem.user_dir`. Read the active Homebrew `Gemfile.lock` and compare current-platform locked versions against cached gemspecs; verify native extensions load under that Ruby. A cached gem directory with the wrong locked version or an extension built for another Ruby is not reusable. Do not run Bundler or the validator while any required dependency is missing/incompatible or may trigger implicit resolution. Reuse compatible cached gems first; if a required gem is genuinely absent, ask before network access. After authorization, install only missing locked gems with the same Homebrew Ruby and `--install-dir "$HOMEBREW_CACHE/vendor-bundle/ruby/<ruby_version>" --ignore-dependencies`, explicitly including locked transitive dependencies and the correct Darwin platform where needed. Recheck the complete lock set and extensions before validation.
- **Nix-managed Homebrew:** identify it by whether active Homebrew files cannot safely accept the required local configuration—not by a missing gem or `require "rubocop"` failure. Never probe by writing to immutable files. If files cannot be changed, use a writable `cp -aL` temporary copy and change only that copy. First capture `brew ruby -e 'print Gem.ruby'` and verify that exact executable runs; verify the copy actually controls `HOMEBREW_LIBRARY_PATH` and `Gem.path` before continuing. Preserve Nix-injected variables unless their roles are understood; setting `HOMEBREW_LIBRARY` alone may be overwritten. If the runtime or wrapper cannot be redirected safely, stop and report the blocker; never edit `/nix/store` or guess another Ruby. Once paths are verified, redirect the copied `RUBY_BUNDLE_VENDOR_DIRECTORY` to the reusable Homebrew cache and establish any temporary style config inside the copy only. Then verify all locked dependencies/extensions and run the validator against explicit tap paths.
  - Practical recipe (verified on macOS with nix-homebrew): `cp -aL /opt/homebrew/Library "$TMP/Library"` (and copy `bin/brew` to `$TMP/brew`). `cp -aL` inherits Nix's read-only file modes, so run `chmod -R u+w "$TMP"` before deleting or replacing anything, and `chmod u+w` the copied `brew` before editing it. Replace only `export HOMEBREW_LIBRARY="/opt/homebrew/Library"` in the copy with `$TMP/Library`; leave other Nix-exported vars intact.
  - Replace `$TMP/Library/Homebrew/vendor/bundle/ruby` with a symlink to `$HOMEBREW_CACHE/vendor-bundle/ruby` (delete the copied tree first, after `chmod -R u+w`). This makes `Gem.path` resolve to the reusable cache and load locked gems such as `rubocop` without installing.
  - The style run needs the Ruby style config, which lives at the *Library* root (one level above `Homebrew/`), not inside `Homebrew/`: copy `.rubocop.yml` and `tap_rubocop_style.yml` from the Nix Library root into `$TMP/Library/` or style fails with `Configuration file not found: $TMP/Library/.rubocop.yml`. `cp -aL /opt/homebrew/Library` does not carry these files because the active `/opt/homebrew/Library` is itself a symlink tree pointing at the Nix store.
  - Confirm with `HOMEBREW_NO_AUTO_UPDATE=1 "$TMP/brew" ruby -e 'puts HOMEBREW_LIBRARY_PATH; puts Gem.path; require "rubocop"'` and expect the copy path plus the cache gem path, then run the repo `just` recipe with `PATH="$TMP:$PATH"` so the recipe's `brew` hits the copy.
- Offline flags do not prevent dependency resolution from querying remote metadata. If the full compatible dependency set cannot be proven local, stop before validation and request authorization rather than allowing implicit network access.
- tap 级审计和跨 OS × 架构模拟不在脚本范围内，也不作为本仓库验收手段；用户要求扩大检查时，先说明局限与联网代价。
- 本节的命令示例、退出码与 `--all` 规则与项目 `AGENTS.md` 的校验约定同源；修改任一处需同步另一处。

### 6. 交付

给出：修改文件、版本/平台/架构、摘要和元数据证据来源、关键安装/清理信息、验证命令与结果，以及未验证项。区分 API 摘要与实测摘要、离线审计与真实安装；说明 zap 的证据等级。没有当轮提交授权时不提交。

## 自检与回归

- [ ] 类型、token、版本和 artifact 精确匹配；模板占位符全部替换。
- [ ] 摘要来源、架构、系统要求及 app/binary/uninstall/zap 路径有依据；若下载 DMG，zap 取证必须运行时检查，除非用户明确拒绝并将其标为未完成。
- [ ] zap 删除影响已披露；未验证项没有冒称通过。
- [ ] 项目规则与联网授权边界已遵守，README 仅含相关条目。
- [ ] 文件级审计、样式及 diff 检查通过；失败/阻塞项明确说明。

迁移或修改验证脚本后，按第 5 步的条件选择 Justfile recipe 或底层等价命令执行回归测试。

查看 [评估用例](references/evaluation.md) 检查触发准确性、联网边界与交付质量。
