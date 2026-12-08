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
class_name Gs2MissionEzCompletedMissionTask
extends RefCounted


var mission_group_name = null
var mission_task_name = null


func with_mission_group_name(v) -> Gs2MissionEzCompletedMissionTask:
    mission_group_name = v
    return self


func with_mission_task_name(v) -> Gs2MissionEzCompletedMissionTask:
    mission_task_name = v
    return self


func to_model() -> Gs2MissionCompletedMissionTask:
    var ret = Gs2MissionCompletedMissionTask.new()
    ret.mission_group_name = mission_group_name
    ret.mission_task_name = mission_task_name
    return ret


static func from_model(model) -> Gs2MissionEzCompletedMissionTask:
    var ret = Gs2MissionEzCompletedMissionTask.new()
    ret.mission_group_name = model.mission_group_name
    ret.mission_task_name = model.mission_task_name
    return ret