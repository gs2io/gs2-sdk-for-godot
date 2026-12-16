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
# deny overwrite
class_name Gs2InventorySimpleItemCache
extends RefCounted


static func cache_parent_key(
    namespace_name,
    user_id,
    inventory_name,
    time_offset
) -> String:
    return ":".join([
        "inventory",
        Gs2CacheDatabase.stringify(namespace_name),
        Gs2CacheDatabase.stringify(user_id),
        Gs2CacheDatabase.stringify(inventory_name),
        "0" if time_offset == null else str(time_offset),
        "SimpleItem",
    ])


static func cache_key(
    item_name
) -> String:
    return ":".join([
        Gs2CacheDatabase.stringify(item_name),
    ])


static func fetch(
    cache: Gs2CacheDatabase,
    namespace_name,
    user_id,
    inventory_name,
    item_name,
    time_offset,
    fetch_impl: Callable
) -> Gs2AsyncResult:
    var async_result = await fetch_impl.call()
    if async_result.error != null:
        if async_result.error is Gs2NotFoundException:
            put_cache(
                null,
                cache,
                namespace_name,
                user_id,
                inventory_name,
                item_name,
                time_offset
            )
            if async_result.error.errors.size() != 0 and async_result.error.errors[0].component == "simpleItem":
                return Gs2AsyncResult.new(null, null)
        return async_result
    put_cache(
        async_result.result,
        cache,
        namespace_name,
        user_id,
        inventory_name,
        item_name,
        time_offset
    )
    return Gs2AsyncResult.new(async_result.result, null)


static func get_cache(
    cache: Gs2CacheDatabase,
    namespace_name,
    user_id,
    inventory_name,
    item_name,
    time_offset
) -> Array:
    assert(user_id != null)
    return cache.get_cache(
        "Gs2InventorySimpleItem",
        cache_parent_key(
            namespace_name,
            user_id,
            inventory_name,
            time_offset
        ),
        cache_key(
            item_name
        )
    )


static func put_cache(
    item,
    cache: Gs2CacheDatabase,
    namespace_name,
    user_id,
    inventory_name,
    item_name,
    time_offset
) -> void:
    assert(user_id != null)
    var pair = get_cache(
        cache,
        namespace_name,
        user_id,
        inventory_name,
        item_name,
        time_offset
    )
    var value = pair[0]
    var find = pair[1]
    var value_revision = value.revision if value != null and value.revision != null else 0
    var item_revision = item.revision if item != null and item.revision != null else 0
    if find and value_revision > item_revision and item_revision > 1:
        return
# diff --- start
#    if item != null and item.count == 0:
#        item = null
# diff --- end
    var ttl = 0
    cache.put(
        "Gs2InventorySimpleItem",
        cache_parent_key(
            namespace_name,
            user_id,
            inventory_name,
            time_offset
        ),
        cache_key(
            item_name
        ),
        item,
        ttl
    )


# diff +++ start
static func put_user_data(
    item,
    cache: Gs2CacheDatabase,
    namespace_name,
    user_id,
    time_offset
) -> String:
    put_cache(
        item,
        cache,
        namespace_name,
        user_id,
        Gs2InventorySimpleItem.get_inventory_name_from_grn(item.item_id),
        item.item_name,
        time_offset
    )
    return cache_parent_key(
        namespace_name,
        user_id,
        Gs2InventorySimpleItem.get_inventory_name_from_grn(item.item_id),
        time_offset
    )


# 一覧に無いと分かっていれば、get_simple_item と同じ 0 個の値をキャッシュに入れて返す。分からなければ null
static func put_known_zero(
    gs2,
    namespace_name,
    user_id,
    inventory_name,
    item_name,
    time_offset
) -> Gs2InventorySimpleItem:
    if user_id == null or item_name == null or gs2.rest_session == null or gs2.rest_session.owner_id == null:
        return null
    var item = Gs2InventorySimpleItem.new() \
        .with_item_id("grn:gs2:%s:%s:inventory:%s:user:%s:simple:inventory:%s:item:%s" % [
            gs2.rest_session.region, gs2.rest_session.owner_id, namespace_name, user_id, inventory_name, item_name,
        ]) \
        .with_user_id(user_id) \
        .with_item_name(item_name) \
        .with_count(0) \
        .with_revision(0)
    var is_absent = gs2.cache.put_if_known_absent(
        "Gs2InventorySimpleItem",
        cache_parent_key(
            namespace_name,
            user_id,
            inventory_name,
            time_offset
        ),
        cache_key(
            item_name
        ),
        item,
        user_id,
        time_offset
    )
    return item if is_absent else null
# diff +++ end


static func delete_cache(
    cache: Gs2CacheDatabase,
    namespace_name,
    user_id,
    inventory_name,
    item_name,
    time_offset
) -> void:
    assert(user_id != null)
    cache.delete(
        "Gs2InventorySimpleItem",
        cache_parent_key(
            namespace_name,
            user_id,
            inventory_name,
            time_offset
        ),
        cache_key(
            item_name
        )
    )


static func list_subscribe(
    cache: Gs2CacheDatabase,
    namespace_name,
    user_id,
    inventory_name,
    time_offset,
    callback: Callable
) -> int:
    return cache.list_subscribe(
        "Gs2InventorySimpleItem",
        cache_parent_key(
            namespace_name,
            user_id,
            inventory_name,
            time_offset
        ),
        callback
    )


static func list_unsubscribe(
    cache: Gs2CacheDatabase,
    namespace_name,
    user_id,
    inventory_name,
    time_offset,
    callback_id: int
) -> void:
    cache.list_unsubscribe(
        "Gs2InventorySimpleItem",
        cache_parent_key(
            namespace_name,
            user_id,
            inventory_name,
            time_offset
        ),
        callback_id
    )