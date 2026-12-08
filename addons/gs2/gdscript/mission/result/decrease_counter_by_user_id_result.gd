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
class_name Gs2MissionDecreaseCounterByUserIdResult
extends RefCounted


var item = null
var changed_completes = null
var newly_completed_mission_tasks = null
var revert_acquire_actions = null
var metadata = null


func with_item(v) -> Gs2MissionDecreaseCounterByUserIdResult:
    item = v
    return self


func with_changed_completes(v) -> Gs2MissionDecreaseCounterByUserIdResult:
    changed_completes = v
    return self


func with_newly_completed_mission_tasks(v) -> Gs2MissionDecreaseCounterByUserIdResult:
    newly_completed_mission_tasks = v
    return self


func with_revert_acquire_actions(v) -> Gs2MissionDecreaseCounterByUserIdResult:
    revert_acquire_actions = v
    return self


func with_metadata(v) -> Gs2MissionDecreaseCounterByUserIdResult:
    metadata = v
    return self


static func from_dict(data) -> Gs2MissionDecreaseCounterByUserIdResult:
    if data == null:
        return null
    var ret = Gs2MissionDecreaseCounterByUserIdResult.new()
    ret.item = null if data.get("item") == null else Gs2MissionCounter.from_dict(data.get("item"))
    ret.changed_completes = null if data.get("changedCompletes") == null else data.get("changedCompletes").map(func(v): return Gs2MissionComplete.from_dict(v))
    ret.newly_completed_mission_tasks = null if data.get("newlyCompletedMissionTasks") == null else data.get("newlyCompletedMissionTasks").map(func(v): return Gs2MissionCompletedMissionTask.from_dict(v))
    ret.revert_acquire_actions = null if data.get("revertAcquireActions") == null else data.get("revertAcquireActions").map(func(v): return Gs2AcquireAction.from_dict(v))
    ret.metadata = null if data.get("metadata") == null else Gs2ResultMetadata.from_dict(data.get("metadata"))
    return ret


func to_dict() -> Dictionary:
    var ret = {}
    ret["item"] = null if item == null else item.to_dict()
    ret["changedCompletes"] = null if changed_completes == null else changed_completes.map(func(v): return null if v == null else v.to_dict())
    ret["newlyCompletedMissionTasks"] = null if newly_completed_mission_tasks == null else newly_completed_mission_tasks.map(func(v): return null if v == null else v.to_dict())
    ret["revertAcquireActions"] = null if revert_acquire_actions == null else revert_acquire_actions.map(func(v): return null if v == null else v.to_dict())
    ret["metadata"] = null if metadata == null else metadata.to_dict()
    return ret