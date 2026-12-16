class Continuity < Formula
  desc "Set up and run a self-hosted gateway for Celare"
  homepage "https://github.com/Mergemat/continuity"
  url "https://github.com/Mergemat/continuity/releases/download/v0.2.3/continuity-0.2.3-macos-universal.tar.gz"
  version "0.2.3"
  sha256 "98330135cb0d618be6ece50fcb8da3500481829ee7dac79210dcac8e81ad1422"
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
