@echo off
chcp 65001
echo 正在添加系统配置...
mysql -u root -p123456 log_analysis < add-system-config.sql
echo 完成！
pause

