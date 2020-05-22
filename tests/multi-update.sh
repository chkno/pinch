#!/bin/sh

set -e

repo_dir="`mktemp -d`"
repo="$repo_dir/repo"
git init "$repo"
(
  cd "$repo"
  echo Contents > test-file
  git add test-file
  git commit -m 'Commit message'
)

conf1="`mktemp`"
cat > "$conf1" <<EOF
[foo]
git_repo = file://$repo
git_ref = master
EOF

conf2="`mktemp`"
cat > "$conf2" <<EOF
[bar]
alias_of = foo
EOF

python3 ./pinch.py pin "$conf1"
python3 ./pinch.py pin "$conf2"

actual_env_command=`python3 ./pinch.py update --dry-run "$conf1" "$conf2"`

rm -rf "$repo_dir" "$conf1" "$conf2"

expected_env_command_RE='^nix-env --profile /nix/var/nix/profiles/per-user/[^/]+/channels --show-trace --file '\''<nix/unpack-channel.nix>'\'' --install --from-expression '\''f: f \{ name = "(repo-[0-9]{10}-[0-9a-f]{11})"; channelName = "bar"; src = builtins.storePath "/nix/store/.{32}-\1.tar.xz"; \}'\'' '\''f: f \{ name = "\1"; channelName = "foo"; src = builtins.storePath "/nix/store/.{32}-\1.tar.xz"; \}'\''$'

if echo "$actual_env_command" | egrep "$expected_env_command_RE" > /dev/null;then
  echo PASS
else
  echo "Output:   $actual_env_command"
  echo "does not match RE: $expected_env_command_RE"
  exit 1
fi
