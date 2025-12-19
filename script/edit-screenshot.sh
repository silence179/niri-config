#!/usr/bin/bash

CLIPNOW=$(wl-paste | sha1sum) #声明一个变量储存原本内容的哈希值

niri msg action screenshot #截图

while [ "$(wl-paste | sha1sum)" = "$CLIPNOW" ]; do #比较哈希值
sleep .05
done
#当哈希值不一样才将paste通过管道传递给satty
wl-paste | satty -f -
