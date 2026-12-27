# 砍掉的模块清单
只保留用户空间 + UI：Launcher3QuickStep（桌面）+ SystemUI（状态栏）。
其它全砍：
- Settings、电话、联系人、相机、图库、时钟、文件
- GMS/Google 服务、Play 商店
- 动态壁纸、屏保、彩蛋、邮件、日历、浏览器、搜索
- 打印、托管配置、企业功能、收音机、录音、计算器
- 大部分语言包、字体、铃声（保留中文+英文）
- dexpreopt 预编译（省空间）
目标：system 镜像约 1GB，512MB RAM 可跑。
