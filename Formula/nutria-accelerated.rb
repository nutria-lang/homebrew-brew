class NutriaAccelerated < Formula
  desc "Experimental accelerated native edition of Nutria"
  homepage "https://nutrialang.org/"
  version "0.58.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.58.0/nutria-accelerated-v0.58.0-darwin-arm64.tar.gz"
      sha256 "663d350372bd03c8b0f81969b6a25e7a9ae66d3bfbf2cd6cad834cac2e64acb0"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.58.0/nutria-accelerated-v0.58.0-darwin-amd64.tar.gz"
      sha256 "31f0941c7191890546fb21d859a8f1500062a7e700a100b33461c57498819f49"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.58.0/nutria-accelerated-v0.58.0-linux-arm64.tar.gz"
      sha256 "312bc4fafd679bccdb9a19e593ae27a08bc2a548bc9730e92cf90f87f2e7f56e"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.58.0/nutria-accelerated-v0.58.0-linux-amd64.tar.gz"
      sha256 "7a517e33e2fe51403e1eba78519b410f110ad302ccb7c0c92a2d7671b7da4f4c"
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
