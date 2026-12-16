# 아시안미션(AM) 홍보 모션그래픽

30초, 9:16 (1080×1920), 스위스 그리드 스타일.

- `AsianMission_30s_9x16.mp4`: 완성 영상 (H.264 + AAC, 내레이션 + 배경음악)
- `am_build/index.html`: 애니메이션, 배경음악 합성, 녹화 페이지
- `am_build/server.ps1`: 로컬 서버 (페이지를 띄우고 녹화된 영상을 받아 저장)
- `am_build/tts.ps1`: Edge 뉴럴 음성으로 내레이션 생성 (`vo0~5.mp3`)
- `am_build/vo*.wav`: Windows Heami 음성 내레이션

## 다시 만들기

```
powershell -ExecutionPolicy Bypass -File am_build\server.ps1
```

브라우저에서 http://localhost:8765/ 를 열고 **REC**를 누르면 30초 동안 녹화한 뒤 `AsianMission_30s_9x16.mp4`로 저장됩니다.

## 웹에서 바로 보기

https://kjekjekje.github.io/motion/ (루트의 `index.html`: 브라우저에서 애니메이션, 음성, 배경음악을 실시간으로 재생)

## 건강검진비 청구 안내 (16:9, 60초)

원본 유튜브(AM 건강검진비 청구 안내, 89초)를 스위스 그리드 스타일 모션그래픽으로 재구성.

- `AsianMission_HealthCheck_60s_16x9.mp4`: 1920×1080, 내레이션 + 경쾌한 배경음악(118bpm, 코드 합성)
- `hc_build/`: `index.html`(애니메이션·음악·mp4 내보내기), `server.ps1`(포트 8766), `tts.ps1`(Windows Heami 내레이션)
- 다시 만들기: `powershell -ExecutionPolicy Bypass -File hc_build\server.ps1` → http://localhost:8766/ → EXPORT (프레임·소리에 시각을 직접 지정해 내보내므로 싱크가 어긋나지 않음, 약 2~3분)

건강검진 영상 웹 재생: https://kjekjekje.github.io/motion/health.html
