# 📋 JSP 파일 업로드 게시판

JSP와 MySQL을 사용하여 개발한 동적 게시판 웹 애플리케이션입니다.  
CRUD(Create, Read, Update, Delete) 기능과 파일 첨부 기능을 포함하고 있습니다.

---

## 🎯 주요 기능

### ✅ 게시글 관리
- **목록 조회**: 최신순으로 게시글 목록 표시
- **상세보기**: 게시글의 제목, 내용, 첨부파일 확인
- **작성**: 새로운 게시글 작성 (파일 첨부 가능)
- **수정**: 기존 게시글 수정 (파일 교체 가능)
- **삭제**: 게시글과 첨부파일 함께 삭제

### 📁 파일 관리
- 최대 100MB까지 파일 업로드 가능
- 파일명 자동 변환 (충돌 방지)
- 게시글 삭제 시 첨부파일 자동 삭제
- 파일 수정 시 기존파일 자동 제거

---

## 📁 프로젝트 구조

```
project/
├── board_list.jsp          # 게시글 목록 페이지
├── board_read.jsp          # 게시글 상세보기
├── board_new.jsp           # 게시글 작성 폼
├── board_new_send.jsp      # 게시글 작성 처리
├── board_edit.jsp          # 게시글 수정 폼
├── board_edit_send.jsp     # 게시글 수정 처리
├── board_delete.jsp        # 게시글 삭제 처리
├── /upload/                # 업로드된 파일 저장 경로
└── /test/                  # 테스트 파일
    ├── test01.jsp
    └── test02.jsp
```

---

## 🔧 기술 스택

| 항목 | 기술 |
|------|------|
| **서버** | Apache Tomcat |
| **언어** | JSP / Java |
| **데이터베이스** | MySQL 8.0 |
| **드라이버** | MySQL Connector/J (com.mysql.cj.jdbc) |
| **라이브러리** | cos.jar (파일 업로드) |

---

## 📋 데이터베이스 설정

### 데이터베이스 생성
```sql
CREATE DATABASE file_board;
USE file_board;

CREATE TABLE post (
    num INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    content LONGTEXT NOT NULL,
    date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    file_name VARCHAR(255),
    file_realName VARCHAR(255),
    file_route VARCHAR(500)
);
```

### 연결 정보
```
Database: file_board
Host: localhost:3306
User: root
Password: 12345
```

---

## 🚀 설치 및 실행

### 1️⃣ 사전 요구사항
- JDK 8 이상
- Apache Tomcat 9.0 이상
- MySQL 8.0 이상
- Eclipse IDE (또는 IntelliJ)

### 2️⃣ 환경 설정

**MySQL 설정**
```bash
# MySQL 시작 (Windows)
net start MySQL80

# 데이터베이스 및 테이블 생성 (위의 SQL 실행)
```

**라이브러리 설정**
- `cos.jar` 파일을 WEB-INF/lib 폴더에 추가
- MySQL JDBC 드라이버 추가

### 3️⃣ 실행
```bash
1. Tomcat 서버 시작
2. http://localhost:8080/[프로젝트명]/board_list.jsp 접속
```

---

## 📝 파일 상세 설명

### 📄 board_list.jsp
게시글 목록을 표시하는 메인 페이지
- 모든 게시글을 최신순(DESC)으로 조회
- 제목 클릭 시 상세보기로 이동
- "새 글 쓰기" 버튼으로 작성 페이지 이동

### 📄 board_read.jsp
게시글 상세보기 페이지
- 제목, 내용, 첨부파일 정보 표시
- 수정 / 삭제 / 목록으로 돌아가기 버튼 제공

### 📄 board_new.jsp
새 게시글 작성 폼
- 제목, 내용, 파일 입력
- Multipart 폼으로 파일 전송

### 📄 board_new_send.jsp
게시글 작성 처리 로직
- MultipartRequest로 파일 업로드 처리
- DB에 게시글 저장
- 작성 완료 후 목록으로 리다이렉트

### 📄 board_edit.jsp
게시글 수정 폼
- 기존 데이터 로드
- 기존 파일명 표시
- 파일 재업로드 옵션 제공

### 📄 board_edit_send.jsp
게시글 수정 처리 로직
- 새 파일 있을 시 기존 파일 삭제
- 제목, 내용, 파일 업데이트
- 수정 완료 후 상세보기로 리다이렉트

### 📄 board_delete.jsp
게시글 삭제 처리
- 첨부파일 삭제 (서버 파일시스템)
- DB에서 게시글 레코드 삭제
- 삭제 완료 후 목록으로 리다이렉트

---

## 🔒 보안 고려사항

### 현재 코드의 개선할 점
⚠️ **본 코드는 학습용입니다. 실제 운영 환경에서는 다음을 보완하세요:**

```
❌ 하드코딩된 DB 연결정보
   → ✅ Properties 파일이나 환경변수 사용

❌ SQL Injection 위험
   → ✅ PreparedStatement 사용 (일부 적용됨)

❌ XSS 취약점
   → ✅ 입력값 검증 및 출력값 인코딩

❌ 인증/인가 미흡
   → ✅ 로그인 기능 및 권한 검사 추가

❌ 파일명 검증 부족
   → ✅ 확장자 화이트리스트 검사
```

---

## 📖 사용 예시

### 게시글 작성
1. 목록 페이지에서 "새 글 쓰기" 클릭
2. 제목, 내용 입력
3. (선택) 파일 첨부
4. "글쓰기" 버튼 클릭

### 게시글 수정
1. 게시글 상세보기에서 "[수정하기]" 클릭
2. 제목, 내용 수정
3. (선택) 새 파일로 교체
4. "수정완료" 버튼 클릭

### 게시글 삭제
1. 게시글 상세보기에서 "[삭제하기]" 클릭
2. DB 및 서버의 첨부파일이 함께 삭제됨

---

## 📊 데이터베이스 구조

| 컬럼명 | 타입 | 설명 |
|-------|------|------|
| num | INT (PK) | 게시글 번호 (자동증가) |
| title | VARCHAR(200) | 게시글 제목 |
| content | LONGTEXT | 게시글 내용 |
| date | TIMESTAMP | 작성 및 수정 시간 |
| file_name | VARCHAR(255) | 원본 파일명 |
| file_realName | VARCHAR(255) | 서버에 저장된 파일명 |
| file_route | VARCHAR(500) | 파일 경로 |

---

## 🐛 주요 수정 이력

### v1.0
- ✅ 게시글 CRUD 기능 구현
- ✅ 파일 업로드/다운로드 기능
- ✅ 파일명 자동 변환 처리
- ✅ MySQL 데이터베이스 연동

---

## 💡 학습 포인트

이 프로젝트에서 배울 수 있는 내용:

- **JSP 기초**: 스크립트릿, 표현식, 디렉티브
- **JDBC**: PreparedStatement, Connection, ResultSet
- **파일 처리**: MultipartRequest를 이용한 파일 업로드
- **CRUD 패턴**: 웹 애플리케이션의 기본 패턴
- **HTML Form**: GET/POST 요청 처리
- **MySQL**: 쿼리 작성 및 데이터 관리

---

## 📌 향후 개선 계획

- [ ] 사용자 인증 기능 추가
- [ ] 게시글 페이징 처리
- [ ] 댓글 기능 추가
- [ ] 검색 기능 구현
- [ ] 이미지 미리보기
- [ ] 부트스트랩을 이용한 UI 개선
- [ ] 비동기 파일 업로드 (AJAX)
- [ ] 파일 다운로드 기능

---

## 📞 문의 및 피드백

이 프로젝트에 대한 버그 리포트, 개선 제안이 있으시면:
- Issues 탭에서 새로운 이슈 작성
- Pull Request로 코드 개선 제안 가능

---

## 📄 라이선스

본 프로젝트는 학습 목적으로 작성되었습니다.

---

**작성일**: 2026년  
**마지막 수정**: 2026년 3월  
**상태**: 학습용 완료 ✅
