class Plx < Formula
  desc "Dart CLI tool for project file monitoring and tooling automation"
  homepage "https://github.com/appboypov/homebrew-plx"
  version "0.46.1"
  depends_on "python@3.12"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma
    url "https://github.com/appboypov/homebrew-plx/releases/download/v#{version}-prod/plx-macos-arm64.tar.gz"
    sha256 "995d7a428fa01ee282f4dab561f509dfa5e2ce81f0570508b25898fbe993fa3a"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/appboypov/homebrew-plx/releases/download/v#{version}-prod/plx-linux-x64.tar.gz"
    sha256 "c40978a0de6622c93d387ebc2ff3acd32308d62aecee19f0b61754688c12f180"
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
