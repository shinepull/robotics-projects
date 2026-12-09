# KAsimov Cup 배틀 로봇

<img src="robot.jpg" width="330" alt="제3회 KAsimov Cup에 출전한 로봇">

경기장 경계를 만나면 빠져나오는 동작을 맡았습니다. 앞 센서가 경계를 읽으면 후진합니다. 후진하다 뒤 센서에도 경계가 잡히면 바로 멈추고 방향을 틉니다.

앞뒤 컬러 센서의 I2C 주소가 같아서 보드를 두 대 썼습니다. 뒤 센서는 보조 Nano에 연결하고, 경계가 잡혔다는 신호만 메인 Nano로 넘겼습니다. 메인 보드가 다른 센서를 읽는 사이에도 이 신호를 받을 수 있게 최소 80ms 동안 켜 뒀습니다.

경기 영상과 전체 펌웨어는 팀원 **fff-2**가 정리했습니다. [경기 영상](https://fff-2.github.io/kasimovcup/#video) · [펌웨어와 배선도](https://github.com/fff-2/kasimovcup)
