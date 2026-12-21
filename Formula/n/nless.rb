class Nless < Formula
  desc "TUI pager for exploring and analyzing tabular data"
  homepage "https://github.com/mpryor/nothing-less"
  url "https://github.com/mpryor/nothing-less/releases/download/2.1.0/nothing_less-2.1.0.tar.gz"
  sha256 "e90c4a67d3e86dbb3092d00e9b40b7b2cc8634449dd8e28b62ee5dbbaedf01a1"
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
