# ai-harness-init.rb — Homebrew-Formel-Skeleton (slice-tap-verteilt-die-release-assets,
# LH-QA-04). Formularseitig: dieselbe Kopplung wie SHA256SUMS nach ADR-0059 — das
# Formular reist als Release-Asset;
# der Bau injiziert genau einen Wert ins Binary, die Fassung (ADR-0063 Festlegung 1);
# eingebettete Vorgaben aus dem Quellstand berührt das nicht.
# Die sechs markierten Platzhalter-Felder unten werden im Release-Workflow je Schnitt aus der SHA256SUMS
# desselben Schnitts befuellt (.github/workflows/release.yml, Job `artifacts`) und
# ersetzen keinen Wert im Binary — dieses Skeleton bleibt dabei unveraendert. Vier
# Plattformen, nicht sechs: Homebrew traegt Windows nicht.
class AiHarnessInit < Formula
  desc "Bootstrap-Werkzeug fuer den AI-Harness-Prozess"
  homepage "https://github.com/pt9912/ai-harness-init"
  version "0.11.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pt9912/ai-harness-init/releases/download/v0.11.0/ai-harness-init-darwin-arm64"
      sha256 "8fa281fc6ce92d42958c6dccac1d8ae767ef81d9e0e3d28f7f848f0111bf5e8a"
    end
    on_intel do
      url "https://github.com/pt9912/ai-harness-init/releases/download/v0.11.0/ai-harness-init-darwin-amd64"
      sha256 "e747438363642dc30c45672e88e99d396e4da9e0e16b1eb18e322e5909900980"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pt9912/ai-harness-init/releases/download/v0.11.0/ai-harness-init-linux-arm64"
      sha256 "d759c6be8a33b9390922a099a76964d9ecd4b9d80e4959bfe9aca3f1945f49f8"
    end
    on_intel do
      url "https://github.com/pt9912/ai-harness-init/releases/download/v0.11.0/ai-harness-init-linux-amd64"
      sha256 "2f4aeda0e21565da1c997329a077ce8e6525b0c8c9eb3b09da6b1943e4031766"
    end
  end

  def install
    bin.install Dir["ai-harness-init-*"].first => "ai-harness-init"
  end

  test do
    system "#{bin}/ai-harness-init", "--help"
  end
end
