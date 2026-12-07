# K-Biz n8n AI 자동화 템플릿 키트 v1.0.0

한국 비즈니스 환경(네이버 Open API · 조달청 나라장터 G2B · B2B 견적/부가세 · 스마트스토어/쿠팡 리뷰 VOC · 주간 CEO KPI)에 즉시 투입할 수 있는 **n8n v1.x 공식 JSON 워크플로 5종 + 1-Click Docker 자가 호스팅 키트**입니다.

---

## 포함 파일 구성

| 구분 | 파일명 | 핵심 기능 |
|---|---|---|
| **Standard 01** | `workflows/01-naver-news-competitor-briefing.json` | 매일 08:00 네이버 뉴스 API 수집 → 24시간 필터/중복제거 → AI 3줄 요약·액션 → 텔레그램 발송 |
| **Standard 02** | `workflows/02-g2b-bid-radar-ai.json` | 평일 09:00·14:00 조달청 나라장터 입찰공고 수집 → 키워드·예산 필터 → AI 적합도 0~100 채점 → 70점+ 텔레그램 경보 |
| **Standard 03** | `workflows/03-inquiry-quote-cs-triage-agent.json` | 웹훅 문의 접수 → 단가표 기반 공급가/VAT 자동 계산 → AI 의도 분류·회신 초안 → 긴급/300만+ 텔레그램 경보 |
| **Deluxe 04** | `workflows/04-smartstore-coupang-review-sentiment-alert.json` | 리뷰 VOC 웹훅 → 3점 이하/부정 키워드 감지 → AI 클레임 분석·공식 사과 초안 → 텔레그램 즉시 경보 |
| **Deluxe 05** | `workflows/05-weekly-ceo-kpi-report-generator.json` | 매주 월요일 08:30 매출·ROAS·전환율 전주 대비 계산 → AI CFO 코멘터리 → 텔레그램 주간 보고 |
| **대화형 가이드** | `SETUP_GUIDE.html` | 브라우저에서 바로 여는 `.env` 생성기 · 워크플로 미리보기 · 체크리스트 (100% 로컬 실행) |
| **1-Click Docker** | `docker/docker-compose.yml` + `.env.example` + 실행 스크립트 | 서버비 0원 로컬 n8n 즉시 구동 (`http://localhost:5678`) |

---

## 5분 빠른 시작 (Quickstart)

1. **`SETUP_GUIDE.html` 열기**: 브라우저로 열어 API 키와 설정을 입력한 뒤 `.env` 파일을 다운로드합니다.
2. **n8n 실행**:
   - **n8n Cloud / 기존 서버 사용자**: n8n 좌측 상단 `Workflows` → `+` → 우측 상단 `⋮` → **Import from File**로 `workflows/*.json`을 불러옵니다.
   - **로컬 무료 구동(Deluxe)**: 다운로드한 `.env`를 `docker/` 폴더에 넣고 Windows는 `start-kbiz-n8n.bat`, macOS/Linux는 `./start-kbiz-n8n.sh`를 실행합니다.
3. **워크플로 활성화**: 각 워크플로의 노란색 **Setup Guide (Sticky Note)** 안내에 따라 키워드·회사 프로필을 수정하고 우측 상단 **Active** 스위치를 켭니다.

---

## 보안 및 라이선스 안내
- 모든 워크플로 JSON에는 어떠한 API 키나 개인정보도 하드코딩되어 있지 않으며 `$env.*` 환경변수만 참조합니다.
- 본 상품은 구매자 본인 또는 소속 기업 내부 업무 자동화 용도로 영구 사용 가능하며, 원본 JSON 파일의 무단 재배포 및 재판매는 금지됩니다.
