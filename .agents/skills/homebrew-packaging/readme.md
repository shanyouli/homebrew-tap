# Homebrew packaging skill 使用指南

用于在 Homebrew tap 中新增或更新 cask/formula，并按上游证据完成配方与离线校验。纯安装、环境排障、命令解释或代码审查请使用其他流程。

## 工作流程

1. 阅读仓库 `AGENTS.md`、现有配方和本 skill 的 `SKILL.md`。
2. 按上游证据确认版本、摘要、架构、安装产物、卸载与清理行为；不猜测缺失元数据。
3. cask 修改遵循 [`references/cask-guidelines.md`](references/cask-guidelines.md)，尤其保证 `*_steps` 块只包含允许的步骤 DSL。
4. 从仓库根目录运行项目规定的离线校验，例如：

   ```sh
   HOMEBREW_NO_AUTO_UPDATE=1 brew ruby .agents/skills/homebrew-packaging/scripts/validate.rb -- Casks/<token>.rb
   ```

## 安全边界

- 未经用户当次授权，不执行联网查询、下载或安装；完整安装包只能通过 skill 指定的 `scripts/inspect.rb` 下载到 Homebrew 缓存。
- 上游明确记录的应用专属数据目录即使包含用户创建的数据，也应按证据纳入精确 `zap`，并在 `caveats` 说明 `brew uninstall --zap` 的删除范围；不要仅因其含用户数据就省略。共享数据或归属不清的路径则排除并说明。
- 识别 Nix-managed Homebrew 的依据是活动 Homebrew 文件无法安全写入所需本地配置，不是 Ruby gem 缺失或 `require "rubocop"` 失败；先按主 skill 的条件判断，再决定临时副本回退。验证 Nix 临时副本时，必须确认 Ruby 可执行路径和实际生效的 library 路径。
- 不运行安装包内程序、不安装配方、不修改用户已有改动、不自行提交。
- 离线审计或样式通过不等于真实安装、签名、公证或跨平台验证通过。

完整流程、工具命令与例外处理见 [`SKILL.md`](SKILL.md)。
