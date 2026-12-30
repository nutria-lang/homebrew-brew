class Nutria < Formula
  desc "Programming language for predictable scripts and CLI tools"
  homepage "https://nutrialang.org/"
  version "0.57.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.57.0/nutria-v0.57.0-darwin-arm64.tar.gz"
      sha256 "8c871bffa8565fe88835a12374190e0ce500e124659134d163aeb53746ffab93"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.57.0/nutria-v0.57.0-darwin-amd64.tar.gz"
      sha256 "63bf123c23b90f9a7ebbfddc6cdba810f3c25b23e3c1c8f2eb0f4a52fad7aa38"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.57.0/nutria-v0.57.0-linux-arm64.tar.gz"
      sha256 "8c54af3cab889923b7e66b14e7abfe20305b3b1c070dc29443da0c9aed851857"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.57.0/nutria-v0.57.0-linux-amd64.tar.gz"
      sha256 "cb857a209502c2d49c10c9348ed813009b499b5f78838f6155930c1dc00df35c"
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
