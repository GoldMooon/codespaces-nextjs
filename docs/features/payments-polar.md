# 결제 · 구독 · 가격 (Polar)
## 상품/가격 [코드확인: lib/pricingTiers.js]
- 무료 5쪽(1회). 1회 결제: 24~30쪽 ₩10,340 / 31~40쪽 ₩13,640 / 41~50쪽 ₩16,930. 구독 ₩295,000/월(30권·960쪽 한도). 실물 책 ₩43,800 / ₩48,250 / ₩52,700.
- 당일 전환 할인(무료체험 사용 당일 결제): 1회 3% (구독 10%는 정의만 있고 미연결).
## 흐름
- 1회 결제: `books/create` → `pending_book_orders`(pending_payment) → Polar 체크아웃 → 웹훅 `order.paid` → status 'paid' → 완료 페이지가 `book-order/process` 호출.
- 구독: pricing 페이지 → `payment/create`(2026-11-28부터 상품 ID를 서버 환경변수로 고정, 클라이언트 값 무시) → 웹훅 `subscription.*`이 is_premium 설정(월간 상품이 아닌 이벤트는 무시).
- 웹훅 `pages/api/payment/webhook.js`: Standard Webhooks 서명 검증(raw body).
- 할인가: Polar는 고정가 상품에서 최상위 `amount`를 무시하므로 `prices`(ad-hoc fixed price)로 전달하도록 수정(`lib/polar.js`). **[미검증] Sandbox 실결제 화면에서 할인가가 적용되는지 확인 필요.**
## 위험
- [미검증] Polar Live 심사/가맹 상태, KRW 정산·수수료.
- 구독 해지 UI 없음(FAQ는 "대시보드에서 취소"라 안내하나 앱에 해당 기능 없음) — 환불/해지 정책과 함께 정비 필요.
- 환불·약관·사업자 정보 페이지 없음(`open-issues.md` 참조).
