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
class_name Gs2FriendBlackListAccessTokenDomain
extends RefCounted

var _gs2: Gs2DomainCore
var _client: Gs2FriendRestClient
var namespace_name: Variant = null
var access_token: Gs2AuthAccessToken
var user_id: Variant:
    get:
        return null if access_token == null else access_token.user_id
# diff +++ start
var new_context_stack: Variant = null
var _new_black_list: Variant = null
# diff +++ end


func _init(
    gs2: Gs2DomainCore,
    namespace_name_,
    access_token_
):
    _gs2 = gs2
    _client = Gs2FriendRestClient.new(gs2.rest_session)
    namespace_name = namespace_name_
    access_token = access_token_


# diff +++ start
# 新しいコンテキストスタックを既定にした Gs2 を作る。使っている Gs2 は変えない
func create_gs2_with_new_context_stack() -> Gs2Domain:
    var new_gs2 = Gs2Domain.new(
        _gs2.rest_session,
        _gs2.web_socket_session,
        _gs2.transaction_configuration.namespace_name
    )
    copy_new_context_stack_to(new_gs2)
    return new_gs2


# 新しいコンテキストスタックを gs2 の既定にする
# （セッションは共有するが、コンテキストスタックで API の応答が変わるのでキャッシュは移さない。
# 新しいコンテキストスタックと一緒に返ってきたブラックリストだけは反映する）
func copy_new_context_stack_to(gs2: Gs2DomainCore) -> void:
    gs2.default_context_stack = new_context_stack
    if _new_black_list != null:
        Gs2FriendBlackListCache.put_cache(
            _new_black_list,
            gs2.cache,
            namespace_name,
            user_id,
            (null if access_token == null else access_token.time_offset)
        )
# diff +++ end


func apply(
    request: Gs2FriendApplyBlackListRequest
) -> Gs2AsyncResult:
    request = request.with_context_stack(_gs2.default_context_stack if request.context_stack == null or request.context_stack == "" else request.context_stack)
    request = request.with_namespace_name(namespace_name)
    request = request.with_access_token(null if access_token == null else access_token.token)
    var async_result = await Gs2FriendApplyBlackListMethodCache.invoke(
        _gs2.cache,
        user_id,
        (null if access_token == null else access_token.time_offset),
        request,
        func(): return await _client.apply_black_list(request)
    )
    if async_result.error != null:
        return async_result
    var result = async_result.result
    var script_transaction_error = _gs2.update_cache_from_script_transaction_results(null if result == null else result.metadata, (null if access_token == null else access_token.time_offset))
    if script_transaction_error != null:
        return Gs2AsyncResult.new(null, script_transaction_error)
    var domain = self
    domain.new_context_stack = null if result == null else result.new_context_stack
    # diff +++ start
    domain._new_black_list = null if result == null else result.item
    # diff +++ end
    # diff --- start
    # return Gs2AsyncResult.new(domain, null)
    # diff --- end
    # diff +++ start
    return Gs2AsyncResult.new(create_gs2_with_new_context_stack(), null)
    # diff +++ end


func register(
    request: Gs2FriendRegisterBlackListRequest
) -> Gs2AsyncResult:
    request = request.with_context_stack(_gs2.default_context_stack if request.context_stack == null or request.context_stack == "" else request.context_stack)
    request = request.with_namespace_name(namespace_name)
    request = request.with_access_token(null if access_token == null else access_token.token)
    var async_result = await Gs2FriendRegisterBlackListMethodCache.invoke(
        _gs2.cache,
        user_id,
        (null if access_token == null else access_token.time_offset),
        request,
        func(): return await _client.register_black_list(request)
    )
    if async_result.error != null:
        return async_result
    var result = async_result.result
    var script_transaction_error = _gs2.update_cache_from_script_transaction_results(null if result == null else result.metadata, (null if access_token == null else access_token.time_offset))
    if script_transaction_error != null:
        return Gs2AsyncResult.new(null, script_transaction_error)
    var domain = self
    domain.new_context_stack = null if result == null else result.new_context_stack
    # diff +++ start
    domain._new_black_list = null if result == null else result.item
    # diff +++ end
    return Gs2AsyncResult.new(domain, null)


func unregister(
    request: Gs2FriendUnregisterBlackListRequest
) -> Gs2AsyncResult:
    request = request.with_context_stack(_gs2.default_context_stack if request.context_stack == null or request.context_stack == "" else request.context_stack)
    request = request.with_namespace_name(namespace_name)
    request = request.with_access_token(null if access_token == null else access_token.token)
    var async_result = await Gs2FriendUnregisterBlackListMethodCache.invoke(
        _gs2.cache,
        user_id,
        (null if access_token == null else access_token.time_offset),
        request,
        func(): return await _client.unregister_black_list(request)
    )
    if async_result.error != null:
        return async_result
    var result = async_result.result
    var script_transaction_error = _gs2.update_cache_from_script_transaction_results(null if result == null else result.metadata, (null if access_token == null else access_token.time_offset))
    if script_transaction_error != null:
        return Gs2AsyncResult.new(null, script_transaction_error)
    var domain = self
    domain.new_context_stack = null if result == null else result.new_context_stack
    # diff +++ start
    domain._new_black_list = null if result == null else result.item
    # diff +++ end
    return Gs2AsyncResult.new(domain, null)


func model() -> Gs2AsyncResult:
    var pair = Gs2FriendBlackListCache.get_cache(
        _gs2.cache,
        namespace_name,
        user_id,
        (null if access_token == null else access_token.time_offset)
    )
    if pair[1]:
        return Gs2AsyncResult.new(pair[0], null)
    return Gs2AsyncResult.new(null, null)


func invalidate() -> void:
    Gs2FriendBlackListCache.delete_cache(
        _gs2.cache,
        namespace_name,
        user_id,
        (null if access_token == null else access_token.time_offset)
    )


func subscribe_model(callback: Callable) -> int:
    return _gs2.cache.subscribe(
        "Gs2FriendBlackList",
        Gs2FriendBlackListCache.cache_parent_key(
            namespace_name,
            user_id,
            (null if access_token == null else access_token.time_offset)
        ),
        Gs2FriendBlackListCache.cache_key(
        ),
        callback,
        func(): await model()
    )


func unsubscribe_model(callback_id: int) -> void:
    _gs2.cache.unsubscribe(
        "Gs2FriendBlackList",
        Gs2FriendBlackListCache.cache_parent_key(
            namespace_name,
            user_id,
            (null if access_token == null else access_token.time_offset)
        ),
        Gs2FriendBlackListCache.cache_key(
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