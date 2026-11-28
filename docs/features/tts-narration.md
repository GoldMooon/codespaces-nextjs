# 음성 낭독
- [코드확인] `pages/api/books/generate-audio.js`: 인증 + 책 소유자 확인 후 `ensurePageAudio`(`lib/audioJobs.js`)로 쪽별 음성 생성·캐시(Storage). 모델/목소리 `OPENAI_TTS_MODEL`/`OPENAI_TTS_VOICE`(기본 gpt-4o-mini-tts). 낭독 대본은 `buildNarrationScript`.
- 이미지 폴링 중 2쪽씩 사전 생성(check-images).
- [미검증] 한국어 발음 품질, 쪽당 비용.
