# 뷰어 · PDF
- [코드확인] 뷰어 `pages/book/[id].js`(생성 중/실패/완료 화면), 목록 `pages/books.js` ← `api/books/list.js`, 상세 `api/books/[id].js`.
- PDF: `api/books/pdf/[id].js` → `lib/pdf-generator.js`(pdf-lib + fontkit + Pretendard TTF). 인쇄용 PDF는 `lib/print-pdf-generator.js`(SweetBook 업로드용).
- [미검증] 인쇄용 PDF가 SweetBook 규격(판형·재단선·해상도)에 실제로 통과하는지는 SweetBook 샌드박스 주문으로만 확인 가능.
