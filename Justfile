set positional-arguments

# 默认显示可用命令。
default:
    @just --list

# 校验指定配方文件或目录；路径传给脚本，不要省略。
validate *targets:
    #!/usr/bin/env bash
    set -euo pipefail
    if (($# == 0)); then
        echo '用法：just validate <文件或目录...>' >&2
        exit 2
    fi
    exec env HOMEBREW_NO_AUTO_UPDATE=1 brew ruby .agents/skills/homebrew-packaging/scripts/validate.rb -- "$@"

# 明确扫描 Formula/ 与 Casks/，不扫描 archive/。
validate-all:
    HOMEBREW_NO_AUTO_UPDATE=1 brew ruby .agents/skills/homebrew-packaging/scripts/validate.rb -- --all

# 验证 skill 脚本回归测试。
validate-scripts:
    HOMEBREW_NO_AUTO_UPDATE=1 brew ruby .agents/skills/homebrew-packaging/tests/validate_test.rb
    HOMEBREW_NO_AUTO_UPDATE=1 brew ruby .agents/skills/homebrew-packaging/tests/inspect_test.rb

# 下载并检查 cask 制品；架构只接受 Homebrew 配方标记 arm64 或 x64。
inspect token arch:
    #!/usr/bin/env bash
    set -euo pipefail
    token="$1"
    arch="$2"
    case "$arch" in
        arm64|x64) ;;
        *) echo "无效架构：$arch（仅支持 arm64 或 x64）；示例：just inspect myplayergo arm64" >&2; exit 2 ;;
    esac
    cask="Casks/$token.rb"
    if [[ ! -f "$cask" ]]; then
        echo "找不到 cask：$cask" >&2
        exit 2
    fi
    exec env HOMEBREW_NO_AUTO_UPDATE=1 brew ruby .agents/skills/homebrew-packaging/scripts/inspect.rb -- "$cask" --arch "$arch"


# 检查已有缓存文件，不重复下载
inspect-file path token="":
    #!/usr/bin/env bash
    set -euo pipefail
    file="$1"
    token="${2:-}"
    cask_args=()
    if [[ -n "$token" ]]; then
        cask="Casks/$token.rb"
        if [[ ! -f "$cask" ]]; then
            echo "找不到 cask：$cask" >&2
            exit 2
        fi
        cask_args=(--cask "$cask")
    fi
    exec env HOMEBREW_NO_AUTO_UPDATE=1 brew ruby .agents/skills/homebrew-packaging/scripts/inspect.rb -- \
        --file "$file" "${cask_args[@]}"



# 对已缓存安装包进行用户授权后的运行时验证。
inspect-run path token:
    #!/usr/bin/env bash
    set -euo pipefail
    cask="Casks/$2.rb"
    if [[ ! -f "$cask" ]]; then
        echo "找不到 cask：$cask" >&2
        exit 2
    fi
    exec env HOMEBREW_NO_AUTO_UPDATE=1 brew ruby .agents/skills/homebrew-packaging/scripts/inspect.rb -- \
        --file "$1" --cask "$cask" --run --yes
# 检查 skill 自带脚本的样式。
style-scripts:
    HOMEBREW_NO_AUTO_UPDATE=1 brew style .agents/skills/homebrew-packaging/scripts/validate.rb .agents/skills/homebrew-packaging/tests/validate_test.rb .agents/skills/homebrew-packaging/scripts/inspect.rb .agents/skills/homebrew-packaging/tests/inspect_test.rb
