#!/bin/sh

# 使用说明，用来提示输入参数
usage() {
	echo "Usage: sh deploy.sh [base|modules|stop|rm|ps|logs]"
	exit 1
}

# 启动基础环境（必须）
base(){
	docker compose up -d ruoyi-mysql ruoyi-redis ruoyi-nacos
}

# 启动核心程序模块（2C2G 服务器只启动这些，必须）
modules(){
	docker compose up -d ruoyi-nginx ruoyi-gateway ruoyi-auth ruoyi-modules-system
}

# 关闭所有环境/模块
stop(){
	docker compose stop
}

# 删除所有环境/模块
rm(){
	docker compose rm
}

# 查看容器状态
ps(){
	docker compose ps
}

# 查看日志
logs(){
	docker compose logs -f --tail=100
}

# 根据输入参数，选择执行对应方法，不输入则执行使用说明
case "$1" in
"base")
	base
;;
"modules")
	modules
;;
"stop")
	stop
;;
"rm")
	rm
;;
"ps")
	ps
;;
"logs")
	logs
;;
*)
	usage
;;
esac
