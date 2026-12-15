class Continuity < Formula
  desc "Set up and run a self-hosted gateway for Celare"
  homepage "https://github.com/Mergemat/continuity"
  url "https://github.com/Mergemat/continuity/releases/download/v0.1.0/continuity-0.1.0-macos-universal.tar.gz"
  version "0.1.0"
  sha256 "aa0693abfc8293ce1a66a2a7383354f80333864458600d3557af5039cf28a60b"
  license "GPL-3.0-or-later"

  depends_on macos: :sonoma

  def install
    bin.install "continuity", "continuity-check", "continuity-core"
    doc.install "THIRD_PARTY_NOTICES"
  end

  test do
    %w[continuity continuity-check continuity-core].each do |name|
      assert_match "#{name} #{version} (", shell_output("#{bin}/#{name} --version")
    end
    assert_match "Dry run.", shell_output("#{bin}/continuity setup --dry-run root@192.0.2.1")
  end
end
