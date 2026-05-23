require 'pathname'
require 'fileutils'

SRC_HOME = Pathname(ENV['HOME'] + '/.config')
DST_HOME = Pathname(ENV['HOME'])

def link(src, dst = '', type = :sym)
  # 非破壊的な sub を使用して FrozenError を回避
  src = src.sub(/^~\//, ENV['HOME'] + '/')
  dst = dst.sub(/^~\//, ENV['HOME'] + '/')
  src_path = Pathname(src)
  dst_path = Pathname(dst)
  src_path = SRC_HOME + src_path if src_path.relative?
  dst_path = DST_HOME + dst_path if dst_path.relative?

  # 宛先が（シンボリックリンクではない）ディレクトリ、またはパスがスラッシュで終わる場合はファイル名を補完
  if (dst_path.directory? && !dst_path.symlink?) || dst.end_with?('/')
    dst_path = dst_path + src_path.basename
  end

  Dir.glob(src_path).each do |s|
    s_path = Pathname(s)
    FileUtils.mkdir_p dst_path.dirname

    # 既存のファイルやシンボリックリンクがある場合は確実に上書きするため削除
    FileUtils.rm_rf dst_path if dst_path.exist? || dst_path.symlink?

    case type
    when :sym
      FileUtils.ln_s s_path, dst_path, force: true
    when :hard
      FileUtils.ln s_path, dst_path, force: true
    end
  end
end

if __FILE__ == $0
  # link '.gemrc'
  if RUBY_PLATFORM =~ /darwin\d/
    # VS Code 用設定
    link 'Code/settings.json', '~/Library/Application Support/Code/User/'
    link 'Code/keybindings.json', '~/Library/Application Support/Code/User/'

    # Antigravity IDE 用設定
    link 'Code/settings.json', '~/Library/Application Support/Antigravity IDE/User/'
    link 'Code/keybindings.json', '~/Library/Application Support/Antigravity IDE/User/'

    # Antigravity (旧) 用設定
    link 'Code/settings.json', '~/Library/Application Support/Antigravity/User/'
    link 'Code/keybindings.json', '~/Library/Application Support/Antigravity/User/'

    # Kimbie Light テーマ拡張機能
    link 'theme-kimbie-light', '~/.vscode/extensions/custom.theme-kimbie-light-1.0.0'
    link 'theme-kimbie-light', '~/.antigravity-ide/extensions/custom.theme-kimbie-light-1.0.0'
    link 'theme-kimbie-light', '~/.antigravity/extensions/custom.theme-kimbie-light-1.0.0'

    # iTerm2 Dynamic Profiles
    link 'iterm2/DynamicProfiles/KimbieDark.json', '~/Library/Application Support/iTerm2/DynamicProfiles/'
    link 'iterm2/DynamicProfiles/KimbieLight.json', '~/Library/Application Support/iTerm2/DynamicProfiles/'
  end
end
