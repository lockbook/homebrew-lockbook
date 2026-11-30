
class Lockbook < Formula
  desc "The private, polished note-taking platform."
  homepage "https://github.com/lockbook/lockbook"
  url "https://github.com/lockbook/lockbook/releases/download/26.11.30/lockbook-cli-macos.tar.gz"
  sha256 "e6e7c0ab1d1a5542dbf0600eb280f75a5cd5fff40aa9f3d4fcd4c2ff32d6459f"
  version "26.11.30"

  def install
    bin.install "lockbook"
    generate_completions_from_executable(bin/"lockbook", "completions")
  end
  def caveats
    <<~EOS
      If you haven't already, enable completions for binaries installed by brew: #{Formatter.url("https://docs.brew.sh/Shell-Completion")}
    EOS
  end
end
