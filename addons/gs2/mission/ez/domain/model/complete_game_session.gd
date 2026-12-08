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
class_name Gs2MissionEzCompleteGameSessionDomain
extends RefCounted


var _domain: Gs2MissionCompleteAccessTokenDomain
var _game_session: Variant
var _connection: Gs2Connection
var revert_acquire_actions: Variant:
    get:
        return null if _domain.revert_acquire_actions == null else _domain.revert_acquire_actions.map(func(v): return Gs2EzAcquireAction.from_model(v))
var newly_completed_mission_tasks: Variant:
    get:
        return null if _domain.newly_completed_mission_tasks == null else _domain.newly_completed_mission_tasks.map(func(v): return Gs2MissionEzCompletedMissionTask.from_model(v))
var namespace_name: Variant:
    get:
        return null if _domain == null else _domain.namespace_name
var user_id: Variant:
    get:
        return null if _domain == null else _domain.user_id
var mission_group_name: Variant:
    get:
        return null if _domain == null else _domain.mission_group_name


func _init(
    domain: Gs2MissionCompleteAccessTokenDomain,
    game_session: Variant,
    connection: Gs2Connection
):
    _domain = domain
    _game_session = game_session
    _connection = connection
func receive_rewards(
    mission_task_name,
    config = null,
    speculative_execute: bool = true
) -> Gs2AsyncResult:
    var async_result = await _connection.run(
        _game_session,
        func(): return await _domain.complete(
            Gs2MissionCompleteRequest.new()
                .with_mission_task_name(mission_task_name)
                .with_config(null if config == null else config.map(func(v): return null if v == null else v.to_model())),
            speculative_execute
        )
    )
    if async_result.error != null:
        return async_result
    return Gs2AsyncResult.new(null if async_result.result == null else Gs2EzTransactionDomain.new(async_result.result), null)
func batch_receive_rewards(
    mission_task_names,
    config = null,
    speculative_execute: bool = true
) -> Gs2AsyncResult:
    var async_result = await _connection.run(
        _game_session,
        func(): return await _domain.batch(
            Gs2MissionBatchCompleteRequest.new()
                .with_mission_task_names(mission_task_names)
                .with_config(null if config == null else config.map(func(v): return null if v == null else v.to_model())),
            speculative_execute
        )
    )
    if async_result.error != null:
        return async_result
    return Gs2AsyncResult.new(null if async_result.result == null else Gs2EzTransactionDomain.new(async_result.result), null)
func evaluate_complete(
) -> Gs2AsyncResult:
    var async_result = await _connection.run(
        _game_session,
        func(): return await _domain.evaluate(
            Gs2MissionEvaluateCompleteRequest.new()
        )
    )
    if async_result.error != null:
        return async_result
    return Gs2AsyncResult.new(Gs2MissionEzCompleteGameSessionDomain.new(
        async_result.result,
        _game_session,
        _connection
    ), null)


func model() -> Gs2AsyncResult:
    var async_result = await _connection.run(
        _game_session,
        func(): return await _domain.model()
    )
    if async_result.error != null:
        return async_result
    if async_result.result == null:
        return Gs2AsyncResult.new(null, null)
    return Gs2AsyncResult.new(Gs2MissionEzComplete.from_model(async_result.result), null)


func invalidate() -> void:
    _domain.invalidate()


func subscribe_model(callback: Callable) -> int:
    return _domain.subscribe_model(
        func(item): callback.call(null if item == null else Gs2MissionEzComplete.from_model(item))
    )


func unsubscribe_model(callback_id: int) -> void:
    _domain.unsubscribe_model(callback_id)


func subscribe_model_with_initial_call(callback: Callable) -> Gs2AsyncResult:
    var model_result = await model()
    if model_result.error != null:
        return model_result
    var callback_id = subscribe_model(callback)
    callback.call(model_result.result)
    return Gs2AsyncResult.new(callback_id, null)