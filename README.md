# 🐳 Docker 기초 학습 정리

Express.js 서버를 Docker로 컨테이너화하는 실습을 통해 Docker의 기본 개념을 학습.

---

## 📁 프로젝트 구조

```
docker-example/
├── index.js
├── package.json
├── package-lock.json
└── Dockerfile
```

---

## 🚀 프로젝트 초기화 및 의존성 설치

```bash
# Node.js 프로젝트 초기화 (package.json 자동 생성)
npm init -y

# Express 서버 설치
npm i express
```

---

## 📄 Express 서버 코드 (`index.js`)

```js
const express = require('express');
const app = express();

// Simple API server
app.get('/', (req, res) => {
    res.send('❤️ Docker example coding! ❤️');
});

// 8443 포트에서 서버 실행
app.listen(8443, () => console.log('Server is running..🏃‍➡️'));
```

> 포트 `8443`에서 GET `/` 요청을 처리하는 간단한 Express 서버입니다.

---

## 🐋 Dockerfile

```dockerfile
# 베이스 이미지 지정 (항상 FROM으로 시작)
# Node.js 전용 경량 이미지인 alpine 사용
FROM node:16-alpine

# 컨테이너 내부에서 작업 디렉토리 설정
WORKDIR /app

# package.json과 package-lock.json을 먼저 복사
# (소스 코드보다 먼저 복사해 의존성 레이어를 캐싱하기 위한 전략)
COPY package.json package-lock.json ./

# package-lock.json 기준으로 정확한 버전의 패키지 설치
# npm install 대신 npm ci를 사용해 재현 가능한 빌드 보장
RUN npm ci

# 애플리케이션 소스 코드 복사
COPY index.js .

# 컨테이너 시작 시 실행할 명령어
ENTRYPOINT ["node", "index.js"]
```

### `npm install` vs `npm ci` 차이점

| 항목 | `npm install` | `npm ci` |
|---|---|---|
| 기준 파일 | `package.json` | `package-lock.json` |
| 버전 일관성 | 범위 내 최신 버전 설치 | 정확한 버전 설치 |
| 적합한 환경 | 개발 환경 | CI/CD, Docker 빌드 |
| `node_modules` | 기존 폴더 재활용 | 삭제 후 재설치 |

---

## 🔧 Docker 명령어

### 이미지 빌드

```bash
# -f: Dockerfile 경로 지정
# -t: 이미지 이름(태그) 지정
# . : 빌드 컨텍스트(현재 디렉토리)
docker build -f Dockerfile -t fun-docker .
```

### 이미지 목록 확인

```bash
docker images
```

### 컨테이너 실행

```bash
# -d: 백그라운드(detached) 모드로 실행
# -p 8080:8443: 호스트 포트 8080 → 컨테이너 포트 8443 매핑
docker run -d -p 8080:8443 fun-docker
```

> 브라우저에서 `http://localhost:8080` 으로 접속하면 서버 응답을 확인할 수 있습니다.

### 로그 확인

```bash
# 컨테이너 ID를 통해 실행 로그 확인
docker logs 796ebfef1c92
```

---

## 🔍 포트 매핑 개념

```
[ 호스트(내 컴퓨터) ]        [ Docker 컨테이너 ]
      :8080          →            :8443
  (외부 접속 포트)           (앱이 실제 사용하는 포트)
```

컨테이너는 독립된 환경이므로 호스트와 포트를 명시적으로 연결해줘야 합니다.  
`-p [호스트포트]:[컨테이너포트]` 형식으로 매핑합니다.

---

## 💡 주요 개념 정리

| 개념 | 설명 |
|---|---|
| **Image** | 컨테이너 실행을 위한 읽기 전용 템플릿 |
| **Container** | 이미지를 실행한 독립된 프로세스 단위 |
| **Dockerfile** | 이미지를 만들기 위한 명령어 집합 파일 |
| **alpine** | 경량 Linux 배포판. 이미지 크기를 최소화할 때 사용 |
| **WORKDIR** | 컨테이너 내 작업 디렉토리 지정 |
| **COPY** | 호스트 파일을 컨테이너 내부로 복사 |
| **RUN** | 이미지 빌드 시 실행할 명령어 |
| **ENTRYPOINT** | 컨테이너 시작 시 실행할 기본 명령어 |

---

## 📌 자주 쓰는 Docker 명령어 모음

```bash
docker ps                     # 실행 중인 컨테이너 목록
docker ps -a                  # 전체 컨테이너 목록 (종료된 것 포함)
docker stop <container_id>    # 컨테이너 중지
docker rm <container_id>      # 컨테이너 삭제
docker rmi <image_name>       # 이미지 삭제
docker exec -it <id> sh       # 실행 중인 컨테이너에 셸 접속
```

---

## 🔗 참고 자료

- [Docker 공식 문서](https://docs.docker.com/)
- [Node.js Docker 공식 가이드](https://nodejs.org/en/docs/guides/nodejs-docker-webapp)
- [alpine Linux](https://alpinelinux.org/)