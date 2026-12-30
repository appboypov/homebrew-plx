class Plx < Formula
  desc "Dart CLI tool for project file monitoring and tooling automation"
  homepage "https://github.com/appboypov/homebrew-plx"
  version "0.46.2"
  depends_on "python@3.12"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma
    url "https://github.com/appboypov/homebrew-plx/releases/download/v#{version}-prod/plx-macos-arm64.tar.gz"
    sha256 "fa54a3eb1276be2d283f52b5253b34401527d3165498db6fd81063d6242b0224"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/appboypov/homebrew-plx/releases/download/v#{version}-prod/plx-linux-x64.tar.gz"
    sha256 "63d168a9c34d24abf6bc01a845fc8f2b1c2c55d5e077d56926967db1fe4800de"
  end

  def install
    bin.install "bin/plx"
    libexec.install Dir["libexec/*"]
    (share/"licenses").install Dir["share/licenses/*"]
    (share/"plx").install "share/plx/runtime.json"
  end

  test do
    ENV["HOME"] = testpath.to_s
    ENV["XDG_CACHE_HOME"] = (testpath/"cache").to_s
    assert_match version.to_s, shell_output("#{bin}/plx --version")
  end
end
