# 김예인 | 로봇과 디지털 회로

![KAsimov Cup에 출전한 로봇과 FPGA 음악 반응 게임의 실제 보드 시연 장면](assets/robot-and-fpga.jpg)

### KAsimov Cup 배틀 로봇
앞쪽 경계를 피해 후진하는데 뒤에서도 경계가 감지되면 어떻게 해야 할까? 제가 맡은 주행 제어에서 이 경우에는 후진을 멈추고 회전하게 했습니다. 앞뒤 컬러 센서의 주소가 같아 후방 센서는 두 번째 Arduino Nano에서 읽었습니다.

[주행 제어와 센서 연결](kasimov/README.md)

### FPGA 음악 반응 게임
두 명이 만든 게임으로, 저는 Verilog 회로 설계를 주로 맡았습니다. 악보 주소 하나에서 안내 LED와 정답 음을 정하고, 같은 구간에서는 처음 맞힌 음에만 점수를 줍니다.

[보드 시연 장면](fpga/README.md) · [LED와 정답을 정하는 코드](fpga/rtl/led_guide_hint.v) · [반응 시간과 채점 코드](fpga/rtl/reaction_core.v)

---

**CARHACK**　차량 통신 라이브러리 isotp-c를 퍼징하다 발견한 수신 오류를 팀 실험에서 확인했습니다. [실험 기록](carhack/README.md)

**CIFAR-10**　같은 테스트 사진 10,000장으로 LeNet-5와 직접 구성한 CNN을 비교했습니다. [학습 코드와 실행 결과](vision/cifar10.ipynb)
