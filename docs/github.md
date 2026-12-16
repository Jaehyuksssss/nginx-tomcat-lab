# GitHub 최초 등록

[처음으로](../README.md)

회사 자료 공유 규정을 확인하고 허용된 계정에 빈 비공개 저장소 nginx-tomcat-lab을 만든다. README 자동 생성은 끈다. 압축을 푼 폴더에서 README.md가 보이는지 확인하고 아래 명령을 실행한다.

```bash
git init -b main
git add README.md docs scripts .gitignore .gitattributes
git diff --cached --stat
git diff --cached
```

변경 내용을 확인한 뒤 아래 URL의 YOUR_ID를 실제 소유자로 바꾼다.

```bash
git commit -m "docs: 오프라인 설치 구성도와 환경 점검 절차 추가"
git remote add origin https://github.com/YOUR_ID/nginx-tomcat-lab.git
git push -u origin main
```

이후에는 단계별로 문서와 스크립트를 함께 커밋한다. 예를 들어 Tomcat 기동 검증을 마치면 해당 명령과 예상 응답, 실제 결과를 runbook에 기록한다. 실서버 설정, 내부 주소, 인증서, 계정 정보, 원본 로그, 설치 압축 파일은 제외한다.
