class Nutria < Formula
  desc "Programming language for predictable scripts and CLI tools"
  homepage "https://nutrialang.org/"
  version "0.58.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.58.0/nutria-v0.58.0-darwin-arm64.tar.gz"
      sha256 "af2035dd5d811a2651cf7ea61d2f93f463250766db0404364818c145eee57657"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.58.0/nutria-v0.58.0-darwin-amd64.tar.gz"
      sha256 "9029a5822d8eaa3164d4d8d1bf3196d2dad9aa35675caa620d9f57c9d50e1249"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.58.0/nutria-v0.58.0-linux-arm64.tar.gz"
      sha256 "4e1f2f32cfa03c5e3f48d20a7c9e531c76fa1ff278c9602c51b3f5c5f451c3b4"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.58.0/nutria-v0.58.0-linux-amd64.tar.gz"
      sha256 "7146817f1afe75ffb8df4e6833a7084fe7db3e4e920357b2347f83e0484d1215"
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
