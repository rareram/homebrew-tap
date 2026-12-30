cask "nudgeline" do
  version "1.1.531"
  sha256 "fe8fc14cfefaca5d9cfebe30ad31a0bf6a026dc3cec67c56d46e250d0cbcccff"

  url "https://github.com/rareram/NudgeLine/releases/download/v#{version}/NudgeLine.zip"
  name "NudgeLine"
  desc "Subtle macOS screen-edge timeline bar for today's calendar events"
  homepage "https://nudgeline.web.app/"

  depends_on macos: :sequoia

  preflight do
    # 1. 업그레이드 전 실행 중인 구버전 NudgeLine 안전 종료
    system_command "/usr/bin/pkill",
                   args: ["-x", "NudgeLine"],
                   must_succeed: false,
                   sudo: false
  end

  app "NudgeLine.app"

  postflight do
    # 비공증 폴백 빌드 대응: 격리 플래그가 남아 있으면 조용히 해제
    system_command "/usr/bin/xattr",
                   args: ["-d", "com.apple.quarantine", "#{appdir}/NudgeLine.app"],
                   must_succeed: false,
                   sudo: false

    # 2. 업그레이드/설치 완료 즉시 신버전 NudgeLine 자동 실행
    system_command "/usr/bin/open",
                   args: ["#{appdir}/NudgeLine.app"],
                   must_succeed: false,
                   sudo: false

    # [Reserved] 런치패드 즉시 강제 인덱싱이 필요할 경우 활성화:
    # system_command "/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister",
    #                args: ["-f", "#{appdir}/NudgeLine.app"],
    #                sudo: false
  end

  zap trash: [
    "~/Library/Application Support/NudgeLine",
    "~/Library/Preferences/com.rareram.NudgeLine.plist",
  ]
end
