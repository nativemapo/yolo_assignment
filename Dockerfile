FROM ubuntu:22.04

# 필수 프로그램 설치
RUN apt-get update && apt-get install -y \
    git \
    build-essential \
    wget \
    && rm -rf /var/lib/apt/lists/*

# 소스코드 가져오기
RUN git clone https://github.com/pjreddie/darknet.git /darknet

# 작업 폴더 이동 및 빌드
WORKDIR /darknet
RUN make

# 가중치 파일 다운로드
RUN wget https://data.pjreddie.com/files/yolov3.weights

# 우리가 만든 스크립트 복사 및 권한 부여
COPY run.sh .
RUN chmod +x run.sh

# 실행 설정
ENTRYPOINT ["./run.sh"]