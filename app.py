from datetime import datetime

from flask import Flask, render_template_string

app = Flask(__name__)

PAGE = """<!doctype html>
<html lang="zh-CN">
<head>
  <meta charset="utf-8">
  <title>Flask 学习</title>
  <style>
    body { font-family: system-ui, sans-serif; max-width: 640px; margin: 60px auto; }
    li { margin: 6px 0; }
    code { background: #f2f2f2; padding: 2px 6px; border-radius: 4px; }
  </style>
</head>
<body>
  <h1>Hello Flask</h1>
  <p>当前时间：{{ now }}</p>
  <ul>
    <li><a href="/">首页</a></li>
    <li><a href="/hello/你的名字">/hello/名字</a></li>
  </ul>
</body>
</html>"""


@app.get("/")
def index():
    return render_template_string(PAGE, now=datetime.now().strftime("%Y-%m-%d %H:%M:%S"))


@app.get("/hello/<name>")
def hello(name: str):
    return {"message": f"你好，{name}！", "route": "/hello/<name>"}


if __name__ == "__main__":
    app.run(debug=True)
