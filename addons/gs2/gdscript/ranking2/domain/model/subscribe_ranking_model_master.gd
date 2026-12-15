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
class_name Gs2Ranking2SubscribeRankingModelMasterDomain
extends RefCounted

var _gs2: Gs2DomainCore
var _client: Gs2Ranking2RestClient
var namespace_name: Variant = null
var ranking_name: Variant = null


func _init(
    gs2: Gs2DomainCore,
    namespace_name_,
    ranking_name_
):
    _gs2 = gs2
    _client = Gs2Ranking2RestClient.new(gs2.rest_session)
    namespace_name = namespace_name_
    ranking_name = ranking_name_


func get_(
    request: Gs2Ranking2GetSubscribeRankingModelMasterRequest
) -> Gs2AsyncResult:
    request = request.with_context_stack(_gs2.default_context_stack if request.context_stack == null or request.context_stack == "" else request.context_stack)
    request = request.with_namespace_name(namespace_name)
    request = request.with_ranking_name(ranking_name)
    var async_result = await Gs2Ranking2GetSubscribeRankingModelMasterMethodCache.invoke(
        _gs2.cache,
        null,
        null,
        request,
        func(): return await _client.get_subscribe_ranking_model_master(request)
    )
    if async_result.error != null:
        return async_result
    var result = async_result.result
    var script_transaction_error = _gs2.update_cache_from_script_transaction_results(null if result == null else result.metadata, null)
    if script_transaction_error != null:
        return Gs2AsyncResult.new(null, script_transaction_error)
    return Gs2AsyncResult.new(null if result == null else result.item, null)


func update(
    request: Gs2Ranking2UpdateSubscribeRankingModelMasterRequest
) -> Gs2AsyncResult:
    request = request.with_context_stack(_gs2.default_context_stack if request.context_stack == null or request.context_stack == "" else request.context_stack)
    request = request.with_namespace_name(namespace_name)
    request = request.with_ranking_name(ranking_name)
    var async_result = await Gs2Ranking2UpdateSubscribeRankingModelMasterMethodCache.invoke(
        _gs2.cache,
        null,
        null,
        request,
        func(): return await _client.update_subscribe_ranking_model_master(request)
    )
    if async_result.error != null:
        return async_result
    var result = async_result.result
    var script_transaction_error = _gs2.update_cache_from_script_transaction_results(null if result == null else result.metadata, null)
    if script_transaction_error != null:
        return Gs2AsyncResult.new(null, script_transaction_error)
    var domain = self
    return Gs2AsyncResult.new(domain, null)


func delete(
    request: Gs2Ranking2DeleteSubscribeRankingModelMasterRequest
) -> Gs2AsyncResult:
    request = request.with_context_stack(_gs2.default_context_stack if request.context_stack == null or request.context_stack == "" else request.context_stack)
    request = request.with_namespace_name(namespace_name)
    request = request.with_ranking_name(ranking_name)
    var async_result = await Gs2Ranking2DeleteSubscribeRankingModelMasterMethodCache.invoke(
        _gs2.cache,
        null,
        null,
        request,
        func(): return await _client.delete_subscribe_ranking_model_master(request)
    )
    if async_result.error != null and not (async_result.error is Gs2NotFoundException):
        return async_result
    var result = async_result.result
    var script_transaction_error = _gs2.update_cache_from_script_transaction_results(null if result == null else result.metadata, null)
    if script_transaction_error != null:
        return Gs2AsyncResult.new(null, script_transaction_error)
    var domain = self
    return Gs2AsyncResult.new(domain, null)


func model() -> Gs2AsyncResult:
    var pair = Gs2Ranking2SubscribeRankingModelMasterCache.get_cache(
        _gs2.cache,
        namespace_name,
        ranking_name,
        null
    )
    if pair[1]:
        return Gs2AsyncResult.new(pair[0], null)
    return await Gs2Ranking2SubscribeRankingModelMasterCache.fetch(
        _gs2.cache,
        namespace_name,
        ranking_name,
        null,
        func():
            var get_result = await get_(Gs2Ranking2GetSubscribeRankingModelMasterRequest.new())
            return get_result
    )


func invalidate() -> void:
    Gs2Ranking2SubscribeRankingModelMasterCache.delete_cache(
        _gs2.cache,
        namespace_name,
        ranking_name,
        null
    )


func subscribe_model(callback: Callable) -> int:
    return _gs2.cache.subscribe(
        "Gs2Ranking2SubscribeRankingModelMaster",
        Gs2Ranking2SubscribeRankingModelMasterCache.cache_parent_key(
            namespace_name,
            null
        ),
        Gs2Ranking2SubscribeRankingModelMasterCache.cache_key(
            ranking_name
        ),
        callback,
        func(): await model()
    )


func unsubscribe_model(callback_id: int) -> void:
    _gs2.cache.unsubscribe(
        "Gs2Ranking2SubscribeRankingModelMaster",
        Gs2Ranking2SubscribeRankingModelMasterCache.cache_parent_key(
            namespace_name,
            null
        ),
        Gs2Ranking2SubscribeRankingModelMasterCache.cache_key(
            ranking_name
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