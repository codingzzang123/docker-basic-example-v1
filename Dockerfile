# 제일 처음에는 항상 FROM baseImage 로 시작해야한다.
# 기본적인 리눅스 순수 이미지로 시작하는 경우가 있는데 node같은 경우 미리 만들어진 이미지가 있다.
FROM node:16-alpine
#FROM ubuntu:latest

# 컨테이너에서 어떤 경로에서 실행할건지
WORKDIR /app

# 프로젝트 파일을 copy 해오자
COPY package.json package-lock.json ./

#RUN npm install
#package-lock.json 에있는 버전을 설치한다
RUN npm ci

COPY index.js .

ENTRYPOINT ["node", "index.js"]


#LABEL authors="User"
