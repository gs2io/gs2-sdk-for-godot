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
class_name Gs2GlobalCounterUserDomain
extends RefCounted

var _gs2: Gs2DomainCore
var _client: Gs2GlobalCounterRestClient
var namespace_name: Variant = null
var user_id: Variant = null
var acquire_actions: Variant = null
var next_page_token: Variant = null


func _init(
    gs2: Gs2DomainCore,
    namespace_name_,
    user_id_
):
    _gs2 = gs2
    _client = Gs2GlobalCounterRestClient.new(gs2.rest_session)
    namespace_name = namespace_name_
    user_id = user_id_


func increase(
    request: Gs2GlobalCounterIncreaseByUserIdRequest
) -> Gs2AsyncResult:
    request = request.with_context_stack(_gs2.default_context_stack if request.context_stack == null or request.context_stack == "" else request.context_stack)
    request = request.with_namespace_name(namespace_name)
    request = request.with_user_id(user_id)
    var async_result = await Gs2GlobalCounterIncreaseByUserIdMethodCache.invoke(
        _gs2.cache,
        user_id,
        null,
        request,
        func(): return await _client.increase_by_user_id(request)
    )
    if async_result.error != null:
        return async_result
    var result = async_result.result
    var script_transaction_error = _gs2.update_cache_from_script_transaction_results(null if result == null else result.metadata, null)
    if script_transaction_error != null:
        return Gs2AsyncResult.new(null, script_transaction_error)
    var ref = null if result == null else result.item
    var domain = Gs2GlobalCounterContributionDomain.new(
        _gs2,
        namespace_name,
        (null if ref == null else ref.user_id),
        (null if ref == null else ref.counter_name),
        (null if ref == null else ref.target_id),
        (null if ref == null else ref.season)
    )
    return Gs2AsyncResult.new(domain, null)


func count_up(
    request: Gs2GlobalCounterCountUpByUserIdRequest
) -> Gs2AsyncResult:
    request = request.with_context_stack(_gs2.default_context_stack if request.context_stack == null or request.context_stack == "" else request.context_stack)
    request = request.with_namespace_name(namespace_name)
    request = request.with_user_id(user_id)
    var async_result = await Gs2GlobalCounterCountUpByUserIdMethodCache.invoke(
        _gs2.cache,
        user_id,
        null,
        request,
        func(): return await _client.count_up_by_user_id(request)
    )
    if async_result.error != null:
        return async_result
    var result = async_result.result
    var script_transaction_error = _gs2.update_cache_from_script_transaction_results(null if result == null else result.metadata, null)
    if script_transaction_error != null:
        return Gs2AsyncResult.new(null, script_transaction_error)
    var ref = null if result == null else result.item
    var domain = Gs2GlobalCounterContributionDomain.new(
        _gs2,
        namespace_name,
        (null if ref == null else ref.user_id),
        (null if ref == null else ref.counter_name),
        (null if ref == null else ref.target_id),
        (null if ref == null else ref.season)
    )
    return Gs2AsyncResult.new(domain, null)


func decrease(
    request: Gs2GlobalCounterDecreaseByUserIdRequest
) -> Gs2AsyncResult:
    request = request.with_context_stack(_gs2.default_context_stack if request.context_stack == null or request.context_stack == "" else request.context_stack)
    request = request.with_namespace_name(namespace_name)
    request = request.with_user_id(user_id)
    var async_result = await Gs2GlobalCounterDecreaseByUserIdMethodCache.invoke(
        _gs2.cache,
        user_id,
        null,
        request,
        func(): return await _client.decrease_by_user_id(request)
    )
    if async_result.error != null:
        return async_result
    var result = async_result.result
    var script_transaction_error = _gs2.update_cache_from_script_transaction_results(null if result == null else result.metadata, null)
    if script_transaction_error != null:
        return Gs2AsyncResult.new(null, script_transaction_error)
    var ref = null if result == null else result.item
    var domain = Gs2GlobalCounterContributionDomain.new(
        _gs2,
        namespace_name,
        (null if ref == null else ref.user_id),
        (null if ref == null else ref.counter_name),
        (null if ref == null else ref.target_id),
        (null if ref == null else ref.season)
    )
    return Gs2AsyncResult.new(domain, null)


func verify_contribution(
    request: Gs2GlobalCounterVerifyContributionByUserIdRequest
) -> Gs2AsyncResult:
    request = request.with_context_stack(_gs2.default_context_stack if request.context_stack == null or request.context_stack == "" else request.context_stack)
    request = request.with_namespace_name(namespace_name)
    request = request.with_user_id(user_id)
    var async_result = await Gs2GlobalCounterVerifyContributionByUserIdMethodCache.invoke(
        _gs2.cache,
        user_id,
        null,
        request,
        func(): return await _client.verify_contribution_by_user_id(request)
    )
    if async_result.error != null:
        return async_result
    var result = async_result.result
    var script_transaction_error = _gs2.update_cache_from_script_transaction_results(null if result == null else result.metadata, null)
    if script_transaction_error != null:
        return Gs2AsyncResult.new(null, script_transaction_error)
    var ref = null if result == null else result.item
    var domain = Gs2GlobalCounterContributionDomain.new(
        _gs2,
        namespace_name,
        (null if ref == null else ref.user_id),
        (null if ref == null else ref.counter_name),
        (null if ref == null else ref.target_id),
        (null if ref == null else ref.season)
    )
    return Gs2AsyncResult.new(domain, null)


func receive_reward(
    request: Gs2GlobalCounterReceiveRewardByUserIdRequest
) -> Gs2AsyncResult:
    request = request.with_context_stack(_gs2.default_context_stack if request.context_stack == null or request.context_stack == "" else request.context_stack)
    request = request.with_namespace_name(namespace_name)
    request = request.with_user_id(user_id)
    var async_result = await Gs2GlobalCounterReceiveRewardByUserIdMethodCache.invoke(
        _gs2.cache,
        user_id,
        null,
        request,
        func(): return await _client.receive_reward_by_user_id(request)
    )
    if async_result.error != null:
        return async_result
    var result = async_result.result
    var transaction = Gs2TransactionDomainFactory.to_transaction_by_user_id(
        _gs2,
        user_id,
        false if result.auto_run_stamp_sheet == null else result.auto_run_stamp_sheet,
        result.transaction_id,
        result.stamp_sheet,
        result.stamp_sheet_encryption_key_id,
        result.atomic_commit,
        result.transaction_result,
        result.metadata
    )
    if result.stamp_sheet != null:
        var wait_result = await transaction.wait(true)
        if wait_result.error != null:
            return wait_result
    return Gs2AsyncResult.new(transaction, null)


func contributions(
    counter_name = null,
    time_offset_token = null
) -> Gs2GlobalCounterDescribeContributionsByUserIdIterator:
    return Gs2GlobalCounterDescribeContributionsByUserIdIterator.new(
        _gs2,
        _client,
        namespace_name,
        user_id,
        counter_name,
        time_offset_token
    )


func subscribe_contributions(
    callback: Callable,
    counter_name = null
) -> int:
    return _gs2.cache.list_subscribe(
        "Gs2GlobalCounterContribution",
        Gs2GlobalCounterContributionCache.cache_parent_key(
            namespace_name,
            user_id,
            null
        ),
        callback
    )


func unsubscribe_contributions(
    callback_id: int,
    counter_name = null
) -> void:
    _gs2.cache.list_unsubscribe(
        "Gs2GlobalCounterContribution",
        Gs2GlobalCounterContributionCache.cache_parent_key(
            namespace_name,
            user_id,
            null
        ),
        callback_id
    )


func invalidate_contributions(
    counter_name = null
) -> void:
    _gs2.cache.clear_list_cache(
        "Gs2GlobalCounterContribution",
        Gs2GlobalCounterContributionCache.cache_parent_key(
            namespace_name,
            user_id,
            null
        )
    )
func contribution(
    counter_name,
    target_id,
    season
) -> Gs2GlobalCounterContributionDomain:
    return Gs2GlobalCounterContributionDomain.new(
        _gs2,
        namespace_name,
        user_id,
        counter_name,
        target_id,
        season
    )


func received_rewards(
    counter_name = null,
    time_offset_token = null
) -> Gs2GlobalCounterDescribeReceivedRewardsByUserIdIterator:
    return Gs2GlobalCounterDescribeReceivedRewardsByUserIdIterator.new(
        _gs2,
        _client,
        namespace_name,
        user_id,
        counter_name,
        time_offset_token
    )


func subscribe_received_rewards(
    callback: Callable,
    counter_name = null
) -> int:
    return _gs2.cache.list_subscribe(
        "Gs2GlobalCounterReceivedReward",
        Gs2GlobalCounterReceivedRewardCache.cache_parent_key(
            namespace_name,
            user_id,
            null
        ),
        callback
    )


func unsubscribe_received_rewards(
    callback_id: int,
    counter_name = null
) -> void:
    _gs2.cache.list_unsubscribe(
        "Gs2GlobalCounterReceivedReward",
        Gs2GlobalCounterReceivedRewardCache.cache_parent_key(
            namespace_name,
            user_id,
            null
        ),
        callback_id
    )


func invalidate_received_rewards(
    counter_name = null
) -> void:
    _gs2.cache.clear_list_cache(
        "Gs2GlobalCounterReceivedReward",
        Gs2GlobalCounterReceivedRewardCache.cache_parent_key(
            namespace_name,
            user_id,
            null
        )
    )
func received_reward(
    counter_name,
    target_id,
    season
) -> Gs2GlobalCounterReceivedRewardDomain:
    return Gs2GlobalCounterReceivedRewardDomain.new(
        _gs2,
        namespace_name,
        user_id,
        counter_name,
        target_id,
        season
    )