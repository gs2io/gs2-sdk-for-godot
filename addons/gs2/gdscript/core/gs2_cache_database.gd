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
class_name Gs2CacheDatabase
extends RefCounted


const DEFAULT_CACHE_MINUTES = 60

# replace_lists で入れた一覧の期限（int の最大値）。期限では消えない
const PINNED_UNTIL = 9223372036854775807

# {type_name: {parent_key: {key: [obj, ttl]}}}
var _cache: Dictionary = {}
# {type_name: {parent_key: {key: {callback_id: [subscribe: Callable, re_fetch: Callable]}}}}
var _cache_update_callback: Dictionary = {}
# {type_name: {parent_key: true}}
var _list_cached: Dictionary = {}
# {type_name: {parent_key: {callback_id: [subscribe: Callable, re_fetch: Callable]}}}
var _list_cache_update_callback: Dictionary = {}
# {type_name: {parent_key: true}}
var _list_cache_update_required: Dictionary = {}
# {type_name: {parent_key: context}}
var _list_cache_contexts: Dictionary = {}
# {type_name: {parent_key: ttl}}
var _list_cached_until: Dictionary = {}
# {type_name: {parent_key: {key: true}}}
var _deleted_from_list_cache: Dictionary = {}
# 一括取得を最後まで読んだ記録。{"user_id:time_offset": {"until": ttl, "cleared": {type_name: {parent_key: true}}}}
var _user_data_loaded: Dictionary = {}

static var _next_callback_id: int = 1


static func now_ms() -> int:
    return int(Time.get_unix_time_from_system() * 1000.0)


static func default_ttl() -> int:
    return now_ms() + 1000 * 60 * DEFAULT_CACHE_MINUTES


static func stringify(v) -> String:
    if v == null:
        return ""
    return str(v)


static func _equals(a, b) -> bool:
    if a == null and b == null:
        return true
    if a == null or b == null:
        return false
    if a is Object and b is Object:
        if a.has_method("to_dict") and b.has_method("to_dict"):
            return a.to_dict() == b.to_dict()
        return a == b
    if a is Array and b is Array:
        if a.size() != b.size():
            return false
        for i in a.size():
            if not _equals(a[i], b[i]):
                return false
        return true
    return a == b


static func _call_subscribe(pair, arg) -> void:
    if pair[0] is Callable and pair[0].is_valid():
        pair[0].call(arg)


static func _call_re_fetch(pair) -> void:
    if pair[1] is Callable and pair[1].is_valid():
        pair[1].call()


func clear() -> void:
    _cache.clear()
    _list_cached.clear()
    _list_cache_contexts.clear()
    _list_cache_update_required.clear()
    _list_cached_until.clear()
    _deleted_from_list_cache.clear()
    _user_data_loaded.clear()
    for type_name in _cache_update_callback.keys():
        for parent_key in _cache_update_callback[type_name].keys():
            for key in _cache_update_callback[type_name][parent_key].keys():
                for pair in _cache_update_callback[type_name][parent_key][key].values():
                    _call_re_fetch(pair)


func clear_and_all_unsubscribe() -> void:
    _cache.clear()
    _list_cached.clear()
    _list_cache_contexts.clear()
    _list_cache_update_required.clear()
    _list_cached_until.clear()
    _deleted_from_list_cache.clear()
    _user_data_loaded.clear()
    _cache_update_callback.clear()
    _list_cache_update_callback.clear()


# 一括取得を最後まで読んだあとに呼ぶ。届かなかった種類を「持っていない」と分かるようにする
func set_user_data_loaded(user_id, time_offset) -> void:
    _user_data_loaded[_user_data_key(user_id, time_offset)] = {"until": default_ttl(), "cleared": {}}


static func _user_data_key(user_id, time_offset) -> String:
    return stringify(user_id) + ":" + ("0" if time_offset == null else str(time_offset))


# 一括取得で 1 件も届かなかった一覧に、取得済みの印を付ける
func mark_list_cached_if_user_data_loaded(type_name: String, parent_key: String, user_id, time_offset) -> void:
    if user_id == null or is_list_cached(type_name, parent_key):
        return
    var loaded = _user_data_loaded.get(_user_data_key(user_id, time_offset))
    if loaded == null or loaded["until"] < now_ms() or loaded["cleared"].get(type_name, {}).has(parent_key):
        return
    _list_cached.get_or_add(type_name, {})[parent_key] = true
    _list_cached_until.get_or_add(type_name, {})[parent_key] = loaded["until"]


func _is_list_complete(type_name: String, parent_key: String, user_id, time_offset) -> bool:
    mark_list_cached_if_user_data_loaded(type_name, parent_key, user_id, time_offset)
    return is_list_cached(type_name, parent_key) \
        and _list_cached_until.get(type_name, {}).get(parent_key, 0) >= now_ms() \
        and not _is_list_cache_update_required(type_name, parent_key)


func _is_known_absent(type_name: String, parent_key: String, key: String, user_id, time_offset) -> bool:
    return _is_list_complete(type_name, parent_key, user_id, time_offset) \
        and not _deleted_from_list_cache.get(type_name, {}).get(parent_key, {}).has(key) \
        and not _cache.get(type_name, {}).get(parent_key, {}).has(key)


# key_prefix で始まるキーが 1 件も無いと分かっているか
func is_known_absent_by_prefix(type_name: String, parent_key: String, key_prefix: String, user_id, time_offset) -> bool:
    if not _is_list_complete(type_name, parent_key, user_id, time_offset):
        return false
    for keys in [_deleted_from_list_cache, _cache]:
        for key in keys.get(type_name, {}).get(parent_key, {}):
            if key.begins_with(key_prefix):
                return false
    return true


# 無いと分かっていれば、NotFound を覚えているときと同じ [null, true] を返す。
# user_id は、一括取得に入らない一覧のときは null にする
func get_or_known_absent(type_name: String, parent_key: String, key: String, user_id, time_offset, is_key_complete: bool = true) -> Array:
    var cached = get_cache(type_name, parent_key, key)
    if cached[1] or not is_key_complete or not _is_known_absent(type_name, parent_key, key, user_id, time_offset):
        return cached
    return [null, true]


# 無いと分かっているときだけ入れる。期限は一覧に合わせる
func put_if_known_absent(type_name: String, parent_key: String, key: String, obj, user_id, time_offset) -> bool:
    if not _is_known_absent(type_name, parent_key, key, user_id, time_offset):
        return false
    put(type_name, parent_key, key, obj, _list_cached_until[type_name][parent_key])
    return true


func set_list_cached(type_name: String, parent_key: String, list_cache_context = null) -> void:
    if _is_list_pinned(type_name, parent_key):
        return
    _list_cached.get_or_add(type_name, {})[parent_key] = true
    _list_cached_until.get_or_add(type_name, {})[parent_key] = default_ttl()
    if _deleted_from_list_cache.has(type_name):
        _deleted_from_list_cache[type_name].erase(parent_key)
    if _list_cache_update_required.has(type_name):
        _list_cache_update_required[type_name].erase(parent_key)
    if list_cache_context != null:
        _list_cache_contexts.get_or_add(type_name, {})[parent_key] = list_cache_context
    for pair in _list_cache_update_callback.get_or_add(type_name, {}).get_or_add(parent_key, {}).values():
        _call_subscribe(pair, list_cache(type_name, parent_key))


# replace_lists で入れた一覧か。全件がそろっていて期限も無いので、ほかの応答に付いてきたモデルや、
# 先に始まっていた一覧の取得では書き換えない
func _is_list_pinned(type_name: String, parent_key: String) -> bool:
    return _list_cached_until.get(type_name, {}).get(parent_key, 0) == PINNED_UNTIL


# parent_key_prefix で始まる一覧を items（[parent_key, key, obj] の配列）で丸ごと入れ替え、明示的に消すまで残す。
# items に無い一覧は未取得に戻す。戻り値は入れた件数。
# 入れ替えの途中の姿を見せないように、通知は callbacks に足すだけで、呼び手が全部入れ替えてから呼ぶ
func replace_lists(type_name: String, parent_key_prefix: String, items: Array, callbacks: Array) -> int:
    var lists = {}
    for item in items:
        lists.get_or_add(item[0], {})[item[1]] = [item[2], PINNED_UNTIL]

    var parent_keys = {}
    for parents in [_cache, _list_cached, _list_cache_update_callback]:
        for parent_key in parents.get(type_name, {}):
            if parent_key.begins_with(parent_key_prefix) and not lists.has(parent_key):
                parent_keys[parent_key] = true
    for parent_key in parent_keys:
        for key in _cache.get(type_name, {}).get(parent_key, {}):
            for pair in _cache_update_callback.get(type_name, {}).get(parent_key, {}).get(key, {}).values():
                callbacks.append(_call_re_fetch.bind(pair))
        _forget_list(type_name, parent_key)
        for pair in _list_cache_update_callback.get(type_name, {}).get(parent_key, {}).values():
            callbacks.append(_call_re_fetch.bind(pair))

    var count = 0
    for parent_key in lists:
        var before = _cache.get(type_name, {}).get(parent_key, {})
        var after = lists[parent_key]
        count += after.size()
        _cache.get_or_add(type_name, {})[parent_key] = after
        _list_cached.get_or_add(type_name, {})[parent_key] = true
        _list_cached_until.get_or_add(type_name, {})[parent_key] = PINNED_UNTIL
        _deleted_from_list_cache.get(type_name, {}).erase(parent_key)
        _list_cache_update_required.get(type_name, {}).erase(parent_key)

        var item_callbacks = _cache_update_callback.get(type_name, {}).get(parent_key, {})
        var changed = false
        for key in after:
            if before.has(key) and before[key][0] != null and _equals(before[key][0], after[key][0]):
                continue
            changed = true
            for pair in item_callbacks.get(key, {}).values():
                callbacks.append(_call_subscribe.bind(pair, after[key][0]))
        for key in before:
            if after.has(key):
                continue
            changed = true
            for pair in item_callbacks.get(key, {}).values():
                callbacks.append(_call_re_fetch.bind(pair))
        if changed:
            for pair in _list_cache_update_callback.get(type_name, {}).get(parent_key, {}).values():
                callbacks.append(_call_subscribe.bind(pair, list_cache(type_name, parent_key)))
    return count


func clear_list_cache(type_name: String, parent_key: String) -> void:
    _forget_list(type_name, parent_key)
    for pair in _list_cache_update_callback.get_or_add(type_name, {}).get_or_add(parent_key, {}).values():
        _call_re_fetch(pair)


func _forget_list(type_name: String, parent_key: String) -> void:
    if _cache.has(type_name) and _cache[type_name].has(parent_key):
        _cache[type_name][parent_key].clear()
    if _list_cached.has(type_name):
        _list_cached[type_name].erase(parent_key)
    if _list_cache_update_required.has(type_name):
        _list_cache_update_required[type_name].erase(parent_key)
    if _list_cache_contexts.has(type_name):
        _list_cache_contexts[type_name].erase(parent_key)
    if _list_cached_until.has(type_name):
        _list_cached_until[type_name].erase(parent_key)
    if _deleted_from_list_cache.has(type_name):
        _deleted_from_list_cache[type_name].erase(parent_key)
    for loaded in _user_data_loaded.values():
        loaded["cleared"].get_or_add(type_name, {})[parent_key] = true


func require_list_cache_update(type_name: String, parent_key: String) -> void:
    _list_cache_update_required.get_or_add(type_name, {})[parent_key] = true
    if _list_cache_contexts.get(type_name, {}).get(parent_key) == null:
        clear_list_cache(type_name, parent_key)
    else:
        for pair in _list_cache_update_callback.get_or_add(type_name, {}).get_or_add(parent_key, {}).values():
            _call_re_fetch(pair)


func is_list_cached(type_name: String, parent_key: String) -> bool:
    return _list_cached.get(type_name, {}).get(parent_key, false) == true


func _is_list_cache_update_required(type_name: String, parent_key: String) -> bool:
    return _list_cache_update_required.get(type_name, {}).get(parent_key, false) == true


func put(type_name: String, parent_key: String, key: String, obj, ttl: int = 0) -> void:
    if _is_list_pinned(type_name, parent_key):
        return
    if ttl == 0:
        ttl = default_ttl()
    var parent = _cache.get_or_add(type_name, {}).get_or_add(parent_key, {})
    var exists = parent.has(key)
    var changed = not exists or parent[key][0] == null or not _equals(parent[key][0], obj)
    parent[key] = [obj, ttl]
    if changed:
        for pair in _cache_update_callback.get_or_add(type_name, {}).get_or_add(parent_key, {}).get_or_add(key, {}).values():
            _call_subscribe(pair, obj)
        for pair in _list_cache_update_callback.get_or_add(type_name, {}).get_or_add(parent_key, {}).values():
            _call_subscribe(pair, list_cache(type_name, parent_key))


func delete(type_name: String, parent_key: String, key: String) -> void:
    delete_unless(type_name, parent_key, key, Callable())


func delete_unless(type_name: String, parent_key: String, key: String, keep: Callable) -> void:
    if keep.is_valid():
        # get_cache() already triggers a refetch on expiry.
        var entry = _cache.get(type_name, {}).get(parent_key, {}).get(key)
        if entry != null and entry[1] >= now_ms() and entry[0] != null and keep.call(entry[0]):
            return
    if _is_list_pinned(type_name, parent_key):
        # 1 件だけ消すと、欠けた一覧が期限なしで残る。一覧ごと取り直させる
        clear_list_cache(type_name, parent_key)
    if _cache.has(type_name) and _cache[type_name].has(parent_key):
        _cache[type_name][parent_key].erase(key)
    if is_list_cached(type_name, parent_key) or not _user_data_loaded.is_empty():
        _deleted_from_list_cache.get_or_add(type_name, {}).get_or_add(parent_key, {})[key] = true
    for pair in _list_cache_update_callback.get_or_add(type_name, {}).get_or_add(parent_key, {}).values():
        _call_subscribe(pair, list_cache(type_name, parent_key))
    for pair in _cache_update_callback.get_or_add(type_name, {}).get_or_add(parent_key, {}).get_or_add(key, {}).values():
        _call_re_fetch(pair)


func subscribe(type_name: String, parent_key: String, key: String, subscribe_callback: Callable, re_fetch: Callable = Callable()) -> int:
    var callback_id = _next_callback_id
    _next_callback_id += 1
    _cache_update_callback.get_or_add(type_name, {}).get_or_add(parent_key, {}).get_or_add(key, {})[callback_id] = [subscribe_callback, re_fetch]
    return callback_id


func unsubscribe(type_name: String, parent_key: String, key: String, callback_id: int) -> void:
    _cache_update_callback.get_or_add(type_name, {}).get_or_add(parent_key, {}).get_or_add(key, {}).erase(callback_id)


func list_subscribe(type_name: String, parent_key: String, subscribe_callback: Callable, re_fetch: Callable = Callable()) -> int:
    var callback_id = _next_callback_id
    _next_callback_id += 1
    _list_cache_update_callback.get_or_add(type_name, {}).get_or_add(parent_key, {})[callback_id] = [subscribe_callback, re_fetch]
    return callback_id


func list_unsubscribe(type_name: String, parent_key: String, callback_id: int) -> void:
    _list_cache_update_callback.get_or_add(type_name, {}).get_or_add(parent_key, {}).erase(callback_id)


func get_cache(type_name: String, parent_key: String, key: String) -> Array:
    var parent = _cache.get(type_name, {}).get(parent_key)
    if parent != null and parent.has(key):
        var obj = parent[key][0]
        var ttl = parent[key][1]
        if ttl >= now_ms():
            return [obj, true]
        clear_list_cache(type_name, parent_key)
        delete(type_name, parent_key, key)
    elif _is_list_pinned(type_name, parent_key):
        return [null, true]
    return [null, false]


func list_cache(type_name: String, parent_key: String) -> Array:
    var result = try_get_list(type_name, parent_key)
    return result[0] if result[1] else []


func try_get_list(type_name: String, parent_key: String) -> Array:
    if not is_list_cached(type_name, parent_key):
        return [null, false, null]
    var result = try_get_list_force(type_name, parent_key)
    if not result[1]:
        return [null, false, null]
    var context = null
    if _is_list_cache_update_required(type_name, parent_key):
        context = _list_cache_contexts.get(type_name, {}).get(parent_key)
    return [result[0], true, context]


func list_cache_force(type_name: String, parent_key: String) -> Array:
    var result = try_get_list_force(type_name, parent_key)
    return result[0] if result[1] else []


func try_get_list_force(type_name: String, parent_key: String) -> Array:
    var now = now_ms()
    var values = _cache.get_or_add(type_name, {}).get_or_add(parent_key, {}).values()
    for pair in values:
        if pair[1] < now:
            clear_list_cache(type_name, parent_key)
            return [null, false]
    if values.is_empty() and is_list_cached(type_name, parent_key) and _list_cached_until.get(type_name, {}).get(parent_key, now) < now:
        clear_list_cache(type_name, parent_key)
        return [null, false]
    var list = []
    for pair in values:
        if pair[1] >= now and pair[0] != null:
            list.append(pair[0])
    return [list, true]
