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
class_name Gs2InventorySimpleInventoryModelDomain
extends RefCounted

var _gs2: Gs2DomainCore
var _client: Gs2InventoryRestClient
var namespace_name: Variant = null
var inventory_name: Variant = null


func _init(
    gs2: Gs2DomainCore,
    namespace_name_,
    inventory_name_
):
    _gs2 = gs2
    _client = Gs2InventoryRestClient.new(gs2.rest_session)
    namespace_name = namespace_name_
    inventory_name = inventory_name_


func get_(
    request: Gs2InventoryGetSimpleInventoryModelRequest
) -> Gs2AsyncResult:
    request = request.with_context_stack(_gs2.default_context_stack if request.context_stack == null or request.context_stack == "" else request.context_stack)
    request = request.with_namespace_name(namespace_name)
    request = request.with_inventory_name(inventory_name)
    var async_result = await Gs2InventoryGetSimpleInventoryModelMethodCache.invoke(
        _gs2.cache,
        null,
        null,
        request,
        func(): return await _client.get_simple_inventory_model(request)
    )
    if async_result.error != null:
        return async_result
    var result = async_result.result
    var script_transaction_error = _gs2.update_cache_from_script_transaction_results(null if result == null else result.metadata, null)
    if script_transaction_error != null:
        return Gs2AsyncResult.new(null, script_transaction_error)
    return Gs2AsyncResult.new(null if result == null else result.item, null)


func simple_item_models(
) -> Gs2InventoryDescribeSimpleItemModelsIterator:
    return Gs2InventoryDescribeSimpleItemModelsIterator.new(
        _gs2,
        _client,
        namespace_name,
        inventory_name
    )


func subscribe_simple_item_models(
    callback: Callable
) -> int:
    return _gs2.cache.list_subscribe(
        "Gs2InventorySimpleItemModel",
        Gs2InventorySimpleItemModelCache.cache_parent_key(
            namespace_name,
            inventory_name,
            null
        ),
        callback
    )


func unsubscribe_simple_item_models(
    callback_id: int
) -> void:
    _gs2.cache.list_unsubscribe(
        "Gs2InventorySimpleItemModel",
        Gs2InventorySimpleItemModelCache.cache_parent_key(
            namespace_name,
            inventory_name,
            null
        ),
        callback_id
    )


func invalidate_simple_item_models(
) -> void:
    _gs2.cache.clear_list_cache(
        "Gs2InventorySimpleItemModel",
        Gs2InventorySimpleItemModelCache.cache_parent_key(
            namespace_name,
            inventory_name,
            null
        )
    )
func simple_item_model(
    item_name
) -> Gs2InventorySimpleItemModelDomain:
    return Gs2InventorySimpleItemModelDomain.new(
        _gs2,
        namespace_name,
        inventory_name,
        item_name
    )


func model() -> Gs2AsyncResult:
    var pair = Gs2InventorySimpleInventoryModelCache.get_cache(
        _gs2.cache,
        namespace_name,
        inventory_name,
        null
    )
    if pair[1]:
        return Gs2AsyncResult.new(pair[0], null)
    return await Gs2InventorySimpleInventoryModelCache.fetch(
        _gs2.cache,
        namespace_name,
        inventory_name,
        null,
        func():
            var get_result = await get_(Gs2InventoryGetSimpleInventoryModelRequest.new())
            return get_result
    )


func invalidate() -> void:
    Gs2InventorySimpleInventoryModelCache.delete_cache(
        _gs2.cache,
        namespace_name,
        inventory_name,
        null
    )


func subscribe_model(callback: Callable) -> int:
    return _gs2.cache.subscribe(
        "Gs2InventorySimpleInventoryModel",
        Gs2InventorySimpleInventoryModelCache.cache_parent_key(
            namespace_name,
            null
        ),
        Gs2InventorySimpleInventoryModelCache.cache_key(
            inventory_name
        ),
        callback,
        func(): await model()
    )


func unsubscribe_model(callback_id: int) -> void:
    _gs2.cache.unsubscribe(
        "Gs2InventorySimpleInventoryModel",
        Gs2InventorySimpleInventoryModelCache.cache_parent_key(
            namespace_name,
            null
        ),
        Gs2InventorySimpleInventoryModelCache.cache_key(
            inventory_name
        ),
        callback_id
    )


func subscribe_model_with_initial_call(callback: Callable) -> Gs2AsyncResult:
    var model_result = await model()
    if model_result.error != null:
        return model_result
    var callback_id = subscribe_model(callback)
    callback.call(model_result.result)
    return Gs2AsyncResult.new(callback_id, null)