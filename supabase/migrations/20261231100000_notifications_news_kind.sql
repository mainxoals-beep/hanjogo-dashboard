-- 🔔 알림에 '새 소식' 종류를 더합니다. (모임 안내처럼 게시판 글을 동문 모두에게 알릴 때)
alter table public.hanjogo_notifications drop constraint if exists hanjogo_notifications_kind_check;
alter table public.hanjogo_notifications add constraint hanjogo_notifications_kind_check
  check (kind in ('mention', 'answer', 'comment', 'birthday', 'profile', 'news'));
