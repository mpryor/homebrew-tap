class Nless < Formula
  desc "TUI pager for exploring and analyzing tabular data"
  homepage "https://github.com/mpryor/nothing-less"
  url "https://github.com/mpryor/nothing-less/releases/download/2.0.1/nothing_less-2.0.1.tar.gz"
  sha256 "25964625806226379ef110ed117146ec1f5452ca5ea707c4d92736280642e802"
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
