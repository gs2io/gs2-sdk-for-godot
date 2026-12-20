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
class_name Gs2GlobalCounterNamespaceDomain
extends RefCounted

var _gs2: Gs2DomainCore
var _client: Gs2GlobalCounterRestClient
var namespace_name: Variant = null
var status: Variant = null
var url: Variant = null
var upload_token: Variant = null
var upload_url: Variant = null
var next_page_token: Variant = null


func _init(
    gs2: Gs2DomainCore,
    namespace_name_
):
    _gs2 = gs2
    _client = Gs2GlobalCounterRestClient.new(gs2.rest_session)
    namespace_name = namespace_name_


func get_status(
    request: Gs2GlobalCounterGetNamespaceStatusRequest
) -> Gs2AsyncResult:
    request = request.with_context_stack(_gs2.default_context_stack if request.context_stack == null or request.context_stack == "" else request.context_stack)
    request = request.with_namespace_name(namespace_name)
    var async_result = await Gs2GlobalCounterGetNamespaceStatusMethodCache.invoke(
        _gs2.cache,
        null,
        null,
        request,
        func(): return await _client.get_namespace_status(request)
    )
    if async_result.error != null:
        return async_result
    var result = async_result.result
    var script_transaction_error = _gs2.update_cache_from_script_transaction_results(null if result == null else result.metadata, null)
    if script_transaction_error != null:
        return Gs2AsyncResult.new(null, script_transaction_error)
    var domain = self
    self.status = null if result == null else result.status
    domain.status = self.status
    return Gs2AsyncResult.new(domain, null)


func get_(
    request: Gs2GlobalCounterGetNamespaceRequest
) -> Gs2AsyncResult:
    request = request.with_context_stack(_gs2.default_context_stack if request.context_stack == null or request.context_stack == "" else request.context_stack)
    request = request.with_namespace_name(namespace_name)
    var async_result = await Gs2GlobalCounterGetNamespaceMethodCache.invoke(
        _gs2.cache,
        null,
        null,
        request,
        func(): return await _client.get_namespace(request)
    )
    if async_result.error != null:
        return async_result
    var result = async_result.result
    var script_transaction_error = _gs2.update_cache_from_script_transaction_results(null if result == null else result.metadata, null)
    if script_transaction_error != null:
        return Gs2AsyncResult.new(null, script_transaction_error)
    return Gs2AsyncResult.new(null if result == null else result.item, null)


func update(
    request: Gs2GlobalCounterUpdateNamespaceRequest
) -> Gs2AsyncResult:
    request = request.with_context_stack(_gs2.default_context_stack if request.context_stack == null or request.context_stack == "" else request.context_stack)
    request = request.with_namespace_name(namespace_name)
    var async_result = await Gs2GlobalCounterUpdateNamespaceMethodCache.invoke(
        _gs2.cache,
        null,
        null,
        request,
        func(): return await _client.update_namespace(request)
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
    request: Gs2GlobalCounterDeleteNamespaceRequest
) -> Gs2AsyncResult:
    request = request.with_context_stack(_gs2.default_context_stack if request.context_stack == null or request.context_stack == "" else request.context_stack)
    request = request.with_namespace_name(namespace_name)
    var async_result = await Gs2GlobalCounterDeleteNamespaceMethodCache.invoke(
        _gs2.cache,
        null,
        null,
        request,
        func(): return await _client.delete_namespace(request)
    )
    if async_result.error != null and not (async_result.error is Gs2NotFoundException):
        return async_result
    var result = async_result.result
    var script_transaction_error = _gs2.update_cache_from_script_transaction_results(null if result == null else result.metadata, null)
    if script_transaction_error != null:
        return Gs2AsyncResult.new(null, script_transaction_error)
    var domain = self
    return Gs2AsyncResult.new(domain, null)


func get_counters(
    request: Gs2GlobalCounterGetCountersRequest
) -> Gs2AsyncResult:
    request = request.with_context_stack(_gs2.default_context_stack if request.context_stack == null or request.context_stack == "" else request.context_stack)
    request = request.with_namespace_name(namespace_name)
    var async_result = await Gs2GlobalCounterGetCountersMethodCache.invoke(
        _gs2.cache,
        null,
        null,
        request,
        func(): return await _client.get_counters(request)
    )
    if async_result.error != null:
        return async_result
    var result = async_result.result
    var script_transaction_error = _gs2.update_cache_from_script_transaction_results(null if result == null else result.metadata, null)
    if script_transaction_error != null:
        return Gs2AsyncResult.new(null, script_transaction_error)
    var domain = []
    if result != null and result.items != null:
        for v in result.items:
            domain.append(Gs2GlobalCounterCounterDomain.new(
                _gs2,
                namespace_name,
                (null if v == null else v.counter_name),
                (null if v == null else v.target_id),
                (null if v == null else v.season)
            ))
    return Gs2AsyncResult.new(domain, null)


func verify_counter_value(
    request: Gs2GlobalCounterVerifyCounterValueByUserIdRequest
) -> Gs2AsyncResult:
    request = request.with_context_stack(_gs2.default_context_stack if request.context_stack == null or request.context_stack == "" else request.context_stack)
    request = request.with_namespace_name(namespace_name)
    var async_result = await Gs2GlobalCounterVerifyCounterValueByUserIdMethodCache.invoke(
        _gs2.cache,
        null,
        null,
        request,
        func(): return await _client.verify_counter_value_by_user_id(request)
    )
    if async_result.error != null:
        return async_result
    var result = async_result.result
    var script_transaction_error = _gs2.update_cache_from_script_transaction_results(null if result == null else result.metadata, null)
    if script_transaction_error != null:
        return Gs2AsyncResult.new(null, script_transaction_error)
    var ref = null if result == null else result.item
    var domain = Gs2GlobalCounterCounterDomain.new(
        _gs2,
        namespace_name,
        (null if ref == null else ref.counter_name),
        (null if ref == null else ref.target_id),
        (null if ref == null else ref.season)
    )
    return Gs2AsyncResult.new(domain, null)


func create_counter_model_master(
    request: Gs2GlobalCounterCreateCounterModelMasterRequest
) -> Gs2AsyncResult:
    request = request.with_context_stack(_gs2.default_context_stack if request.context_stack == null or request.context_stack == "" else request.context_stack)
    request = request.with_namespace_name(namespace_name)
    var async_result = await Gs2GlobalCounterCreateCounterModelMasterMethodCache.invoke(
        _gs2.cache,
        null,
        null,
        request,
        func(): return await _client.create_counter_model_master(request)
    )
    if async_result.error != null:
        return async_result
    var result = async_result.result
    var script_transaction_error = _gs2.update_cache_from_script_transaction_results(null if result == null else result.metadata, null)
    if script_transaction_error != null:
        return Gs2AsyncResult.new(null, script_transaction_error)
    var ref = null if result == null else result.item
    var domain = Gs2GlobalCounterCounterModelMasterDomain.new(
        _gs2,
        namespace_name,
        (null if ref == null else ref.name)
    )
    return Gs2AsyncResult.new(domain, null)
func current_counter_master(
) -> Gs2GlobalCounterCurrentCounterMasterDomain:
    return Gs2GlobalCounterCurrentCounterMasterDomain.new(
        _gs2,
        namespace_name
    )


func counter_models(
) -> Gs2GlobalCounterDescribeCounterModelsIterator:
    return Gs2GlobalCounterDescribeCounterModelsIterator.new(
        _gs2,
        _client,
        namespace_name
    )


func subscribe_counter_models(
    callback: Callable
) -> int:
    return _gs2.cache.list_subscribe(
        "Gs2GlobalCounterCounterModel",
        Gs2GlobalCounterCounterModelCache.cache_parent_key(
            namespace_name,
            null
        ),
        callback
    )


func unsubscribe_counter_models(
    callback_id: int
) -> void:
    _gs2.cache.list_unsubscribe(
        "Gs2GlobalCounterCounterModel",
        Gs2GlobalCounterCounterModelCache.cache_parent_key(
            namespace_name,
            null
        ),
        callback_id
    )


func invalidate_counter_models(
) -> void:
    _gs2.cache.clear_list_cache(
        "Gs2GlobalCounterCounterModel",
        Gs2GlobalCounterCounterModelCache.cache_parent_key(
            namespace_name,
            null
        )
    )
func counter_model(
    counter_name
) -> Gs2GlobalCounterCounterModelDomain:
    return Gs2GlobalCounterCounterModelDomain.new(
        _gs2,
        namespace_name,
        counter_name
    )
func counter(
    counter_name,
    target_id,
    season
) -> Gs2GlobalCounterCounterDomain:
    return Gs2GlobalCounterCounterDomain.new(
        _gs2,
        namespace_name,
        counter_name,
        target_id,
        season
    )
func user(
    user_id
) -> Gs2GlobalCounterUserDomain:
    return Gs2GlobalCounterUserDomain.new(
        _gs2,
        namespace_name,
        user_id
    )


func access_token(
    access_token_
) -> Gs2GlobalCounterUserAccessTokenDomain:
    return Gs2GlobalCounterUserAccessTokenDomain.new(
        _gs2,
        namespace_name,
        access_token_
    )


func counter_model_masters(
    name_prefix = null
) -> Gs2GlobalCounterDescribeCounterModelMastersIterator:
    return Gs2GlobalCounterDescribeCounterModelMastersIterator.new(
        _gs2,
        _client,
        namespace_name,
        name_prefix
    )


func subscribe_counter_model_masters(
    callback: Callable,
    name_prefix = null
) -> int:
    return _gs2.cache.list_subscribe(
        "Gs2GlobalCounterCounterModelMaster",
        Gs2GlobalCounterCounterModelMasterCache.cache_parent_key(
            namespace_name,
            null
        ),
        callback
    )


func unsubscribe_counter_model_masters(
    callback_id: int,
    name_prefix = null
) -> void:
    _gs2.cache.list_unsubscribe(
        "Gs2GlobalCounterCounterModelMaster",
        Gs2GlobalCounterCounterModelMasterCache.cache_parent_key(
            namespace_name,
            null
        ),
        callback_id
    )


func invalidate_counter_model_masters(
    name_prefix = null
) -> void:
    _gs2.cache.clear_list_cache(
        "Gs2GlobalCounterCounterModelMaster",
        Gs2GlobalCounterCounterModelMasterCache.cache_parent_key(
            namespace_name,
            null
        )
    )
func counter_model_master(
    counter_name
) -> Gs2GlobalCounterCounterModelMasterDomain:
    return Gs2GlobalCounterCounterModelMasterDomain.new(
        _gs2,
        namespace_name,
        counter_name
    )


func model() -> Gs2AsyncResult:
    var pair = Gs2GlobalCounterNamespaceCache.get_cache(
        _gs2.cache,
        namespace_name,
        null
    )
    if pair[1]:
        return Gs2AsyncResult.new(pair[0], null)
    return await Gs2GlobalCounterNamespaceCache.fetch(
        _gs2.cache,
        namespace_name,
        null,
        func():
            var get_result = await get_(Gs2GlobalCounterGetNamespaceRequest.new())
            return get_result
    )


func invalidate() -> void:
    Gs2GlobalCounterNamespaceCache.delete_cache(
        _gs2.cache,
        namespace_name,
        null
    )


func subscribe_model(callback: Callable) -> int:
    return _gs2.cache.subscribe(
        "Gs2GlobalCounterNamespace",
        Gs2GlobalCounterNamespaceCache.cache_parent_key(
            null
        ),
        Gs2GlobalCounterNamespaceCache.cache_key(
            namespace_name
        ),
        callback,
        func(): await model()
    )


func unsubscribe_model(callback_id: int) -> void:
    _gs2.cache.unsubscribe(
        "Gs2GlobalCounterNamespace",
        Gs2GlobalCounterNamespaceCache.cache_parent_key(
            null
        ),
        Gs2GlobalCounterNamespaceCache.cache_key(
            namespace_name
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