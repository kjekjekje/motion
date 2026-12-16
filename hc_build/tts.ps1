Add-Type -AssemblyName System.Speech
$dir = Split-Path -Parent $MyInvocation.MyCommand.Path
$lines = @(
"아시안미션 건강검진비 청구방법 안내해드릴게요.",
"방법은 아주 간단해요. 카카오채널 친구추가, 내용 입력, 신청기한 확인, 3단계예요.",
"먼저 카카오채널에서 아시안미션을 검색하고, 채널 친구추가를 해요.",
"두번째, 상담원 채팅창을 열고 청구내용을 직접 입력해요. 소속, 이름, 계좌정보를 쓰고, 수납영수증 사진을 업로드하면 끝.",
"당월 검진은 당월 내 청구해야 해요. 이월시 청구 불가하다는 사실, 잊지마세요!",
"이상, 아시안미션 검진비 청구안내 영상, 끝!"
)
$s = New-Object System.Speech.Synthesis.SpeechSynthesizer
$s.SelectVoice("Microsoft Heami Desktop")
$s.Rate = 5
$i = 0
foreach ($t in $lines) { $s.SetOutputToWaveFile("$dir\vo$i.wav"); $s.Speak($t); $s.SetOutputToNull(); $i++ }
