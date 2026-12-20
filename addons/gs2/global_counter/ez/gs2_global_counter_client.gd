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
class_name Gs2GlobalCounterClient
extends RefCounted


var _connection: Gs2Connection
var _rest_client: Gs2GlobalCounterRestClient


func _init(connection: Gs2Connection):
    _connection = connection
    _rest_client = Gs2GlobalCounterRestClient.new(connection.rest_session)


func get_counter(namespace_name, counter_name, target_id = null, season = null) -> Gs2AsyncResult:
    var request_action = func():
        var request = Gs2GlobalCounterGetCounterRequest.new()
        request.namespace_name = namespace_name
        request.counter_name = counter_name
        request.target_id = target_id
        request.season = season
        return await _rest_client.get_counter(request)
    var async_result = await _connection.run(null, request_action)
    if async_result.error != null:
        return Gs2AsyncResult.new(null, async_result.error)
    return Gs2AsyncResult.new(null if async_result.result == null else Gs2GlobalCounterEzGetCounterResult.from_model(async_result.result), null)


func get_counters(namespace_name, counter_name, target_ids, season = null) -> Gs2AsyncResult:
    var request_action = func():
        var request = Gs2GlobalCounterGetCountersRequest.new()
        request.namespace_name = namespace_name
        request.counter_name = counter_name
        request.target_ids = null if target_ids == null else target_ids.map(func(v): return v)
        request.season = season
        return await _rest_client.get_counters(request)
    var async_result = await _connection.run(null, request_action)
    if async_result.error != null:
        return Gs2AsyncResult.new(null, async_result.error)
    return Gs2AsyncResult.new(null if async_result.result == null else Gs2GlobalCounterEzGetCountersResult.from_model(async_result.result), null)


func get_contribution(game_session, namespace_name, counter_name, target_id = null, season = null) -> Gs2AsyncResult:
    var request_action = func():
        var request = Gs2GlobalCounterGetContributionRequest.new()
        request.namespace_name = namespace_name
        request.counter_name = counter_name
        request.target_id = target_id
        request.season = season
        request.access_token = game_session.access_token.token
        request.context_stack = _connection.rest_session.default_context_stack
        return await _rest_client.get_contribution(request)
    var async_result = await _connection.run(game_session, request_action)
    if async_result.error != null:
        return Gs2AsyncResult.new(null, async_result.error)
    return Gs2AsyncResult.new(null if async_result.result == null else Gs2GlobalCounterEzGetContributionResult.from_model(async_result.result), null)


func list_contributions(game_session, namespace_name, counter_name = null, page_token = null, limit = null) -> Gs2AsyncResult:
    var request_action = func():
        var request = Gs2GlobalCounterDescribeContributionsRequest.new()
        request.namespace_name = namespace_name
        request.counter_name = counter_name
        request.access_token = game_session.access_token.token
        request.context_stack = _connection.rest_session.default_context_stack
        request.page_token = page_token
        request.limit = limit
        return await _rest_client.describe_contributions(request)
    var async_result = await _connection.run(game_session, request_action)
    if async_result.error != null:
        return Gs2AsyncResult.new(null, async_result.error)
    return Gs2AsyncResult.new(null if async_result.result == null else Gs2GlobalCounterEzListContributionsResult.from_model(async_result.result), null)


func get_received_reward(game_session, namespace_name, counter_name, target_id = null, season = null) -> Gs2AsyncResult:
    var request_action = func():
        var request = Gs2GlobalCounterGetReceivedRewardRequest.new()
        request.namespace_name = namespace_name
        request.counter_name = counter_name
        request.target_id = target_id
        request.season = season
        request.access_token = game_session.access_token.token
        request.context_stack = _connection.rest_session.default_context_stack
        return await _rest_client.get_received_reward(request)
    var async_result = await _connection.run(game_session, request_action)
    if async_result.error != null:
        return Gs2AsyncResult.new(null, async_result.error)
    return Gs2AsyncResult.new(null if async_result.result == null else Gs2GlobalCounterEzGetReceivedRewardResult.from_model(async_result.result), null)


func list_received_rewards(game_session, namespace_name, counter_name = null, page_token = null, limit = null) -> Gs2AsyncResult:
    var request_action = func():
        var request = Gs2GlobalCounterDescribeReceivedRewardsRequest.new()
        request.namespace_name = namespace_name
        request.counter_name = counter_name
        request.access_token = game_session.access_token.token
        request.context_stack = _connection.rest_session.default_context_stack
        request.page_token = page_token
        request.limit = limit
        return await _rest_client.describe_received_rewards(request)
    var async_result = await _connection.run(game_session, request_action)
    if async_result.error != null:
        return Gs2AsyncResult.new(null, async_result.error)
    return Gs2AsyncResult.new(null if async_result.result == null else Gs2GlobalCounterEzListReceivedRewardsResult.from_model(async_result.result), null)


func receive_reward(game_session, namespace_name, counter_name, threshold, target_id = null, config = null) -> Gs2AsyncResult:
    var request_action = func():
        var request = Gs2GlobalCounterReceiveRewardRequest.new()
        request.namespace_name = namespace_name
        request.counter_name = counter_name
        request.target_id = target_id
        request.threshold = threshold
        request.access_token = game_session.access_token.token
        request.context_stack = _connection.rest_session.default_context_stack
        request.config = null if config == null else config.map(func(v): return null if v == null else v.to_model())
        return await _rest_client.receive_reward(request)
    var async_result = await _connection.run(game_session, request_action)
    if async_result.error != null:
        return Gs2AsyncResult.new(null, async_result.error)
    return Gs2AsyncResult.new(null if async_result.result == null else Gs2GlobalCounterEzReceiveRewardResult.from_model(async_result.result), null)


func get_counter_model(namespace_name, counter_name) -> Gs2AsyncResult:
    var request_action = func():
        var request = Gs2GlobalCounterGetCounterModelRequest.new()
        request.namespace_name = namespace_name
        request.counter_name = counter_name
        return await _rest_client.get_counter_model(request)
    var async_result = await _connection.run(null, request_action)
    if async_result.error != null:
        return Gs2AsyncResult.new(null, async_result.error)
    return Gs2AsyncResult.new(null if async_result.result == null else Gs2GlobalCounterEzGetCounterModelResult.from_model(async_result.result), null)


func list_counter_models(namespace_name) -> Gs2AsyncResult:
    var request_action = func():
        var request = Gs2GlobalCounterDescribeCounterModelsRequest.new()
        request.namespace_name = namespace_name
        return await _rest_client.describe_counter_models(request)
    var async_result = await _connection.run(null, request_action)
    if async_result.error != null:
        return Gs2AsyncResult.new(null, async_result.error)
    return Gs2AsyncResult.new(null if async_result.result == null else Gs2GlobalCounterEzListCounterModelsResult.from_model(async_result.result), null)