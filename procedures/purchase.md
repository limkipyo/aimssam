# 구매 절차

구매 건 하나 = `shopping/items/<YYYY-MM-DD>-<물건>.md` 파일 하나. 파일 이름의 날짜는 파일을 만든 날이다 (결제한 날이 달라도 이름을 바꾸지 않는다).
파일을 건별로 나누는 이유: 두 봇이 같은 표를 동시에 고치다 충돌하는 일을 막는다.

## 순서
1. 저장소의 최신 상태에서 `shopping/items/` 에 같은 `item_key` 가 있는지 찾는다. 취소(`CANCELLED`)가 아닌 건이 있으면 새로 만들지 않는다
2. 담당 봇을 정한다: 국내 쇼핑=`pickle`, 해외 구매=`muse`. `shopping/sites.md` 에 그 사이트가 적혀 있으면 표가 우선이다 (주소 끝부분으로 맞춘다: `smartstore.naver.com` 은 `naver.com` 줄을 따른다). 자기 담당이 아니면 파일만 만들고 `bot:` 에 담당 봇을 적는다
3. 파일을 `status: WAITING_APPROVAL` 로 만들어 저장소에 올린다
4. 사람에게 물건·금액·수량·배송지를 보여 주고 승인을 받는다 → `APPROVED`
5. 결제한다 → `ORDERED`, 주문번호를 본문에 적는다 (카드 정보는 적지 않는다). 결제 내역은 `procedures/finance.md` 대로 남긴다: 뮤즈는 `finance/` 에 직접, 피클은 로그에 `PAYMENT_DONE:` 줄 (`ORDERED` 변경과 한 번에 묶어 올린다)
6. 도착 확인 → `DELIVERED`

## 파일 양식

```
---
item_key: wireless-vacuum      # 같은 물건이면 같은 키 (영문 소문자·숫자·하이픈)
status: WAITING_APPROVAL       # 아래 표의 값만
bot: muse                      # 결제 담당: pickle | muse
site: example-shop.com
price_krw: 189000
quantity: 1
---
후보 비교: research/wireless-vacuum.md
주문번호: (결제 후 기입)
```

## 상태 값

| status | 뜻 |
|---|---|
| `WAITING_APPROVAL` | 사람 승인 대기 |
| `APPROVED` | 승인됨, 결제 전 |
| `ORDERED` | 결제 완료 |
| `DELIVERED` | 도착 확인 |
| `CANCELLED` | 취소 |
