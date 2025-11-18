#!/bin/bash

# 이미지 다운로드
wget -O input.jpg "$1"

# Darknet 실행
./darknet detector test cfg/coco.data cfg/yolov3.cfg yolov3.weights input.jpg
