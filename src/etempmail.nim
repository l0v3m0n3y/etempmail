import asyncdispatch, httpclient, json, strutils

var cookie: string = ""
const api = "https://etempmail.com/"

proc create_headers(): HttpHeaders =
  result = newHttpHeaders({
    "Connection": "keep-alive",
    "Host": "etempmail.com", 
    "User-Agent": "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36"
  })
  if cookie != "":
    result["cookie"] = cookie

proc get_cookie(): Future[void] {.async.} =
  let client = newAsyncHttpClient()
  try:
    client.headers = create_headers()
    let response = await client.get(api)
    cookie = response.headers["set-cookie"]
  finally:
    client.close()

proc new_email*(): Future[JsonNode] {.async.} =
  await get_cookie()
  let client = newAsyncHttpClient()
  try:
    client.headers = create_headers()
    let response = await client.post(api & "getEmailAddress", body = "")
    let body = await response.body
    result = parseJson(body)
  finally:
    client.close()

proc messages_lists*(): Future[string] {.async.} =
  let client = newAsyncHttpClient()
  try:
    client.headers = create_headers()
    let response = await client.post(api & "getInbox", body = "")
    let body = await response.body
    result = parseJson(body)
  finally:
    client.close()

proc recover_email*(key: string): Future[string] {.async.} =
  let client = newAsyncHttpClient()
  try:
    client.headers = create_headers()
    let response = await client.post(api & "recoverEmailAddress", body = "key=" & key)
    cookie = response.headers["set-cookie"]
    let body = await response.body
    result = parseJson(body)
  finally:
    client.close()

proc delete_email*(): Future[string] {.async.} =
  let client = newAsyncHttpClient()
  try:
    client.headers = create_headers()
    let response = await client.post(api & "deleteEmailAddress", body = "")
    let body = await response.body
    result = parseJson(body)
  finally:
    client.close()
