class Nutria < Formula
  desc "Programming language for predictable scripts and CLI tools"
  homepage "https://nutrialang.org/"
  version "0.61.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.61.0/nutria-v0.61.0-darwin-arm64.tar.gz"
      sha256 "c9de7c930d3cbabf6094704e11ac99bd1d765f13c312ca865d98e8ef120488c9"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.61.0/nutria-v0.61.0-darwin-amd64.tar.gz"
      sha256 "dd2108151bc84303a8c78a2a2c9c0e0cec43c51752885c5b2240f1f07a7e7f5c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.61.0/nutria-v0.61.0-linux-arm64.tar.gz"
      sha256 "36813f9c81f18f68e0eef429b2c4040a333bb3f2b1245bc16e0d58ff4dd26d43"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.61.0/nutria-v0.61.0-linux-amd64.tar.gz"
      sha256 "3084266b2b91fddf3ee7b4b1bbbd3e80ec49e697e9a8bfd981d92d3634fdc203"
    end
  end

  def install
    bin.install "nutria"
    prefix.install "LICENSE", "NOTICE", "licenses"
  end

  test do
    assert_equal "nutria v#{version}\n", shell_output("#{bin}/nutria --version")
    (testpath/"hello.nutria").write <<~NUTRIA
      pkg main

      fun Main() { Println("Hello, Nutria!") }
    NUTRIA
    assert_equal "Hello, Nutria!\n", shell_output("#{bin}/nutria hello.nutria")
  end
end
