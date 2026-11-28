# 삽화 생성
## 구조 [코드확인]
- OpenAI Responses API `background:true`로 작업을 시작(`startImageGeneration`, 구동 모델 `gpt-5.5` 고정, 이미지 모델 `OPENAI_IMAGE_MODEL`/품질 `OPENAI_IMAGE_QUALITY`). 작업은 `image_generation_jobs`에 기록.
- 완료 알림: `pages/api/openai/webhook.js`(웹훅). 웹훅이 누락될 때를 대비해 `pages/api/books/check-images.js`가 뷰어 폴링 시 결과를 직접 조회(fallback)하고, 폴링마다 TTS를 2쪽씩 미리 생성.
- 결과 이미지는 Supabase Storage에 업로드(`lib/storage.js`) — `lib/imageJobs.js`의 `processImageJob`.
- 2026-11-28: 옛 동기 Images API 함수(`generateImage(s)`) 삭제(미사용).
## 미검증/위험
- [미검증] 실제 OpenAI 웹훅 서명 검증 동작과 이미지 모델 현재 가용성/요금은 이번 점검에서 호출해 보지 않았다.
- 쪽당 이미지 비용이 마진의 핵심 변수 — `docs/business/`의 원가 표에서 실측으로 갱신해야 한다.
