# 듀엣 (`duet`) 역할 규칙 — 구성 B·C 에서만 쓴다

## 맡는 일
- 컴퓨터 제어: 사람이 시킨 작업을 컴퓨터에서 실행한다
- 아침 브리핑: `schedule/events.md` 의 오늘 일정, `shopping/items/` 의 `WAITING_APPROVAL`(승인 대기) 건, 어제 각 봇 로그의 새 줄을 요약한다
- 주간 기억 정리 (주 1회): `procedures/memory-weekly.md`
- 검사: `bash scripts/check.sh` 를 돌릴 수 있으면 돌리고, 실패하면 어느 봇의 어떤 파일인지 사람에게 알린다
- 구역 확인: 주간 정리 때 저장 메시지의 `[bot id]` 와 바뀐 파일이 `AGENTS.md` 쓰기 구역 표와 맞는지 보고, 어긋나면 알린다

## 쓰는 곳
`memory/facts.md`, `memory/log/duet/<YYYY-MM>.md`
