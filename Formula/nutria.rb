class Nutria < Formula
  desc "Programming language for predictable scripts and CLI tools"
  homepage "https://nutrialang.org/"
  version "0.55.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.55.0/nutria-v0.55.0-darwin-arm64.tar.gz"
      sha256 "9e5678a7a4c06c4d36ee921208a2f03b010c752e0ac8954f3149c1a09cff4d1d"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.55.0/nutria-v0.55.0-darwin-amd64.tar.gz"
      sha256 "ebc1ef675866adce05e28ae018ed0a430663bbf3a4bb2a48d86f9ade7bce084c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.55.0/nutria-v0.55.0-linux-arm64.tar.gz"
      sha256 "9d4f2e32a6569ad5fcde9d514913fcb16e7d374f763cc219455d66c0ff37aa82"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.55.0/nutria-v0.55.0-linux-amd64.tar.gz"
      sha256 "9a4aa3cfadd46f875b146aed5c1578ec902d9d7cc73d96e718514a145e557dd3"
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
