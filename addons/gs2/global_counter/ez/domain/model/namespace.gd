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
class_name Gs2GlobalCounterEzNamespaceDomain
extends RefCounted


var _domain: Gs2GlobalCounterNamespaceDomain
var _connection: Gs2Connection
var status: Variant:
    get:
        return _domain.status
var url: Variant:
    get:
        return _domain.url
var upload_token: Variant:
    get:
        return _domain.upload_token
var upload_url: Variant:
    get:
        return _domain.upload_url
var next_page_token: Variant:
    get:
        return _domain.next_page_token
var namespace_name: Variant:
    get:
        return null if _domain == null else _domain.namespace_name


func _init(
    domain: Gs2GlobalCounterNamespaceDomain,
    connection: Gs2Connection
):
    _domain = domain
    _connection = connection
func get_counters(
    counter_name,
    target_ids,
    season = null
) -> Gs2AsyncResult:
    var async_result = await _connection.run(
        null,
        func(): return await _domain.get_counters(
            Gs2GlobalCounterGetCountersRequest.new()
                .with_counter_name(counter_name)
                .with_target_ids(target_ids)
                .with_season(season)
        )
    )
    if async_result.error != null:
        return async_result
    var domains = []
    if async_result.result != null:
        for v in async_result.result:
            domains.append(Gs2GlobalCounterEzCounterDomain.new(
                v,
                _connection
            ))
    return Gs2AsyncResult.new(domains, null)


func counter_models(
) -> Gs2GlobalCounterEzListCounterModelsIterator:
    return Gs2GlobalCounterEzListCounterModelsIterator.new(
        _domain,
        _connection
    )


func subscribe_counter_models(
    callback: Callable
) -> int:
    return _domain.subscribe_counter_models(
        func(items): callback.call([] if items == null else items.map(func(v): return Gs2GlobalCounterEzCounterModel.from_model(v)))
    )


func unsubscribe_counter_models(
    callback_id: int
) -> void:
    _domain.unsubscribe_counter_models(
        callback_id
    )


func counter_model(
    counter_name
) -> Gs2GlobalCounterEzCounterModelDomain:
    return Gs2GlobalCounterEzCounterModelDomain.new(
        _domain.counter_model(
            counter_name
        ),
        _connection
    )


func counter(
    counter_name,
    target_id,
    season
) -> Gs2GlobalCounterEzCounterDomain:
    return Gs2GlobalCounterEzCounterDomain.new(
        _domain.counter(
            counter_name,
            target_id,
            season
        ),
        _connection
    )


func user(
    user_id
) -> Gs2GlobalCounterEzUserDomain:
    return Gs2GlobalCounterEzUserDomain.new(
        _domain.user(
            user_id
        ),
        _connection
    )


func me(
    game_session
) -> Gs2GlobalCounterEzUserGameSessionDomain:
    return Gs2GlobalCounterEzUserGameSessionDomain.new(
        _domain.access_token(
            game_session.access_token
        ),
        game_session,
        _connection
    )