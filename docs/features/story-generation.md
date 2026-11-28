# 동화 생성 진입점 · 텍스트 생성 · 한도
## 게이트 `pages/api/books/create.js` [코드확인]
순서: 인증 → 관리자 여부(`lib/admin.js`, `ADMIN_EMAILS`) → 프로필 → 입력 안전필터(OpenAI moderation) → 분기
1. 관리자/구독자: 결제 없이 생성. 구독자는 월 30권 AND 960쪽 중 먼저 도달하는 한도(`lib/subscriptionCap.js`, UTC 월 기준).
2. 무료체험(≤5쪽): 1회, 휴대폰 인증 필수.
3. 그 외(24~50쪽): `pending_book_orders` 생성 → Polar 체크아웃 URL 반환. 결제 후 `book-order/process`가 실제 생성.
- 6~23쪽은 상품이 없다(의도된 사양).
## 생성 `lib/bookCreation.js`
- `createBookRecord`로 행을 만들고 즉시 응답, `waitUntil(generateBookContentSafely)`로 백그라운드에서 텍스트 생성 → 이미지 작업 시작(동시 8, 재시도 2회 2s/4s). maxDuration 300초.
- 텍스트 생성 24~50쪽은 추론 모델에서 120초를 넘어 동기 방식이 실패했던 이력(2026-07-15)이 있어 비동기 구조.
- 실패 시 books.status='failed' + onFailure 콜백(무료체험 반환 등).
## 주문 처리 `pages/api/payment/book-order/process.js`
- 2026-11-28: 상태 선점을 원자적으로 변경(`paid|failed` & book_id 없음 → `created`). 중복 호출로 책이 두 번 만들어지던 경쟁 상태 제거.
## 테스트
- `npm run test:book` — mock 기반 단위 테스트(실제 OpenAI 호출 없음). 통과 확인(2026-11-28).
## 미검증
- 동화 품질(문장·삽화 일관성)은 코드로 판단할 수 없음 — 사람이 샘플을 읽고 평가해야 한다.
