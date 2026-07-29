# 易经排卦

一个基于三钱法的易经六爻排卦静态网页。

## 功能

- 六次硬币结果，每次三枚，按照初爻到上爻录入
- 阴为 2、阳为 3，识别老阴、少阳、少阴、老阳
- 展示本卦、之卦、文王卦序、卦名和上下卦
- 标记老阴与老阳变爻
- 支持桌面和移动端

## 本地使用

直接打开 `outputs/index.html`，或启动静态服务器：

```bash
python3 -m http.server 8080
```

然后访问 `http://localhost:8080/outputs/`。

## Docker

```bash
mkdir -p bin
CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -trimpath -ldflags="-s -w" -o bin/static-server ./server
docker build -t yijing-divination .
docker run --rm -p 8080:8080 yijing-divination
```

访问 `http://localhost:8080`。
