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
class_name Gs2IdentifierSecurityPolicyDomain
extends RefCounted

var _gs2: Gs2DomainCore
var _client: Gs2IdentifierRestClient
var security_policy_name: Variant = null


func _init(
    gs2: Gs2DomainCore,
    security_policy_name_
):
    _gs2 = gs2
    _client = Gs2IdentifierRestClient.new(gs2.rest_session)
    security_policy_name = security_policy_name_


func update(
    request: Gs2IdentifierUpdateSecurityPolicyRequest
) -> Gs2AsyncResult:
    request = request.with_context_stack(_gs2.default_context_stack if request.context_stack == null or request.context_stack == "" else request.context_stack)
    request = request.with_security_policy_name(security_policy_name)
    var async_result = await Gs2IdentifierUpdateSecurityPolicyMethodCache.invoke(
        _gs2.cache,
        null,
        null,
        request,
        func(): return await _client.update_security_policy(request)
    )
    if async_result.error != null:
        return async_result
    var result = async_result.result
    var script_transaction_error = _gs2.update_cache_from_script_transaction_results(null if result == null else result.metadata, null)
    if script_transaction_error != null:
        return Gs2AsyncResult.new(null, script_transaction_error)
    var domain = self
    return Gs2AsyncResult.new(domain, null)


func get_(
    request: Gs2IdentifierGetSecurityPolicyRequest
) -> Gs2AsyncResult:
    request = request.with_context_stack(_gs2.default_context_stack if request.context_stack == null or request.context_stack == "" else request.context_stack)
    request = request.with_security_policy_name(security_policy_name)
    var async_result = await Gs2IdentifierGetSecurityPolicyMethodCache.invoke(
        _gs2.cache,
        null,
        null,
        request,
        func(): return await _client.get_security_policy(request)
    )
    if async_result.error != null:
        return async_result
    var result = async_result.result
    var script_transaction_error = _gs2.update_cache_from_script_transaction_results(null if result == null else result.metadata, null)
    if script_transaction_error != null:
        return Gs2AsyncResult.new(null, script_transaction_error)
    return Gs2AsyncResult.new(null if result == null else result.item, null)


func delete(
    request: Gs2IdentifierDeleteSecurityPolicyRequest
) -> Gs2AsyncResult:
    request = request.with_context_stack(_gs2.default_context_stack if request.context_stack == null or request.context_stack == "" else request.context_stack)
    request = request.with_security_policy_name(security_policy_name)
    var async_result = await Gs2IdentifierDeleteSecurityPolicyMethodCache.invoke(
        _gs2.cache,
        null,
        null,
        request,
        func(): return await _client.delete_security_policy(request)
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
    var pair = Gs2IdentifierSecurityPolicyCache.get_cache(
        _gs2.cache,
        security_policy_name,
        null
    )
    if pair[1]:
        return Gs2AsyncResult.new(pair[0], null)
    return await Gs2IdentifierSecurityPolicyCache.fetch(
        _gs2.cache,
        security_policy_name,
        null,
        func():
            var get_result = await get_(Gs2IdentifierGetSecurityPolicyRequest.new())
            return get_result
    )


func invalidate() -> void:
    Gs2IdentifierSecurityPolicyCache.delete_cache(
        _gs2.cache,
        security_policy_name,
        null
    )


func subscribe_model(callback: Callable) -> int:
    return _gs2.cache.subscribe(
        "Gs2IdentifierSecurityPolicy",
        Gs2IdentifierSecurityPolicyCache.cache_parent_key(
            null
        ),
        Gs2IdentifierSecurityPolicyCache.cache_key(
            security_policy_name
        ),
        callback,
        func(): await model()
    )


func unsubscribe_model(callback_id: int) -> void:
    _gs2.cache.unsubscribe(
        "Gs2IdentifierSecurityPolicy",
        Gs2IdentifierSecurityPolicyCache.cache_parent_key(
            null
        ),
        Gs2IdentifierSecurityPolicyCache.cache_key(
            security_policy_name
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