class NutriaAccelerated < Formula
  desc "Experimental accelerated native edition of Nutria"
  homepage "https://nutrialang.org/"
  version "0.59.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.59.0/nutria-accelerated-v0.59.0-darwin-arm64.tar.gz"
      sha256 "9b73cd8e50c0b95fc8b75a933ddd2bc8914c582f01432a8c839876bef59a4a69"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.59.0/nutria-accelerated-v0.59.0-darwin-amd64.tar.gz"
      sha256 "b0a36c9988278919f7dc512306a784739f647723542a0601e6fba9d2f7b2ca51"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.59.0/nutria-accelerated-v0.59.0-linux-arm64.tar.gz"
      sha256 "8c08bd054b93a8ea3ba36ef4745ce8276ae050d2d16c19b64f2a64e731e0878a"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.59.0/nutria-accelerated-v0.59.0-linux-amd64.tar.gz"
      sha256 "1584815448158389145c1568df2e9be5a71ce98bd2d33c50aaaceb3d8ee698e5"
    end
  end

  def install
    bin.install "nutria-accelerated"
    prefix.install "LICENSE", "NOTICE", "licenses"
  end

  test do
    assert_equal "nutria v#{version}\n", shell_output("#{bin}/nutria-accelerated --version")
    (testpath/"hello.nutria").write <<~NUTRIA
      pkg main

      fun Main() { Println("Hello, Nutria!") }
    NUTRIA
    assert_equal "Hello, Nutria!\n", shell_output("#{bin}/nutria-accelerated --experimental-vm hello.nutria")
  end
end
