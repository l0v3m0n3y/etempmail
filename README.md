# etempmail
temp email nim-lang library for etempmail.com
# Example
```nim
import asyncdispatch, etempmail, json, strutils

let data = waitFor new_email()
echo "✅ Временный email создан!"
echo "📧 Адрес: ", data["address"].getStr()
echo "🔑 Ключ восстановления: ", data["recover_key"].getStr()
echo "🆔 ID: ", data["id"].getStr()
```
# Launch (your script)
```
nim c -d:ssl -r  your_app.nim
```
