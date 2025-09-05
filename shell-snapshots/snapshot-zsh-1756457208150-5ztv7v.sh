# Snapshot file
# Unset all aliases to avoid conflicts with functions
unalias -a 2>/dev/null || true
# Functions
jenv () {
	type typeset &> /dev/null && typeset command
	command="$1" 
	if [ "$#" -gt 0 ]
	then
		shift
	fi
	case "$command" in
		(enable-plugin | rehash | shell | shell-options) eval "`jenv \"sh-$command\" \"$@\"`" ;;
		(*) command jenv "$command" "$@" ;;
	esac
}
proxy_off () {
	unset http_proxy https_proxy
	echo -e "终端代理已关闭。"
}
proxy_on () {
	export http_proxy=http://127.0.0.1:7890 
	export https_proxy=$http_proxy 
	echo -e "终端代理已开启。"
}
# Shell Options
setopt nohashdirs
setopt login
# Aliases
alias -- run-help=man
alias -- which-command=whence
# Check for rg availability
if ! command -v rg >/dev/null 2>&1; then
  alias rg='/Users/admin/.npm-global/lib/node_modules/\@anthropic-ai/claude-code/vendor/ripgrep/arm64-darwin/rg'
fi
export PATH=/Library/Java/JavaVirtualMachines/zulu-8.jdk/Contents/Home/bin\:/Users/admin/.trae/tools/maven/latest/bin\:/Users/admin/.trae/tools/gradle/latest/bin\:/Users/admin/.npm-global/bin\:/usr/local/bin\:/Users/admin/.local/bin\:/Users/admin/.codeium/windsurf/bin\:/Users/admin/.jenv/shims\:/Users/admin/.jenv/bin\:/opt/homebrew/bin\:/Library/Java/JavaVirtualMachines/zulu-8.jdk/Contents/Home/bin\:/Users/admin/.trae/tools/maven/latest/bin\:/Users/admin/.trae/tools/gradle/latest/bin\:/usr/local/bin\:/opt/local/bin\:/opt/local/sbin\:/usr/local/bin\:/System/Cryptexes/App/usr/bin\:/usr/bin\:/bin\:/usr/sbin\:/sbin\:/var/run/com.apple.security.cryptexd/codex.system/bootstrap/usr/local/bin\:/var/run/com.apple.security.cryptexd/codex.system/bootstrap/usr/bin\:/var/run/com.apple.security.cryptexd/codex.system/bootstrap/usr/appleinternal/bin\:/Library/Apple/usr/bin\:/opt/homebrew/bin\:/Applications/Trae.app/Contents/Resources/app/bin\:/Library/Java/JavaVirtualMachines/zulu-8.jdk/Contents/Home/bin\:/Users/admin/.trae/tools/maven/latest/bin\:/Users/admin/.trae/tools/gradle/latest/bin\:/Users/admin/.npm-global/bin\:/Users/admin/.local/bin\:/Users/admin/.codeium/windsurf/bin\:/Users/admin/.jenv/shims\:/Users/admin/.jenv/bin\:/opt/local/bin\:/opt/local/sbin\:/Users/admin/.cargo/bin\:/Users/admin/Library/Android/sdk/emulator\:/Users/admin/Library/Android/sdk/tools\:/Users/admin/Library/Android/sdk/tools/bin\:/Users/admin/Library/Android/sdk/platform-tool\:/Users/admin/Library/Android/sdk/emulator\:/Users/admin/Library/Android/sdk/tools\:/Users/admin/Library/Android/sdk/tools/bin\:/Users/admin/Library/Android/sdk/platform-tool
