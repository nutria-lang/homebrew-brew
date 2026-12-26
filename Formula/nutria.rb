class Nutria < Formula
  desc "Programming language for predictable scripts and CLI tools"
  homepage "https://nutrialang.org/"
  version "0.52.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.52.0/nutria-v0.52.0-darwin-arm64.tar.gz"
      sha256 "322aaf708ee8ffca89ac522b2beffecbac8b80e051838db99d96b5e1cbf84b27"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.52.0/nutria-v0.52.0-darwin-amd64.tar.gz"
      sha256 "973b11880ac9f701e2610afacb86fab6956cda51ec9046dc78422e9cccdda0c3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.52.0/nutria-v0.52.0-linux-arm64.tar.gz"
      sha256 "b18ec16faf11a0335fea367b5a303bfff996a1feff188a4f303d762fc93d7b25"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.52.0/nutria-v0.52.0-linux-amd64.tar.gz"
      sha256 "3ab325e163e6314939c61fac616b685336ad1215b80bb680e4a82023f071318d"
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
