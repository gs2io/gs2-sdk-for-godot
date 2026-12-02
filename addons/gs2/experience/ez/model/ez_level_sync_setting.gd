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
class_name Gs2ExperienceEzLevelSyncSetting
extends RefCounted


var source_count = 0
var initial_capacity = 0
var max_capacity = 0
var exceed_rank_cap = null


func with_source_count(v) -> Gs2ExperienceEzLevelSyncSetting:
    source_count = v
    return self


func with_initial_capacity(v) -> Gs2ExperienceEzLevelSyncSetting:
    initial_capacity = v
    return self


func with_max_capacity(v) -> Gs2ExperienceEzLevelSyncSetting:
    max_capacity = v
    return self


func with_exceed_rank_cap(v) -> Gs2ExperienceEzLevelSyncSetting:
    exceed_rank_cap = v
    return self


func to_model() -> Gs2ExperienceLevelSyncSetting:
    var ret = Gs2ExperienceLevelSyncSetting.new()
    ret.source_count = source_count
    ret.initial_capacity = initial_capacity
    ret.max_capacity = max_capacity
    ret.exceed_rank_cap = exceed_rank_cap
    return ret


static func from_model(model) -> Gs2ExperienceEzLevelSyncSetting:
    var ret = Gs2ExperienceEzLevelSyncSetting.new()
    ret.source_count = 0 if model.source_count == null else model.source_count
    ret.initial_capacity = 0 if model.initial_capacity == null else model.initial_capacity
    ret.max_capacity = 0 if model.max_capacity == null else model.max_capacity
    ret.exceed_rank_cap = model.exceed_rank_cap
    return ret