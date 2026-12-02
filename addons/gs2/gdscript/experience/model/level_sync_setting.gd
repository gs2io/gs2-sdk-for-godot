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
class_name Gs2ExperienceLevelSyncSetting
extends RefCounted


var source_count = null
var initial_capacity = null
var max_capacity = null
var exceed_rank_cap = null


func with_source_count(v) -> Gs2ExperienceLevelSyncSetting:
    source_count = v
    return self


func with_initial_capacity(v) -> Gs2ExperienceLevelSyncSetting:
    initial_capacity = v
    return self


func with_max_capacity(v) -> Gs2ExperienceLevelSyncSetting:
    max_capacity = v
    return self


func with_exceed_rank_cap(v) -> Gs2ExperienceLevelSyncSetting:
    exceed_rank_cap = v
    return self


static func from_dict(data) -> Gs2ExperienceLevelSyncSetting:
    if data == null:
        return null
    var ret = Gs2ExperienceLevelSyncSetting.new()
    ret.source_count = null if data.get("sourceCount") == null else int(data.get("sourceCount"))
    ret.initial_capacity = null if data.get("initialCapacity") == null else int(data.get("initialCapacity"))
    ret.max_capacity = null if data.get("maxCapacity") == null else int(data.get("maxCapacity"))
    ret.exceed_rank_cap = null if data.get("exceedRankCap") == null else str(data.get("exceedRankCap"))
    return ret


func to_dict() -> Dictionary:
    var ret = {}
    ret["sourceCount"] = source_count
    ret["initialCapacity"] = initial_capacity
    ret["maxCapacity"] = max_capacity
    ret["exceedRankCap"] = exceed_rank_cap
    return ret