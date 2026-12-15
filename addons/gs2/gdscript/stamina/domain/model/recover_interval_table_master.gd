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
class_name Gs2StaminaRecoverIntervalTableMasterDomain
extends RefCounted

var _gs2: Gs2DomainCore
var _client: Gs2StaminaRestClient
var namespace_name: Variant = null
var recover_interval_table_name: Variant = null


func _init(
    gs2: Gs2DomainCore,
    namespace_name_,
    recover_interval_table_name_
):
    _gs2 = gs2
    _client = Gs2StaminaRestClient.new(gs2.rest_session)
    namespace_name = namespace_name_
    recover_interval_table_name = recover_interval_table_name_


func get_(
    request: Gs2StaminaGetRecoverIntervalTableMasterRequest
) -> Gs2AsyncResult:
    request = request.with_context_stack(_gs2.default_context_stack if request.context_stack == null or request.context_stack == "" else request.context_stack)
    request = request.with_namespace_name(namespace_name)
    request = request.with_recover_interval_table_name(recover_interval_table_name)
    var async_result = await Gs2StaminaGetRecoverIntervalTableMasterMethodCache.invoke(
        _gs2.cache,
        null,
        null,
        request,
        func(): return await _client.get_recover_interval_table_master(request)
    )
    if async_result.error != null:
        return async_result
    var result = async_result.result
    var script_transaction_error = _gs2.update_cache_from_script_transaction_results(null if result == null else result.metadata, null)
    if script_transaction_error != null:
        return Gs2AsyncResult.new(null, script_transaction_error)
    return Gs2AsyncResult.new(null if result == null else result.item, null)


func update(
    request: Gs2StaminaUpdateRecoverIntervalTableMasterRequest
) -> Gs2AsyncResult:
    request = request.with_context_stack(_gs2.default_context_stack if request.context_stack == null or request.context_stack == "" else request.context_stack)
    request = request.with_namespace_name(namespace_name)
    request = request.with_recover_interval_table_name(recover_interval_table_name)
    var async_result = await Gs2StaminaUpdateRecoverIntervalTableMasterMethodCache.invoke(
        _gs2.cache,
        null,
        null,
        request,
        func(): return await _client.update_recover_interval_table_master(request)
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
    request: Gs2StaminaDeleteRecoverIntervalTableMasterRequest
) -> Gs2AsyncResult:
    request = request.with_context_stack(_gs2.default_context_stack if request.context_stack == null or request.context_stack == "" else request.context_stack)
    request = request.with_namespace_name(namespace_name)
    request = request.with_recover_interval_table_name(recover_interval_table_name)
    var async_result = await Gs2StaminaDeleteRecoverIntervalTableMasterMethodCache.invoke(
        _gs2.cache,
        null,
        null,
        request,
        func(): return await _client.delete_recover_interval_table_master(request)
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
    var pair = Gs2StaminaRecoverIntervalTableMasterCache.get_cache(
        _gs2.cache,
        namespace_name,
        recover_interval_table_name,
        null
    )
    if pair[1]:
        return Gs2AsyncResult.new(pair[0], null)
    return await Gs2StaminaRecoverIntervalTableMasterCache.fetch(
        _gs2.cache,
        namespace_name,
        recover_interval_table_name,
        null,
        func():
            var get_result = await get_(Gs2StaminaGetRecoverIntervalTableMasterRequest.new())
            return get_result
    )


func invalidate() -> void:
    Gs2StaminaRecoverIntervalTableMasterCache.delete_cache(
        _gs2.cache,
        namespace_name,
        recover_interval_table_name,
        null
    )


func subscribe_model(callback: Callable) -> int:
    return _gs2.cache.subscribe(
        "Gs2StaminaRecoverIntervalTableMaster",
        Gs2StaminaRecoverIntervalTableMasterCache.cache_parent_key(
            namespace_name,
            null
        ),
        Gs2StaminaRecoverIntervalTableMasterCache.cache_key(
            recover_interval_table_name
        ),
        callback,
        func(): await model()
    )


func unsubscribe_model(callback_id: int) -> void:
    _gs2.cache.unsubscribe(
        "Gs2StaminaRecoverIntervalTableMaster",
        Gs2StaminaRecoverIntervalTableMasterCache.cache_parent_key(
            namespace_name,
            null
        ),
        Gs2StaminaRecoverIntervalTableMasterCache.cache_key(
            recover_interval_table_name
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