class Continuity < Formula
  desc "Set up and run a self-hosted gateway for Celare"
  homepage "https://github.com/Mergemat/continuity"
  url "https://github.com/Mergemat/continuity/releases/download/v0.2.6/continuity-0.2.6-macos-universal.tar.gz"
  version "0.2.6"
  sha256 "b30e532983ad38be10e6003642bc3031048fd489aeff1213c5e1a5d65e94aeb6"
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
