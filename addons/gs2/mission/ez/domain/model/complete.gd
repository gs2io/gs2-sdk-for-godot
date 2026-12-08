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
class_name Gs2MissionEzCompleteDomain
extends RefCounted


var _domain: Gs2MissionCompleteDomain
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
    domain: Gs2MissionCompleteDomain,
    connection: Gs2Connection
):
    _domain = domain
    _connection = connection