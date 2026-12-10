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
class_name Gs2InventoryEzItemSetGameSessionDomain
extends RefCounted


var _domain: Gs2InventoryItemSetAccessTokenDomain
var _game_session: Variant
var _connection: Gs2Connection
var body: Variant:
    get:
        return _domain.body
var signature: Variant:
    get:
        return _domain.signature
var overflow_count: Variant:
    get:
        return _domain.overflow_count
var revert_acquire_actions: Variant:
    get:
        return null if _domain.revert_acquire_actions == null else _domain.revert_acquire_actions.map(func(v): return Gs2EzAcquireAction.from_model(v))
var namespace_name: Variant:
    get:
        return null if _domain == null else _domain.namespace_name
var user_id: Variant:
    get:
        return null if _domain == null else _domain.user_id
var inventory_name: Variant:
    get:
        return null if _domain == null else _domain.inventory_name
var item_name: Variant:
    get:
        return null if _domain == null else _domain.item_name
var item_set_name: Variant:
    get:
        return null if _domain == null else _domain.item_set_name


func _init(
    domain: Gs2InventoryItemSetAccessTokenDomain,
    game_session: Variant,
    connection: Gs2Connection
):
    _domain = domain
    _game_session = game_session
    _connection = connection
func get_item_with_signature(
    key_id = null
) -> Gs2AsyncResult:
    var async_result = await _connection.run(
        _game_session,
        func(): return await _domain.get_item_with_signature(
            Gs2InventoryGetItemWithSignatureRequest.new()
                .with_key_id(key_id)
        )
    )
    if async_result.error != null:
        return async_result
    return Gs2AsyncResult.new(Gs2InventoryEzItemSetGameSessionDomain.new(
        async_result.result,
        _game_session,
        _connection
    ), null)
func consume(
    consume_count
) -> Gs2AsyncResult:
    var async_result = await _connection.run(
        _game_session,
        func(): return await _domain.consume(
            Gs2InventoryConsumeItemSetRequest.new()
                .with_consume_count(consume_count)
        )
    )
    if async_result.error != null:
        return async_result
    return Gs2AsyncResult.new(Gs2InventoryEzItemSetGameSessionDomain.new(
        async_result.result,
        _game_session,
        _connection
    ), null)


func reference_of(
    reference_of
) -> Gs2InventoryEzReferenceOfGameSessionDomain:
    return Gs2InventoryEzReferenceOfGameSessionDomain.new(
        _domain.reference_of(
            reference_of
        ),
        _game_session,
        _connection
    )


func model() -> Gs2AsyncResult:
    var async_result = await _connection.run(
        _game_session,
        func(): return await _domain.model()
    )
    if async_result.error != null:
        return async_result
    if async_result.result == null:
        return Gs2AsyncResult.new(null, null)
    return Gs2AsyncResult.new(async_result.result.map(func(v): return Gs2InventoryEzItemSet.from_model(v)), null)


func invalidate() -> void:
    _domain.invalidate()


func subscribe_model(callback: Callable) -> int:
    return _domain.subscribe_model(
        func(item): callback.call(null if item == null else (item.map(func(v): return Gs2InventoryEzItemSet.from_model(v)) if item is Array else Gs2InventoryEzItemSet.from_model(item)))
    )


func unsubscribe_model(callback_id: int) -> void:
    _domain.unsubscribe_model(callback_id)


func subscribe_model_with_initial_call(callback: Callable) -> Gs2AsyncResult:
    var model_result = await model()
    if model_result.error != null:
        return model_result
    var callback_id = subscribe_model(callback)
    callback.call(model_result.result)
    return Gs2AsyncResult.new(callback_id, null)