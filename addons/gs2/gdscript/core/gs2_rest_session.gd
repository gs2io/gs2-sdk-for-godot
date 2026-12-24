# Copyright 2016 Game Server Services, Inc. or its affiliates. All Rights
# Reserved.
#
# Licensed under the Apache License, Version 2.0 (the "License").
# You may not use this file except in compliance with the License.
# A copy of the License is located at
#
#  http://www.apache.org/licenses/LICENSE-2.0
#
# or in the "license" file accompanying this file. This file is distributed
# on an "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either
# express or implied. See the License for the specific language governing
# permissions and limitations under the License.
class_name Gs2RestSession
extends RefCounted


const METHOD_MAP = {
    "GET": HTTPClient.METHOD_GET,
    "POST": HTTPClient.METHOD_POST,
    "PUT": HTTPClient.METHOD_PUT,
    "DELETE": HTTPClient.METHOD_DELETE,
}

const REQUEST_TIMEOUT_MS = 60 * 1000
const IDLE_CONNECTION_TIMEOUT_MS = 30 * 1000
const MAX_IDLE_CONNECTIONS_PER_HOST = 4

var credential: Gs2Credential
var region: String = Gs2Region.AP_NORTHEAST_1
var owner_id: Variant = null
## ドメインの要求が、ドメイン自身の既定のコンテキストスタックが無いあいだ送るコンテキストスタック。
## アカウントの認証器は GS2-Version の CheckVersion をドメインの外で（認証のたびに）呼び、返ったバージョンの証明を
## ここに置く。すべての API でバージョンチェックを強制するプロジェクトで、プレイヤーを通すため。
var default_context_stack: Variant = null
var _opening: bool = false
## "scheme://host:port" -> [[HTTPClient, 戻した時刻(msec)], ...]
var _idle_connections: Dictionary = {}

var steady_endpoint: String = "":
    set(value):
        steady_endpoint = Gs2Steady.normalize_steady_endpoint(value)


func _init(credential_: Gs2Credential, region_: String = Gs2Region.AP_NORTHEAST_1):
    credential = credential_
    region = region_


func open() -> Gs2AsyncResult:
    while _opening:
        await Engine.get_main_loop().process_frame
    if credential.project_token != null:
        owner_id = credential.client_id
        return Gs2AsyncResult.new(null, null)
    if credential.client_secret == null:
        return Gs2AsyncResult.new(null, Gs2Exception.session_not_open())
    _opening = true
    var url = endpoint_host("identifier") + "/projectToken/login"
    var body_text = JSON.stringify({
        "client_id": credential.client_id,
        "client_secret": credential.client_secret,
    })
    var response = await _request_with_steady_retry("POST", url, {"Content-Type": "application/json"}, {}, body_text)
    _opening = false
    if response.error != null:
        return Gs2AsyncResult.new(null, response.error)
    var token = response.body.get("access_token") if response.body is Dictionary else null
    if not (token is String) or token == "":
        return Gs2AsyncResult.new(null, Gs2Exception.extract_error("core.network.response.failed", 0))
    credential.project_token = token
    owner_id = credential.client_id
    return Gs2AsyncResult.new(null, null)


func close() -> void:
    credential.project_token = null
    owner_id = null
    for key in _idle_connections:
        for entry in _idle_connections[key]:
            entry[0].close()
    _idle_connections.clear()


func endpoint_host(service: String) -> String:
    var template = Gs2Steady.steady_rest_template(steady_endpoint)
    if template == "":
        template = Gs2Constant.ENDPOINT_HOST
    return template.replace("{service}", service).replace("{region}", region)


## サーバーと同じく、GRN の {region} と {ownerId} を置き換える
func normalize_grn(grn: String) -> String:
    return grn.replace("{region}", region).replace("{ownerId}", "" if owner_id == null else owner_id)


func send(method: String, url: String, headers: Dictionary, query_strings: Dictionary, body) -> Gs2RestResponse:
    var request_url = _steady_rest_url(url)
    for attempt in range(2):
        if credential.project_token == null:
            var open_result = await open()
            if open_result.error != null:
                var error_response = Gs2RestResponse.new()
                error_response.status_code = open_result.error.status_code
                error_response.error = open_result.error
                return error_response
        var merged_headers = headers.duplicate()
        if credential.client_id != null:
            merged_headers["X-GS2-CLIENT-ID"] = credential.client_id
        if credential.project_token != null:
            merged_headers["Authorization"] = "Bearer " + credential.project_token
        var body_text = null
        if body != null:
            merged_headers["Content-Type"] = "application/json"
            body_text = JSON.stringify(_strip_nulls(body))
        var response = await _request_with_steady_retry(method, request_url, merged_headers, query_strings, body_text)
        if response.status_code == 401 and credential.client_secret != null and attempt == 0:
            credential.project_token = null
            continue
        return response
    return Gs2RestResponse.network_error("core.network.retry.failed")


func upload(
    url: String,
    body: Variant,
    content_type: String = "application/json"
) -> Gs2RestResponse:
    var response = await _request_raw("PUT", url, {"Content-Type": content_type}, {}, body)
    if response == null:
        return Gs2RestResponse.network_error("core.network.request.failed")
    return response


func download(url: String) -> Gs2RestResponse:
    var response = await _request_raw("GET", url, {}, {}, null)
    if response == null:
        return Gs2RestResponse.network_error("core.network.request.failed")
    return response


static func _strip_nulls(value):
    if value is Dictionary:
        var ret = {}
        for key in value:
            if value[key] == null:
                continue
            ret[key] = _strip_nulls(value[key])
        return ret
    if value is Array:
        return value.map(func(v): return _strip_nulls(v))
    return value


func _steady_rest_url(url: String) -> String:
    if steady_endpoint == "":
        return url
    var rewritten = Gs2Steady.steady_rest_url(steady_endpoint, Gs2Constant.ENDPOINT_HOST, region, url)
    return url if rewritten == "" else rewritten


func _request_with_steady_retry(
    method: String,
    url: String,
    headers: Dictionary,
    query_strings: Dictionary,
    body: Variant
) -> Gs2RestResponse:
    var via_steady = Gs2Steady.is_steady_url(steady_endpoint, url)
    var connect_timeout_msec = Gs2Steady.CONNECT_TIMEOUT_MS if via_steady else -1
    var response = await _request_raw(method, url, headers, query_strings, body, connect_timeout_msec)
    if via_steady and response.connect_failed:
        response = await _request_raw(method, url, headers, query_strings, body, connect_timeout_msec)
    return response


func _request_raw(
    method: String,
    url: String,
    headers: Dictionary,
    query_strings: Dictionary,
    body: Variant,
    connect_timeout_msec: int = -1
) -> Gs2RestResponse:
    var scheme_end = url.find("://")
    var scheme = "https" if scheme_end == -1 else url.substr(0, scheme_end)
    var remainder = url.substr(scheme_end + 3)
    var slash_pos = remainder.find("/")
    var host = remainder if slash_pos == -1 else remainder.substr(0, slash_pos)
    var path = "/" if slash_pos == -1 else remainder.substr(slash_pos)
    var use_tls = scheme != "http"
    var port = 443 if use_tls else 80
    var port_pos = host.rfind(":")
    if port_pos != -1 and host.find("]") < port_pos and host.substr(port_pos + 1).is_valid_int():
        port = int(host.substr(port_pos + 1))
        host = host.substr(0, port_pos)
    var query = ""
    for key in query_strings:
        if query_strings[key] == null:
            continue
        query += "?" if query == "" else "&"
        query += str(key).uri_encode() + "=" + str(query_strings[key]).uri_encode()
    var deadline = Time.get_ticks_msec() + REQUEST_TIMEOUT_MS
    var connect_deadline = deadline if connect_timeout_msec < 0 else Time.get_ticks_msec() + connect_timeout_msec
    var header_list := PackedStringArray()
    for key in headers:
        header_list.append(str(key) + ": " + str(headers[key]))
    if body is PackedByteArray and not headers.has("Content-Length"):
        header_list.append("Content-Length: " + str(body.size()))
    var http_method: HTTPClient.Method = METHOD_MAP.get(method, HTTPClient.METHOD_GET)
    var connection_key = "%s://%s:%d" % ["https" if use_tls else "http", host, port]

    var client = _take_idle_connection(connection_key)
    if client != null:
        var result = await _exchange(connection_key, client, http_method, path + query, header_list, body, deadline)
        if result[0] != null:
            return result[0]
        # 使い回した接続がサーバー側で閉じられていた。書き込む前なら、または GET なら新しい接続で送り直す
        if result[1] and method != "GET":
            return Gs2RestResponse.network_error("core.network.response.failed")

    client = HTTPClient.new()
    var err = client.connect_to_host(host, port, TLSOptions.client() if use_tls else null)
    if err != OK:
        return Gs2RestResponse.network_error("core.network.connect.failed", true)
    while client.get_status() == HTTPClient.STATUS_CONNECTING or client.get_status() == HTTPClient.STATUS_RESOLVING:
        if Time.get_ticks_msec() > connect_deadline:
            client.close()
            return Gs2RestResponse.network_error("core.network.timeout", connect_timeout_msec >= 0)
        client.poll()
        await Engine.get_main_loop().process_frame
    if client.get_status() != HTTPClient.STATUS_CONNECTED:
        # STATUS_CANT_RESOLVE / STATUS_CANT_CONNECT / STATUS_TLS_HANDSHAKE_ERROR / STATUS_CONNECTION_ERROR
        var status = client.get_status()
        client.close()
        return Gs2RestResponse.network_error(
            "core.network.connect.failed",
            Gs2Steady.is_connect_failure_status(status)
        )
    var result = await _exchange(connection_key, client, http_method, path + query, header_list, body, deadline)
    if result[0] != null:
        return result[0]
    return Gs2RestResponse.network_error("core.network.response.failed" if result[1] else "core.network.request.failed")


## 接続済みの client で 1 往復する。戻り値は [応答, 書き込んだか]。
## 応答が null なのは応答を最後まで受け取る前に接続が切れたとき。
func _exchange(
    connection_key: String,
    client: HTTPClient,
    http_method: HTTPClient.Method,
    target: String,
    header_list: PackedStringArray,
    body: Variant,
    deadline: int
) -> Array:
    var err: Error
    if body is PackedByteArray:
        err = client.request_raw(http_method, target, header_list, body)
    else:
        err = client.request(http_method, target, header_list, "" if body == null else str(body))
    if err != OK:
        client.close()
        return [null, false]
    while client.get_status() == HTTPClient.STATUS_REQUESTING:
        if Time.get_ticks_msec() > deadline:
            client.close()
            return [Gs2RestResponse.network_error("core.network.timeout"), true]
        client.poll()
        await Engine.get_main_loop().process_frame
    if client.get_status() != HTTPClient.STATUS_BODY and client.get_status() != HTTPClient.STATUS_CONNECTED:
        client.close()
        return [null, true]
    var status_code = client.get_response_code()
    var reusable = true
    for header in client.get_response_headers():
        var lower = header.to_lower()
        if lower.begins_with("connection:") and lower.contains("close"):
            reusable = false
    # 長さの分かる本文は、途中で切れたことを見分けられる（分からない本文は、接続が閉じたところが終わり）
    var has_body_end = client.is_response_chunked() or client.get_response_body_length() >= 0
    var body_bytes = PackedByteArray()
    while client.get_status() == HTTPClient.STATUS_BODY:
        if Time.get_ticks_msec() > deadline:
            client.close()
            return [Gs2RestResponse.network_error("core.network.timeout"), true]
        # poll() は呼ばない。サーバーが送り終えて閉じた接続では、届いている本文を読む前に接続エラーになる。
        # 受信と切断の検出は read_response_body_chunk() が行う
        var chunk = client.read_response_body_chunk()
        if chunk.size() == 0:
            await Engine.get_main_loop().process_frame
        else:
            body_bytes.append_array(chunk)
    if has_body_end and client.get_status() != HTTPClient.STATUS_CONNECTED:
        client.close()
        return [null, true]
    if reusable and client.get_status() == HTTPClient.STATUS_CONNECTED:
        _put_idle_connection(connection_key, client)
    else:
        client.close()
    var response = Gs2RestResponse.from_response(status_code, body_bytes.get_string_from_utf8())
    response.body_bytes = body_bytes
    return [response, true]


func _take_idle_connection(connection_key: String) -> HTTPClient:
    _close_expired_idle_connections()
    var idle: Array = _idle_connections.get(connection_key, [])
    while not idle.is_empty():
        var client: HTTPClient = idle.pop_back()[0]
        client.poll()
        if client.get_status() == HTTPClient.STATUS_CONNECTED:
            return client
        client.close()
    return null


func _put_idle_connection(connection_key: String, client: HTTPClient) -> void:
    _close_expired_idle_connections()
    var idle: Array = _idle_connections.get_or_add(connection_key, [])
    if idle.size() >= MAX_IDLE_CONNECTIONS_PER_HOST:
        client.close()
        return
    idle.append([client, Time.get_ticks_msec()])


func _close_expired_idle_connections() -> void:
    var now = Time.get_ticks_msec()
    for key in _idle_connections.keys():
        var idle: Array = _idle_connections[key]
        while not idle.is_empty() and now - idle[0][1] > IDLE_CONNECTION_TIMEOUT_MS:
            idle.pop_front()[0].close()
        if idle.is_empty():
            _idle_connections.erase(key)
