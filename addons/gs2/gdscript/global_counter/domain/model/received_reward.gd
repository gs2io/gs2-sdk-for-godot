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
class_name Gs2GlobalCounterReceivedRewardDomain
extends RefCounted

var _gs2: Gs2DomainCore
var _client: Gs2GlobalCounterRestClient
var namespace_name: Variant = null
var user_id: Variant = null
var counter_name: Variant = null
var target_id: Variant = null
var season: Variant = null
var acquire_actions: Variant = null


func _init(
    gs2: Gs2DomainCore,
    namespace_name_,
    user_id_,
    counter_name_,
    target_id_,
    season_
):
    _gs2 = gs2
    _client = Gs2GlobalCounterRestClient.new(gs2.rest_session)
    namespace_name = namespace_name_
    user_id = user_id_
    counter_name = counter_name_
    target_id = target_id_
    season = season_


func get_(
    request: Gs2GlobalCounterGetReceivedRewardByUserIdRequest
) -> Gs2AsyncResult:
    request = request.with_context_stack(_gs2.default_context_stack if request.context_stack == null or request.context_stack == "" else request.context_stack)
    request = request.with_namespace_name(namespace_name)
    request = request.with_user_id(user_id)
    request = request.with_counter_name(counter_name)
    request = request.with_target_id(target_id)
    request = request.with_season(season)
    var async_result = await Gs2GlobalCounterGetReceivedRewardByUserIdMethodCache.invoke(
        _gs2.cache,
        user_id,
        null,
        request,
        func(): return await _client.get_received_reward_by_user_id(request)
    )
    if async_result.error != null:
        return async_result
    var result = async_result.result
    var script_transaction_error = _gs2.update_cache_from_script_transaction_results(null if result == null else result.metadata, null)
    if script_transaction_error != null:
        return Gs2AsyncResult.new(null, script_transaction_error)
    return Gs2AsyncResult.new(null if result == null else result.item, null)


func mark_received(
    request: Gs2GlobalCounterMarkReceivedByUserIdRequest
) -> Gs2AsyncResult:
    request = request.with_context_stack(_gs2.default_context_stack if request.context_stack == null or request.context_stack == "" else request.context_stack)
    request = request.with_namespace_name(namespace_name)
    request = request.with_user_id(user_id)
    request = request.with_counter_name(counter_name)
    request = request.with_target_id(target_id)
    request = request.with_season(season)
    var async_result = await Gs2GlobalCounterMarkReceivedByUserIdMethodCache.invoke(
        _gs2.cache,
        user_id,
        null,
        request,
        func(): return await _client.mark_received_by_user_id(request)
    )
    if async_result.error != null:
        return async_result
    var result = async_result.result
    var script_transaction_error = _gs2.update_cache_from_script_transaction_results(null if result == null else result.metadata, null)
    if script_transaction_error != null:
        return Gs2AsyncResult.new(null, script_transaction_error)
    var domain = self
    return Gs2AsyncResult.new(domain, null)


func model() -> Gs2AsyncResult:
    var pair = Gs2GlobalCounterReceivedRewardCache.get_cache(
        _gs2.cache,
        namespace_name,
        user_id,
        counter_name,
        target_id,
        season,
        null
    )
    if pair[1]:
        return Gs2AsyncResult.new(pair[0], null)
    return await Gs2GlobalCounterReceivedRewardCache.fetch(
        _gs2.cache,
        namespace_name,
        user_id,
        counter_name,
        target_id,
        season,
        null,
        func():
            var get_result = await get_(Gs2GlobalCounterGetReceivedRewardByUserIdRequest.new())
            return get_result
    )


func invalidate() -> void:
    Gs2GlobalCounterReceivedRewardCache.delete_cache(
        _gs2.cache,
        namespace_name,
        user_id,
        counter_name,
        target_id,
        season,
        null
    )


func subscribe_model(callback: Callable) -> int:
    return _gs2.cache.subscribe(
        "Gs2GlobalCounterReceivedReward",
        Gs2GlobalCounterReceivedRewardCache.cache_parent_key(
            namespace_name,
            user_id,
            null
        ),
        Gs2GlobalCounterReceivedRewardCache.cache_key(
            counter_name,
            target_id,
            season
        ),
        callback,
        func(): await model()
    )


func unsubscribe_model(callback_id: int) -> void:
    _gs2.cache.unsubscribe(
        "Gs2GlobalCounterReceivedReward",
        Gs2GlobalCounterReceivedRewardCache.cache_parent_key(
            namespace_name,
            user_id,
            null
        ),
        Gs2GlobalCounterReceivedRewardCache.cache_key(
            counter_name,
            target_id,
            season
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