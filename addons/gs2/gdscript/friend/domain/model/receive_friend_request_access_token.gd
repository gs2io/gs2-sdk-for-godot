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
class_name Gs2FriendReceiveFriendRequestAccessTokenDomain
extends RefCounted

var _gs2: Gs2DomainCore
var _client: Gs2FriendRestClient
var namespace_name: Variant = null
var access_token: Gs2AuthAccessToken
var user_id: Variant:
    get:
        return null if access_token == null else access_token.user_id
var target_user_id: Variant:
    get:
        return null if access_token == null else access_token.user_id
var from_user_id: Variant = null
var with_profile: Variant = null


func _init(
    gs2: Gs2DomainCore,
    namespace_name_,
    access_token_,
    from_user_id_,
    with_profile_ = null
):
    _gs2 = gs2
    _client = Gs2FriendRestClient.new(gs2.rest_session)
    namespace_name = namespace_name_
    access_token = access_token_
    from_user_id = from_user_id_
    with_profile = with_profile_


func get_(
    request: Gs2FriendGetReceiveRequestRequest
) -> Gs2AsyncResult:
    request = request.with_context_stack(_gs2.default_context_stack if request.context_stack == null or request.context_stack == "" else request.context_stack)
    request = request.with_namespace_name(namespace_name)
    request = request.with_access_token(null if access_token == null else access_token.token)
    request = request.with_from_user_id(from_user_id)
    var async_result = await Gs2FriendGetReceiveRequestMethodCache.invoke(
        _gs2.cache,
        user_id,
        (null if access_token == null else access_token.time_offset),
        request,
        func(): return await _client.get_receive_request(request)
    )
    if async_result.error != null:
        return async_result
    var result = async_result.result
    var script_transaction_error = _gs2.update_cache_from_script_transaction_results(null if result == null else result.metadata, (null if access_token == null else access_token.time_offset))
    if script_transaction_error != null:
        return Gs2AsyncResult.new(null, script_transaction_error)
    return Gs2AsyncResult.new(null if result == null else result.item, null)


func accept(
    request: Gs2FriendAcceptRequestRequest
) -> Gs2AsyncResult:
    request = request.with_context_stack(_gs2.default_context_stack if request.context_stack == null or request.context_stack == "" else request.context_stack)
    request = request.with_namespace_name(namespace_name)
    request = request.with_access_token(null if access_token == null else access_token.token)
    request = request.with_from_user_id(from_user_id)
    var async_result = await Gs2FriendAcceptRequestMethodCache.invoke(
        _gs2.cache,
        user_id,
        (null if access_token == null else access_token.time_offset),
        request,
        func(): return await _client.accept_request(request)
    )
    if async_result.error != null:
        return async_result
    var result = async_result.result
    if async_result.error == null:
        for with_profile in [false, true, null]:
            _gs2.cache.clear_list_cache(
                "Gs2FriendFriendRequest",
                Gs2FriendSendFriendRequestCache.cache_parent_key(
                    namespace_name,
                    from_user_id,
                    with_profile,
                    (null if access_token == null else access_token.time_offset)
                )
            )
            _gs2.cache.clear_list_cache(
                "Gs2FriendFriendRequest",
                Gs2FriendReceiveFriendRequestCache.cache_parent_key(
                    namespace_name,
                    user_id,
                    with_profile,
                    (null if access_token == null else access_token.time_offset)
                )
            )
            _gs2.cache.clear_list_cache(
                "Gs2FriendFriendUser",
                Gs2FriendFriendUserCache.cache_parent_key(
                    namespace_name,
                    user_id,
                    with_profile,
                    (null if access_token == null else access_token.time_offset)
                )
            )
            _gs2.cache.clear_list_cache(
                "Gs2FriendFriendUser",
                Gs2FriendFriendUserCache.cache_parent_key(
                    namespace_name,
                    from_user_id,
                    with_profile,
                    (null if access_token == null else access_token.time_offset)
                )
            )
    var script_transaction_error = _gs2.update_cache_from_script_transaction_results(null if result == null else result.metadata, (null if access_token == null else access_token.time_offset))
    if script_transaction_error != null:
        return Gs2AsyncResult.new(null, script_transaction_error)
    var ref = null if result == null else result.item
    var domain = Gs2FriendFriendRequestAccessTokenDomain.new(
        _gs2,
        namespace_name,
        access_token,
        from_user_id
    )
    return Gs2AsyncResult.new(domain, null)


func reject(
    request: Gs2FriendRejectRequestRequest
) -> Gs2AsyncResult:
    request = request.with_context_stack(_gs2.default_context_stack if request.context_stack == null or request.context_stack == "" else request.context_stack)
    request = request.with_namespace_name(namespace_name)
    request = request.with_access_token(null if access_token == null else access_token.token)
    request = request.with_from_user_id(from_user_id)
    var async_result = await Gs2FriendRejectRequestMethodCache.invoke(
        _gs2.cache,
        user_id,
        (null if access_token == null else access_token.time_offset),
        request,
        func(): return await _client.reject_request(request)
    )
    if async_result.error != null:
        return async_result
    var result = async_result.result
    if async_result.error == null:
        for with_profile in [false, true, null]:
            _gs2.cache.clear_list_cache(
                "Gs2FriendFriendRequest",
                Gs2FriendSendFriendRequestCache.cache_parent_key(
                    namespace_name,
                    from_user_id,
                    with_profile,
                    (null if access_token == null else access_token.time_offset)
                )
            )
            _gs2.cache.clear_list_cache(
                "Gs2FriendFriendRequest",
                Gs2FriendReceiveFriendRequestCache.cache_parent_key(
                    namespace_name,
                    user_id,
                    with_profile,
                    (null if access_token == null else access_token.time_offset)
                )
            )
            _gs2.cache.clear_list_cache(
                "Gs2FriendFriendUser",
                Gs2FriendFriendUserCache.cache_parent_key(
                    namespace_name,
                    user_id,
                    with_profile,
                    (null if access_token == null else access_token.time_offset)
                )
            )
            _gs2.cache.clear_list_cache(
                "Gs2FriendFriendUser",
                Gs2FriendFriendUserCache.cache_parent_key(
                    namespace_name,
                    from_user_id,
                    with_profile,
                    (null if access_token == null else access_token.time_offset)
                )
            )
    var script_transaction_error = _gs2.update_cache_from_script_transaction_results(null if result == null else result.metadata, (null if access_token == null else access_token.time_offset))
    if script_transaction_error != null:
        return Gs2AsyncResult.new(null, script_transaction_error)
    var ref = null if result == null else result.item
    var domain = Gs2FriendFriendRequestAccessTokenDomain.new(
        _gs2,
        namespace_name,
        access_token,
        from_user_id
    )
    return Gs2AsyncResult.new(domain, null)


func model() -> Gs2AsyncResult:
    assert(user_id != null)
    var pair = _gs2.cache.get_cache(
        "Gs2FriendFriendRequest",
        Gs2FriendReceiveFriendRequestCache.cache_parent_key(
            namespace_name,
            user_id,
            with_profile,
            (null if access_token == null else access_token.time_offset)
        ),
        Gs2FriendReceiveFriendRequestCache.cache_key(
            from_user_id
        )
    )
    if pair[1]:
        return Gs2AsyncResult.new(pair[0], null)
    var get_result = await get_(Gs2FriendGetReceiveRequestRequest.new().with_with_profile(with_profile))
    if get_result.error != null:
        if get_result.error is Gs2NotFoundException and get_result.error.errors.size() != 0 and get_result.error.errors[0].component in ["fromUserId", "inbox"]:
            _gs2.cache.put(
                "Gs2FriendFriendRequest",
                Gs2FriendReceiveFriendRequestCache.cache_parent_key(
                    namespace_name,
                    user_id,
                    with_profile,
                    (null if access_token == null else access_token.time_offset)
                ),
                Gs2FriendReceiveFriendRequestCache.cache_key(
                    from_user_id
                ),
                null,
                0
            )
            return Gs2AsyncResult.new(null, null)
        return get_result
    return get_result


func invalidate() -> void:
    _gs2.cache.delete(
        "Gs2FriendFriendRequest",
        Gs2FriendReceiveFriendRequestCache.cache_parent_key(
            namespace_name,
            user_id,
            with_profile,
            (null if access_token == null else access_token.time_offset)
        ),
        Gs2FriendReceiveFriendRequestCache.cache_key(
            from_user_id
        )
    )


func subscribe_model(callback: Callable) -> int:
    return _gs2.cache.subscribe(
        "Gs2FriendFriendRequest",
        Gs2FriendReceiveFriendRequestCache.cache_parent_key(
            namespace_name,
            user_id,
            with_profile,
            (null if access_token == null else access_token.time_offset)
        ),
        Gs2FriendReceiveFriendRequestCache.cache_key(
            from_user_id
        ),
        callback,
        func(): await model()
    )


func unsubscribe_model(callback_id: int) -> void:
    _gs2.cache.unsubscribe(
        "Gs2FriendFriendRequest",
        Gs2FriendReceiveFriendRequestCache.cache_parent_key(
            namespace_name,
            user_id,
            with_profile,
            (null if access_token == null else access_token.time_offset)
        ),
        Gs2FriendReceiveFriendRequestCache.cache_key(
            from_user_id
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