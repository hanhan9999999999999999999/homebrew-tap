# Homebrew formula锛氳鐨勬槸鍗曟枃浠朵簩杩涘埗锛屼笉鎷?Node銆?#
# 杩欎唤鏂囦欢鐢?`node tools/gen-formula.mjs --apply --sums <鐩綍>` 鐢熸垚锛?# 鎵嬫敼鍙敼 desc / caveats 杩欑被鏂囨鈥斺€旂増鏈彿涓庡洓涓?sha256 鏄亴杩涙潵鐨勩€?#
# 涓轰粈涔堣蛋鍗曟枃浠惰€屼笉鏄?`depends_on "node"` + npm 鍖咃細
#   - 瑁呬簡 Node 涔熶笉浠ｈ〃鏈?node:sqlite锛?2.5 鎵嶆湁锛屾垜浠殑 engines 鍐?24锛夛紝
#     鍦?formula 閲屽垽瀹夸富鐗堟湰銆佸垽澶辫触鍐嶈浜鸿 node锛屾瘮鐩存帴涓嶅彂 Node 渚濊禆楹荤儲寰楀锛?#   - 鍗曟枃浠朵骇鐗╂槸 mac/linux 鍚勪竴浠姐€佷綋绉?92 MB锛宐rew 鐨勭紦瀛樹笌鍗囩骇璺緞澶╃劧閫傚悎锛?#   - 鐢ㄦ埛 `brew install` 瀹屽氨鑳?`macro-memory mcp`锛屾満鍣ㄤ笂涓嶅繀鍏堟湁 Node銆?#
# 鍗犱綅绗?__SHA256_鈥_ 鍙細鍦ㄣ€岄偅涓钩鍙扮殑浜х墿杩樻病鎵撳嚭鏉ャ€嶆椂鐣欑潃锛?# gen-formula 璇诲埌 SHA256SUMS 閲屾湁鐨勫钩鍙板氨鏇挎崲锛岃涓嶅埌灏变繚鐣欏崰浣嶅苟鍦ㄦ姤鍛婇噷鐐瑰悕銆?class MacroMemory < Formula
  desc "Local memory layer for any agent 鈥?one library, every host"
  homepage "https://github.com/hanhan9999999999999999999/dsh-macro-memory"
  version "0.32.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/hanhan9999999999999999999/dsh-macro-memory/releases/download/v#{version}/macro-memory-mac-arm64"
      sha256 "fbc0eb4c34570077dfc5d3a8f9e6fd7eed1d50c2b9b8603c349a3e354c3500e8"
    end

    on_intel do
      url "https://github.com/hanhan9999999999999999999/dsh-macro-memory/releases/download/v#{version}/macro-memory-mac-x64"
      sha256 "f7f655b19e52f54790cf88bb2dcb3623988ec2a0aa44842fe85df29557729472"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hanhan9999999999999999999/dsh-macro-memory/releases/download/v#{version}/macro-memory-linux-arm64"
      sha256 "6c692b1be92044c5d909041460bf71cb384bba5665891431e68301a4d171553e"
    end

    on_intel do
      url "https://github.com/hanhan9999999999999999999/dsh-macro-memory/releases/download/v#{version}/macro-memory-linux-x64"
      sha256 "0a03b192ee27113accfe4318414010eaab751a00beb3f149626b2816d20adcb7"
    end
  end

  def install
    # 姣忎釜骞冲彴鐨勪骇鐗╁悕鍙樊鏈€鍚庨偅鎴紝鍙栧埌鍝釜瑁呭摢涓€?    binary = Dir["macro-memory-*"].reject { |f| f.end_with?(".zip") }.first
    odie "杩欎釜骞冲彴娌℃湁鍖归厤鐨勪骇鐗╋紙鍖呴噷鍙湁锛?{(Dir['*']).join(', ')}锛? if binary.nil?
    bin.install binary => "macro-memory"
  end

  def caveats
    <<~EOS
      鎺ヨ繘瀹夸富锛堜换閫変竴涓級锛?
        Codex / Claude Code / Cursor 鐨?MCP 閰嶇疆閲屽姞锛?          "command": "macro-memory", "args": ["mcp"]

      DSH 閲岃鎻掍欢锛堣繖鏉′笉鐢?brew锛夛細
          npx -y dsh-macro-memory

      搴撻粯璁よ惤鍦ㄦ暟鎹洰褰曪紝涓?DSH 鎻掍欢鍏辩敤鍚屼竴浠斤細
          macro-memory doctor     # 鐪嬩竴鐪肩増鏈€佸簱浣嶇疆銆佷俊浠荤姸鎬?    EOS
  end

  test do
    # brew audit 瑕佹眰 formula 鑳借嚜娴嬶紱杩欎袱鏉′篃鏄敤鎴锋嬁鍒版墜鏈€鍏堟暡鐨勪袱鏉°€?    assert_match version.to_s, shell_output("#{bin}/macro-memory --version")
    assert_match "mcp", shell_output("#{bin}/macro-memory --help")
  end
end
