# 실물 책 주문 (SweetBook)
- [코드확인] 주문 생성 `payment/physical-order/create.js`(Polar 체크아웃, 상품 `POLAR_PHYSICAL_BOOK_<TIER>_PRODUCT_ID`) → 결제 후 `physical-order/process.js`가 인쇄 PDF 생성·SweetBook 업로드·주문 생성(`lib/sweetbook.js`). 배송 상태는 `sweetbook/webhook.js`(HMAC-SHA256, 헤더 x-webhook-signature/timestamp/event)가 `physical_orders.status`에 반영. 시크릿이 비어 있으면 검증은 false(거부).
- 상태 매핑: submitted → confirmed → in_production → production_complete → shipped → delivered / cancelled.
- [미검증] 웹훅 시크릿 관련 SweetBook 문의 답변 미수령 → **Live 전환 금지(Polar와 동시 전환).**
- 위험: SweetBook Live API 키가 과거 문서에 평문으로 노출됨 → 키 폐기·재발급 필요(`open-issues.md`).
