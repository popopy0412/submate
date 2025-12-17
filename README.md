# SubMate 🔔

구독 서비스를 한눈에 관리하는 스마트 구독 비서 앱

## 📱 주요 기능

### 구독 관리
- **구독 등록/수정/삭제**: 넷플릭스, 유튜브 프리미엄 등 구독 서비스 관리
- **결제 주기 설정**: 매월/매년 결제 주기 지원
- **카테고리 분류**: OTT, 음악, 쇼핑, 생산성 등 카테고리별 분류
- **정렬 기능**: 결제일순, 가격순 정렬

### 파티원 관리 (공동 구독)
- **멤버 추가/삭제**: 함께 구독하는 파티원 관리
- **분담금 계산**: 자동 1/N 분담금 계산
- **입금 확인**: 파티원별 입금 여부 체크

### 대시보드
- **월간 지출 요약**: 이번 달 예상 구독료 합계
- **카테고리별 비율**: 파이 차트로 지출 분포 시각화

### 알림
- **결제일 D-1 알림**: 결제일 하루 전 푸시 알림
- **매월/매년 반복 알림**: 결제 주기에 맞춘 자동 알림

### 인증
- **Google OAuth 로그인**: 간편한 소셜 로그인
- **프로필 관리**: 닉네임, 아바타 설정

---

## 🛠 기술 스택

| 분류 | 기술 |
|------|------|
| **Framework** | Flutter 3.x |
| **State Management** | Provider + ChangeNotifier |
| **Backend** | Supabase (Auth, Database, RLS) |
| **Authentication** | Google OAuth 2.0 |
| **Local Notification** | flutter_local_notifications |
| **Architecture** | MVVM + Repository Pattern |
| **Code Generation** | Freezed, json_serializable |

---

## 📁 프로젝트 구조

```
submate/
├── lib/                          # 메인 앱 (submate_app)
│   ├── main.dart                 # 앱 진입점
│   ├── app_initializer.dart      # 초기화 로직
│   ├── service/                  # 앱 레벨 서비스
│   │   └── notification_service.dart
│   ├── ui/screen/                # UI 화면
│   │   ├── splash_screen.dart
│   │   ├── login_screen.dart
│   │   ├── home/
│   │   ├── add/
│   │   ├── detail/
│   │   └── profile/
│   └── view_model/               # ViewModel (MVVM)
│       ├── home/
│       ├── profile/
│       └── subscription/
│
├── packages/
│   ├── submate_core/             # 공통 유틸리티
│   │   └── lib/
│   │       ├── theme/            # AppColors, AppTextStyles
│   │       └── utils/            # CurrencyUtils, DateFormatter
│   │
│   └── submate_data/             # 데이터 레이어
│       └── lib/
│           ├── model/            # Freezed 모델
│           ├── repository/       # Repository 패턴
│           ├── service/          # 외부 라이브러리 Wrapper
│           └── configs/          # 설정 클래스
│
├── assets/
│   ├── fonts/pretendard/         # Pretendard 폰트
│   └── icons/                    # 앱 아이콘, SVG
│
└── android/ & ios/               # 네이티브 설정
```

---

## 🚀 설치 및 실행

### 1. 의존성 설치
```bash
flutter pub get
cd packages/submate_core && flutter pub get
cd packages/submate_data && flutter pub get
```

### 2. 코드 생성 (Freezed)
```bash
cd packages/submate_data
flutter pub run build_runner build --delete-conflicting-outputs
```

### 3. 환경 변수 설정
프로젝트 루트에 `.env` 파일 생성:
```env
SUPABASE_URL=https://your-project.supabase.co
SUPABASE_ANON_KEY=your-anon-key
SUPABASE_REDIRECT_TO=com.submate://login-callback

GOOGLE_OAUTH_WEB_CLIENT_ID=xxx.apps.googleusercontent.com
GOOGLE_OAUTH_IOS_CLIENT_ID=xxx.apps.googleusercontent.com
GOOGLE_OAUTH_ANDROID_CLIENT_ID=xxx.apps.googleusercontent.com
```

### 4. 실행
```bash
# 개발 모드
flutter run

# 릴리즈 모드 (연결된 기기)
flutter run --release
```

---

## 🗄 데이터베이스 스키마 (Supabase)

### profiles
| Column | Type | Description |
|--------|------|-------------|
| id | uuid (PK) | auth.users.id 참조 |
| email | text | 이메일 |
| nickname | text | 닉네임 |
| avatar_url | text | 아바타 ID |
| created_at | timestamp | 생성일 |

### subscriptions
| Column | Type | Description |
|--------|------|-------------|
| id | uuid (PK) | 구독 ID |
| owner_id | uuid (FK) | profiles.id 참조 |
| service_name | text | 서비스명 |
| price | int | 결제 금액 |
| billing_day | int | 결제일 (1~31) |
| billing_month | int | 결제 월 (매년용) |
| billing_cycle | text | monthly / yearly |
| category | text | 카테고리 |
| color_hex | text | UI 색상 |
| memo | text | 메모 |
| created_at | timestamp | 생성일 |

### subscription_members
| Column | Type | Description |
|--------|------|-------------|
| id | uuid (PK) | 멤버 ID |
| subscription_id | uuid (FK) | subscriptions.id 참조 |
| member_name | text | 멤버 이름 |
| share_amount | int | 분담 금액 |
| is_paid | boolean | 입금 여부 |
| created_at | timestamp | 생성일 |

---

## 📄 라이선스

MIT License

---

## 👨‍💻 개발자

Philip - Personal Project (2025)
