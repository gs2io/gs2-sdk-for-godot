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
class_name Gs2RankingSubscribeUserAccessTokenDomain
extends RefCounted

var _gs2: Gs2DomainCore
var _client: Gs2RankingRestClient
var namespace_name: Variant = null
var access_token: Gs2AuthAccessToken
var user_id: Variant:
    get:
        return null if access_token == null else access_token.user_id
var category_name: Variant = null
var additional_scope_name: Variant = null
var target_user_id: Variant = null


func _init(
    gs2: Gs2DomainCore,
    namespace_name_,
    access_token_,
    category_name_,
    additional_scope_name_,
    target_user_id_
):
    _gs2 = gs2
    _client = Gs2RankingRestClient.new(gs2.rest_session)
    namespace_name = namespace_name_
    access_token = access_token_
    category_name = category_name_
    additional_scope_name = additional_scope_name_
    target_user_id = target_user_id_


func get_(
    request: Gs2RankingGetSubscribeRequest
) -> Gs2AsyncResult:
    request = request.with_context_stack(_gs2.default_context_stack if request.context_stack == null or request.context_stack == "" else request.context_stack)
    request = request.with_namespace_name(namespace_name)
    request = request.with_category_name(category_name)
    request = request.with_access_token(null if access_token == null else access_token.token)
    request = request.with_target_user_id(target_user_id)
    var async_result = await Gs2RankingGetSubscribeMethodCache.invoke(
        _gs2.cache,
        user_id,
        (null if access_token == null else access_token.time_offset),
        request,
        func(): return await _client.get_subscribe(request)
    )
    if async_result.error != null:
        return async_result
    var result = async_result.result
    var script_transaction_error = _gs2.update_cache_from_script_transaction_results(null if result == null else result.metadata, (null if access_token == null else access_token.time_offset))
    if script_transaction_error != null:
        return Gs2AsyncResult.new(null, script_transaction_error)
    return Gs2AsyncResult.new(null if result == null else result.item, null)


func unsubscribe(
    request: Gs2RankingUnsubscribeRequest
) -> Gs2AsyncResult:
    request = request.with_context_stack(_gs2.default_context_stack if request.context_stack == null or request.context_stack == "" else request.context_stack)
    request = request.with_namespace_name(namespace_name)
    request = request.with_category_name(category_name)
    request = request.with_access_token(null if access_token == null else access_token.token)
    request = request.with_target_user_id(target_user_id)
    var async_result = await Gs2RankingUnsubscribeMethodCache.invoke(
        _gs2.cache,
        user_id,
        (null if access_token == null else access_token.time_offset),
        request,
        func(): return await _client.unsubscribe(request)
    )
    if async_result.error != null:
        return async_result
    var result = async_result.result
    var script_transaction_error = _gs2.update_cache_from_script_transaction_results(null if result == null else result.metadata, (null if access_token == null else access_token.time_offset))
    if script_transaction_error != null:
        return Gs2AsyncResult.new(null, script_transaction_error)
    var domain = self
    return Gs2AsyncResult.new(domain, null)


func model() -> Gs2AsyncResult:
    var pair = Gs2RankingSubscribeUserCache.get_cache(
        _gs2.cache,
        namespace_name,
        user_id,
        category_name,
        additional_scope_name,
        target_user_id,
        (null if access_token == null else access_token.time_offset)
    )
    if pair[1]:
        return Gs2AsyncResult.new(pair[0], null)
    return await Gs2RankingSubscribeUserCache.fetch(
        _gs2.cache,
        namespace_name,
        user_id,
        category_name,
        additional_scope_name,
        target_user_id,
        (null if access_token == null else access_token.time_offset),
        func():
            var get_result = await get_(Gs2RankingGetSubscribeRequest.new())
            return get_result
    )


func invalidate() -> void:
    Gs2RankingSubscribeUserCache.delete_cache(
        _gs2.cache,
        namespace_name,
        user_id,
        category_name,
        additional_scope_name,
        target_user_id,
        (null if access_token == null else access_token.time_offset)
    )


func subscribe_model(callback: Callable) -> int:
    return _gs2.cache.subscribe(
        "Gs2RankingSubscribeUser",
        Gs2RankingSubscribeUserCache.cache_parent_key(
            namespace_name,
            user_id,
            category_name,
            additional_scope_name,
            (null if access_token == null else access_token.time_offset)
        ),
        Gs2RankingSubscribeUserCache.cache_key(
            target_user_id
        ),
        callback,
        func(): await model()
    )


func unsubscribe_model(callback_id: int) -> void:
    _gs2.cache.unsubscribe(
        "Gs2RankingSubscribeUser",
        Gs2RankingSubscribeUserCache.cache_parent_key(
            namespace_name,
            user_id,
            category_name,
            additional_scope_name,
            (null if access_token == null else access_token.time_offset)
        ),
        Gs2RankingSubscribeUserCache.cache_key(
            target_user_id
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