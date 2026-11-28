-- 2026-11-28  클라이언트(anon/authenticated) 직접 쓰기 차단
--
-- 문제: profiles의 UPDATE 정책이 `auth.uid() = id`만 검사하고 컬럼 제한이 없었다.
--   → 로그인한 누구나 브라우저에서 anon 키로
--     supabase.from('profiles').update({ is_premium: true })
--   를 호출해 구독 없이 구독자 혜택(무제한 생성 = 운영자 OpenAI 비용)을 얻을 수 있었다.
--   free_trial_used_at=null(무료체험 재수령), phone_verified=true(본인인증 우회)도 동일.
--   books의 INSERT/UPDATE/DELETE 정책도 같은 이유로 불필요(앱의 모든 쓰기는 서버 API).
--
-- 근거: 이 앱에서 profiles/books에 쓰는 코드는 전부 pages/api/** 와 lib/** (service role)이며
--   브라우저 코드(pages/*.js, components/**)는 SELECT만 한다(2026-11-28 grep 점검).
--   handle_new_user 트리거는 SECURITY DEFINER라 가입 시 INSERT에 영향 없음.
--
-- 적용 방법: Supabase 대시보드 > SQL Editor에 붙여넣고 Run. 여러 번 실행해도 안전(idempotent).
-- 적용 후 검증: 로그인 상태 브라우저 콘솔에서 profiles.update({is_premium:true})가
--   "permission denied for table profiles" 로 실패하고, 로그인/동화책 목록/생성은 정상이어야 한다.

DROP POLICY IF EXISTS "Users can update own profile" ON public.profiles;
DROP POLICY IF EXISTS "Users can insert own profile" ON public.profiles;
DROP POLICY IF EXISTS "Users can insert own books"  ON public.books;
DROP POLICY IF EXISTS "Users can update own books"  ON public.books;
DROP POLICY IF EXISTS "Users can delete own books"  ON public.books;

REVOKE INSERT, UPDATE, DELETE ON public.profiles FROM anon, authenticated;
REVOKE INSERT, UPDATE, DELETE ON public.books    FROM anon, authenticated;

-- 롤백(문제가 생겼을 때만):
-- GRANT INSERT, UPDATE, DELETE ON public.profiles TO authenticated;
-- GRANT INSERT, UPDATE, DELETE ON public.books    TO authenticated;
-- (정책은 supabase-schema.sql의 이전 버전을 참고해 다시 생성)
