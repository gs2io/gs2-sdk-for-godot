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
class_name Gs2ExperienceEzLevelSync
extends RefCounted


var experience_name = null
var property_ids = []
var capacity = 0
var sync_rank_value = 0


func with_experience_name(v) -> Gs2ExperienceEzLevelSync:
    experience_name = v
    return self


func with_property_ids(v) -> Gs2ExperienceEzLevelSync:
    property_ids = v
    return self


func with_capacity(v) -> Gs2ExperienceEzLevelSync:
    capacity = v
    return self


func with_sync_rank_value(v) -> Gs2ExperienceEzLevelSync:
    sync_rank_value = v
    return self


func to_model() -> Gs2ExperienceLevelSync:
    var ret = Gs2ExperienceLevelSync.new()
    ret.experience_name = experience_name
    ret.property_ids = null if property_ids == null else property_ids.map(func(v): return v)
    ret.capacity = capacity
    ret.sync_rank_value = sync_rank_value
    return ret


static func from_model(model) -> Gs2ExperienceEzLevelSync:
    var ret = Gs2ExperienceEzLevelSync.new()
    ret.experience_name = model.experience_name
    ret.property_ids = [] if model.property_ids == null else model.property_ids.map(func(v): return v)
    ret.capacity = 0 if model.capacity == null else model.capacity
    ret.sync_rank_value = 0 if model.sync_rank_value == null else model.sync_rank_value
    return ret