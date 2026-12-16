# 실습 명령어와 결과 판정

[처음으로](../README.md)

## 01 환경 점검

```bash
bash scripts/01-check.sh
```

[전체 명령어](../scripts/01-check.sh)에서 nproc은 사용 가능한 CPU 수, free는 메모리, df는 홈 파일시스템 여유 공간을 확인한다. ss 결과에 예정 포트가 보이면 기존 서비스를 그대로 두고 실습 포트를 바꾼다.

현재까지 gcc, make, perl, openssl, tar, curl, wget과 build-essential을 확인했다. 패키지 조회에 PCRE 실행 라이브러리는 보였고 libpcre2-dev, libssl-dev, zlib1g-dev는 보이지 않았다. Nginx 빌드 시 의존성 소스를 함께 준비할 계획이다.

## 02 경로 생성

```bash
bash scripts/02-init.sh
```

[전체 명령어](../scripts/02-init.sh)는 새 경로에 umask 077을 적용한다. 기존 디렉터리 권한은 유지한다. 핵심 문법은 다음과 같다.

```bash
printf '%s\n' "$HOME"/won-lab/{install,src,mw}
mkdir -p "$HOME"/won-lab/mw/tomcat/instances/was{01,02}
```

첫 줄은 생성될 경로만 보여 준다. Bash가 중괄호의 항목을 각각 펼친 뒤 mkdir이 상위 폴더까지 생성한다. 쉼표 뒤에는 공백을 넣지 않는다. 출력에서 instances/was01과 instances/was02를 확인한다.

## 03 반입 검증 예정

공식 서명 또는 해시와 대조한 압축 파일만 준비 PC의 전용 폴더에 모은다. 아래 예시는 Bash에서 모든 원본이 tar.gz인 경우다.

```bash
# 준비 PC의 전용 폴더
sha256sum -- *.tar.gz > SHA256SUMS
```

원본과 목록을 함께 반입한 후 서버에서 실행한다.

```bash
(cd "$HOME/won-lab/install" && sha256sum -c SHA256SUMS)
```

모든 항목이 OK이고 예정한 파일이 목록에 모두 있을 때만 압축을 푼다. 직접 만든 목록은 전송 전후 비교용이다.

## 연동 후 확인 예정

샘플 앱에 인스턴스 이름과 버전을 반환하는 /api/health를 구현한 뒤 실행한다.

```bash
curl -fsS http://127.0.0.1:28080/api/health
curl -fsS http://127.0.0.1:28081/api/health
curl -fsS http://127.0.0.1:18080/
curl -fsS http://127.0.0.1:18080/api/health
```

앞의 두 응답은 서로 다른 인스턴스 이름을 보여야 한다. 마지막 두 응답은 각각 정적 페이지와 백엔드 상태를 보여야 한다.
