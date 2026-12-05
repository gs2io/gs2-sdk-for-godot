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
class_name Gs2ExperienceSubLevelSyncCapacityByUserIdResult
extends RefCounted


var item = null
var experience_model = null
var revert_acquire_actions = null
var metadata = null


func with_item(v) -> Gs2ExperienceSubLevelSyncCapacityByUserIdResult:
    item = v
    return self


func with_experience_model(v) -> Gs2ExperienceSubLevelSyncCapacityByUserIdResult:
    experience_model = v
    return self


func with_revert_acquire_actions(v) -> Gs2ExperienceSubLevelSyncCapacityByUserIdResult:
    revert_acquire_actions = v
    return self


func with_metadata(v) -> Gs2ExperienceSubLevelSyncCapacityByUserIdResult:
    metadata = v
    return self


static func from_dict(data) -> Gs2ExperienceSubLevelSyncCapacityByUserIdResult:
    if data == null:
        return null
    var ret = Gs2ExperienceSubLevelSyncCapacityByUserIdResult.new()
    ret.item = null if data.get("item") == null else Gs2ExperienceLevelSync.from_dict(data.get("item"))
    ret.experience_model = null if data.get("experienceModel") == null else Gs2ExperienceExperienceModel.from_dict(data.get("experienceModel"))
    ret.revert_acquire_actions = null if data.get("revertAcquireActions") == null else data.get("revertAcquireActions").map(func(v): return Gs2AcquireAction.from_dict(v))
    ret.metadata = null if data.get("metadata") == null else Gs2ResultMetadata.from_dict(data.get("metadata"))
    return ret


func to_dict() -> Dictionary:
    var ret = {}
    ret["item"] = null if item == null else item.to_dict()
    ret["experienceModel"] = null if experience_model == null else experience_model.to_dict()
    ret["revertAcquireActions"] = null if revert_acquire_actions == null else revert_acquire_actions.map(func(v): return null if v == null else v.to_dict())
    ret["metadata"] = null if metadata == null else metadata.to_dict()
    return ret