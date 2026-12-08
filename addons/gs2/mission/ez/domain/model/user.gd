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
class_name Gs2MissionEzUserDomain
extends RefCounted


var _domain: Gs2MissionUserDomain
var _connection: Gs2Connection
var changed_completes: Variant:
    get:
        return null if _domain.changed_completes == null else _domain.changed_completes.map(func(v): return Gs2MissionEzComplete.from_model(v))
var newly_completed_mission_tasks: Variant:
    get:
        return null if _domain.newly_completed_mission_tasks == null else _domain.newly_completed_mission_tasks.map(func(v): return Gs2MissionEzCompletedMissionTask.from_model(v))
var next_page_token: Variant:
    get:
        return _domain.next_page_token
var namespace_name: Variant:
    get:
        return null if _domain == null else _domain.namespace_name
var user_id: Variant:
    get:
        return null if _domain == null else _domain.user_id


func _init(
    domain: Gs2MissionUserDomain,
    connection: Gs2Connection
):
    _domain = domain
    _connection = connection


func complete(
    mission_group_name
) -> Gs2MissionEzCompleteDomain:
    return Gs2MissionEzCompleteDomain.new(
        _domain.complete(
            mission_group_name
        ),
        _connection
    )


func counter(
    counter_name
) -> Gs2MissionEzCounterDomain:
    return Gs2MissionEzCounterDomain.new(
        _domain.counter(
            counter_name
        ),
        _connection
    )