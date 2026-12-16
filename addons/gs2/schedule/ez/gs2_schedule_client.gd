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
class_name Gs2ScheduleClient
extends RefCounted


var _connection: Gs2Connection
var _rest_client: Gs2ScheduleRestClient


func _init(connection: Gs2Connection):
    _connection = connection
    _rest_client = Gs2ScheduleRestClient.new(connection.rest_session)


func get_trigger(game_session, namespace_name, trigger_name) -> Gs2AsyncResult:
    var request_action = func():
        var request = Gs2ScheduleGetTriggerRequest.new()
        request.namespace_name = namespace_name
        request.trigger_name = trigger_name
        request.access_token = game_session.access_token.token
        request.context_stack = _connection.rest_session.default_context_stack
        return await _rest_client.get_trigger(request)
    var async_result = await _connection.run(game_session, request_action)
    if async_result.error != null:
        return Gs2AsyncResult.new(null, async_result.error)
    return Gs2AsyncResult.new(null if async_result.result == null else Gs2ScheduleEzGetTriggerResult.from_model(async_result.result), null)


func list_triggers(game_session, namespace_name) -> Gs2AsyncResult:
    var request_action = func():
        var request = Gs2ScheduleDescribeTriggersRequest.new()
        request.namespace_name = namespace_name
        request.access_token = game_session.access_token.token
        request.context_stack = _connection.rest_session.default_context_stack
        return await _rest_client.describe_triggers(request)
    var async_result = await _connection.run(game_session, request_action)
    if async_result.error != null:
        return Gs2AsyncResult.new(null, async_result.error)
    return Gs2AsyncResult.new(null if async_result.result == null else Gs2ScheduleEzListTriggersResult.from_model(async_result.result), null)


func get_event(game_session, namespace_name, event_name) -> Gs2AsyncResult:
    var request_action = func():
        var request = Gs2ScheduleGetEventRequest.new()
        request.namespace_name = namespace_name
        request.event_name = event_name
        request.access_token = game_session.access_token.token
        request.context_stack = _connection.rest_session.default_context_stack
        return await _rest_client.get_event(request)
    var async_result = await _connection.run(game_session, request_action)
    if async_result.error != null:
        return Gs2AsyncResult.new(null, async_result.error)
    return Gs2AsyncResult.new(null if async_result.result == null else Gs2ScheduleEzGetEventResult.from_model(async_result.result), null)


func list_events(game_session, namespace_name) -> Gs2AsyncResult:
    var request_action = func():
        var request = Gs2ScheduleDescribeEventsRequest.new()
        request.namespace_name = namespace_name
        request.access_token = game_session.access_token.token
        request.context_stack = _connection.rest_session.default_context_stack
        return await _rest_client.describe_events(request)
    var async_result = await _connection.run(game_session, request_action)
    if async_result.error != null:
        return Gs2AsyncResult.new(null, async_result.error)
    return Gs2AsyncResult.new(null if async_result.result == null else Gs2ScheduleEzListEventsResult.from_model(async_result.result), null)