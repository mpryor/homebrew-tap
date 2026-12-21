class Nless < Formula
  desc "TUI pager for exploring and analyzing tabular data"
  homepage "https://github.com/mpryor/nothing-less"
  url "https://github.com/mpryor/nothing-less/releases/download/2.0.3/nothing_less-2.0.3.tar.gz"
  sha256 "2ce582b9802fde3808bc39eda12dc549c4ee90d6746d0ab0bd6a73b6b2355341"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    ENV["HOME"] = testpath
    assert_match version.to_s, shell_output("#{bin}/nless --version")
    (testpath/"t.csv").write("a,b\n1,x\n2,y\n")
    assert_match "2,y", shell_output("#{bin}/nless --no-tui -f a=2 #{testpath}/t.csv")
  end
end
