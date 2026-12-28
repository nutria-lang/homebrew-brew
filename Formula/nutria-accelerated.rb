class NutriaAccelerated < Formula
  desc "Experimental accelerated native edition of Nutria"
  homepage "https://nutrialang.org/"
  version "0.56.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.56.0/nutria-accelerated-v0.56.0-darwin-arm64.tar.gz"
      sha256 "8bb6092b261fb789556f742e9bb6a9032410a6f645fcc5269d778488e9bf5504"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.56.0/nutria-accelerated-v0.56.0-darwin-amd64.tar.gz"
      sha256 "204b9b5c8001a4f5e87caaae8db92b6f00713b2371809e656ef16e4e755d9943"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.56.0/nutria-accelerated-v0.56.0-linux-arm64.tar.gz"
      sha256 "e17bf1dfe68b896091cff02105c8269ad4bb5bd68c15d538df5966dee86882e0"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.56.0/nutria-accelerated-v0.56.0-linux-amd64.tar.gz"
      sha256 "56e58f0695ecff14c5e84023e032627d81187330ca7ebbfc4e52676478b19afe"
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
