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
class_name Gs2FriendEzBlackListGameSessionDomain
extends RefCounted


var _domain: Gs2FriendBlackListAccessTokenDomain
var _game_session: Variant
var _connection: Gs2Connection
var namespace_name: Variant:
    get:
        return null if _domain == null else _domain.namespace_name
var user_id: Variant:
    get:
        return null if _domain == null else _domain.user_id


func _init(
    domain: Gs2FriendBlackListAccessTokenDomain,
    game_session: Variant,
    connection: Gs2Connection
):
    _domain = domain
    _game_session = game_session
    _connection = connection
func apply_black_list(
) -> Gs2AsyncResult:
    var async_result = await _connection.run(
        _game_session,
        func(): return await _domain.apply(
            Gs2FriendApplyBlackListRequest.new()
        )
    )
    if async_result.error != null:
        return async_result
    # diff --- start
    # return Gs2AsyncResult.new(Gs2FriendEzBlackListGameSessionDomain.new(
    #     async_result.result,
    #     _game_session,
    #     _connection
    # ), null)
    # diff --- end
    # diff +++ start
    # 新しいコンテキストスタックを既定にした、新しいクライアントを返す。使っているクライアントは変えない
    var ez = Gs2EzDomain.new(_connection, _domain._gs2.transaction_configuration.namespace_name)
    _domain.copy_new_context_stack_to(ez.gs2)
    return Gs2AsyncResult.new(ez, null)
    # diff +++ end
func register_black_list(
    target_user_id
) -> Gs2AsyncResult:
    var async_result = await _connection.run(
        _game_session,
        func(): return await _domain.register(
            Gs2FriendRegisterBlackListRequest.new()
                .with_target_user_id(target_user_id)
        )
    )
    if async_result.error != null:
        return async_result
    # diff --- start
    # return Gs2AsyncResult.new(Gs2FriendEzBlackListGameSessionDomain.new(
    #     async_result.result,
    #     _game_session,
    #     _connection
    # ), null)
    # diff --- end
    # diff +++ start
    # 新しいコンテキストスタックを既定にした、新しいクライアントを返す。使っているクライアントは変えない
    var ez = Gs2EzDomain.new(_connection, _domain._gs2.transaction_configuration.namespace_name)
    _domain.copy_new_context_stack_to(ez.gs2)
    return Gs2AsyncResult.new(ez, null)
    # diff +++ end
func unregister_black_list(
    target_user_id
) -> Gs2AsyncResult:
    var async_result = await _connection.run(
        _game_session,
        func(): return await _domain.unregister(
            Gs2FriendUnregisterBlackListRequest.new()
                .with_target_user_id(target_user_id)
        )
    )
    if async_result.error != null:
        return async_result
    # diff --- start
    # return Gs2AsyncResult.new(Gs2FriendEzBlackListGameSessionDomain.new(
    #     async_result.result,
    #     _game_session,
    #     _connection
    # ), null)
    # diff --- end
    # diff +++ start
    # 新しいコンテキストスタックを既定にした、新しいクライアントを返す。使っているクライアントは変えない
    var ez = Gs2EzDomain.new(_connection, _domain._gs2.transaction_configuration.namespace_name)
    _domain.copy_new_context_stack_to(ez.gs2)
    return Gs2AsyncResult.new(ez, null)
    # diff +++ end


func model() -> Gs2AsyncResult:
    var async_result = await _connection.run(
        _game_session,
        func(): return await _domain.model()
    )
    if async_result.error != null:
        return async_result
    if async_result.result == null:
        return Gs2AsyncResult.new(null, null)
    return Gs2AsyncResult.new(Gs2FriendEzBlackList.from_model(async_result.result), null)


func invalidate() -> void:
    _domain.invalidate()


func subscribe_model(callback: Callable) -> int:
    return _domain.subscribe_model(
        func(item): callback.call(null if item == null else Gs2FriendEzBlackList.from_model(item))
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