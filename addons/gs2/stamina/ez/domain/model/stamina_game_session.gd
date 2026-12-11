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
class_name Gs2StaminaEzStaminaGameSessionDomain
extends RefCounted


var _domain: Gs2StaminaStaminaAccessTokenDomain
var _game_session: Variant
var _connection: Gs2Connection
var revert_acquire_actions: Variant:
    get:
        return null if _domain.revert_acquire_actions == null else _domain.revert_acquire_actions.map(func(v): return Gs2EzAcquireAction.from_model(v))
var overflow_value: Variant:
    get:
        return _domain.overflow_value
var recover_value: Variant:
    get:
        return _domain.recover_value
var namespace_name: Variant:
    get:
        return null if _domain == null else _domain.namespace_name
var user_id: Variant:
    get:
        return null if _domain == null else _domain.user_id
var stamina_name: Variant:
    get:
        return null if _domain == null else _domain.stamina_name


func _init(
    domain: Gs2StaminaStaminaAccessTokenDomain,
    game_session: Variant,
    connection: Gs2Connection
):
    _domain = domain
    _game_session = game_session
    _connection = connection
func consume(
    consume_value
) -> Gs2AsyncResult:
    var async_result = await _connection.run(
        _game_session,
        func(): return await _domain.consume(
            Gs2StaminaConsumeStaminaRequest.new()
                .with_consume_value(consume_value)
        )
    )
    if async_result.error != null:
        return async_result
    return Gs2AsyncResult.new(Gs2StaminaEzStaminaGameSessionDomain.new(
        async_result.result,
        _game_session,
        _connection
    ), null)
func apply(
) -> Gs2AsyncResult:
    var async_result = await _connection.run(
        _game_session,
        func(): return await _domain.apply(
            Gs2StaminaApplyStaminaRequest.new()
        )
    )
    if async_result.error != null:
        return async_result
    return Gs2AsyncResult.new(Gs2StaminaEzStaminaGameSessionDomain.new(
        async_result.result,
        _game_session,
        _connection
    ), null)
func set_max_value(
    signed_status_body,
    signed_status_signature,
    key_id = null
) -> Gs2AsyncResult:
    var async_result = await _connection.run(
        _game_session,
        func(): return await _domain.set_max_value_by_status(
            Gs2StaminaSetMaxValueByStatusRequest.new()
                .with_key_id(key_id)
                .with_signed_status_body(signed_status_body)
                .with_signed_status_signature(signed_status_signature)
        )
    )
    if async_result.error != null:
        return async_result
    return Gs2AsyncResult.new(Gs2StaminaEzStaminaGameSessionDomain.new(
        async_result.result,
        _game_session,
        _connection
    ), null)
func set_recover_interval(
    signed_status_body,
    signed_status_signature,
    key_id = null
) -> Gs2AsyncResult:
    var async_result = await _connection.run(
        _game_session,
        func(): return await _domain.set_recover_interval_by_status(
            Gs2StaminaSetRecoverIntervalByStatusRequest.new()
                .with_key_id(key_id)
                .with_signed_status_body(signed_status_body)
                .with_signed_status_signature(signed_status_signature)
        )
    )
    if async_result.error != null:
        return async_result
    return Gs2AsyncResult.new(Gs2StaminaEzStaminaGameSessionDomain.new(
        async_result.result,
        _game_session,
        _connection
    ), null)
func set_recover_value(
    signed_status_body,
    signed_status_signature,
    key_id = null
) -> Gs2AsyncResult:
    var async_result = await _connection.run(
        _game_session,
        func(): return await _domain.set_recover_value_by_status(
            Gs2StaminaSetRecoverValueByStatusRequest.new()
                .with_key_id(key_id)
                .with_signed_status_body(signed_status_body)
                .with_signed_status_signature(signed_status_signature)
        )
    )
    if async_result.error != null:
        return async_result
    return Gs2AsyncResult.new(Gs2StaminaEzStaminaGameSessionDomain.new(
        async_result.result,
        _game_session,
        _connection
    ), null)


func model() -> Gs2AsyncResult:
    var async_result = await _connection.run(
        _game_session,
        func(): return await _domain.model()
    )
    if async_result.error != null:
        return async_result
    if async_result.result == null:
        return Gs2AsyncResult.new(null, null)
    return Gs2AsyncResult.new(Gs2StaminaEzStamina.from_model(async_result.result), null)


func invalidate() -> void:
    _domain.invalidate()


func subscribe_model(callback: Callable) -> int:
    return _domain.subscribe_model(
        func(item): callback.call(null if item == null else Gs2StaminaEzStamina.from_model(item))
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