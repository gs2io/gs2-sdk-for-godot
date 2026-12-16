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
class_name Gs2StateMachineClient
extends RefCounted


var _connection: Gs2Connection
var _rest_client: Gs2StateMachineRestClient


func _init(connection: Gs2Connection):
    _connection = connection
    _rest_client = Gs2StateMachineRestClient.new(connection.rest_session)


func delete(game_session, namespace_name, status_name) -> Gs2AsyncResult:
    var request_action = func():
        var request = Gs2StateMachineDeleteStatusRequest.new()
        request.namespace_name = namespace_name
        request.access_token = game_session.access_token.token
        request.context_stack = _connection.rest_session.default_context_stack
        request.status_name = status_name
        return await _rest_client.delete_status(request)
    var async_result = await _connection.run(game_session, request_action)
    if async_result.error != null:
        return Gs2AsyncResult.new(null, async_result.error)
    return Gs2AsyncResult.new(null if async_result.result == null else Gs2StateMachineEzDeleteResult.from_model(async_result.result), null)


func emit(game_session, namespace_name, status_name, event_name, args = null) -> Gs2AsyncResult:
    var request_action = func():
        var request = Gs2StateMachineEmitRequest.new()
        request.namespace_name = namespace_name
        request.access_token = game_session.access_token.token
        request.context_stack = _connection.rest_session.default_context_stack
        request.status_name = status_name
        request.event_name = event_name
        request.args = args
        return await _rest_client.emit(request)
    var async_result = await _connection.run(game_session, request_action)
    if async_result.error != null:
        return Gs2AsyncResult.new(null, async_result.error)
    return Gs2AsyncResult.new(null if async_result.result == null else Gs2StateMachineEzEmitResult.from_model(async_result.result), null)


func exit(game_session, namespace_name, status_name) -> Gs2AsyncResult:
    var request_action = func():
        var request = Gs2StateMachineExitStateMachineRequest.new()
        request.namespace_name = namespace_name
        request.access_token = game_session.access_token.token
        request.context_stack = _connection.rest_session.default_context_stack
        request.status_name = status_name
        return await _rest_client.exit_state_machine(request)
    var async_result = await _connection.run(game_session, request_action)
    if async_result.error != null:
        return Gs2AsyncResult.new(null, async_result.error)
    return Gs2AsyncResult.new(null if async_result.result == null else Gs2StateMachineEzExitResult.from_model(async_result.result), null)


func get_status(game_session, namespace_name, status_name) -> Gs2AsyncResult:
    var request_action = func():
        var request = Gs2StateMachineGetStatusRequest.new()
        request.namespace_name = namespace_name
        request.access_token = game_session.access_token.token
        request.context_stack = _connection.rest_session.default_context_stack
        request.status_name = status_name
        return await _rest_client.get_status(request)
    var async_result = await _connection.run(game_session, request_action)
    if async_result.error != null:
        return Gs2AsyncResult.new(null, async_result.error)
    return Gs2AsyncResult.new(null if async_result.result == null else Gs2StateMachineEzGetStatusResult.from_model(async_result.result), null)


func list_statuses(game_session, namespace_name, status = null, page_token = null, limit = null) -> Gs2AsyncResult:
    var request_action = func():
        var request = Gs2StateMachineDescribeStatusesRequest.new()
        request.namespace_name = namespace_name
        request.access_token = game_session.access_token.token
        request.context_stack = _connection.rest_session.default_context_stack
        request.status = status
        request.page_token = page_token
        request.limit = limit
        return await _rest_client.describe_statuses(request)
    var async_result = await _connection.run(game_session, request_action)
    if async_result.error != null:
        return Gs2AsyncResult.new(null, async_result.error)
    return Gs2AsyncResult.new(null if async_result.result == null else Gs2StateMachineEzListStatusesResult.from_model(async_result.result), null)


func report(game_session, namespace_name, status_name, events = null) -> Gs2AsyncResult:
    var request_action = func():
        var request = Gs2StateMachineReportRequest.new()
        request.namespace_name = namespace_name
        request.access_token = game_session.access_token.token
        request.context_stack = _connection.rest_session.default_context_stack
        request.status_name = status_name
        request.events = null if events == null else events.map(func(v): return null if v == null else v.to_model())
        return await _rest_client.report(request)
    var async_result = await _connection.run(game_session, request_action)
    if async_result.error != null:
        return Gs2AsyncResult.new(null, async_result.error)
    return Gs2AsyncResult.new(null if async_result.result == null else Gs2StateMachineEzReportResult.from_model(async_result.result), null)